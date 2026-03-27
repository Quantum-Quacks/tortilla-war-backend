defmodule TortillaWarWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :tortilla_war

  socket "/socket", TortillaWarWeb.UserSocket,
    websocket: [check_origin: false],
    longpoll: false

  plug Corsica,
    origins: "*",
    allow_headers: :all

  plug Plug.RequestId
  plug Plug.Logger

  plug Plug.Parsers,
    parsers: [:urlencoded, :multipart, :json],
    pass: ["*/*"],
    json_decoder: Phoenix.json_library()

  plug Plug.MethodOverride
  plug Plug.Head
  plug TortillaWarWeb.Router
end
