defmodule MuppyLeads.Repo.Migrations.CreateLeads do
  use Ecto.Migration

  def change do
    create table(:leads) do
      add :name, :string
      add :surname, :string
      add :phone, :string
      add :email, :string
      add :preferred, :boolean, default: false, null: false
      add :investor_profile, :string
      add :stage, :string, default: "aware"
      add :last_activity_id, :integer

      timestamps(type: :utc_datetime)
    end

    create unique_index(:leads, [:email])
  end
end
