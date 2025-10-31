# Getting Started with SmartRailsWeb

This guide will help you get SmartRailsWeb up and running on your local machine for development.

## Table of Contents

- [Prerequisites](#prerequisites)
- [Initial Setup](#initial-setup)
- [Rails Application Initialization](#rails-application-initialization)
- [Database Setup](#database-setup)
- [Running the Application](#running-the-application)
- [Common Tasks](#common-tasks)
- [Troubleshooting](#troubleshooting)

## Prerequisites

Before you begin, ensure you have the following installed:

### Required Software

- **Ruby** 3.2.2 or higher
  ```bash
  ruby --version
  ```

- **Rails** 7.1.0 or higher
  ```bash
  rails --version
  ```

- **PostgreSQL** 15 or higher
  ```bash
  psql --version
  ```

- **Redis** 7 or higher
  ```bash
  redis-server --version
  ```

- **Node.js** 18 or higher
  ```bash
  node --version
  ```

- **Yarn** 1.22 or higher
  ```bash
  yarn --version
  ```

### Optional (Recommended)

- **Docker** and **Docker Compose**
  ```bash
  docker --version
  docker-compose --version
  ```

## Initial Setup

### 1. Clone the Repository

```bash
git clone https://github.com/oasiisbox/SmartRailsWeb.git
cd SmartRailsWeb
```

### 2. Install Dependencies

#### Option A: Using the Setup Script (Recommended)

```bash
chmod +x bin/setup
./bin/setup
```

This script will:
- Install Ruby gems
- Install JavaScript dependencies
- Copy `.env.example` to `.env`
- Create and migrate the database
- Clear logs and temporary files

#### Option B: Manual Installation

```bash
# Install Ruby dependencies
bundle install

# Install JavaScript dependencies
yarn install

# Copy environment file
cp .env.example .env

# Setup database
rails db:create db:migrate db:seed
```

### 3. Configure Environment Variables

Edit the `.env` file and update the following variables:

```bash
# Database
DATABASE_USERNAME=postgres
DATABASE_PASSWORD=your_password

# Rails
SECRET_KEY_BASE=$(rails secret)

# Redis
REDIS_URL=redis://localhost:6379/0

# Email (if needed)
SMTP_USERNAME=your_email@gmail.com
SMTP_PASSWORD=your_password
```

## Rails Application Initialization

**Note**: The repository currently contains the project structure and configuration files, but the Rails application itself needs to be initialized.

### Option 1: Initialize a New Rails App

If you want to initialize a fresh Rails application with the recommended configuration:

```bash
# Full-stack application with Hotwire
rails new . --database=postgresql --css=tailwind --javascript=esbuild \
  --skip-git --force

# Or for API-only application
rails new . --api --database=postgresql --skip-git --force
```

**Important**: Use the `--force` flag to preserve the existing configuration files (Gemfile, .gitignore, etc.), or manually merge the generated files with the existing ones.

### Option 2: Use Existing Configuration

The repository already contains:
- Configured Gemfile with all necessary gems
- Database configuration
- Docker setup
- CI/CD pipelines
- Code quality tools

You can work with this structure and add Rails components as needed.

## Database Setup

### 1. Create PostgreSQL User (if needed)

```bash
# Login to PostgreSQL
sudo -u postgres psql

# Create user
CREATE USER smartrailsweb WITH PASSWORD 'your_password';
ALTER USER smartrailsweb CREATEDB;

# Exit
\q
```

### 2. Create and Migrate Database

```bash
# Create database
rails db:create

# Run migrations
rails db:migrate

# Seed database (optional)
rails db:seed
```

### 3. Verify Database Connection

```bash
rails db:migrate:status
```

## Running the Application

### Option 1: Using Docker (Recommended for beginners)

```bash
# Build and start all services
docker-compose up --build

# Run in detached mode
docker-compose up -d

# View logs
docker-compose logs -f web

# Stop services
docker-compose down
```

Access the application:
- Web: http://localhost:3000
- API: http://localhost:3000/api

### Option 2: Local Development (without Docker)

#### Terminal 1: Start PostgreSQL
```bash
# If using system PostgreSQL
sudo service postgresql start

# Or if using Homebrew (macOS)
brew services start postgresql
```

#### Terminal 2: Start Redis
```bash
# If using system Redis
sudo service redis-server start

# Or if using Homebrew (macOS)
brew services start redis

# Or run directly
redis-server
```

#### Terminal 3: Start Sidekiq
```bash
bundle exec sidekiq
```

#### Terminal 4: Start Rails Server
```bash
rails server

# Or with binding to all interfaces
rails server -b 0.0.0.0
```

Access the application:
- Web: http://localhost:3000
- API: http://localhost:3000/api

### Option 3: Using Foreman (Run all services together)

Install Foreman:
```bash
gem install foreman
```

Create a `Procfile.dev`:
```
web: rails server -b 0.0.0.0
worker: bundle exec sidekiq
```

Run:
```bash
foreman start -f Procfile.dev
```

## Common Tasks

### Running Tests

```bash
# Run all tests
bundle exec rspec

# Run specific test file
bundle exec rspec spec/models/user_spec.rb

# Run with coverage
COVERAGE=true bundle exec rspec
```

### Code Quality Checks

```bash
# Run all quality checks
chmod +x bin/quality_check
./bin/quality_check

# Or run individually
bundle exec rubocop              # Linter
bundle exec rubocop -a           # Auto-fix
bundle exec brakeman             # Security scan
bundle exec bundle-audit check   # Dependency audit
```

### Database Operations

```bash
# Reset database
rails db:reset

# Rollback migration
rails db:rollback

# Rollback multiple migrations
rails db:rollback STEP=3

# Check migration status
rails db:migrate:status

# Drop database
rails db:drop
```

### Console Access

```bash
# Rails console
rails console

# Rails console with sandbox (rollback all changes on exit)
rails console --sandbox

# Database console
rails dbconsole
```

### Asset Compilation

```bash
# Precompile assets
rails assets:precompile

# Clean assets
rails assets:clean
```

### Background Jobs

```bash
# Start Sidekiq
bundle exec sidekiq

# Start Sidekiq with specific queues
bundle exec sidekiq -q critical,high,default

# Monitor Sidekiq (web interface)
# Add to routes.rb:
# require 'sidekiq/web'
# mount Sidekiq::Web => '/sidekiq'
```

## Development Workflow

### 1. Create a Feature Branch

```bash
git checkout -b feature/your-feature-name
```

### 2. Make Changes

```bash
# Generate a model
rails generate model User email:string name:string

# Generate a controller
rails generate controller Users index show create

# Generate a migration
rails generate migration AddAgeToUsers age:integer
```

### 3. Run Tests

```bash
bundle exec rspec
```

### 4. Check Code Quality

```bash
./bin/quality_check
```

### 5. Commit Changes

```bash
git add .
git commit -m "feat: add user authentication"
```

### 6. Push and Create PR

```bash
git push origin feature/your-feature-name
```

## Troubleshooting

### Port Already in Use

```bash
# Find process using port 3000
lsof -i :3000

# Kill the process
kill -9 <PID>

# Or run Rails on a different port
rails server -p 3001
```

### Database Connection Error

```bash
# Check PostgreSQL is running
pg_isready -h localhost -p 5432

# Restart PostgreSQL
sudo service postgresql restart

# Check database configuration
cat config/database.yml
```

### Redis Connection Error

```bash
# Check Redis is running
redis-cli ping

# Restart Redis
sudo service redis-server restart

# Check Redis logs
tail -f /var/log/redis/redis-server.log
```

### Bundle Install Issues

```bash
# Clear gem cache
bundle clean --force

# Reinstall gems
rm Gemfile.lock
bundle install

# Check Ruby version
ruby --version
```

### Asset Compilation Issues

```bash
# Clear asset cache
rails tmp:clear

# Reinstall JavaScript dependencies
rm -rf node_modules
yarn install

# Rebuild assets
rails assets:clobber
rails assets:precompile
```

### Docker Issues

```bash
# Rebuild containers
docker-compose build --no-cache

# Remove all containers and volumes
docker-compose down -v

# View container logs
docker-compose logs -f

# Enter container shell
docker-compose exec web bash
```

## Next Steps

1. **Read the Documentation**
   - [Architecture Guide](ARCHITECTURE.md)
   - [Contributing Guidelines](../CONTRIBUTING.md)
   - [Security Policy](../SECURITY.md)

2. **Explore the Codebase**
   - Check out example service objects in `app/services/`
   - Review query objects in `app/queries/`
   - Look at the test suite in `spec/`

3. **Set Up Your IDE**
   - Install Ruby and Rails extensions
   - Configure linters (RuboCop)
   - Set up debugging tools

4. **Start Developing**
   - Create your first feature
   - Write tests
   - Submit a pull request

## Useful Resources

- [Rails Guides](https://guides.rubyonrails.org/)
- [Ruby Style Guide](https://rubystyle.guide/)
- [RSpec Documentation](https://rspec.info/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Redis Documentation](https://redis.io/documentation)

## Getting Help

If you encounter any issues:

1. Check the [Troubleshooting](#troubleshooting) section
2. Search existing [GitHub Issues](https://github.com/oasiisbox/SmartRailsWeb/issues)
3. Ask in [Discussions](https://github.com/oasiisbox/SmartRailsWeb/discussions)
4. Contact the team at support@smartrailsweb.com

---

Happy coding!
