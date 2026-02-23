defmodule NasdaqQqqWeb.PageController do
  use NasdaqQqqWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
