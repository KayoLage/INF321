defmodule RumblWeb.VideoController do
  use RumblWeb, :controller # transforma o móudlo em um Controller completo do Phoenix
  alias Rumbl.Multimedia

  # Lista os vídeos disponíveis
  def index(conn, _params) do # recebe conexao e os parametros
    render(conn, :index, videos: Multimedia.list_videos())
  end

  # Apresenta/Exibe o vídeo escolhido pelo ID
  def show(conn, %{"id" => id}) do
    render(conn, :show, video: Multimedia.get_video(id))
  end


end
