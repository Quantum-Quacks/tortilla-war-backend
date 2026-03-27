defmodule TortillaWar.VoteStore do
  use Agent

  def start_link(_opts) do
    Agent.start_link(fn -> %{con_cebolla: 0, sin_cebolla: 0} end, name: __MODULE__)
  end

  def get_votes do
    Agent.get(__MODULE__, & &1)
  end

  def vote(:con_cebolla) do
    Agent.update(__MODULE__, fn state ->
      %{state | con_cebolla: state.con_cebolla + 1}
    end)
    get_votes()
  end

  def vote(:sin_cebolla) do
    Agent.update(__MODULE__, fn state ->
      %{state | sin_cebolla: state.sin_cebolla + 1}
    end)
    get_votes()
  end
end
