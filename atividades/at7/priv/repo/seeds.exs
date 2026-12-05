# Popula o banco com alguns usuários de exemplo:
#
#     mix run priv/repo/seeds.exs
#
# É seguro rodar várias vezes: usernames já existentes são ignorados.
alias Rumbl.Accounts

for attrs <- [
      %{name: "José Valim", username: "josevalim"},
      %{name: "Chris McCord", username: "chrismccord"}
    ] do
  case Accounts.create_user(attrs) do
    {:ok, user} -> IO.puts("Criado: #{user.username}")
    {:error, _changeset} -> IO.puts("Ignorado (já existe ou inválido): #{attrs.username}")
  end
end
