defmodule Rumbl.Multimedia.Video do
    # Um exemplo de objeto de vídeo esperado:
    # %Rumbl.Multimedia.Video{id: "1", title: "Elixir Conf Keynote", url: "[link para vídeo]"}
    @enforce_keys [:id, :title, :url]
    defstruct [:id, :title, :url]
end
