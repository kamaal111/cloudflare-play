set dotenv-load

PN := "pnpm"
PNR := PN + " run"

alias fmt := format

@_default:
    just --list --unsorted

dev: prepare (_pnr "dev")

deploy: prepare (_pnr "deploy")

db-push: prepare (_pnr "db:push")

db-migration: prepare (_pnr "db:migration")

db-migrate: prepare (_pnr "db:migrate")

db-migrate-local: prepare (_pnr "db:migrate:local")

cf-auth: prepare (_pnr "cf:auth")

quality: prepare _quality

typecheck: prepare _typecheck

lint: prepare _lint

format: _format

wrangler-types:
    {{ PN }} wrangler types

prepare: install-node-modules wrangler-types

install-node-modules:
    {{ PN }} i

[parallel]
_quality: _typecheck _lint _format

_typecheck: (_pnr "typecheck")

_lint: (_pnr "lint")

_format: prepare (_pnr "fmt")

_pnr command:
    {{ PNR }} {{ command }}
