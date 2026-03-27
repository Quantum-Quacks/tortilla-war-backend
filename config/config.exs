import Config

config :tortilla_war, TortillaWarWeb.Endpoint,
  url: [host: "localhost"],
  render_errors: [formats: [json: TortillaWarWeb.ErrorJSON], assigns: %{}, layout: false],
  pubsub_server: TortillaWar.PubSub

config :logger, :console,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

config :phoenix, :json_library, Jason

import_config "#{config_env()}.exs"
