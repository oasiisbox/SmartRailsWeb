# Contributing to SmartRailsWeb

First off, thank you for considering contributing to SmartRailsWeb! It's people like you that make SmartRailsWeb such a great tool.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Process](#development-process)
- [Pull Request Process](#pull-request-process)
- [Coding Standards](#coding-standards)
- [Testing Guidelines](#testing-guidelines)
- [Commit Message Guidelines](#commit-message-guidelines)
- [Bug Reports](#bug-reports)
- [Feature Requests](#feature-requests)

## Code of Conduct

This project and everyone participating in it is governed by our Code of Conduct. By participating, you are expected to uphold this code. Please report unacceptable behavior to conduct@smartrailsweb.com.

### Our Standards

- Using welcoming and inclusive language
- Being respectful of differing viewpoints and experiences
- Gracefully accepting constructive criticism
- Focusing on what is best for the community
- Showing empathy towards other community members

## Getting Started

### Prerequisites

Before you begin, ensure you have met the requirements listed in the [README.md](README.md#prerequisites).

### Setting Up Your Development Environment

1. **Fork the repository**
   ```bash
   # Click the 'Fork' button on GitHub
   ```

2. **Clone your fork**
   ```bash
   git clone https://github.com/YOUR_USERNAME/SmartRailsWeb.git
   cd SmartRailsWeb
   ```

3. **Add upstream remote**
   ```bash
   git remote add upstream https://github.com/oasiisbox/SmartRailsWeb.git
   ```

4. **Install dependencies**
   ```bash
   bundle install
   yarn install
   ```

5. **Setup database**
   ```bash
   rails db:create db:migrate db:seed
   ```

6. **Run the test suite**
   ```bash
   bundle exec rspec
   ```

## Development Process

### Workflow

1. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   # or for bug fixes
   git checkout -b fix/your-bug-fix-name
   ```

2. **Make your changes**
   - Write your code
   - Add or update tests
   - Update documentation if needed

3. **Run tests and linters**
   ```bash
   bundle exec rspec
   bundle exec rubocop
   bundle exec brakeman
   ```

4. **Commit your changes**
   ```bash
   git add .
   git commit -m "feat: add amazing feature"
   ```

5. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Open a Pull Request**

### Keeping Your Fork Updated

```bash
git fetch upstream
git checkout main
git merge upstream/main
git push origin main
```

## Pull Request Process

### Before Submitting

- [ ] All tests pass locally
- [ ] Code follows the style guidelines (RuboCop passes)
- [ ] Security checks pass (Brakeman)
- [ ] You've added tests that prove your fix/feature works
- [ ] You've updated documentation if needed
- [ ] Your commit messages follow our guidelines
- [ ] You've updated the CHANGELOG.md if applicable

### Submitting a Pull Request

1. **Fill out the PR template completely**
2. **Link any related issues**
3. **Add screenshots/GIFs for UI changes**
4. **Request review from maintainers**
5. **Be responsive to feedback**

### PR Review Process

- At least one maintainer must approve your PR
- All CI checks must pass
- No merge conflicts with the main branch
- Code coverage must not decrease

### After Your PR is Merged

- Delete your feature branch
- Update your local main branch
- Celebrate your contribution!

## Coding Standards

### Ruby Style Guide

We follow the [Ruby Style Guide](https://rubystyle.guide/) with some modifications defined in `.rubocop.yml`.

**Key Principles:**
- Use 2 spaces for indentation (no tabs)
- Keep lines under 120 characters
- Use meaningful variable and method names
- Write self-documenting code
- Add comments for complex logic

### Rails Best Practices

- Follow RESTful conventions
- Keep controllers thin, models fat
- Use service objects for complex business logic
- Use query objects for complex queries
- Follow the Single Responsibility Principle

### Code Organization

```
app/
├── models/          # Domain models (ActiveRecord)
├── controllers/     # HTTP request handlers
├── services/        # Business logic encapsulation
├── queries/         # Complex database queries
├── forms/           # Form objects for complex forms
├── presenters/      # View presentation logic
├── jobs/            # Background jobs
├── policies/        # Authorization rules
├── serializers/     # API response serialization
└── validators/      # Custom validations
```

### Example Service Object

```ruby
# frozen_string_literal: true

# Service to register a new user
class UserRegistrationService
  def initialize(params)
    @params = params
  end

  def call
    ActiveRecord::Base.transaction do
      create_user
      send_welcome_email
      create_default_settings
      Result.success(user: @user)
    end
  rescue ActiveRecord::RecordInvalid => e
    Result.failure(errors: e.record.errors)
  end

  private

  attr_reader :params

  def create_user
    @user = User.create!(params)
  end

  def send_welcome_email
    UserMailer.welcome(@user).deliver_later
  end

  def create_default_settings
    @user.create_settings!(default_settings)
  end

  def default_settings
    { theme: 'light', notifications: true }
  end
end
```

## Testing Guidelines

### Test Coverage

- Maintain minimum 80% code coverage
- Write unit tests for models and services
- Write integration tests for controllers/requests
- Write feature tests for critical user flows

### RSpec Best Practices

```ruby
# frozen_string_literal: true

require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'validations' do
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_uniqueness_of(:email).case_insensitive }
  end

  describe 'associations' do
    it { is_expected.to have_many(:posts) }
  end

  describe '#full_name' do
    context 'when both first and last names are present' do
      let(:user) { create(:user, first_name: 'John', last_name: 'Doe') }

      it 'returns the full name' do
        expect(user.full_name).to eq('John Doe')
      end
    end
  end
end
```

### Running Tests

```bash
# Run all tests
bundle exec rspec

# Run specific test file
bundle exec rspec spec/models/user_spec.rb

# Run specific test line
bundle exec rspec spec/models/user_spec.rb:10

# Run with coverage
COVERAGE=true bundle exec rspec
```

## Commit Message Guidelines

We follow the [Conventional Commits](https://www.conventionalcommits.org/) specification.

### Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

- **feat**: A new feature
- **fix**: A bug fix
- **docs**: Documentation only changes
- **style**: Code style changes (formatting, missing semi-colons, etc)
- **refactor**: Code change that neither fixes a bug nor adds a feature
- **perf**: Performance improvement
- **test**: Adding missing tests or correcting existing tests
- **chore**: Changes to build process or auxiliary tools

### Examples

```bash
# Feature
git commit -m "feat(auth): add two-factor authentication"

# Bug fix
git commit -m "fix(api): resolve user not found error"

# Documentation
git commit -m "docs(readme): update installation instructions"

# Refactor
git commit -m "refactor(user): extract email validation to service"

# With body and footer
git commit -m "feat(payments): integrate Stripe payment gateway

- Add Stripe gem
- Create payment service
- Add webhook handler
- Update user model with payment info

Closes #123"
```

## Bug Reports

### Before Submitting a Bug Report

- Check the [issue tracker](https://github.com/oasiisbox/SmartRailsWeb/issues) for existing reports
- Check the [FAQ](https://github.com/oasiisbox/SmartRailsWeb/wiki/FAQ) for known issues
- Try to reproduce the bug with the latest version
- Collect relevant information (logs, screenshots, etc.)

### Submitting a Bug Report

Use the bug report template and include:

- **Clear title**: Describe the issue in one sentence
- **Description**: Detailed description of the bug
- **Steps to reproduce**: List exact steps to reproduce the behavior
- **Expected behavior**: What you expected to happen
- **Actual behavior**: What actually happened
- **Screenshots**: If applicable
- **Environment**: OS, browser, Ruby version, Rails version
- **Additional context**: Any other relevant information

## Feature Requests

### Before Submitting a Feature Request

- Check if the feature already exists
- Check the issue tracker for similar requests
- Consider if it fits the project's scope and goals

### Submitting a Feature Request

Use the feature request template and include:

- **Clear title**: Describe the feature in one sentence
- **Problem statement**: What problem does this solve?
- **Proposed solution**: How should it work?
- **Alternatives considered**: Other solutions you've thought about
- **Additional context**: Mockups, examples, etc.

## Questions?

If you have any questions or need help, feel free to:

- Open a [discussion](https://github.com/oasiisbox/SmartRailsWeb/discussions)
- Join our [Discord server](https://discord.gg/smartrailsweb)
- Email us at: support@smartrailsweb.com

---

Thank you for contributing to SmartRailsWeb!
