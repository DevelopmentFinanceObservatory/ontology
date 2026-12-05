# Mirrors CI: ruff check, format check, ty, pytest.
check:
    uv run ruff check .
    uv run ruff format --check .
    uv run ty check src/dfo_ontology
    uv run pytest

# Autofix lint and format.
fmt:
    uv run ruff check --fix .
    uv run ruff format .

# Compile a bench to MCF, e.g. `just compile prod` or `just compile dev --check`.
compile bench *flags:
    uv run dfo-ontology compile --bench {{bench}} {{flags}}

# Mirrors CI's workflow-lint job: actionlint by image digest, zizmor offline.
workflow-lint:
    docker run --rm -v "$PWD:/repo" -w /repo rhysd/actionlint:1.7.12@sha256:b1934ee5f1c509618f2508e6eb47ee0d3520686341fec936f3b79331f9315667 -color
    uvx zizmor@1.33.1 --offline .github
