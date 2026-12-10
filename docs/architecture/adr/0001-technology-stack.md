# ADR-0001: Technology stack & local environment

- **Status:** Accepted (providers confirmed: OpenAI + Anthropic; environment installed 2026-12-10)
- **Date:** 2026-12-10

## Context

- Goal: job-market-relevant AI engineering skills, with .NET and Python working together.
- Machine: i7-8550U, 16 GB RAM, **no NVIDIA GPU**, Docker Desktop (WSL2, ~7.7 GB cap), .NET 10 SDK, no Python.
- The AI ecosystem (agents, evaluation, RAG tooling, fine-tuning) is Python-first. Enterprise backends (where you'll integrate) are often .NET/Java.

## Decisions

### 1. Python 3.12 managed by `uv`
`uv` installs Python itself, creates venvs, and locks dependencies (`uv.lock`), comparable to the `dotnet` CLI plus a NuGet lockfile.
*Alternatives:* pip + venv (manual, no lockfile), Poetry (slower; uv has become the default for new projects), conda (only needed for heavy native/GPU stacks).
Tooling: **ruff** (lint + format ≈ analyzers + dotnet format), **pyright strict** (≈ nullable + warnings-as-errors), **pytest**.

### 2. Python owns AI logic; .NET owns business integration and the edge
- Python: model calls, retrieval, agents, evals. The libraries ship there first.
- .NET: gateway (YARP), auth, business APIs, workers you'd find in a real enterprise, MCP servers wrapping .NET systems.
- Boundary: HTTP/JSON + SSE for streaming (OpenAPI contracts); RabbitMQ for async events. gRPC is evaluated in A04 rather than assumed.
*Alternative:* all-.NET with Semantic Kernel / Microsoft.Extensions.AI. Viable in production, but you'd be cut off from most of the ecosystem the job market expects you to know. We still build a .NET agent in A10 so you can judge it.

### 3. Model access: our own thin interface over official SDKs, no LiteLLM/LangChain at first
You learn the real wire protocols (messages, tool calls, streaming deltas, usage). A tiny abstraction (`llmkit`) gives provider independence. LiteLLM is a valid shortcut later.

**Providers:**
- **Local: Ollama installed natively on Windows**, not in Docker. Reason: Docker's ~7.7 GB memory cap would be shared with Postgres/Redis/Qdrant; native Ollama can use the full 16 GB. With no GPU, use 1–4B models for interactive work (e.g. `qwen3:4b`, `llama3.2:3b`, `gemma3:1b`) and `nomic-embed-text` for embeddings. Expect roughly 5–15 tokens/s on this CPU.
- **Commercial: OpenAI and Anthropic, both** (decided 2026-12-10). Needed because small local models are unreliable at tool calling and agentic tasks; you must see what strong models do. Expected spend if you mostly use small/cheap models: low tens of USD over 8 weeks. Set a hard monthly limit in the provider console.

### 4. PostgreSQL + pgvector as the primary vector store; Qdrant as comparison
One database for relational data, chat history, vectors and full-text search (hybrid search in one SQL query). You already know Postgres-class operations; the image is already pulled.
*Alternatives:* Qdrant (purpose-built, richer filtering/quantization; used in A06 for comparison), Elasticsearch/OpenSearch (you know it; good hybrid search, heavier), Azure AI Search (managed; out of scope locally).

### 5. Agents: from scratch → LangGraph → others for comparison
Build the loop yourself first (A08–A09), then LangGraph (explicit state graph, checkpointers, interrupts, the strongest fit for durable/HITL workflows), then compare with OpenAI Agents SDK and Microsoft Agent Framework / Semantic Kernel. LangChain is used only where it adds value (loaders, integrations), not as the core abstraction.

### 6. Observability: OpenTelemetry + Arize Phoenix
Phoenix runs as a single light container and accepts OTLP; it fits your existing OTel knowledge and the 8 GB Docker budget. Langfuse is the common alternative (needs Postgres + ClickHouse, heavier locally). Seq image is already present for .NET structured logs.

### 7. Infrastructure via Docker Compose, Kubernetes in Week 7–8
Shared `infra/docker-compose.yml`: postgres(pgvector), redis, then rabbitmq, qdrant, phoenix added when needed. Named volumes, healthchecks, `.env` for secrets (never committed).

### 8. Repository
A dedicated public repository, `ai-engineering-journey`, separate from earlier projects. One uv workspace (root `pyproject.toml`) with members under `experiments/` and `packages/`; projects add their Python services as members as they are built. Personal assessments and mentor reviews stay local (git-ignored).

## Consequences
- No local GPU work: LoRA labs (A18) run on free Colab/Kaggle GPUs; quantization labs run on CPU (which is actually a good place to feel the trade-offs).
- A commercial API key is a prerequisite from Day 2.
- Two languages to maintain; this is intentional and mirrors real teams.
