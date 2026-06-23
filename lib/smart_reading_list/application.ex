defmodule SmartReadingList.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      SmartReadingListWeb.Telemetry,
      SmartReadingList.Repo,
      {DNSCluster, query: Application.get_env(:smart_reading_list, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: SmartReadingList.PubSub},
      # Start a worker by calling: SmartReadingList.Worker.start_link(arg)
      # {SmartReadingList.Worker, arg},
      # Start to serve requests, typically the last entry
      SmartReadingListWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: SmartReadingList.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    SmartReadingListWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
