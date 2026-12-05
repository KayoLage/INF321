defmodule RumblWeb.UserHTML do
  use RumblWeb, :html
  embed_templates "user_html/*"

  # Formulário compartilhado entre new e edit
  attr :changeset, Ecto.Changeset, required: true
  attr :action, :string, required: true

  def user_form(assigns) do
    ~H"""
    <.form :let={f} for={@changeset} action={@action} class="max-w-md space-y-4">
      <.input field={f[:name]} type="text" label="Nome" />
      <.input field={f[:username]} type="text" label="Username" />
      <button type="submit" class="bg-[#1e293b] text-white px-4 py-2 rounded hover:bg-slate-700">
        Salvar
      </button>
    </.form>
    """
  end
end
