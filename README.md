# SmartRailsWeb

A modern, secure, and scalable Ruby on Rails web application built with best practices and industry standards.

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Configuration](#configuration)
- [Development](#development)
- [Testing](#testing)
- [Deployment](#deployment)
- [Security](#security)
- [Contributing](#contributing)
- [License](#license)

## Overview

SmartRailsWeb is a Ruby on Rails application designed with security, performance, and maintainability in mind. It follows Rails best practices and implements modern development workflows.

## Features

- **Secure by Default**: Comprehensive security headers, CSRF protection, and encrypted credentials
- **Modern Architecture**: Service objects, query objects, and clean separation of concerns
- **Containerized**: Docker support for consistent development and deployment environments
- **CI/CD Ready**: GitHub Actions workflows for automated testing and deployment
- **Well Tested**: RSpec test suite with high code coverage
- **Performance Optimized**: Redis caching, background jobs with Sidekiq, and optimized database queries
- **API Documentation**: Swagger/OpenAPI documentation for all endpoints
- **Code Quality**: Automated linting with RuboCop and security scanning with Brakeman

## Technology Stack

### Backend
- **Ruby**: 3.2+
- **Rails**: 7.1+
- **Database**: PostgreSQL 15+
- **Cache/Jobs**: Redis 7+
- **Background Jobs**: Sidekiq

### Frontend
- **JavaScript**: esbuild
- **CSS**: Tailwind CSS
- **Hotwire**: Turbo + Stimulus

### Infrastructure
- **Containerization**: Docker & Docker Compose
- **CI/CD**: GitHub Actions
- **Monitoring**: Sentry (error tracking), New Relic (APM)

### Development Tools
- **Testing**: RSpec, FactoryBot, Faker
- **Linting**: RuboCop
- **Security**: Brakeman, Bundler Audit
- **Code Quality**: SimpleCov, Bullet

## Prerequisites

Before you begin, ensure you have the following installed:

- **Ruby** 3.2.0 or higher
- **Rails** 7.1.0 or higher
- **PostgreSQL** 15 or higher
- **Redis** 7 or higher
- **Node.js** 18 or higher
- **Yarn** 1.22 or higher
- **Docker** and **Docker Compose** (optional but recommended)

### Recommended Tools

- **Git** 2.40+
- **rbenv** or **rvm** for Ruby version management
- **bundler** 2.4+

## Installation

### Option 1: Using Docker (Recommended)

1. **Clone the repository**
   ```bash
   git clone https://github.com/oasiisbox/SmartRailsWeb.git
   cd SmartRailsWeb
   ```

2. **Copy environment file**
   ```bash
   cp .env.example .env
   ```

3. **Build and start containers**
   ```bash
   docker-compose up --build
   ```

4. **Setup database**
   ```bash
   docker-compose exec web rails db:create db:migrate db:seed
   ```

5. **Access the application**
   - Web: http://localhost:3000
   - API: http://localhost:3000/api

### Option 2: Local Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/oasiisbox/SmartRailsWeb.git
   cd SmartRailsWeb
   ```

2. **Install Ruby dependencies**
   ```bash
   bundle install
   ```

3. **Install JavaScript dependencies**
   ```bash
   yarn install
   ```

4. **Copy environment file**
   ```bash
   cp .env.example .env
   ```

5. **Setup database**
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

6. **Start Redis (in a separate terminal)**
   ```bash
   redis-server
   ```

7. **Start Sidekiq (in a separate terminal)**
   ```bash
   bundle exec sidekiq
   ```

8. **Start Rails server**
   ```bash
   rails server
   ```

9. **Access the application**
   - Web: http://localhost:3000
   - API: http://localhost:3000/api

## Configuration

### Environment Variables

Copy `.env.example` to `.env` and configure the following variables:

```bash
# Database
DATABASE_HOST=localhost
DATABASE_PORT=5432
DATABASE_NAME=smartrailsweb_development
DATABASE_USERNAME=postgres
DATABASE_PASSWORD=your_password

# Redis
REDIS_URL=redis://localhost:6379/0

# Rails
RAILS_ENV=development
RACK_ENV=development
SECRET_KEY_BASE=your_secret_key_base

# Email (SMTP)
SMTP_ADDRESS=smtp.gmail.com
SMTP_PORT=587
SMTP_USERNAME=your_email@gmail.com
SMTP_PASSWORD=your_password
SMTP_DOMAIN=gmail.com

# External Services
SENTRY_DSN=your_sentry_dsn
```

### Credentials

Rails 7.1+ uses encrypted credentials. To edit:

```bash
# Development
EDITOR=vim rails credentials:edit --environment development

# Production
EDITOR=vim rails credentials:edit --environment production
```

## Development

### Running the Application

```bash
# Start all services with Docker
docker-compose up

# Or start services individually (without Docker)
rails server          # Terminal 1
bundle exec sidekiq   # Terminal 2
redis-server          # Terminal 3
```

### Database Operations

```bash
# Create database
rails db:create

# Run migrations
rails db:migrate

# Rollback migration
rails db:rollback

# Seed database
rails db:seed

# Reset database (drop, create, migrate, seed)
rails db:reset
```

### Code Quality

```bash
# Run RuboCop linter
bundle exec rubocop

# Auto-fix issues
bundle exec rubocop -a

# Run security audit
bundle exec brakeman

# Check for vulnerable dependencies
bundle exec bundle-audit check --update
```

### Console

```bash
# Rails console
rails console

# With Docker
docker-compose exec web rails console
```

### Background Jobs

```bash
# Start Sidekiq
bundle exec sidekiq

# Sidekiq web interface (add to routes.rb)
# Visit: http://localhost:3000/sidekiq
```

## Testing

### Running Tests

```bash
# Run all tests
bundle exec rspec

# Run specific test file
bundle exec rspec spec/models/user_spec.rb

# Run specific test line
bundle exec rspec spec/models/user_spec.rb:10

# Run tests with coverage
COVERAGE=true bundle exec rspec

# With Docker
docker-compose exec web bundle exec rspec
```

### Test Coverage

Coverage reports are generated using SimpleCov and can be found in `coverage/index.html`.

Target: **80% minimum coverage**

### Continuous Testing

```bash
# Watch for file changes and run tests automatically
bundle exec guard
```

## Deployment

### Using Docker

```bash
# Build production image
docker build -t smartrailsweb:latest .

# Push to registry
docker push your-registry.com/smartrailsweb:latest

# Deploy
docker-compose -f docker-compose.prod.yml up -d
```

### Using Heroku

```bash
# Login to Heroku
heroku login

# Create app
heroku create smartrailsweb

# Add PostgreSQL
heroku addons:create heroku-postgresql:hobby-dev

# Add Redis
heroku addons:create heroku-redis:hobby-dev

# Deploy
git push heroku main

# Run migrations
heroku run rails db:migrate

# Open app
heroku open
```

### Production Checklist

- [ ] All environment variables configured
- [ ] Database migrations run
- [ ] Assets precompiled
- [ ] SSL certificates configured
- [ ] Monitoring and logging enabled
- [ ] Backups configured
- [ ] Security headers verified
- [ ] Performance tested
- [ ] Error tracking configured (Sentry)

## Security

### Security Features

- **HTTPS/SSL**: Forced SSL in production
- **CSRF Protection**: Enabled by default
- **Security Headers**: X-Frame-Options, X-Content-Type-Options, X-XSS-Protection
- **SQL Injection**: Protected via ActiveRecord parameter binding
- **Mass Assignment**: Protected via Strong Parameters
- **Session Security**: Secure, HTTP-only cookies
- **Rate Limiting**: Rack::Attack configured
- **Dependency Scanning**: Automated with Bundler Audit
- **Static Analysis**: Brakeman security scanner

### Security Audit

```bash
# Run security audit
bundle exec brakeman -A -z

# Check for vulnerable gems
bundle exec bundle-audit check --update

# Run all security checks
./bin/security_audit.sh
```

### Reporting Security Issues

Please report security vulnerabilities to: security@oasiisbox.com

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for details.

### Quick Start

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Style

- Follow the [Ruby Style Guide](https://rubystyle.guide/)
- Run RuboCop before committing
- Write tests for all new features
- Update documentation as needed

## Architecture

### Directory Structure

```
app/
├── models/          # ActiveRecord models
├── controllers/     # HTTP request handlers
├── services/        # Business logic
├── queries/         # Complex database queries
├── forms/           # Form objects for complex forms
├── presenters/      # View presentation logic
├── jobs/            # Background jobs
├── mailers/         # Email templates
├── policies/        # Authorization rules (Pundit)
├── serializers/     # API response serialization
├── validators/      # Custom validators
└── views/           # HTML templates
```

### Design Patterns

- **Service Objects**: Encapsulate business logic
- **Query Objects**: Handle complex database queries
- **Form Objects**: Validate complex forms
- **Presenters**: Separate presentation logic from models
- **Policies**: Authorization with Pundit

## API Documentation

API documentation is available via Swagger UI:

- Development: http://localhost:3000/api-docs
- Staging: https://staging.smartrailsweb.com/api-docs
- Production: https://api.smartrailsweb.com/api-docs

## Monitoring and Logging

### Error Tracking

Errors are tracked using Sentry. Configure `SENTRY_DSN` in environment variables.

### Application Performance

Performance monitoring via New Relic or DataDog.

### Logs

```bash
# View logs
tail -f log/development.log

# With Docker
docker-compose logs -f web
```

## Troubleshooting

### Common Issues

**Database connection error**
```bash
# Check PostgreSQL is running
pg_isready -h localhost -p 5432

# Restart database
sudo service postgresql restart
```

**Redis connection error**
```bash
# Check Redis is running
redis-cli ping

# Restart Redis
sudo service redis-server restart
```

**Port already in use**
```bash
# Find process using port 3000
lsof -i :3000

# Kill process
kill -9 <PID>
```

## Performance

### Benchmarking

```bash
# Database query analysis
rails db:analyze

# Detect N+1 queries
BULLET=true rails server
```

### Optimization Tips

- Use database indexes for frequently queried fields
- Implement caching for expensive operations
- Use background jobs for long-running tasks
- Optimize asset delivery with CDN
- Monitor with APM tools

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

- **Documentation**: https://github.com/oasiisbox/SmartRailsWeb/wiki
- **Issues**: https://github.com/oasiisbox/SmartRailsWeb/issues
- **Discussions**: https://github.com/oasiisbox/SmartRailsWeb/discussions

## Acknowledgments

- Ruby on Rails team for the amazing framework
- All contributors who help improve this project

---

Built with ❤️ by the SmartRailsWeb Team
