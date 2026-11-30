defmodule Rumbl.Multimedia do
  alias Rumbl.Multimedia.Video # Cria struct de video apenas com %Video ao invés de %Rumbl.Multimedia.Video

  def list_videos do
    # Devolve ua lista com 2 vídeos
    [
      %Video{id: "1", title: "Elixir Conf Keynote",  url: "[link para video]"},
      %Video{id: "2", title: "Phoenix 1.8 Features", url: "[link para video]"},
    ]
  end

  def get_video(id) do
    # Este método procura um vídeo pelo seu ID
    Enum.find(list_videos(), fn video -> video.id == id end)
  end

end
