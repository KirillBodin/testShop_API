
require_relative "boot"
require "rails/all"

Bundler.require(*Rails.groups)


Dotenv::Railtie.load if defined?(Dotenv)

module ShopApi
  class Application < Rails::Application
 
    config.load_defaults 8.0

    config.api_only = true
    config.middleware.use ActionDispatch::Cookies
    config.middleware.use ActionDispatch::Session::CookieStore

 
    config.autoload_paths << Rails.root.join("app/middleware")
    config.eager_load_paths << Rails.root.join("app/middleware")
    require_relative "../app/middleware/cors_preflight_middleware"


    config.autoload_lib(ignore: %w[assets tasks])

  end
end
