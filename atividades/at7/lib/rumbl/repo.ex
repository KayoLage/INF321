defmodule Rumbl.Repo do
  # Repo é o "ponto de acesso" ao banco de dados (PostgreSQL) via Ecto
  use Ecto.Repo,
    otp_app: :rumbl,
    adapter: Ecto.Adapters.Postgres
end
