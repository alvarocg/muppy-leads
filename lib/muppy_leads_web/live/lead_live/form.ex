defmodule MuppyLeadsWeb.LeadLive.Form do
  use MuppyLeadsWeb, :live_view

  alias MuppyLeads.Leads
  alias MuppyLeads.Leads.Lead

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@page_title}
        <:subtitle>Use this form to manage lead records in your database.</:subtitle>
      </.header>

      <.form for={@form} id="lead-form" phx-change="validate" phx-submit="save">
        <.input field={@form[:name]} type="text" label="Name" />
        <.input field={@form[:surname]} type="text" label="Surname" />
        <.input field={@form[:phone]} type="text" label="Phone" />
        <.input field={@form[:email]} type="text" label="Email" />
        <.input field={@form[:preferred]} type="checkbox" label="Preferred" />
        <.input
          field={@form[:investor_profile]}
          type="select"
          label="Investor profile"
          prompt="Choose a value"
          options={Ecto.Enum.values(MuppyLeads.Leads.Lead, :investor_profile)}
        />
        <footer>
          <.button phx-disable-with="Saving..." variant="primary">Save Lead</.button>
          <.button navigate={return_path(@return_to, @lead)}>Cancel</.button>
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
    lead = Leads.get_lead!(id)

    socket
    |> assign(:page_title, "Edit Lead")
    |> assign(:lead, lead)
    |> assign(:form, to_form(Leads.change_lead(lead)))
  end

  defp apply_action(socket, :new, _params) do
    lead = %Lead{}

    socket
    |> assign(:page_title, "New Lead")
    |> assign(:lead, lead)
    |> assign(:form, to_form(Leads.change_lead(lead)))
  end

  @impl true
  def handle_event("validate", %{"lead" => lead_params}, socket) do
    changeset = Leads.change_lead(socket.assigns.lead, lead_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"lead" => lead_params}, socket) do
    save_lead(socket, socket.assigns.live_action, lead_params)
  end

  defp save_lead(socket, :edit, lead_params) do
    case Leads.update_lead(socket.assigns.lead, lead_params) do
      {:ok, lead} ->
        {:noreply,
         socket
         |> put_flash(:info, "Lead updated successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, lead))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_lead(socket, :new, lead_params) do
    case Leads.create_lead(lead_params) do
      {:ok, lead} ->
        {:noreply,
         socket
         |> put_flash(:info, "Lead created successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, lead))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp return_path("index", _lead), do: ~p"/leads"
  defp return_path("show", lead), do: ~p"/leads/#{lead}"
end
