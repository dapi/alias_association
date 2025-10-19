# frozen_string_literal: true

require "bundler/setup"
require "active_record"
require "alias_relationship"

# Configure a test database
ActiveRecord::Base.establish_connection(
  adapter: "sqlite3",
  database: ":memory:"
)

# Load schema
load File.dirname(__FILE__) + "/schema.rb"

RSpec.configure do |config|
  # Enable flags like --only-failures and --next-failure
  config.example_status_persistence_file_path = ".rspec_status"

  # Disable RSpec exposing methods globally on `Module` and `main`
  config.disable_dsl_transformation!

  config.expect_with :rspec do |c|
    c.syntax = :expect
  end
end