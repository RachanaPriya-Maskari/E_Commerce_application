# This file is copied to spec/ when you run 'rails generate rspec:install'

require 'spec_helper'

require 'simplecov'

SimpleCov.start 'rails'

ENV['RAILS_ENV'] ||= 'test'

require_relative '../config/environment'

# Prevent database truncation if the environment is production

abort("The Rails environment is running in production mode!") if Rails.env.production?

require 'rspec/rails'

# Add additional requires below this line. Rails is not loaded until this point!

# Checks for pending migrations and applies them before tests run.

begin

  ActiveRecord::Migration.maintain_test_schema!

rescue ActiveRecord::PendingMigrationError => e

  abort e.to_s.strip

end

# RSpec.configure do |config|

#   # 1. FactoryBot Configuration

#   config.include FactoryBot::Syntax::Methods

#   # 2. Devise Configuration (THIS FIXES YOUR ERROR)

#   config.include Devise::Test::IntegrationHelpers, type: :request

#   config.include Devise::Test::ControllerHelpers, type: :controller

#   # 3. Standard RSpec/Rails Configuration

#   config.fixture_paths = [

#     Rails.root.join('spec/fixtures')

#   ]

#   config.use_transactional_fixtures = true

#   config.infer_spec_type_from_file_location!

#   config.filter_rails_from_backtrace!

# end

RSpec.configure do |config|
 # 1. FactoryBot
 config.include FactoryBot::Syntax::Methods
 # 2. Devise & Warden Configuration
 config.include Devise::Test::IntegrationHelpers, type: :request
 config.include Devise::Test::ControllerHelpers, type: :controller
 # CRITICAL: This ensures mappings are loaded and state is cleared
 config.include Warden::Test::Helpers
 config.after(:each) do
   Warden.test_reset!
 end
 # 3. Request Spec Settings
 config.before(:each, type: :request) do
   host! "localhost:3000" # Fixes redirect issues
 end
 # 4. Standard Settings
 config.fixture_paths = [ Rails.root.join('spec/fixtures') ]
 config.use_transactional_fixtures = true
 config.infer_spec_type_from_file_location!
 config.filter_rails_from_backtrace!
end


# 4. Shoulda Matchers Configuration

Shoulda::Matchers.configure do |config|

  config.integrate do |with|

    with.test_framework :rspec

    with.library :rails

  end

end
 