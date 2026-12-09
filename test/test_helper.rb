if ENV["COVERAGE"]
  require "simplecov"
  SimpleCov.start do
    skip "/test/"
  end
end

ENV["RAILS_ENV"] = "test"

require "combustion"
Combustion.path = "test/dummy"
Combustion.initialize! :action_controller

require "capybara/rails"
require "minitest/autorun"
require "rails/test_help"
require "ricecream"
