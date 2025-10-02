# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     MuppyLeads.Repo.insert!(%MuppyLeads.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

alias MuppyLeads.Repo
alias MuppyLeads.Leads.Lead
alias MuppyLeads.Activities.Activity

list_stages = [:aware, :interested, :converted]
list_profiles = [:conservative, :moderate, :aggressive]
list_activity_types = [:call, :meeting, :offer, :alert, :email_note]

for x <- 1..30 do
  y = if (x < 10), do: "0#{x}", else: "#{x}"
  lead = Repo.insert! %Lead{name: "LeadName#{y}", surname: "LeadSurname#{y}", phone: "+341234567#{y}", email: "leadname#{y}@example.com",
                            stage: List.first(Enum.take_random(list_stages, 1)), investor_profile: List.first(Enum.take_random(list_profiles, 1))}
    for _l <- 1..3 do
      type = List.first(Enum.take_random(list_activity_types, 1))
      activity = Repo.insert! %Activity{type: type, description: "Description of a #{type}", lead_id: lead.id}
      IO.inspect(activity)
      MuppyLeads.Leads.update_lead(lead, %{last_activity_id: activity.id})
    end
end
