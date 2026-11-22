defmodule At5Web.ErrorJSONTest do
  use At5Web.ConnCase, async: true

  test "renders 404" do
    assert At5Web.ErrorJSON.render("404.json", %{}) == %{errors: %{detail: "Not Found"}}
  end

  test "renders 500" do
    assert At5Web.ErrorJSON.render("500.json", %{}) ==
             %{errors: %{detail: "Internal Server Error"}}
  end
end
