defmodule Rumbl.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  # Schema: mapeia a tabela "users" para a struct %Rumbl.Accounts.User{}
  schema "users" do
    field(:name, :string)
    field(:username, :string)

    timestamps(type: :utc_datetime)
  end

  @doc """
  Changeset: valida e converte os dados recebidos (ex.: do formulário)
  antes de chegarem ao banco.
  """
  def changeset(user, attrs) do
    user
    # cast: aceita apenas :name e :username vindos de fora
    |> cast(attrs, [:name, :username])
    |> validate_required([:name, :username])
    |> validate_length(:username, min: 1, max: 20)
    # Atividade integradora: apenas letras, números e underlines
    |> validate_format(:username, ~r/^[a-zA-Z0-9_]+$/,
      message: "deve conter apenas letras, números e underlines"
    )
    |> unique_constraint(:username)
  end
end
