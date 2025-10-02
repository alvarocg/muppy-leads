defmodule MuppyLeads.LeadsTest do
  use MuppyLeads.DataCase

  alias MuppyLeads.Leads

  describe "leads" do
    alias MuppyLeads.Leads.Lead

    import MuppyLeads.LeadsFixtures

    @invalid_attrs %{name: nil, preferred: nil, surname: nil, phone: nil, email: nil, investor_profile: nil}

    test "list_leads/0 returns all leads" do
      lead = lead_fixture()
      assert Leads.list_leads() == [lead]
    end

    test "get_lead!/1 returns the lead with given id" do
      lead = lead_fixture()
      assert Leads.get_lead!(lead.id) == lead
    end

    test "create_lead/1 with valid data creates a lead" do
      valid_attrs = %{name: "some name", preferred: true, surname: "some surname", phone: "some phone", email: "some email", investor_profile: :conservative}

      assert {:ok, %Lead{} = lead} = Leads.create_lead(valid_attrs)
      assert lead.name == "some name"
      assert lead.preferred == true
      assert lead.surname == "some surname"
      assert lead.phone == "some phone"
      assert lead.email == "some email"
      assert lead.investor_profile == :conservative
    end

    test "create_lead/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Leads.create_lead(@invalid_attrs)
    end

    test "update_lead/2 with valid data updates the lead" do
      lead = lead_fixture()
      update_attrs = %{name: "some updated name", preferred: false, surname: "some updated surname", phone: "some updated phone", email: "some updated email", investor_profile: :moderate}

      assert {:ok, %Lead{} = lead} = Leads.update_lead(lead, update_attrs)
      assert lead.name == "some updated name"
      assert lead.preferred == false
      assert lead.surname == "some updated surname"
      assert lead.phone == "some updated phone"
      assert lead.email == "some updated email"
      assert lead.investor_profile == :moderate
    end

    test "update_lead/2 with invalid data returns error changeset" do
      lead = lead_fixture()
      assert {:error, %Ecto.Changeset{}} = Leads.update_lead(lead, @invalid_attrs)
      assert lead == Leads.get_lead!(lead.id)
    end

    test "delete_lead/1 deletes the lead" do
      lead = lead_fixture()
      assert {:ok, %Lead{}} = Leads.delete_lead(lead)
      assert_raise Ecto.NoResultsError, fn -> Leads.get_lead!(lead.id) end
    end

    test "change_lead/1 returns a lead changeset" do
      lead = lead_fixture()
      assert %Ecto.Changeset{} = Leads.change_lead(lead)
    end
  end
end
