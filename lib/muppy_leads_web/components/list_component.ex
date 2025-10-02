defmodule MuppyLeadsWeb.ListComponent do
  use MuppyLeadsWeb, :live_component

  def handle_event("reposition", params, socket) do
    #Put your logic here to deal with the changes to the list order and persist the data
    IO.inspect(params)
    valid_stage_movement?(params)
    {:noreply, socket}
  end

  def render(assigns) do
    ~H"""
    <div class="bg-gray-300 py-4 rounded-lg">
      <div class="space-y-5 mx-auto max-w-7xl px-4 space-y-4">
        <.header>
          <%= @list_name %>
        </.header>
        <div id={"#{@id}-items"} phx-hook="MuppyLeadsWeb.FunnelLive.sortable" data-list_id={@id} data-group={@group}>
          <div
            :for={item <- @list}
            id={"#{@id}-#{item.id}"}
            data-id={item.id}
            class="border rounded-box bg-base-200
            drag-item:focus-within:ring-0 drag-item:focus-within:ring-offset-0
            drag-ghost:bg-zinc-300 drag-ghost:border-0 drag-ghost:ring-0
            "
          >

            <div class="border rounded-box bg-gray-100 flex drag-ghost:opacity-0">
              <MuppyLeadsWeb.LeadCard.lead_card
                name = {item.name}
                surname = {item.surname}
                email = {item.email}
                phone = {item.phone}
                investor_profile = {item.investor_profile}
                preferred = {item.preferred}
                actions = {[]}
              />
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end

  def update(assigns, socket) do
    {:ok, assign(socket, assigns)}
  end

  defp valid_stage_movement?(params) do
    if params["from"]["list_id"] == "1" && params["to"]["list_id"] == "2" do
      lead = MuppyLeads.Leads.get_lead!(params["id"])
      MuppyLeads.Leads.update_lead(lead, %{stage: "interested"})
      true
    end
    if params["from"]["list_id"] == "2" && params["to"]["list_id"] == "3" do
      lead = MuppyLeads.Leads.get_lead!(params["id"])
      MuppyLeads.Leads.update_lead(lead, %{stage: "converted"})
      true
    end
    false
  end

end
