[default]
_list:
    @just --list --unsorted

# Run all the formatting and linting commands
qa:
    uv run ruff format .
    uv run ruff check . --fix
    uv run ruff check --select I --fix .
    uv run ty check .

# Run tests
test *ARGS:
    @echo "Running tests with args: {{ ARGS }}"
    uv run pytest {{ ARGS }}

# Run tests and drop into debugger upon failure
pdb *ARGS:
    @echo "Running debug tests with args: {{ ARGS }}"
    uv run  pytest --pdb --maxfail=10 --pdbcls=IPython.terminal.debugger:TerminalPdb {{ ARGS }}

# Run coverage and build HTML report
coverage:
    uv run coverage run -m pytest .
    uv run coverage report -m
    uv run coverage html

# Build the project
build:
    rm -rf build
    rm -rf dist
    uv build

VERSION := `grep -m1 '^version' pyproject.toml | sed -E 's/version = "(.*)"/\1/'`

# Print the current version of the project
version:
    @echo "Current version is {{ VERSION }}"

# Tag the current version in git and push it to remote
tag:
    echo "Tagging version v{{ VERSION }}"
    git tag -a v{{ VERSION }} -m "Creating version v{{ VERSION }}"
    git push origin v{{ VERSION }}

# Remove all artefacts
clean: clean-build clean-pyc clean-test

# Remove build artefacts
clean-build:
	rm -fr build/
	rm -fr dist/
	rm -fr .eggs/
	find . -name '*.egg-info' -exec rm -fr {} +
	find . -name '*.egg' -exec rm -f {} +

# Remove Python interpreter artefacts
clean-pyc:
	find . -name '*.pyc' -exec rm -f {} +
	find . -name '*.pyo' -exec rm -f {} +
	find . -name '*~' -exec rm -f {} +
	find . -name '__pycache__' -exec rm -fr {} +

# Remove test artefacts
clean-test:
	rm -f .coverage
	rm -fr htmlcov/
	rm -fr .pytest_cache
