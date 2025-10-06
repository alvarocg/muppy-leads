defmodule MuppyLeadsWeb.LeadCard do

  @moduledoc """
  Lead card component module.
  """

  use MuppyLeadsWeb, :live_component

  slot :description_block
  slot :actions_block

  # Description
  attr :id, :integer
  attr :name, :string, default: ""
  attr :surname, :string, default: ""
  attr :email, :string, default: ""
  attr :phone, :string, default: ""
  attr :investor_profile, :string
  attr :preferred, :boolean

  # Actions
  attr :actions, :list
  attr :action_name, :string, required: true
  attr :action_href, :string, required: true
  attr :last_activity_type, :string
  attr :last_activity_description, :string
  attr :last_activity_date, :string

  @listed_icons %{
    "activities" => "hero-list-bullet",
    "edit" => "hero-wrench"
  }

  def lead_card(assigns) do
    ~H"""
    <div tabindex="0" class="collapse collapse-plus bg-base-100 border-base-300 border">
      <input type="checkbox" class="peer" />
      <div class="collapse-title after:start-5 after:end-auto pe-4 ps-12">
        <%= @name %> <%= @surname %>
      </div>
      <div class="collapse-content text-sm">
        <%= if @description_block != [] do %>
          <%= render_slot(@description_block) %>
        <% else %>
          <.card_description
            id={@id} name={@name} surname={@surname} email={@email} phone={@phone} investor_profile={@investor_profile} preferred={@preferred}
          />
        <% end %>
        <%= if @actions_block != [] do %>
          <%= render_slot(@actions_block) %>
        <% else %>
          <.card_actions
            id={@id}
            actions={@actions}
            name={@name}
            surname={@surname}
            last_activity_type={@last_activity_type}
            last_activity_description={@last_activity_description}
            last_activity_date={@last_activity_date}
          />
        <% end %>
      </div>
    </div>
    """
  end

  defp card_description(assigns) do
    ~H"""
    <div class="grid grid-cols-2">
      <div class="text-center"><i class={"hero-envelope w-4 h-4"}/> <%= @email %></div>
      <div class="text-center"><i class={"hero-phone w-4 h-4"}/> <%= @phone %></div>
      <div class={color_profile({@investor_profile})}><%= @investor_profile %></div>
      <div class="text-center">
        preferred
        <%= if @preferred do %>
          <input name="hero-check-circle" class="w-4 h-4 bg-green-600" type="checkbox" phx-value-id={@id} phx-click="change_preferred" checked />
        <% else %>
          <input name="hero-check-circle" class="w-4 h-4 bg-gray-300" type="checkbox" phx-value-id={@id} phx-click="change_preferred" />
         <% end %>
      </div>
    </div>
    """
  end

  defp card_actions(assigns) do
    ~H"""
    <div class="grid grid-cols-3 gap-4 p-2 text-center">
      <div :for={action <- @actions}>
        <%= action.name %>
        <.display_icon name={action.name} href={action.href} />
      </div>
      <div onclick={"lead#{@id}.showModal()"}>Last activity <i class={"hero-sparkles w-4 h-4"}/></div>

      <dialog id={"lead#{@id}"} class="modal">
        <div class="modal-box">
          <div class="text-lg">{@name} {@surname}'s last activity.</div>
          <div class="modal-action">
            <form method="dialog">
              <button class="btn btn-sm btn-circle btn-ghost absolute right-2 top-2">✕</button>
            </form>
          </div>
          <div class="grid grid-cols-2 gap-4 p-2">
            <div class="text-left">{@last_activity_type}</div>
            <div class="text-right">{@last_activity_date}</div>
            <div class="col-span-2 text-left text-xs">{@last_activity_description}</div>
          </div>
        </div>
      </dialog>

    </div>
    """
  end

  defp display_icon(assigns) do
    assigns = assign_new(assigns, :icon, fn -> @listed_icons[assigns.name] end)

    ~H"""
    <a href={@href}><i class={@icon}/></a>
    """
  end

  defp color_profile({:conservative}), do: "text-center text-green-600"
  defp color_profile({:moderate}), do: "text-center text-yellow-600"
  defp color_profile({:aggressive}), do: "text-center text-red-600"

end
