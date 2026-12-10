# P1 · AI Chat API

> **Status:** 🗓️ planned for Week 2 (A03–A04). Code is published here when it works, with tests and setup instructions.

## Business problem

An internal support assistant API: multi-turn chat with history, token streaming, typed (structured) outputs and tool calling, consumable by existing .NET applications.

## Planned technology

FastAPI · Pydantic · SQLAlchemy 2 (async) · Postgres · Redis · OpenAI/Anthropic/Ollama via llmkit · ASP.NET Core BFF · Testcontainers

## Acceptance criteria

- Streaming over SSE survives client disconnects without corrupting history
- Structured outputs validated and retried, then failed with typed errors
- 200-turn conversations stay inside a token budget
- Provider 429s handled with backoff; per-user budgets in Redis
- .NET client streams a real response in an integration test

## Contents (when published)

- Architecture diagram and decisions
- Source code (Python and .NET) with unit and integration tests
- `docker compose` setup and run instructions
- Failure scenarios tested, technical challenges and how they were solved

See the [roadmap](../../AI-ENGINEERING-ROADMAP.md) for the detailed assignments.
