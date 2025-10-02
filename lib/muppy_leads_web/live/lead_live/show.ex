defmodule MuppyLeadsWeb.LeadLive.Show do
  use MuppyLeadsWeb, :live_view

  alias MuppyLeads.Leads

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Lead {@lead.id}
        <:subtitle>This is a lead record from your database.</:subtitle>
        <:actions>
          <.button navigate={~p"/leads"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/leads/#{@lead}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit lead
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Name">{@lead.name}</:item>
        <:item title="Surname">{@lead.surname}</:item>
        <:item title="Phone">{@lead.phone}</:item>
        <:item title="Email">{@lead.email}</:item>
        <:item title="Preferred">{@lead.preferred}</:item>
        <:item title="Investor profile">{@lead.investor_profile}</:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Lead")
     |> assign(:lead, Leads.get_lead!(id))}
  end
end
