defmodule MuppyLeadsWeb.ActivityLive.Show do
  use MuppyLeadsWeb, :live_view

  alias MuppyLeads.Activities

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Activity {@activity.id}
        <:subtitle>This is a activity record from your database.</:subtitle>
        <:actions>
          <.button navigate={~p"/activities"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/activities/#{@activity}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit activity
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Lead">{@activity.lead.name}</:item>
        <:item title="Type">{@activity.type}</:item>
        <:item title="Description">{@activity.description}</:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Activity")
     |> assign(:activity, Activities.get_activity!(id))}
  end
end
