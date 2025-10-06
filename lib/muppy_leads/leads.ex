defmodule MuppyLeads.Leads do
  @moduledoc """
  The Leads context.
  """

  import Ecto.Query, warn: false
  alias MuppyLeads.Repo

  alias MuppyLeads.Leads.Lead
  alias MuppyLeads.Activities.Activity

  @doc """
  Returns the list of leads.

  ## Examples

      iex> list_leads()
      [%Lead{}, ...]

  """
  def list_leads do
    #Repo.all from l in Lead, preload: [:activities]
    Repo.all(Lead)
  end

  @doc """
  Returns the list of leads by stage.

  ## Examples

      iex> list_leads_by_stage("aware")
      [%Lead{}, ...]

  """
  def list_leads_by_stage(stage) do
    query = from l in Lead,
            join: a in Activity,
            on: l.last_activity_id == a.id,
            select: {l, a}

    Repo.all_by(query, stage: stage)
  end

  @doc """
  Returns the number of leads at each stage

  ## Examples

      iex> number_leads_each_stage()
      [
        %{count: 22, stage: :aware},
        %{count: 6, stage: :interested},
        %{count: 2, stage: :converted}
      ]

  """
  def number_leads_each_stage() do
    query =
      from l in Lead,
      select: %{
        stage: l.stage,
        count: count()
      },
      group_by: l.stage
    Repo.all(query)
  end

  @doc """
  Returns the number of leads by week

  ## Examples

      iex> number_leads_by_week()
      [
        %{count: 1, week: "37 2025"},
        %{count: 2, week: "38 2025"},
        %{count: 27, week: "39 2025"}
      ]

  """
  defmacro to_char(field, format) do
    quote do
      fragment("to_char(?, ?)", unquote(field), unquote(format))
    end
  end
  def number_leads_by_week() do
    query =
      from l in Lead,
      select: %{
        week: to_char(l.inserted_at, "ww/YYYY"),
        count: count()
      },
      group_by: to_char(l.inserted_at, "ww/YYYY"),
      order_by: to_char(l.inserted_at, "ww/YYYY")
    Repo.all(query)
  end

  @doc """
  Gets a single lead.

  Raises `Ecto.NoResultsError` if the Lead does not exist.

  ## Examples

      iex> get_lead!(123)
      %Lead{}

      iex> get_lead!(456)
      ** (Ecto.NoResultsError)

  """
  def get_lead!(id), do: Repo.get!(Lead, id)

  @doc """
  Creates a lead.

  ## Examples

      iex> create_lead(%{field: value})
      {:ok, %Lead{}}

      iex> create_lead(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_lead(attrs) do
    %Lead{}
    |> Lead.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a lead.

  ## Examples

      iex> update_lead(lead, %{field: new_value})
      {:ok, %Lead{}}

      iex> update_lead(lead, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_lead(%Lead{} = lead, attrs) do
    lead
    |> Lead.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a lead.

  ## Examples

      iex> delete_lead(lead)
      {:ok, %Lead{}}

      iex> delete_lead(lead)
      {:error, %Ecto.Changeset{}}

  """
  def delete_lead(%Lead{} = lead) do
    Repo.delete(lead)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking lead changes.

  ## Examples

      iex> change_lead(lead)
      %Ecto.Changeset{data: %Lead{}}

  """
  def change_lead(%Lead{} = lead, attrs \\ %{}) do
    Lead.changeset(lead, attrs)
  end
end
