.PHONY: install lint format typecheck test clean docs-serve docs-build pre-commit-install pre-commit

install:
	uv sync --all-groups
	uv run pre-commit install --hook-type pre-commit --hook-type commit-msg

lint:
	uv lock --check
	uv run ruff check .
	uv run ruff format --check .
	uv run mypy libs/ apps/

typecheck:
	uv run mypy libs/ apps/

format:
	uv run ruff format .

test:
	uv run pytest apps/*/tests/ -v

clean:
	find . -type d -name __pycache__ -exec rm -rf {} +
	find . -type d -name "*.egg-info" -exec rm -rf {} +
	find . -type d -name dist -exec rm -rf {} +
	find . -type d -name build -exec rm -rf {} +

docs-serve:
	uv run --group docs mkdocs serve

docs-build:
	uv run --group docs mkdocs build

pre-commit-install:
	uv run pre-commit install --hook-type pre-commit --hook-type commit-msg

pre-commit:
	uv run pre-commit run --all-files
