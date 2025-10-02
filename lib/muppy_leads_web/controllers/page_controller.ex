defmodule MuppyLeadsWeb.PageController do
  use MuppyLeadsWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
