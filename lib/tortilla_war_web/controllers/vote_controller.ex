defmodule TortillaWarWeb.VoteController do
  use Phoenix.Controller, formats: [:json]

  def index(conn, _params) do
    votes = TortillaWar.VoteStore.get_votes()
    json(conn, votes)
  end
end
