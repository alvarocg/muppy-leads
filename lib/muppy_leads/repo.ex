defmodule MuppyLeads.Repo do
  use Ecto.Repo,
    otp_app: :muppy_leads,
    adapter: Ecto.Adapters.Postgres
end
