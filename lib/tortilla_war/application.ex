defmodule TortillaWar.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {Phoenix.PubSub, name: TortillaWar.PubSub},
      TortillaWarWeb.Endpoint,
      TortillaWar.VoteStore
    ]

    opts = [strategy: :one_for_one, name: TortillaWar.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
