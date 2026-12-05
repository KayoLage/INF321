#!/usr/bin/env bash
set -o errexit

mix deps.get --only prod
MIX_ENV=prod mix compile
MIX_ENV=prod mix assets.deploy
MIX_ENV=prod mix release --overwrite

# Cria/atualiza as tabelas no banco (precisa de DATABASE_URL e SECRET_KEY_BASE definidas no Render)
MIX_ENV=prod mix ecto.migrate
