defmodule TortillaWar.MixProject do
  use Mix.Project

  def project do
    [
      app: :tortilla_war,
      version: "0.1.0",
      elixir: "~> 1.14",
      elixirc_paths: elixirc_paths(Mix.env()),
      start_permanent: Mix.env() == :prod,
      releases: [
        tortilla_war: [
          include_executables_for: [:unix],
          steps: [:assemble]
        ]
      ],
      deps: deps()
    ]
  end

  def application do
    [
      mod: {TortillaWar.Application, []},
      extra_applications: [:logger, :runtime_tools]
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  defp deps do
    [
      {:phoenix, "~> 1.7"},
      {:phoenix_pubsub, "~> 2.1"},
      {:jason, "~> 1.4"},
      {:plug_cowboy, "~> 2.6"},
      {:corsica, "~> 2.0"}
    ]
  end
end
