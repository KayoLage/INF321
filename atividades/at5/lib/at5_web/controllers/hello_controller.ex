defmodule At5Web.HelloController do
    use At5Web, :controller

    # Usando pattern matching:
    def saudacao(conn, %{"lang" => "pt", "name" => name}) do
        # a funcao render é do método controller de at5_web.ex, por isso importamos-a
        # em use At5Web, :controller
        # esse método monta a página HTML
        render(conn, :saudacao, mensagem: "Olá, #{String.capitalize(name)}!")
    end

    def saudacao(conn, %{"lang" => "en", "name" => name}) do
        render(conn, :saudacao, mensagem: "Hello, #{String.capitalize(name)}!")
    end
end