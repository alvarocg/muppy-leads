defmodule MuppyLeads.ActivitiesFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `MuppyLeads.Activities` context.
  """

  @doc """
  Generate a activity.
  """
  def activity_fixture(attrs \\ %{}) do
    {:ok, activity} =
      attrs
      |> Enum.into(%{
        description: "some description",
        type: :call
      })
      |> MuppyLeads.Activities.create_activity()

    activity
  end
end
