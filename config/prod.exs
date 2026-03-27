import Config

config :tortilla_war, TortillaWarWeb.Endpoint,
  url: [host: "example.com", port: 80],
  http: [ip: {0, 0, 0, 0}, port: 4000],
  secret_key_base: System.get_env("SECRET_KEY_BASE") || String.duplicate("x", 64)
