defmodule MuppyLeads.Activities.Activity do
  use Ecto.Schema
  import Ecto.Changeset

  schema "activities" do
    field :type, Ecto.Enum, values: [:call, :meeting, :offer, :alert, :email_note]
    field :description, :string

    belongs_to :lead, MuppyLeads.Leads.Lead

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(activity, attrs) do
    activity
    |> cast(attrs, [:type, :description, :lead_id])
    |> validate_required([:type, :description, :lead_id])
  end
end
