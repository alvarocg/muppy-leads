defmodule MuppyLeadsWeb.ActivityLive.Index do
  use MuppyLeadsWeb, :live_view

  alias MuppyLeads.Activities

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Listing Activities
        <:actions>
          <.button variant="primary" navigate={~p"/activities/new"}>
            <.icon name="hero-plus" /> New Activity
          </.button>
        </:actions>
      </.header>

      <.table
        id="activities"
        rows={@streams.activities}
        row_click={fn {_id, activity} -> JS.navigate(~p"/activities/#{activity}") end}
      >
        <:col :let={{_id, activity}} label="Lead">{activity.lead.name}</:col>
        <:col :let={{_id, activity}} label="Type">{activity.type}</:col>
        <:col :let={{_id, activity}} label="Description">{activity.description}</:col>
        <:action :let={{_id, activity}}>
          <div class="sr-only">
            <.link navigate={~p"/activities/#{activity}"}>Show</.link>
          </div>
          <.link navigate={~p"/activities/#{activity}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, activity}}>
          <.link
            phx-click={JS.push("delete", value: %{id: activity.id}) |> hide("##{id}")}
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
     |> assign(:page_title, "Listing Activities")
     |> stream(:activities, list_activities())}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    activity = Activities.get_activity!(id)
    {:ok, _} = Activities.delete_activity(activity)

    {:noreply, stream_delete(socket, :activities, activity)}
  end

  defp list_activities() do
    Activities.list_activities()
  end
end
