import Config

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :at5, At5Web.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "74Fm7nL9u/in0abQ1C2vf0KsWLIhoW5QCs49y7WZsFOjMs306l8fp6+UW2Me5XTG",
  server: false

# In test we don't send emails
config :at5, At5.Mailer, adapter: Swoosh.Adapters.Test

# Disable swoosh api client as it is only required for production adapters
config :swoosh, :api_client, false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Enable helpful, but potentially expensive runtime checks
config :phoenix_live_view,
  enable_expensive_runtime_checks: true

# Sort query params output of verified routes for robust url comparisons
config :phoenix,
  sort_verified_routes_query_params: true
