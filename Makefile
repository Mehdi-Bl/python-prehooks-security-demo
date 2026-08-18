.PHONY: check demo-secret install test

install:
	python3 -m venv .venv
	.venv/bin/python -m pip install -e ".[dev]"
	.venv/bin/pre-commit install

check:
	.venv/bin/pre-commit run --all-files

test:
	.venv/bin/pytest

demo-secret:
	./scripts/demo-secret-block.sh
