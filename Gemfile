source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '4.0.1'

gem 'rails', '~> 8.0'
gem 'mysql2', '~> 0.5'
gem 'puma', '~> 6.0'
gem 'propshaft'
gem 'importmap-rails'
gem 'turbo-rails'
gem 'stimulus-rails'
gem 'dartsass-rails'
gem 'jbuilder'
gem 'bootsnap', require: false
gem 'devise'

group :development, :test do
  gem 'debug', platforms: %i[mri]
end

group :development do
  gem 'web-console'
  gem 'rubocop', require: false
end

group :test do
  gem 'capybara'
  gem 'selenium-webdriver'
end

gem 'tzinfo-data', platforms: %i[mingw mswin x64_mingw jruby]
