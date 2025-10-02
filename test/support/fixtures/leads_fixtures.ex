defmodule MuppyLeads.LeadsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `MuppyLeads.Leads` context.
  """

  @doc """
  Generate a lead.
  """
  def lead_fixture(attrs \\ %{}) do
    {:ok, lead} =
      attrs
      |> Enum.into(%{
        email: "some email",
        investor_profile: :conservative,
        name: "some name",
        phone: "some phone",
        preferred: true,
        surname: "some surname"
      })
      |> MuppyLeads.Leads.create_lead()

    lead
  end
end
