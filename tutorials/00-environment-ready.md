# 00 · Environment ready: daily routine & commands

Everything is installed and verified (2026-12-10). This page is your cheat sheet.

## ⚡ Start of every session (2 minutes)

Open a PowerShell terminal in the repo folder:

```powershell
cd C:\Data\AI\AI-Engineering
docker compose --env-file .env -f infra/docker-compose.yml up -d     # Postgres + Redis
uv run python scripts/verify-env.py                                   # everything green?
code .                                                                # VS Code
```

Ollama starts with Windows (tray icon). If `verify-env` says Ollama is down: start the **Ollama** app from the Start menu.

## 🛑 End of every session

```powershell
git status                      # what changed?
docker compose --env-file .env -f infra/docker-compose.yml stop      # optional: free RAM
```

`stop` keeps all data. **Never** run `down -v` unless you want to wipe the databases.

## What you have

| Tool | Use it for | Try it |
| --- | --- | --- |
| `uv` | Python deps & running code | `uv run python -c "print('hi')"` |
| Python 3.12 | Only through `uv run` (no global python needed) | `uv run python --version` |
| Ollama | Local models on CPU (~5–10 tokens/s here) | `ollama run llama3.2:3b "hello"` |
| Postgres + pgvector | Data, vectors, full-text search | `docker exec -it ai-eng-postgres psql -U ai -d ai_engineering` |
| Redis | Cache, budgets, memory | `docker exec -it ai-eng-redis redis-cli ping` |
| GitHub CLI | Repo operations | `gh repo view --web` |

Local models: `qwen3:4b` (best quality, slowest), `llama3.2:3b` (balanced), `gemma3:1b` (fast, for quick tests), `nomic-embed-text` (embeddings).

## Python in 60 seconds (for a .NET brain)

| You want | .NET | Here |
| --- | --- | --- |
| Restore packages | `dotnet restore` | `uv sync` |
| Add a package | `dotnet add package X` | `uv add X --package llm-internals` (to that project) |
| Run | `dotnet run` | `uv run python -m llm_internals.tokenizer_explorer` |
| Test | `dotnet test` | `uv run pytest` |
| Lint / format | analyzers / `dotnet format` | `uv run ruff check .` / `uv run ruff format .` |
| Type check | nullable warnings | `uv run pyright` |

## 🔑 One-time: API keys (needed from Day 2)

1. Create keys at platform.openai.com and console.anthropic.com.
2. **Set a monthly spend limit** in both consoles ($20–30 is plenty).
3. Open `.env` in VS Code and fill `OPENAI_API_KEY=` and `ANTHROPIC_API_KEY=`.
4. Run `uv run python scripts/verify-env.py`; both keys should show `set`.

Never paste keys into chat, code, or commits. `.env` is git-ignored.

## 🧯 Troubleshooting

| Symptom | Fix |
| --- | --- |
| `uv` / `gh` not found | Open a **new** terminal (PATH was updated after install) |
| Ollama "connection refused" | Start the Ollama app; wait ~30 s on first start |
| Port 5432 busy | Another Postgres is running: `docker ps`, stop the other one |
| Model is very slow | Close other apps; use `gemma3:1b` for quick experiments |
| VS Code picks the wrong Python | Ctrl+Shift+P → *Python: Select Interpreter* → `.venv` |
