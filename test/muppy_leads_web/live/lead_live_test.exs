defmodule MuppyLeadsWeb.LeadLiveTest do
  use MuppyLeadsWeb.ConnCase

  import Phoenix.LiveViewTest
  import MuppyLeads.LeadsFixtures

  @create_attrs %{name: "some name", preferred: true, surname: "some surname", phone: "some phone", email: "some email", investor_profile: :conservative}
  @update_attrs %{name: "some updated name", preferred: false, surname: "some updated surname", phone: "some updated phone", email: "some updated email", investor_profile: :moderate}
  @invalid_attrs %{name: nil, preferred: false, surname: nil, phone: nil, email: nil, investor_profile: nil}
  defp create_lead(_) do
    lead = lead_fixture()

    %{lead: lead}
  end

  describe "Index" do
    setup [:create_lead]

    test "lists all leads", %{conn: conn, lead: lead} do
      {:ok, _index_live, html} = live(conn, ~p"/leads")

      assert html =~ "Listing Leads"
      assert html =~ lead.name
    end

    test "saves new lead", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/leads")

      assert {:ok, form_live, _} =
               index_live
               |> element("a", "New Lead")
               |> render_click()
               |> follow_redirect(conn, ~p"/leads/new")

      assert render(form_live) =~ "New Lead"

      assert form_live
             |> form("#lead-form", lead: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#lead-form", lead: @create_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/leads")

      html = render(index_live)
      assert html =~ "Lead created successfully"
      assert html =~ "some name"
    end

    test "updates lead in listing", %{conn: conn, lead: lead} do
      {:ok, index_live, _html} = live(conn, ~p"/leads")

      assert {:ok, form_live, _html} =
               index_live
               |> element("#leads-#{lead.id} a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/leads/#{lead}/edit")

      assert render(form_live) =~ "Edit Lead"

      assert form_live
             |> form("#lead-form", lead: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#lead-form", lead: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/leads")

      html = render(index_live)
      assert html =~ "Lead updated successfully"
      assert html =~ "some updated name"
    end

    test "deletes lead in listing", %{conn: conn, lead: lead} do
      {:ok, index_live, _html} = live(conn, ~p"/leads")

      assert index_live |> element("#leads-#{lead.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#leads-#{lead.id}")
    end
  end

  describe "Show" do
    setup [:create_lead]

    test "displays lead", %{conn: conn, lead: lead} do
      {:ok, _show_live, html} = live(conn, ~p"/leads/#{lead}")

      assert html =~ "Show Lead"
      assert html =~ lead.name
    end

    test "updates lead and returns to show", %{conn: conn, lead: lead} do
      {:ok, show_live, _html} = live(conn, ~p"/leads/#{lead}")

      assert {:ok, form_live, _} =
               show_live
               |> element("a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/leads/#{lead}/edit?return_to=show")

      assert render(form_live) =~ "Edit Lead"

      assert form_live
             |> form("#lead-form", lead: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, show_live, _html} =
               form_live
               |> form("#lead-form", lead: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/leads/#{lead}")

      html = render(show_live)
      assert html =~ "Lead updated successfully"
      assert html =~ "some updated name"
    end
  end
end
