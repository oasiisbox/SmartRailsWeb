# SmartRailsWeb Architecture

## Overview

SmartRailsWeb is built using Ruby on Rails 7.1 following best practices and modern architectural patterns. This document outlines the architecture, design decisions, and key components.

## System Architecture

### High-Level Architecture

```
┌─────────────┐
│   Client    │
│  (Browser)  │
└──────┬──────┘
       │
       │ HTTPS
       ▼
┌─────────────┐
│   Nginx     │ (Load Balancer / Reverse Proxy)
│  (Optional) │
└──────┬──────┘
       │
       ▼
┌─────────────────────────────────────────┐
│        Rails Application Server          │
│              (Puma)                      │
│                                          │
│  ┌────────────────────────────────────┐ │
│  │       Application Layer            │ │
│  │  - Controllers                     │ │
│  │  - Services                        │ │
│  │  - Queries                         │ │
│  │  - Forms                           │ │
│  └────────────────────────────────────┘ │
│                                          │
│  ┌────────────────────────────────────┐ │
│  │       Business Logic Layer         │ │
│  │  - Models                          │ │
│  │  - Validators                      │ │
│  │  - Policies (Authorization)        │ │
│  └────────────────────────────────────┘ │
│                                          │
│  ┌────────────────────────────────────┐ │
│  │       Presentation Layer           │ │
│  │  - Views (ERB)                     │ │
│  │  - Presenters                      │ │
│  │  - Serializers (API)               │ │
│  │  - Hotwire (Turbo + Stimulus)      │ │
│  └────────────────────────────────────┘ │
└─────────┬──────────────────┬────────────┘
          │                  │
          ▼                  ▼
    ┌──────────┐      ┌──────────┐
    │PostgreSQL│      │  Redis   │
    │          │      │          │
    │ - Data   │      │ - Cache  │
    │ - Schema │      │ - Jobs   │
    └──────────┘      │ - Session│
                      └──────────┘
          │
          ▼
    ┌──────────┐
    │ Sidekiq  │
    │Background│
    │  Jobs    │
    └──────────┘
```

## Application Layers

### 1. Controllers

**Responsibility**: Handle HTTP requests and responses

```
app/controllers/
├── api/                    # API controllers (versioned)
│   └── v1/
│       ├── base_controller.rb
│       └── users_controller.rb
├── application_controller.rb
└── users_controller.rb
```

**Principles**:
- Keep controllers thin (< 50 lines)
- No business logic in controllers
- Delegate to service objects
- Handle only HTTP concerns (params, status, headers)

### 2. Models

**Responsibility**: Data persistence and domain logic

```
app/models/
├── concerns/              # Shared model behavior
│   ├── searchable.rb
│   └── soft_deletable.rb
├── application_record.rb
└── user.rb
```

**Principles**:
- ActiveRecord models
- Validations and associations
- Scopes for common queries
- Callbacks (use sparingly)
- Extract complex logic to services

### 3. Services

**Responsibility**: Encapsulate business logic

```
app/services/
├── base_service.rb
├── users/
│   ├── registration_service.rb
│   ├── authentication_service.rb
│   └── update_profile_service.rb
└── notifications/
    └── send_email_service.rb
```

**Pattern**:
```ruby
class Users::RegistrationService < BaseService
  def initialize(params)
    @params = params
  end

  def call
    ActiveRecord::Base.transaction do
      create_user
      send_welcome_email
      success(value: @user)
    end
  rescue => e
    failure(errors: [e.message])
  end

  private

  def create_user
    @user = User.create!(@params)
  end

  def send_welcome_email
    UserMailer.welcome(@user).deliver_later
  end
end
```

### 4. Queries

**Responsibility**: Encapsulate complex database queries

```
app/queries/
├── base_query.rb
└── users/
    ├── active_users_query.rb
    └── recent_registrations_query.rb
```

**Pattern**:
```ruby
class Users::ActiveUsersQuery < BaseQuery
  def initialize(relation = User.all)
    super(relation)
  end

  def active
    @relation = @relation.where(active: true)
    self
  end

  def by_role(role)
    @relation = @relation.where(role: role)
    self
  end

  def registered_after(date)
    @relation = @relation.where('created_at > ?', date)
    self
  end
end

# Usage
active_admins = Users::ActiveUsersQuery.new
  .active
  .by_role('admin')
  .registered_after(1.month.ago)
  .results
```

### 5. Forms

**Responsibility**: Handle complex form validations

```
app/forms/
├── base_form.rb
└── user_registration_form.rb
```

**Pattern**:
```ruby
class UserRegistrationForm
  include ActiveModel::Model

  attr_accessor :email, :password, :password_confirmation,
                :first_name, :last_name, :terms_accepted

  validates :email, presence: true, email: true
  validates :password, presence: true, length: { minimum: 12 }
  validates :terms_accepted, acceptance: true

  def save
    return false unless valid?

    Users::RegistrationService.call(
      email: email,
      password: password,
      first_name: first_name,
      last_name: last_name
    )
  end
end
```

### 6. Presenters

**Responsibility**: View logic and formatting

```
app/presenters/
├── base_presenter.rb
└── user_presenter.rb
```

**Pattern**:
```ruby
class UserPresenter < BasePresenter
  def full_name
    "#{@object.first_name} #{@object.last_name}"
  end

  def formatted_created_at
    @object.created_at.strftime('%B %d, %Y')
  end

  def avatar_url
    @object.avatar.present? ? @object.avatar.url : default_avatar_url
  end

  private

  def default_avatar_url
    'https://example.com/default-avatar.png'
  end
end
```

### 7. Policies

**Responsibility**: Authorization logic (using Pundit)

```
app/policies/
├── application_policy.rb
└── user_policy.rb
```

**Pattern**:
```ruby
class UserPolicy < ApplicationPolicy
  def index?
    user.admin?
  end

  def show?
    user.admin? || record == user
  end

  def update?
    user.admin? || record == user
  end

  def destroy?
    user.admin?
  end
end
```

### 8. Serializers

**Responsibility**: API response formatting

```
app/serializers/
├── base_serializer.rb
└── user_serializer.rb
```

**Pattern**:
```ruby
class UserSerializer
  include JSONAPI::Serializer

  attributes :email, :first_name, :last_name, :created_at

  attribute :full_name do |user|
    "#{user.first_name} #{user.last_name}"
  end

  has_many :posts
end
```

## Database Architecture

### Schema Design Principles

1. **Normalization**: Follow 3NF (Third Normal Form)
2. **Indexes**: Add indexes for foreign keys and frequently queried columns
3. **Constraints**: Use database constraints (foreign keys, unique, not null)
4. **Data Types**: Choose appropriate data types
5. **Soft Deletes**: Use `deleted_at` for soft deletes (paranoia gem)

### Migration Best Practices

```ruby
class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :email, null: false, index: { unique: true }
      t.string :encrypted_password, null: false
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.integer :role, default: 0, null: false
      t.boolean :active, default: true, null: false
      t.datetime :deleted_at, index: true

      t.timestamps
    end

    add_index :users, :email
    add_index :users, [:active, :deleted_at]
  end
end
```

## Background Jobs

### Job Architecture

```
app/jobs/
├── application_job.rb
└── users/
    ├── welcome_email_job.rb
    └── cleanup_inactive_users_job.rb
```

### Queue Priority

- `critical`: Time-sensitive operations
- `high`: Important user-facing operations
- `default`: Regular background tasks
- `low`: Cleanup and maintenance tasks
- `mailers`: Email delivery

## API Design

### RESTful API Structure

```
/api/v1/
├── users
│   ├── GET    /api/v1/users         # List users
│   ├── GET    /api/v1/users/:id     # Show user
│   ├── POST   /api/v1/users         # Create user
│   ├── PATCH  /api/v1/users/:id     # Update user
│   └── DELETE /api/v1/users/:id     # Delete user
```

### Response Format

```json
{
  "data": {
    "id": "1",
    "type": "user",
    "attributes": {
      "email": "user@example.com",
      "first_name": "John",
      "last_name": "Doe"
    },
    "relationships": {
      "posts": {
        "data": [
          { "id": "1", "type": "post" }
        ]
      }
    }
  },
  "meta": {
    "total": 100,
    "page": 1,
    "per_page": 25
  }
}
```

## Security Architecture

### Authentication Flow

1. User submits credentials
2. Server validates credentials
3. Server generates JWT token
4. Token returned to client
5. Client includes token in subsequent requests
6. Server validates token on each request

### Authorization Flow

1. User makes authenticated request
2. Controller checks authentication
3. Pundit policy checks authorization
4. Action executed if authorized
5. Error returned if not authorized

### Security Headers

Configured via `secure_headers` gem:

- `X-Frame-Options: SAMEORIGIN`
- `X-Content-Type-Options: nosniff`
- `X-XSS-Protection: 1; mode=block`
- `Strict-Transport-Security: max-age=31536000`
- `Content-Security-Policy: [configured policy]`

## Caching Strategy

### Cache Layers

1. **HTTP Caching**: ETags and Last-Modified headers
2. **Fragment Caching**: View fragments
3. **Action Caching**: Controller actions
4. **Query Caching**: Database queries
5. **Redis Caching**: Application-level caching

### Cache Keys

```ruby
# Model-based cache key
cache(@user) do
  # Cached content
end

# Custom cache key
Rails.cache.fetch("user-#{user.id}-stats", expires_in: 1.hour) do
  # Expensive computation
end
```

## Testing Strategy

### Test Pyramid

```
        ┌─────────┐
        │  E2E    │ (Feature specs)
        ├─────────┤
        │ Integr. │ (Request specs)
        ├─────────┤
        │  Unit   │ (Model/Service specs)
        └─────────┘
```

### Coverage Targets

- **Overall**: 80% minimum
- **Models**: 90% minimum
- **Controllers**: 80% minimum
- **Services**: 95% minimum
- **Critical paths**: 100%

## Performance Considerations

### Query Optimization

- Use `includes` for N+1 prevention
- Add database indexes
- Use `select` to limit columns
- Use `pluck` for simple data
- Implement pagination

### Caching

- Cache expensive computations
- Use Russian Doll caching
- Implement fragment caching
- Use counter caches

### Background Jobs

- Move slow operations to background
- Use appropriate queue priorities
- Implement retry logic
- Monitor job performance

## Monitoring and Logging

### Logging Strategy

- **Development**: Verbose logging
- **Production**: Structured JSON logging
- **Staging**: Similar to production

### Metrics to Monitor

- Response times (p50, p95, p99)
- Error rates
- Database query times
- Background job performance
- Memory usage
- CPU usage

## Deployment Architecture

### Containerization

- Docker for development and production
- Docker Compose for local development
- Container registry for images

### CI/CD Pipeline

1. Code commit
2. Run linters (RuboCop)
3. Run security scans (Brakeman)
4. Run tests (RSpec)
5. Build Docker image
6. Deploy to staging
7. Run integration tests
8. Deploy to production (manual approval)

## Scalability Considerations

### Horizontal Scaling

- Stateless application servers
- Load balancer distribution
- Session storage in Redis
- Background jobs on separate workers

### Database Scaling

- Read replicas for read-heavy operations
- Connection pooling
- Query optimization
- Caching layer

### Caching Scaling

- Redis cluster for high availability
- Cache invalidation strategy
- Multi-level caching

---

This architecture is designed to be maintainable, scalable, and secure while following Ruby on Rails best practices.
