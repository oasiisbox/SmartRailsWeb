# frozen_string_literal: true

# Base query class that all query objects should inherit from
# Query objects encapsulate complex database queries
#
# Usage:
#   class UsersQuery < BaseQuery
#     def initialize(relation = User.all)
#       super(relation)
#     end
#
#     def active
#       @relation = @relation.where(active: true)
#       self
#     end
#
#     def by_role(role)
#       @relation = @relation.where(role: role)
#       self
#     end
#   end
#
#   active_admins = UsersQuery.new.active.by_role('admin').results
class BaseQuery
  attr_reader :relation

  def initialize(relation)
    @relation = relation
  end

  # Class method for convenient initialization
  def self.call(*args)
    new(*args)
  end

  # Returns the final relation
  def results
    @relation
  end

  # Alias for results
  def all
    results
  end

  # Returns first result
  def first
    results.first
  end

  # Returns last result
  def last
    results.last
  end

  # Returns count
  def count
    results.count
  end

  # Checks if any results exist
  def exists?
    results.exists?
  end

  # Checks if no results exist
  def none?
    !exists?
  end
end
