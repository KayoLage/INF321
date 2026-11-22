defmodule At5Web.Router do
  use At5Web, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {At5Web.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", At5Web do
    pipe_through :browser

    get "/", PageController, :home

    # Linha adicionada do router
    # Requisição HTTP GET =>  /saudacao       -> texto fixo
    #                         :lang, :name    -> espaco para variaveis
    #                         HelloController -> módulo que vai tratar o pedido
    #                         :saudacao       -> função dentro do modulo que será chamada
    # Um exemplo: se alguém acessa /saudacao/pt/lucas, o Phoenix guarda lang = "pt" e name = "lucas".
    get "/saudacao/:lang/:name", HelloController, :saudacao
  end

  # Other scopes may use custom stacks.
  # scope "/api", At5Web do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:at5, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: At5Web.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
