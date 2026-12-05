defmodule RumblWeb.UserControllerTest do
  use RumblWeb.ConnCase, async: true

  alias Rumbl.Accounts

  @valid %{name: "José Valim", username: "josevalim"}

  defp create_user(_) do
    {:ok, user} = Accounts.create_user(@valid)
    %{user: user}
  end

  test "GET /users lista usuários", %{conn: conn} do
    {:ok, _} = Accounts.create_user(@valid)
    html = conn |> get(~p"/users") |> html_response(200)
    assert html =~ "Listando Usuários"
    assert html =~ "josevalim"
  end

  test "GET /users/new mostra o formulário", %{conn: conn} do
    assert conn |> get(~p"/users/new") |> html_response(200) =~ "Novo Usuário"
  end

  describe "POST /users" do
    test "cria e redireciona", %{conn: conn} do
      conn = post(conn, ~p"/users", user: @valid)
      assert %{id: id} = redirected_params(conn)
      assert redirected_to(conn) == ~p"/users/#{id}"
      assert Accounts.get_user!(id).username == "josevalim"
    end

    test "mostra erro de formato para username com espaço", %{conn: conn} do
      html =
        conn
        |> post(~p"/users", user: %{name: "José", username: "jose valim"})
        |> html_response(200)

      assert html =~ "deve conter apenas letras, números e underlines"
      assert Accounts.list_users() == []
    end
  end

  describe "com usuário existente" do
    setup [:create_user]

    test "GET /users/:id", %{conn: conn, user: user} do
      assert conn |> get(~p"/users/#{user}") |> html_response(200) =~ "josevalim"
    end

    test "GET /users/:id inexistente dá 404", %{conn: conn} do
      assert_error_sent 404, fn -> get(conn, ~p"/users/0") end
    end

    test "GET /users/:id/edit", %{conn: conn, user: user} do
      assert conn |> get(~p"/users/#{user}/edit") |> html_response(200) =~ "Editar Usuário"
    end

    test "PUT /users/:id atualiza", %{conn: conn, user: user} do
      conn = put(conn, ~p"/users/#{user}", user: %{name: "Novo Nome"})
      assert redirected_to(conn) == ~p"/users/#{user}"
      assert Accounts.get_user!(user.id).name == "Novo Nome"
    end

    test "PUT /users/:id inválido re-renderiza o formulário", %{conn: conn, user: user} do
      html =
        conn
        |> put(~p"/users/#{user}", user: %{username: "a b"})
        |> html_response(200)

      assert html =~ "deve conter apenas letras, números e underlines"
    end

    test "DELETE /users/:id remove", %{conn: conn, user: user} do
      conn = delete(conn, ~p"/users/#{user}")
      assert redirected_to(conn) == ~p"/users"
      assert_raise Ecto.NoResultsError, fn -> Accounts.get_user!(user.id) end
    end
  end
end
