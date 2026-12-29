# AI Engineering Journey

[![checks](https://github.com/SamehMohamedEl-Sayed/ai-engineering-journey/actions/workflows/checks.yaml/badge.svg)](https://github.com/SamehMohamedEl-Sayed/ai-engineering-journey/actions/workflows/checks.yaml)
![Python 3.12](https://img.shields.io/badge/Python-3.12-3776AB)
![.NET 10](https://img.shields.io/badge/.NET-10-512BD4)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

An 8-week program that takes a .NET backend engineer into AI engineering. It covers
how language models work, retrieval (RAG), agents, the Model Context Protocol (MCP),
evaluation and running AI services in production.

Python is used where the AI libraries are, and .NET where the business systems are.
Each project has to show the two working together.

[Roadmap](AI-ENGINEERING-ROADMAP.md) | [Progress](AI-ENGINEERING-PROGRESS.md) | [Tutorials](tutorials) | [Decisions](AI-ENGINEERING-DECISIONS.md) | [Resources](AI-ENGINEERING-RESOURCES.md)

## Status

The plan, tutorials and local environment are ready. None of the five projects is
built yet. Each one is published here when it works, with tests and setup steps, and
[the progress tracker](AI-ENGINEERING-PROGRESS.md) shows where things stand.

## Starting point

Senior .NET engineer with 10+ years in backend and distributed systems.

| Already used in .NET | Applied here to |
| --- | --- |
| Sagas, outbox and retries | Agent workflows with durable state and human approval |
| SQL and Elasticsearch | Embeddings, vector search, hybrid retrieval and reranking |
| Logging, metrics and CI/CD | Model call tracing, evaluation pipelines and release gates |

## Roadmap

```mermaid
gantt
    title 8-week AI Engineering program (Dec 11 2026 → Feb 4 2027)
    dateFormat YYYY-MM-DD
    axisFormat %b %d
    section Foundations
    LLM internals & Python            :w1, 2026-12-11, 7d
    section LLM apps
    P1 AI Chat API                    :w2, after w1, 7d
    section RAG
    P2 Enterprise RAG                 :w3, after w2, 7d
    section Agents
    Agents from scratch → LangGraph   :w4, after w3, 7d
    P3 Custom agent + MCP             :w5, after w4, 7d
    P4 Multi-agent + HITL             :w6, after w5, 7d
    section Production
    Security, guardrails, cost        :w7, after w6, 7d
    P5 Platform + advanced + portfolio:w8, after w7, 7d
```

| Week | Focus | Outcome |
| :-: | --- | --- |
| 1 | How LLMs work · Python for .NET engineers | Tokenization/sampling lab · `llmkit` async client library |
| 2 | LLM application engineering | **P1 AI Chat API**: streaming, structured output, tools, cost control, .NET client |
| 3 | Retrieval-Augmented Generation | **P2 Enterprise RAG**: hybrid search, reranking, citations, eval report |
| 4 | Agents I | Agent loop from scratch → LangGraph; memory, planning, checkpoints |
| 5 | Agents II | **P3 Custom Agent**; MCP servers in Python and C#; permission model |
| 6 | Multi-agent · observability | **P4 Multi-Agent System** with human-in-the-loop; OpenTelemetry tracing |
| 7 | Production AI | Guardrails, red-teaming, caching, model routing, CI eval gates |
| 8 | Deployment · advanced · portfolio | **P5** on Kubernetes; LoRA & quantization labs |

The [full roadmap](AI-ENGINEERING-ROADMAP.md) lists every assignment with its
acceptance criteria.

## Projects

| # | Project | Business problem | Highlights | Status |
| :-: | --- | --- | --- | :-: |
| 1 | [AI Chat API](projects/01-ai-chat-api) | Internal support assistant API | SSE streaming · structured outputs · tool calling · token budgets · .NET BFF | Planned, week 2 |
| 2 | [Enterprise RAG](projects/02-enterprise-rag) | Answer questions over company documents with citations | Ingestion via RabbitMQ · hybrid search (pgvector + FTS) · reranking · ACLs · Ragas evals | Planned, week 3 |
| 3 | [Custom AI Agent](projects/03-custom-ai-agent) | Ops assistant over orders DB and APIs | Loop from scratch vs LangGraph · memory · checkpoints · MCP (Python + C#) | Planned, weeks 4–5 |
| 4 | [Multi-Agent System](projects/04-multi-agent-system) | Customer-claim processing | Supervisor + specialists · human approval via .NET API · failure injection | Planned, weeks 5–6 |
| 5 | [Enterprise AI Platform](projects/05-enterprise-ai-platform) | Run it all in production | YARP gateway · guardrails · semantic cache · OTel + Phoenix · eval-gated CI/CD · k8s | Planned, weeks 6–8 |

## Target architecture

This is where the five projects are meant to end up, not what runs today.

```mermaid
flowchart LR
    U[Clients<br/>web · CLI · Claude] --> G

    subgraph NET[".NET"]
        G[YARP gateway<br/>auth · rate limits · routing]
        B[Business APIs<br/>orders · claims · approvals]
        M2[MCP server C#]
    end

    subgraph PY["Python AI services"]
        C[Chat service<br/>FastAPI]
        R[RAG service<br/>hybrid retrieval · rerank]
        A[Agents<br/>LangGraph · HITL]
        M1[MCP server Python]
        GR[Guardrails]
    end

    subgraph MODELS["Models"]
        O[OpenAI]
        AN[Anthropic]
        OL[Ollama · local]
    end

    subgraph DATA["Data & messaging"]
        PG[(Postgres<br/>+ pgvector)]
        RD[(Redis)]
        MQ[[RabbitMQ]]
    end

    G --> C & R & A
    A -- MCP --> M1 & M2
    M2 --> B
    C & R & A --> GR --> O & AN & OL
    R --> PG
    A --> PG
    C --> RD
    B -- events --> MQ --> R

    OT[OpenTelemetry → Phoenix]:::ops
    G -.-> OT
    A -.-> OT
    classDef ops fill:#fde68a,stroke:#b45309,color:#000
```

**How .NET and Python talk:** HTTP/JSON with OpenAPI contracts, Server-Sent Events for token streaming,
RabbitMQ for async work, MCP for agent tools, and W3C trace context so one request is one trace across both runtimes.

## Technology

| Layer | Technologies |
| --- | --- |
| Languages | Python 3.12 (uv, ruff, pyright, pytest) · C# / .NET 10 |
| AI services | FastAPI · Pydantic v2 · httpx · OpenAI SDK · Anthropic SDK |
| Local models | Ollama: `qwen3:4b`, `llama3.2:3b`, `gemma3:1b`, `nomic-embed-text` |
| .NET AI | Microsoft.Extensions.AI · Semantic Kernel / Microsoft Agent Framework · MCP C# SDK · YARP |
| Agents | From scratch → LangGraph · OpenAI Agents SDK (comparison) · MCP |
| Retrieval | PostgreSQL 16 + pgvector (HNSW) · Postgres full-text search · Qdrant · cross-encoder rerankers |
| Messaging & cache | RabbitMQ · Redis |
| Quality & ops | OpenTelemetry · Arize Phoenix · Ragas · pytest evals · Presidio · k6 |
| Delivery | Docker Compose · Kubernetes · GitHub Actions |

[ADR-0001](docs/architecture/adr/0001-technology-stack.md) records why these were
chosen and what was rejected.

## Main decisions

| Decision | Reasoning |
| --- | --- |
| Python for AI logic, .NET at the edge and for business integration | Each runtime does what its ecosystem is best at; mirrors real enterprise teams |
| Own thin LLM client before any framework | Learn the wire protocols (messages, tool calls, streaming deltas, usage) first |
| Postgres + pgvector before a dedicated vector DB | One system for relational data, vectors and full-text search; Qdrant benchmarked as an alternative |
| Agents built from scratch before LangGraph | Understand the loop, then judge what a framework adds |
| Ollama native, data services in Docker | Docker Desktop's memory cap shouldn't be shared with model weights |

## Run it locally

You need Docker, [uv](https://docs.astral.sh/uv/), [Ollama](https://ollama.com) and
the .NET 10 SDK.

```powershell
# 1. Clone
git clone https://github.com/SamehMohamedEl-Sayed/ai-engineering-journey.git
cd ai-engineering-journey

# 2. Configure (fill in API keys and choose passwords)
Copy-Item .env.example .env

# 3. Toolchain + local models (Windows; idempotent)
./scripts/setup-dev-env.ps1

# 4. Python dependencies (one shared workspace venv)
uv sync

# 5. Infrastructure: Postgres + pgvector, Redis
docker compose --env-file .env -f infra/docker-compose.yml up -d

# 6. Verify everything
uv run python scripts/verify-env.py
```

On macOS or Linux, install uv and Ollama with their own installers and skip step 3.

## Repository layout

```text
tutorials/      Step-by-step guides for each session
projects/       The five projects (Python and .NET)
experiments/    Small experiments with measured results
packages/       Shared Python libraries
docs/           Decisions, concepts, diagrams and notes
infra/          Docker Compose for PostgreSQL with pgvector, and Redis
scripts/        Setup and verification
```

[AI-ENGINEERING-GUIDE.html](AI-ENGINEERING-GUIDE.html) is an interactive version of
the plan. Download it and open it in a browser.

## Related work

[AIAgent](https://github.com/SamehMohamedEl-Sayed/AIAgent) is a separate agent
platform written entirely in .NET.

## License

[MIT](LICENSE)
