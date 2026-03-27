defmodule TortillaWarWeb.Router do
  use Phoenix.Router, helpers: false

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", TortillaWarWeb do
    pipe_through :api
    get "/votes", VoteController, :index
  end
end
