defmodule RumblWeb.UserController do
  use RumblWeb, :controller
  alias Rumbl.Accounts
  alias Rumbl.Accounts.User

  # GET /users -> lista todos os usuários
  def index(conn, _params) do
    render(conn, :index, users: Accounts.list_users())
  end

  # GET /users/:id -> mostra um usuário
  def show(conn, %{"id" => id}) do
    render(conn, :show, user: Accounts.get_user!(id))
  end

  # GET /users/new -> formulário de cadastro
  def new(conn, _params) do
    render(conn, :new, changeset: Accounts.change_user(%User{}))
  end

  # POST /users -> cria o usuário
  def create(conn, %{"user" => user_params}) do
    case Accounts.create_user(user_params) do
      {:ok, user} ->
        conn
        |> put_flash(:info, "Usuário criado com sucesso!")
        |> redirect(to: ~p"/users/#{user}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :new, changeset: changeset)
    end
  end

  # GET /users/:id/edit -> formulário de edição
  def edit(conn, %{"id" => id}) do
    user = Accounts.get_user!(id)
    render(conn, :edit, user: user, changeset: Accounts.change_user(user))
  end

  # PUT/PATCH /users/:id -> atualiza o usuário
  def update(conn, %{"id" => id, "user" => user_params}) do
    user = Accounts.get_user!(id)

    case Accounts.update_user(user, user_params) do
      {:ok, user} ->
        conn
        |> put_flash(:info, "Usuário atualizado com sucesso!")
        |> redirect(to: ~p"/users/#{user}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :edit, user: user, changeset: changeset)
    end
  end

  # DELETE /users/:id -> remove o usuário
  def delete(conn, %{"id" => id}) do
    user = Accounts.get_user!(id)
    {:ok, _user} = Accounts.delete_user(user)

    conn
    |> put_flash(:info, "Usuário removido com sucesso!")
    |> redirect(to: ~p"/users")
  end
end
