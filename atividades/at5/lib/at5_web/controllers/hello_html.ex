defmodule At5Web.HelloHTML do
    use At5Web, :html

    # Pegue todos os arquivos de template do diretorio
    # "hello_html/"
    embed_templates "hello_html/*"
end
