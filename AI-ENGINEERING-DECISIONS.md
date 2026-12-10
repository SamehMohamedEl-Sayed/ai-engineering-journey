# AI Engineering: Architecture Decisions

Significant decisions are written as ADRs in [`docs/architecture/adr/`](docs/architecture/adr).
Each one records the context, the options considered, the choice and its consequences, so
the reasoning can be challenged later (and discussed in interviews).

## ADR index

| ADR | Title | Status | Date |
| --- | --- | --- | --- |
| [0001](docs/architecture/adr/0001-technology-stack.md) | Technology stack & local environment | Accepted | 2026-12-10 |

Planned ADRs (written when the decision is made, with data):

| When | Decision |
| --- | --- |
| A04 | Conversation-history strategy (window vs token budget vs rolling summary) |
| A04 | .NET ↔ Python boundary: HTTP/SSE vs gRPC |
| A06 | pgvector vs Qdrant for this workload |
| A10 | Agent from scratch vs LangGraph vs .NET agent framework |
| A11 | Agent permission model and MCP transport |
| A16 | Caching strategy (prompt cache vs semantic cache) and model routing |
| A18 | When to fine-tune vs RAG vs prompt |

## Decision log

Smaller decisions that don't need a full ADR.

| Date | Decision | Why |
| --- | --- | --- |
| 2026-12-10 | Use both OpenAI and Anthropic, plus local Ollama | Compare vendor APIs; design a provider-agnostic abstraction from real differences |
| 2026-12-10 | Ollama installed natively, not in Docker | Docker Desktop memory cap (~7.7 GB) would be shared with data services |
| 2026-12-10 | One uv workspace with a single `.venv` and `uv.lock` | Like one `.sln` + central package management: consistent versions across experiments |
| 2026-12-10 | Infra bound to `127.0.0.1`, optional services behind Compose profiles | No accidental LAN exposure; start only what a week needs |
| 2026-12-10 | Public portfolio repo `ai-engineering-journey`; personal assessments and reviews stay local (git-ignored) | Share the engineering, not private records |
