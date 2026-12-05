defmodule RumblWeb.VideoController do
  # transforma o móudlo em um Controller completo do Phoenix
  use RumblWeb, :controller
  alias Rumbl.Multimedia

  # Lista os vídeos disponíveis
  # recebe conexao e os parametros
  def index(conn, _params) do
    render(conn, :index, videos: Multimedia.list_videos())
  end

  # Apresenta/Exibe o vídeo escolhido pelo ID
  def show(conn, %{"id" => id}) do
    render(conn, :show, video: Multimedia.get_video(id))
  end
end
