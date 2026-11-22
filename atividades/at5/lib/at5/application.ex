defmodule At5.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      At5Web.Telemetry,
      {DNSCluster, query: Application.get_env(:at5, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: At5.PubSub},
      # Start a worker by calling: At5.Worker.start_link(arg)
      # {At5.Worker, arg},
      # Start to serve requests, typically the last entry
      At5Web.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: At5.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    At5Web.Endpoint.config_change(changed, removed)
    :ok
  end
end
