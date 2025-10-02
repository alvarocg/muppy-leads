  defmodule MuppyLeadsWeb.DashboardLive do
  use MuppyLeadsWeb, :live_view

  def mount(_params, _session, socket) do
    schedule_refresh()
    {:ok, assign(socket, load: 0, active_users: 0)}
  end

  def handle_info(:refresh, socket) do
    # Simulating dynamic data
    load = :rand.uniform(100)
    active_users = :rand.uniform(50)
    schedule_refresh()
    {:noreply, assign(socket, load: load, active_users: active_users)}
  end

  def render(assigns) do
    ~H"""
      <.header>DASHBOARD</.header>
      <h2>Leads by week: <%= @load %></h2>
      <h2>Conversion by stage: <%= @active_users %></h2>
      <h2>Activity counts by owner: <%= @active_users %></h2>
    """
  end

  defp schedule_refresh do
    Process.send_after(self(), :refresh, 1000) # Refresh every second
  end
end
