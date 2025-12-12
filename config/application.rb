require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module AppConfeitaria
  class Application < Rails::Application
    config.load_defaults 7.1
    config.autoload_lib(ignore: %w(assets tasks))
    config.i18n.default_locale = :'pt-BR'
    config.time_zone = 'America/Sao_Paulo'
    
    # Habilitar servidor de arquivos estáticos
    config.public_file_server.enabled = true
  end
end
