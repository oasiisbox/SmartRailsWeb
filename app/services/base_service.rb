# frozen_string_literal: true

# Base service class that all service objects should inherit from
# Provides a consistent interface for service objects
#
# Usage:
#   class MyService < BaseService
#     def call
#       # Your service logic here
#     end
#   end
#
#   result = MyService.call(param1, param2)
#   if result.success?
#     # Handle success
#   else
#     # Handle failure
#   end
class BaseService
  # Class method to instantiate and call the service
  def self.call(*args, **kwargs, &block)
    new(*args, **kwargs).call(&block)
  end

  # Result object for service responses
  class Result
    attr_reader :value, :errors

    def initialize(success:, value: nil, errors: [])
      @success = success
      @value = value
      @errors = errors
    end

    def success?
      @success
    end

    def failure?
      !@success
    end

    def self.success(value: nil)
      new(success: true, value: value)
    end

    def self.failure(errors: [])
      new(success: false, errors: Array(errors))
    end
  end

  private

  # Helper method to return successful result
  def success(value: nil)
    Result.success(value: value)
  end

  # Helper method to return failure result
  def failure(errors: [])
    Result.failure(errors: Array(errors))
  end
end
