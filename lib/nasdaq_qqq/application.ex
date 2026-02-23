defmodule NasdaqQqq.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      NasdaqQqqWeb.Telemetry,
      NasdaqQqq.Repo,
      {DNSCluster, query: Application.get_env(:nasdaq_qqq, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: NasdaqQqq.PubSub},
      # Start a worker by calling: NasdaqQqq.Worker.start_link(arg)
      # {NasdaqQqq.Worker, arg},
      # Start to serve requests, typically the last entry
      NasdaqQqqWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: NasdaqQqq.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    NasdaqQqqWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
