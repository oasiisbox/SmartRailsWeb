# frozen_string_literal: true

source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.2.2'

# Core Rails
gem 'rails', '~> 7.1.0'

# Database
gem 'pg', '~> 1.5'

# Application Server
gem 'puma', '~> 6.4'

# Asset Pipeline
gem 'sprockets-rails'
gem 'jsbundling-rails'
gem 'cssbundling-rails'

# Hotwire
gem 'turbo-rails'
gem 'stimulus-rails'

# JSON
gem 'jbuilder'

# Redis
gem 'redis', '~> 5.0'
gem 'redis-rails'

# Background Jobs
gem 'sidekiq', '~> 7.2'
gem 'sidekiq-cron', '~> 1.12'

# Authentication & Authorization
gem 'devise', '~> 4.9'
gem 'devise-jwt', '~> 0.11.0'
gem 'pundit', '~> 2.3'

# Security
gem 'secure_headers', '~> 6.5'
gem 'rack-attack', '~> 6.7'

# API
gem 'rack-cors', '~> 2.0'
gem 'active_model_serializers', '~> 0.10.14'

# Pagination
gem 'kaminari', '~> 1.2'
gem 'api-pagination', '~> 5.0'

# File Upload
gem 'aws-sdk-s3', '~> 1.142', require: false

# Image Processing
gem 'image_processing', '~> 1.12'

# Caching
gem 'bootsnap', require: false

# Environment Variables
gem 'dotenv-rails', '~> 2.8'

# Monitoring & Error Tracking
gem 'sentry-ruby', '~> 5.16'
gem 'sentry-rails', '~> 5.16'

# Soft Delete
gem 'paranoia', '~> 2.6'

# JSONAPI
gem 'jsonapi-serializer', '~> 2.2'

# HTTP Client
gem 'faraday', '~> 2.9'
gem 'httparty', '~> 0.21'

# Utilities
gem 'tzinfo-data', platforms: %i[mingw mswin x64_mingw jruby]

group :development, :test do
  # Debugging
  gem 'debug', platforms: %i[mri mingw x64_mingw]
  gem 'pry-rails', '~> 0.3.9'
  gem 'pry-byebug', '~> 3.10'

  # Testing
  gem 'rspec-rails', '~> 6.1'
  gem 'factory_bot_rails', '~> 6.4'
  gem 'faker', '~> 3.2'

  # Code Quality
  gem 'rubocop', '~> 1.60', require: false
  gem 'rubocop-rails', '~> 2.23', require: false
  gem 'rubocop-rspec', '~> 2.26', require: false
  gem 'rubocop-performance', '~> 1.20', require: false

  # Security
  gem 'brakeman', '~> 6.1', require: false
  gem 'bundler-audit', '~> 0.9.1', require: false

  # Linting
  gem 'rails_best_practices', '~> 1.23', require: false
  gem 'reek', '~> 6.3', require: false
end

group :development do
  # Web Console
  gem 'web-console'

  # Performance
  gem 'rack-mini-profiler'
  gem 'memory_profiler'
  gem 'stackprof'

  # N+1 Query Detection
  gem 'bullet', '~> 7.1'

  # Code Annotation
  gem 'annotate', '~> 3.2'

  # Better Errors
  gem 'better_errors', '~> 2.10'
  gem 'binding_of_caller', '~> 1.0'

  # Email Preview
  gem 'letter_opener', '~> 1.8'

  # Database
  gem 'rails-erd', '~> 1.7'

  # Live Reload
  gem 'guard', '~> 2.18', require: false
  gem 'guard-rspec', '~> 4.7', require: false
  gem 'guard-rubocop', '~> 1.5', require: false
end

group :test do
  # Testing
  gem 'shoulda-matchers', '~> 6.1'
  gem 'database_cleaner-active_record', '~> 2.1'
  gem 'simplecov', '~> 0.22', require: false
  gem 'simplecov-console', '~> 0.9', require: false

  # Integration Testing
  gem 'capybara', '~> 3.40'
  gem 'selenium-webdriver', '~> 4.17'
  gem 'webdrivers', '~> 5.3'

  # API Testing
  gem 'webmock', '~> 3.21'
  gem 'vcr', '~> 6.2'

  # Test Coverage
  gem 'codecov', '~> 0.6', require: false
end

group :production do
  # Performance Monitoring
  # gem 'newrelic_rpm', '~> 9.7'
  # gem 'scout_apm', '~> 5.3'

  # Logging
  gem 'lograge', '~> 0.14'
  gem 'logstash-logger', '~> 0.26'
end
