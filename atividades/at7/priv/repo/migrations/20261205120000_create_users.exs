defmodule Rumbl.Repo.Migrations.CreateUsers do
  use Ecto.Migration

  def change do
    create table(:users) do
      add :name, :string, null: false
      add :username, :string, null: false

      timestamps(type: :utc_datetime)
    end

    # Garante no nível do banco que não existem dois usuários com o mesmo username
    create unique_index(:users, [:username])
  end
end
