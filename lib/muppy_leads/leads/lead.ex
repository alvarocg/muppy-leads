defmodule MuppyLeads.Leads.Lead do
  use Ecto.Schema
  import Ecto.Changeset

  schema "leads" do
    field :name, :string
    field :surname, :string
    field :phone, :string
    field :email, :string
    field :preferred, :boolean, default: false
    field :investor_profile, Ecto.Enum, values: [:conservative, :moderate, :aggressive]
    field :stage, Ecto.Enum, values: [:aware, :interested, :converted]
    field :last_activity_id, :integer

    has_many :activities, MuppyLeads.Activities.Activity

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(lead, attrs) do
    lead
    |> cast(attrs, [:name, :surname, :phone, :email, :preferred, :investor_profile, :stage, :last_activity_id, :inserted_at])
    |> validate_required([:email, :preferred, :investor_profile, :stage])
  end
end
