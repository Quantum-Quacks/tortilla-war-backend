defmodule TortillaWarWeb.VoteChannel do
  use Phoenix.Channel

  def join("vote:lobby", _payload, socket) do
    votes = TortillaWar.VoteStore.get_votes()
    {:ok, votes, socket}
  end

  def handle_in("vote", %{"choice" => "con_cebolla"}, socket) do
    votes = TortillaWar.VoteStore.vote(:con_cebolla)
    broadcast!(socket, "vote_updated", votes)
    {:noreply, socket}
  end

  def handle_in("vote", %{"choice" => "sin_cebolla"}, socket) do
    votes = TortillaWar.VoteStore.vote(:sin_cebolla)
    broadcast!(socket, "vote_updated", votes)
    {:noreply, socket}
  end

  def handle_in("vote", _, socket) do
    {:noreply, socket}
  end
end
