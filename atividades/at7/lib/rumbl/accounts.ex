defmodule Rumbl.Accounts do
  @moduledoc """
  Contexto Accounts: toda a lógica de usuários fica aqui.
  O controller só chama estas funções, nunca usa o Repo diretamente.
  """

  import Ecto.Query, only: [order_by: 2]
  alias Rumbl.Repo
  alias Rumbl.Accounts.User

  # READ ---------------------------------------------------------------

  @doc "Lista todos os usuários, ordenados pelo id."
  def list_users do
    User |> order_by(:id) |> Repo.all()
  end

  @doc "Busca usuário pelo id. Levanta `Ecto.NoResultsError` se não existir (vira 404 na web)."
  def get_user!(id), do: Repo.get!(User, id)

  @doc "Busca usuário pelo id. Devolve `nil` se não existir."
  def get_user(id), do: Repo.get(User, id)

  @doc "Busca usuário por qualquer campo, ex.: `get_user_by(username: \"josevalim\")`."
  def get_user_by(params), do: Repo.get_by(User, params)

  # CREATE -------------------------------------------------------------

  @doc "Cria um usuário. Devolve `{:ok, user}` ou `{:error, changeset}`."
  def create_user(attrs \\ %{}) do
    %User{}
    |> User.changeset(attrs)
    |> Repo.insert()
  end

  # UPDATE -------------------------------------------------------------

  @doc "Atualiza um usuário. Devolve `{:ok, user}` ou `{:error, changeset}`."
  def update_user(%User{} = user, attrs) do
    user
    |> User.changeset(attrs)
    |> Repo.update()
  end

  # DELETE -------------------------------------------------------------

  @doc "Remove um usuário. Devolve `{:ok, user}` ou `{:error, changeset}`."
  def delete_user(%User{} = user), do: Repo.delete(user)

  # CHANGESET ----------------------------------------------------------

  @doc "Devolve um changeset (usado nos formulários e para testar no IEx)."
  def change_user(%User{} = user, attrs \\ %{}) do
    User.changeset(user, attrs)
  end
end
