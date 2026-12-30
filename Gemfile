source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '4.0.6'

gem 'rails', '~> 8.1'

# Use postgresql as the database for Active Record
gem 'pg', '~> 1.1'

# Use the Puma web server [https://github.com/puma/puma]
gem 'puma', '~> 8.0.2'

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: %i[ mingw mswin x64_mingw jruby ]

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', '~> 1.26', require: false

# Use Rack CORS for handling Cross-Origin Resource Sharing (CORS), making cross-origin AJAX possible
gem 'rack-cors'

group :development, :test do
  gem 'debug', '~> 1.9'
  gem 'rspec-rails', '~> 8.0.4'
  gem 'factory_bot_rails', '~> 6.5.1'
end

group :development do
  gem 'rubocop', '~> 1.93', require: false
  # Speed up commands on slow machines / big apps [https://github.com/rails/spring]
  # gem "spring"
end

# TODO: check out jbuilder, may be better
gem 'active_model_serializers', '~> 0.10.0'

gem 'devise', '~> 5.0.4'
gem 'devise-jwt', '~> 0.13.0'

gem 'cancancan'

gem 'honeybadger', '~> 6.9.2'

gem 'newrelic_rpm', '~> 10.8'
gem 'prometheus-client'

gem "solid_cache", "~> 1.0"

gem "solid_queue", "~> 1.7"

gem "mission_control-jobs", "~> 1.3"

gem "propshaft", "~> 1.3"

gem "solid_cable", "~> 4.1"

gem "rack-timeout", "~> 0.7.0"
