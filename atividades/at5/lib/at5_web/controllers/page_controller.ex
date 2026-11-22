defmodule At5Web.PageController do
  use At5Web, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
