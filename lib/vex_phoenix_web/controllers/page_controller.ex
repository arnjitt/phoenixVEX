defmodule VexPhoenixWeb.PageController do
  use VexPhoenixWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
