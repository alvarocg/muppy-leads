defmodule MuppyLeadsWeb.LeadLive.Index do
  use MuppyLeadsWeb, :live_view

  alias MuppyLeads.Leads

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Listing Leads
        <:actions>
          <.button variant="primary" navigate={~p"/leads/new"}>
            <.icon name="hero-plus" /> New Lead
          </.button>
        </:actions>
      </.header>

      <.table
        id="leads"
        rows={@streams.leads}
        row_click={fn {_id, lead} -> JS.navigate(~p"/leads/#{lead}") end}
      >
        <:col :let={{_id, lead}} label="Name">{lead.name}</:col>
        <:col :let={{_id, lead}} label="Surname">{lead.surname}</:col>
        <:col :let={{_id, lead}} label="Phone">{lead.phone}</:col>
        <:col :let={{_id, lead}} label="Email">{lead.email}</:col>
        <:col :let={{_id, lead}} label="Preferred">{lead.preferred}</:col>
        <:col :let={{_id, lead}} label="Investor profile">{lead.investor_profile}</:col>
        <:action :let={{_id, lead}}>
          <.link navigate={~p"/activities/#{lead.last_activity_id}"}>Last activity</.link>
          <div class="sr-only">
            <.link navigate={~p"/leads/#{lead}"}>Show</.link>
          </div>
          <.link navigate={~p"/leads/#{lead}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, lead}}>
          <.link
            phx-click={JS.push("delete", value: %{id: lead.id}) |> hide("##{id}")}
            data-confirm="Are you sure?"
          >
            Delete
          </.link>
        </:action>
      </.table>
    </Layouts.app>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Listing Leads")
     |> stream(:leads, list_leads())}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    lead = Leads.get_lead!(id)
    {:ok, _} = Leads.delete_lead(lead)

    {:noreply, stream_delete(socket, :leads, lead)}
  end

  defp list_leads() do
    Leads.list_leads()
  end
end
