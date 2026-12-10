# AI Engineering: Resources

| Resource | What it is |
| --- | --- |
| [resources/recommended-reading.md](resources/recommended-reading.md) | Curated reading list per phase (papers, docs, talks, books) |
| [docs/concepts/](docs/concepts) | Concept explainers written during the program, from a .NET engineer's point of view |
| [docs/learning-notes/](docs/learning-notes) | Day-by-day notes: what I learned, what surprised me, what I'd do differently |
| [docs/architecture/](docs/architecture) | ADRs and architecture write-ups |
| [docs/diagrams/](docs/diagrams) | Architecture diagrams (Mermaid sources) |
| [experiments/](experiments) | Small, focused experiments with measured results |

## Tooling quick reference

| Task | Command |
| --- | --- |
| Install / refresh Python deps | `uv sync` |
| Run anything in the venv | `uv run <cmd>` |
| Tests · lint · format · types | `uv run pytest` · `uv run ruff check .` · `uv run ruff format .` · `uv run pyright` |
| Start core infra (Postgres + Redis) | `docker compose --env-file .env -f infra/docker-compose.yml up -d` |
| Add Qdrant / Phoenix / RabbitMQ | add `--profile qdrant` / `--profile observability` / `--profile messaging` |
| Local models | `ollama list` · `ollama run qwen3:4b` · API at `http://localhost:11434` |
| Check the whole environment | `uv run python scripts/verify-env.py` |

## .NET ↔ Python cheat sheet

| .NET | Python equivalent used here |
| --- | --- |
| `dotnet` CLI + NuGet + lock file | `uv` + PyPI + `uv.lock` |
| `.sln` / central package management | uv workspace (root `pyproject.toml`) |
| Minimal APIs / controllers | FastAPI |
| records + FluentValidation | Pydantic models + validators |
| `IOptions<T>` + appsettings | `pydantic-settings` + `.env` |
| `Task` / `async`-`await` | `asyncio` coroutines / `async`-`await` |
| `HttpClient` + Polly | `httpx.AsyncClient` + `tenacity` |
| xUnit + Moq | pytest + fixtures + `respx` |
| Roslyn analyzers + nullable | ruff + pyright (strict) |
