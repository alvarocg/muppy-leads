defmodule MuppyLeads.Repo.Migrations.CreateActivities do
  use Ecto.Migration

  def change do
    create table(:activities) do
      add :type, :string
      add :description, :string
      add :lead_id, references(:leads, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:activities, [:lead_id])
  end
end
