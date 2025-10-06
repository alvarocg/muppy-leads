  defmodule MuppyLeadsWeb.DashboardLive do
  use MuppyLeadsWeb, :live_view

  def mount(_params, _session, socket) do
    funnel_counters = MuppyLeads.Leads.number_leads_each_stage()
    new_leads_by_week = MuppyLeads.Leads.number_leads_by_week()
    schedule_refresh()
    {:ok, assign(socket, funnel_counters: funnel_counters, new_leads_by_week: new_leads_by_week)}
  end

  def handle_info(:refresh, socket) do
    funnel_counters = MuppyLeads.Leads.number_leads_each_stage()
    new_leads_by_week = MuppyLeads.Leads.number_leads_by_week()
    schedule_refresh()
    {:noreply, assign(socket, funnel_counters: funnel_counters, new_leads_by_week: new_leads_by_week)}
  end

  def render(assigns) do
    ~H"""
      <div class="text-4xl text-center">DASHBOARD</div>

      <div class="grid sm:grid-cols-1 md:grid-cols-6 gap-4 p-8 m-4">
        <div class="text-2xl text-right">Leads by funnel stage:</div>
        <div :for={counter <- @funnel_counters}>
          <div class="rounded-box bg-blue-300 shadow-lg shadow-gray-500">
            <p class="p-4 text-2xl text-center"><%= counter.stage %></p>
            <p class="p-4 text-4xl text-right"><%= counter.count %></p>
          </div>
        </div>
      </div>

      <div class="grid sm:grid-cols-2 md:grid-cols-12 gap-4 p-8 m-4">
        <div class="col-span-2 text-2xl text-right">Leads by week:</div>
        <div :for={counter <- @new_leads_by_week}>
          <div class="rounded-box bg-green-300 shadow-lg shadow-gray-500">
            <p class="p-4 text-2xl text-center"><%= counter.week %></p>
            <p class="p-4 text-4xl text-right"><%= counter.count %></p>
          </div>
        </div>
      </div>

    """
  end

  defp schedule_refresh do
    Process.send_after(self(), :refresh, 1000) # Refresh every second
  end
end
