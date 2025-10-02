defmodule MuppyLeadsWeb.LeadCard do

  @moduledoc """
  Lead card component module.
  """

  use MuppyLeadsWeb, :live_component

  attr :name, :string, default: ""
  attr :surname, :string, default: ""
  attr :email, :string, default: ""
  attr :phone, :string, default: ""
  attr :investor_profile, :string
  attr :preferred, :boolean
  attr :actions, :list, default: []

  slot :description_block
  slot :actions_block

  def lead_card(assigns) do
    ~H"""
    <div class="m-2">
      <%= if @description_block != [] do %>
        <%= render_slot(@description_block) %>
      <% else %>
        <.card_description name={@name} surname={@surname} email={@email} phone={@phone} investor_profile={@investor_profile} preferred={@preferred} />
      <% end %>
      <%= if @actions_block != [] do %>
        <%= render_slot(@actions_block) %>
      <% else %>
        <.card_actions actions={@actions} />
      <% end %>
    </div>
    """
  end

  defp card_description(assigns) do
    ~H"""
    <div class="card__description">
      <p><%= @name %> <%= @surname %>
        <button type="button" class="w-10">
          <.icon
            name="hero-check-circle"
            class={[
              "w-7 h-7",
              if(@preferred, do: "bg-green-600", else: "bg-gray-300")
            ]}
          />
        </button>
      </p>
      <p><%= @email %></p>
      <p><%= @phone %></p>
      <p><%= @investor_profile %></p>
    </div>
    """
  end

  defp card_actions(assigns) do
    ~H"""
    <div class="card__actions">
      <p><strong>Actions</strong></p>
      <div class="card__actions-links">
        <p :for={action <- @actions}>
          <.display_icon name={action.name} href={action.href} />
        </p>
      </div>
    </div>
    """
  end

  @listed_icons %{
    "love" => "fa fa-heart fa-2x",
    "dislike" => "fa fa-thumbs-down fa-2x"
  }

  attr :name, :string, required: true, doc: "action name"
  attr :href, :string, required: true, doc: "action link"

  defp display_icon(assigns) do
    assigns = assign_new(assigns, :icon, fn -> @listed_icons[assigns.name] end)

    ~H"""
    <a href={@href}><i class={@icon}/></a>
    """
  end

end
