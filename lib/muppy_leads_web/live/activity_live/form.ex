defmodule MuppyLeadsWeb.ActivityLive.Form do
  use MuppyLeadsWeb, :live_view

  alias MuppyLeads.Activities
  alias MuppyLeads.Activities.Activity

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@page_title}
        <:subtitle>Use this form to manage activity records in your database.</:subtitle>
      </.header>

      <.form for={@form} id="activity-form" phx-change="validate" phx-submit="save">
        <.input field={@form[:lead_id]}
          type="select"
          label="Lead"
          prompt="Choose a value"
          options={for lead <- MuppyLeads.Leads.list_leads() do {lead.name, lead.id} end}
        />
        <.input field={@form[:type]}
          type="select"
          label="Type"
          prompt="Choose a value"
          options={Ecto.Enum.values(MuppyLeads.Activities.Activity, :type)}
        />
        <.input field={@form[:description]} type="text" label="Description" />
        <footer>
          <.button phx-disable-with="Saving..." variant="primary">Save Activity</.button>
          <.button navigate={return_path(@return_to, @activity)}>Cancel</.button>
        </footer>
      </.form>
    </Layouts.app>
    """
  end

  @impl true
  def mount(params, _session, socket) do
    {:ok,
     socket
     |> assign(:return_to, return_to(params["return_to"]))
     |> apply_action(socket.assigns.live_action, params)}
  end

  defp return_to("show"), do: "show"
  defp return_to(_), do: "index"

  defp apply_action(socket, :edit, %{"id" => id}) do
    activity = Activities.get_activity!(id)

    socket
    |> assign(:page_title, "Edit Activity")
    |> assign(:activity, activity)
    |> assign(:form, to_form(Activities.change_activity(activity)))
  end

  defp apply_action(socket, :new, _params) do
    activity = %Activity{}

    socket
    |> assign(:page_title, "New Activity")
    |> assign(:activity, activity)
    |> assign(:form, to_form(Activities.change_activity(activity)))
  end

  @impl true
  def handle_event("validate", %{"activity" => activity_params}, socket) do
    changeset = Activities.change_activity(socket.assigns.activity, activity_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"activity" => activity_params}, socket) do
    save_activity(socket, socket.assigns.live_action, activity_params)
  end

  defp save_activity(socket, :edit, activity_params) do
    case Activities.update_activity(socket.assigns.activity, activity_params) do
      {:ok, activity} ->
        {:noreply,
         socket
         |> put_flash(:info, "Activity updated successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, activity))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_activity(socket, :new, activity_params) do
    case Activities.create_activity(activity_params) do
      {:ok, activity} ->
        {:noreply,
         socket
         |> put_flash(:info, "Activity created successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, activity))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp return_path("index", _activity), do: ~p"/activities"
  defp return_path("show", activity), do: ~p"/activities/#{activity}"
end
