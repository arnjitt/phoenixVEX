defmodule VexPhoenix.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      VexPhoenixWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:vex_phoenix, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: VexPhoenix.PubSub},
      # Start a worker by calling: VexPhoenix.Worker.start_link(arg)
      # {VexPhoenix.Worker, arg},
      # Start to serve requests, typically the last entry
      VexPhoenixWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: VexPhoenix.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    VexPhoenixWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
