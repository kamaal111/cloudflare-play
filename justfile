set dotenv-load

PN := "pnpm"
PNR := PN + " run"
PNX := PN + " exec"

alias fmt := format

@_default:
    just --list --unsorted

dev: prepare (_pnr "dev")

db-push: prepare (_pnx "drizzle-kit push")

db-migration: prepare (_pnx "drizzle-kit generate")

quality: prepare _quality

typecheck: prepare _typecheck

lint: prepare _lint

format: _format

prepare:
    {{ PN }} i

[parallel]
_quality: _typecheck _lint _format

_typecheck: (_pnr "typecheck")

_lint: (_pnr "lint")

_format: prepare (_pnr "fmt")

_pnx command:
    {{ PNX }} {{ command }}

_pnr command:
    {{ PNR }} {{ command }}
