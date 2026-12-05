defmodule Rumbl.AccountsTest do
  use Rumbl.DataCase, async: true

  alias Rumbl.Accounts
  alias Rumbl.Accounts.User

  @valid %{name: "José Valim", username: "josevalim"}

  defp user_fixture(attrs \\ %{}) do
    {:ok, user} = attrs |> Enum.into(@valid) |> Accounts.create_user()
    user
  end

  describe "list_users/0 e get_user!/1" do
    test "lista e busca usuários" do
      user = user_fixture()
      assert Accounts.list_users() == [user]
      assert Accounts.get_user!(user.id) == user
      assert Accounts.get_user(user.id) == user
      assert Accounts.get_user_by(username: "josevalim") == user
    end

    test "get_user!/1 levanta erro se não existir" do
      assert_raise Ecto.NoResultsError, fn -> Accounts.get_user!(-1) end
      assert Accounts.get_user(-1) == nil
    end
  end

  describe "create_user/1" do
    test "com dados válidos" do
      assert {:ok, %User{} = user} = Accounts.create_user(@valid)
      assert user.name == "José Valim"
      assert user.username == "josevalim"
    end

    test "campos obrigatórios" do
      assert {:error, changeset} = Accounts.create_user(%{})
      assert %{name: ["can't be blank"], username: ["can't be blank"]} = errors_on(changeset)
    end

    test "username muito longo" do
      {:error, changeset} = Accounts.create_user(%{@valid | username: String.duplicate("a", 21)})
      assert %{username: [_]} = errors_on(changeset)
    end

    test "username precisa ser único" do
      user_fixture()
      assert {:error, changeset} = Accounts.create_user(@valid)
      assert %{username: ["has already been taken"]} = errors_on(changeset)
    end

    # Atividade integradora: validação de formato do username
    test "rejeita username com caracteres especiais ou espaço" do
      for invalid <- ["user@invalid!", "jose valim", "ação", "a-b"] do
        {:error, changeset} = Accounts.create_user(%{@valid | username: invalid})

        assert %{username: ["deve conter apenas letras, números e underlines"]} =
                 errors_on(changeset)
      end
    end

    test "aceita letras, números e underline" do
      assert {:ok, _} = Accounts.create_user(%{@valid | username: "Jose_Valim_42"})
    end
  end

  describe "update_user/2" do
    test "com dados válidos" do
      user = user_fixture()
      assert {:ok, updated} = Accounts.update_user(user, %{name: "Outro Nome"})
      assert updated.name == "Outro Nome"
      assert Accounts.get_user!(user.id).name == "Outro Nome"
    end

    test "com dados inválidos não altera o banco" do
      user = user_fixture()
      assert {:error, %Ecto.Changeset{}} = Accounts.update_user(user, %{username: "x y"})
      assert Accounts.get_user!(user.id) == user
    end
  end

  describe "delete_user/1" do
    test "remove o usuário" do
      user = user_fixture()
      assert {:ok, %User{}} = Accounts.delete_user(user)
      assert_raise Ecto.NoResultsError, fn -> Accounts.get_user!(user.id) end
    end
  end

  describe "change_user/2" do
    test "devolve changeset inválido para username com caracteres especiais" do
      changeset = Accounts.change_user(%User{}, %{name: "Test", username: "user@invalid!"})
      refute changeset.valid?
      assert %{username: [_]} = errors_on(changeset)
    end
  end
end
