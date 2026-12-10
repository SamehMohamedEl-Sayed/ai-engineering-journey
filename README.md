<div align="center">

# 🧠 AI Engineering Journey

### From Senior .NET Engineer to AI Engineer in 8 weeks, in public

**LLM internals · LLM application engineering · RAG · AI agents · MCP · multi-agent systems · production AI**

![Python](https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white)
![.NET](https://img.shields.io/badge/.NET-10-512BD4?logo=dotnet&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?logo=fastapi&logoColor=white)
![LangGraph](https://img.shields.io/badge/LangGraph-1C3C3C?logo=langchain&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/pgvector-PostgreSQL_16-4169E1?logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white)
![MCP](https://img.shields.io/badge/MCP-Model_Context_Protocol-black)
![License](https://img.shields.io/badge/license-MIT-green)

![Status](https://img.shields.io/badge/status-Week_1_starting-blue)
![Progress](https://img.shields.io/badge/assignments-0%2F19-lightgrey)
![Projects](https://img.shields.io/badge/projects-0%2F5-lightgrey)

[Roadmap](AI-ENGINEERING-ROADMAP.md) · [Progress](AI-ENGINEERING-PROGRESS.md) · [Tutorials](tutorials) · [Decisions](AI-ENGINEERING-DECISIONS.md) · [Resources](AI-ENGINEERING-RESOURCES.md) · [Interactive guide](AI-ENGINEERING-GUIDE.html)

</div>

---

## 📌 Contents

- [Why this repository](#-why-this-repository)
- [Background](#-background)
- [The 8-week roadmap](#️-the-8-week-roadmap)
- [Projects](#️-projects)
- [Architecture](#-architecture)
- [Technology stack](#-technology-stack)
- [Milestones](#-milestones)
- [Key decisions & lessons learned](#-key-decisions--lessons-learned)
- [Run it locally](#-run-it-locally)
- [Repository structure](#-repository-structure)
- [Future improvements](#-future-improvements)

## 🎯 Why this repository

Calling an LLM API is easy. **Engineering** reliable AI products is not: measured retrieval quality,
agents that stay within budgets and permissions, traces that explain a wrong answer, evals that
block a bad prompt in CI.

This repository documents an intensive 8-week program to build those skills. It is **real code, built
progressively**, with the architecture decisions, failure scenarios and lessons that come with it.
Every project combines **Python** (where the AI ecosystem lives) with **.NET** (where many enterprise
systems live), and shows how the two work together.

> 🧭 Following a similar path? The [roadmap](AI-ENGINEERING-ROADMAP.md), [reading list](resources/recommended-reading.md)
> and the [interactive guide](AI-ENGINEERING-GUIDE.html) (download and open it in a browser) are written to be reusable.

## 👤 Background

Senior .NET engineer with **12+ years** building distributed systems: C#, ASP.NET Core, microservices,
Clean Architecture & DDD, RabbitMQ, Redis, SQL Server, EF Core, Docker, Kubernetes, Elasticsearch,
observability and CI/CD.

| Starting point | Target |
| --- | --- |
| Production .NET microservices | AI services integrated into .NET systems |
| Distributed-systems patterns (sagas, outbox, retries) | Agentic workflows with durable state and human approval |
| Search & data (SQL, Elasticsearch) | Embeddings, vector search, hybrid retrieval, reranking |
| Observability & CI/CD | LLM tracing, evaluation pipelines, eval-gated releases |
| | **Roles:** AI Engineer · Agentic AI Engineer · AI Solutions Architect |

## 🗺️ The 8-week roadmap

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

Full detail, including every three-day assignment with acceptance criteria: **[AI-ENGINEERING-ROADMAP.md](AI-ENGINEERING-ROADMAP.md)**.

## 🏗️ Projects

Each project builds on the previous one and is published when it works, with tests and setup instructions.

| # | Project | Business problem | Highlights | Status |
| :-: | --- | --- | --- | :-: |
| 1 | [AI Chat API](projects/01-ai-chat-api) | Internal support assistant API | SSE streaming · structured outputs · tool calling · token budgets · .NET BFF | 🗓️ Week 2 |
| 2 | [Enterprise RAG](projects/02-enterprise-rag) | Answer questions over company documents with citations | Ingestion via RabbitMQ · hybrid search (pgvector + FTS) · reranking · ACLs · Ragas evals | 🗓️ Week 3 |
| 3 | [Custom AI Agent](projects/03-custom-ai-agent) | Ops assistant over orders DB and APIs | Loop from scratch vs LangGraph · memory · checkpoints · MCP (Python + C#) | 🗓️ Weeks 4–5 |
| 4 | [Multi-Agent System](projects/04-multi-agent-system) | Customer-claim processing | Supervisor + specialists · human approval via .NET API · failure injection | 🗓️ Weeks 5–6 |
| 5 | [Enterprise AI Platform](projects/05-enterprise-ai-platform) | Run it all in production | YARP gateway · guardrails · semantic cache · OTel + Phoenix · eval-gated CI/CD · k8s | 🗓️ Weeks 6–8 |

## 🧩 Architecture

Target architecture that the five projects converge on:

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

## 🧰 Technology stack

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

Why these choices (and what was rejected): [ADR-0001](docs/architecture/adr/0001-technology-stack.md).

## 🏁 Milestones

- [x] Environment: uv, Python 3.12, Ollama + local models, Postgres/pgvector, Redis (Dec 10)
- [ ] Week 1: LLM internals lab & `llmkit` library
- [ ] Week 2: P1 AI Chat API
- [ ] Week 3: P2 Enterprise RAG with eval report
- [ ] Week 4: agent from scratch + LangGraph comparison
- [ ] Week 5: P3 Custom Agent + MCP servers
- [ ] Week 6: P4 Multi-Agent System
- [ ] Week 7: production hardening (security, guardrails, cost)
- [ ] Week 8: P5 platform on Kubernetes · fine-tuning & quantization labs

Live status: [AI-ENGINEERING-PROGRESS.md](AI-ENGINEERING-PROGRESS.md).

## 💡 Key decisions & lessons learned

| Decision | Reasoning |
| --- | --- |
| Python for AI logic, .NET at the edge and for business integration | Each runtime does what its ecosystem is best at; mirrors real enterprise teams |
| Own thin LLM client before any framework | Learn the wire protocols (messages, tool calls, streaming deltas, usage) first |
| Postgres + pgvector before a dedicated vector DB | One system for relational data, vectors and full-text search; Qdrant benchmarked as an alternative |
| Agents built from scratch before LangGraph | Understand the loop, then judge what a framework adds |
| Ollama native, data services in Docker | Docker Desktop's memory cap shouldn't be shared with model weights |

All decisions: [AI-ENGINEERING-DECISIONS.md](AI-ENGINEERING-DECISIONS.md). Lessons learned are added
per project and in [docs/learning-notes](docs/learning-notes) as the program progresses.

## 🚀 Run it locally

**Prerequisites:** Windows/macOS/Linux, Docker Desktop, [uv](https://docs.astral.sh/uv/), [Ollama](https://ollama.com), .NET 10 SDK.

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

On macOS/Linux, install `uv` and Ollama with their official installers, then run steps 4–6.
Each project folder has its own run instructions.

## 📁 Repository structure

```text
ai-engineering-journey/
├── README.md                       you are here
├── AI-ENGINEERING-ROADMAP.md       the 8-week plan and every 3-day assignment
├── AI-ENGINEERING-PROGRESS.md      live progress tracker
├── AI-ENGINEERING-DECISIONS.md     ADR index + decision log
├── AI-ENGINEERING-RESOURCES.md     resources + .NET ↔ Python cheat sheet
├── AI-ENGINEERING-GUIDE.html       interactive visual guide (open in a browser)
├── docs/
│   ├── architecture/adr/           architecture decision records
│   ├── concepts/                   concept explainers for .NET engineers
│   ├── diagrams/                   Mermaid diagram sources
│   └── learning-notes/             day-by-day notes
├── tutorials/                      per-session quick-start guides (what to do next)
├── projects/                       the five portfolio projects (Python + .NET)
├── experiments/                    focused experiments with measured results
├── packages/                       shared Python libraries (e.g. llmkit)
├── infra/                          Docker Compose stack
├── scripts/                        setup and verification scripts
└── resources/recommended-reading.md
```

## 🔭 Future improvements

- Reinforcement fine-tuning / DPO on a narrow task
- Agent evaluation at scale with simulated users
- Realtime voice agents
- Cloud deployment (Azure Container Apps / AKS) with managed secrets
- Agent-to-agent protocols beyond MCP

---

<div align="center">

**Built in public, one assignment at a time.** Feedback and suggestions are welcome via issues.

Licensed under the [MIT License](LICENSE).

</div>
