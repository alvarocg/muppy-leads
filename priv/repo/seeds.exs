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

for x <- 1..40 do
  y = if (x < 10), do: "0#{x}", else: "#{x}"
  lead_name = Faker.Person.first_name()
  lead_surname = Faker.Person.last_name()
  dt = DateTime.truncate(DateTime.shift(DateTime.utc_now(), week: Enum.random(-9..0)), :second)
  lead = Repo.insert! %Lead{name: lead_name, surname: lead_surname, phone: "+341234567#{y}", email: "#{lead_name}.#{lead_surname}@example.com",
                            stage: List.first(Enum.take_random(list_stages, 1)), investor_profile: List.first(Enum.take_random(list_profiles, 1)),
                            inserted_at: dt}
    for _l <- 1..3 do
      lore_ipsum = "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat."
      type = List.first(Enum.take_random(list_activity_types, 1))
      activity = Repo.insert! %Activity{type: type, description: lore_ipsum, lead_id: lead.id}
      MuppyLeads.Leads.update_lead(lead, %{last_activity_id: activity.id})
    end
end
