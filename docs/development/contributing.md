# Contributing

## Development Setup

```bash
# Install all packages including dev dependencies
make install
```

## Code Quality

### Linting & Type Checking

```bash
# Check for linting + formatting + type errors
make lint

# Auto-format code
make format

# Run only type checking
make typecheck
```

The project uses [Ruff](https://docs.astral.sh/ruff/) for linting and formatting, and [mypy](https://mypy.readthedocs.io/) for static type checking (strict mode).

### Testing

```bash
# Run all tests
make test
```

## Commit Messages

This project uses [Conventional Commits](https://www.conventionalcommits.org/). Pre-commit hooks validate your commit messages automatically.

```text
feat: add user authentication
fix: resolve database connection timeout
docs: update API reference
refactor: simplify error handling
```

## Documentation

```bash
# Serve docs locally with hot-reload
make docs-serve

# Build static docs site
make docs-build
```
