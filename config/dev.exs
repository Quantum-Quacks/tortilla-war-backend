import Config

config :tortilla_war, TortillaWarWeb.Endpoint,
  http: [ip: {0, 0, 0, 0}, port: 4000],
  check_origin: false,
  code_reloader: false,
  debug_errors: true,
  secret_key_base: "xF1fakedevsecretkeybasexxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"

config :logger, :console, format: "[$level] $message\n"
