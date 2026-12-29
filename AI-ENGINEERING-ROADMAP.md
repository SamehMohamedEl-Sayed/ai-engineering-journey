# AI Engineering: 8-Week Roadmap

> The plan: phases, projects, weekly milestones and every three-day assignment.
>
> | Companion file | Purpose |
> | --- | --- |
> | [AI-ENGINEERING-PROGRESS.md](AI-ENGINEERING-PROGRESS.md) | Live tracker: assignments, milestones, proficiency, gaps, next steps |
> | [AI-ENGINEERING-DECISIONS.md](AI-ENGINEERING-DECISIONS.md) | Architecture decisions (ADR index) and decision log |
> | [AI-ENGINEERING-RESOURCES.md](AI-ENGINEERING-RESOURCES.md) | Reading list and references per phase |
> | [tutorials/](tutorials) | Per-session quick-starts: exactly what to do in the next session |
> | [AI-ENGINEERING-GUIDE.html](AI-ENGINEERING-GUIDE.html) | Interactive visual dashboard (open in a browser). Its `PLAN` data mirrors sections 3–5 here and changes together with this file |

| Field | Value |
| --- | --- |
| Learner | Senior .NET engineer, 10+ years (C#, .NET, microservices, DDD, Kubernetes) |
| Program start date (Day 1) | **2026-12-11** |
| Program end date (Day 56) | 2027-02-04 |
| Time budget assumed | ~4–5 focused hours/day. If it's lower, we stretch, not skip. |
| Split target | 30% theory · 60% building · 10% review/testing/improving |

---

## 1. Development environment

Constraints that shape the plan:

| Item | Value | Implication |
| --- | --- | --- |
| OS | Windows 11 | Python on Windows; containers via Docker Desktop + WSL2 |
| CPU / RAM | 4-core laptop CPU · 16 GB | Local LLMs limited to ~1–4B params at usable speed |
| GPU | None (no CUDA) | No local fine-tuning or GPU inference; LoRA labs run on free Colab/Kaggle GPUs |
| Docker | Docker Desktop, ~7.7 GB memory cap | Data services in Docker; Ollama runs natively (ADR-0001) |
| LLM providers | **OpenAI + Anthropic** (cloud), **Ollama** (local) | Keys only in `.env` (git-ignored); monthly spend limits set in both consoles |

Installed and verified (2026-12-10) with [`scripts/setup-dev-env.ps1`](scripts/setup-dev-env.ps1):

| Tool | Version | Notes |
| --- | --- | --- |
| uv | 0.13 | Python + dependency manager (`uv sync`, `uv run`) |
| Python | 3.12.16 | Managed by uv; one shared `.venv` for the workspace |
| Ollama (native) | 0.40 | `qwen3:4b`, `llama3.2:3b`, `gemma3:1b`, `nomic-embed-text` |
| PostgreSQL + pgvector | 16 + 0.8.6 | `infra/docker-compose.yml` (core), `pg_trgm` enabled |
| Redis | 7 | `infra/docker-compose.yml` (core) |
| Qdrant, Phoenix, RabbitMQ | images pulled | Compose profiles `qdrant`, `observability`, `messaging` |
| .NET SDK | 10.0 | Plus Node 24, Git, VS Code (Python, Pylance, Ruff, Jupyter extensions), kubectl, GitHub CLI |

Check everything at any time: `uv run python scripts/verify-env.py`.

---

## 2. Technology stack (summary; full reasoning in `docs/architecture/adr/0001-technology-stack.md`)

| Concern | Choice | Why |
| --- | --- | --- |
| Python toolchain | Python 3.12 + **uv**, ruff, pyright, pytest | uv ≈ `dotnet` CLI + NuGet lockfile; fast and reproducible |
| AI service framework | **FastAPI** + Pydantic v2 + httpx (async) | The de facto Python AI API stack; Pydantic ≈ records + FluentValidation |
| LLM access | Official **OpenAI** and/or **Anthropic** SDKs behind our own thin interface; **Ollama** for local | Learn raw protocols first; no lock-in |
| .NET AI | **Microsoft.Extensions.AI**, Semantic Kernel / Microsoft Agent Framework, ModelContextProtocol C# SDK | The .NET ecosystem's AI abstractions |
| Vector store | **PostgreSQL + pgvector** (primary), **Qdrant** (comparison in Week 3) | You know SQL; hybrid search with Postgres FTS; one less system to run |
| Cache / memory | Redis | Semantic cache, rate limits, short-term memory |
| Messaging | RabbitMQ | Async ingestion; .NET ↔ Python events |
| Agents | From scratch first → **LangGraph** → OpenAI Agents SDK / Semantic Kernel for comparison | Understand the loop before the framework |
| Protocols | **MCP** (Python + C# servers) | Industry-standard tool interface |
| Observability | OpenTelemetry (GenAI semantic conventions) + **Arize Phoenix** (light, single container); Langfuse as alternative | Fits your existing OTel/tracing knowledge |
| Evaluation | pytest-based evals + LLM-as-judge; Ragas/DeepEval for RAG | Evals are AI's unit tests |
| Deployment | Docker Compose → Kubernetes (Docker Desktop k8s) + GitHub Actions | Builds on what you know |

---

## 3. The five projects

All projects live in this repo under `projects/`. Each one builds on the previous.

| # | Project | Business problem | Python | .NET | Weeks |
| --- | --- | --- | --- | --- | --- |
| P1 | **AI Chat API** | Internal support assistant API: chat with history, streaming, typed outputs | FastAPI LLM service: providers, SSE streaming, structured output, tool calls | ASP.NET Core BFF consuming the SSE stream with a typed client | 2 |
| P2 | **Enterprise RAG Assistant** | Employees ask questions over policy/technical PDFs and get answers with citations | Ingestion worker, chunking, hybrid retrieval, reranking, eval suite | Document upload API publishing ingestion events to RabbitMQ | 2–3 |
| P3 | **Custom AI Agent** | "Ops assistant" that queries an orders DB, calls REST APIs, remembers context, runs multi-step tasks | Agent from scratch → LangGraph version; MCP server | C# MCP server exposing existing .NET business APIs as tools | 4–5 |
| P4 | **Multi-Agent System** | Customer-claim processing: triage → research (RAG) → policy check → draft → human approval | LangGraph supervisor + specialists, HITL, durable state | Approval workflow API + UI hook (.NET) | 5–6 |
| P5 | **Production AI Platform** | Combine P1–P4 behind one gateway, production-grade | Services hardened: evals in CI, guardrails, caching, tracing | .NET gateway (YARP) for auth, rate limit, routing; optional integration with an existing .NET agent platform | 6–8 |

---

## 4. Weekly milestones

| Week | Days | Phase focus | Milestone (must be true at week's end) |
| --- | --- | --- | --- |
| 1 | 1–7 | P1 Foundations + P2 Python | You can explain token→logit→sample end to end; `llmkit` async client library tested; local + cloud models both callable |
| 2 | 8–14 | P3 LLM app engineering | **P1 AI Chat API** done: streaming, history, structured output, tools, retries, cost tracking, .NET client |
| 3 | 15–21 | P4 RAG | **P2 RAG Assistant** done: hybrid search, reranking, citations, measured retrieval quality |
| 4 | 22–28 | P5 Agents I | Agent loop from scratch with tools, memory, planning; same agent in LangGraph; written comparison |
| 5 | 29–35 | P5 Agents II | **P3 Custom Agent** done; MCP servers in Python + C#; agent permission model; multi-agent design started |
| 6 | 36–42 | P5 Agents III + P6 Prod I | **P4 Multi-Agent** done with HITL; tracing + eval pipeline running |
| 7 | 43–49 | P6 Prod II | Guardrails, red-teaming, caching, cost/latency work; **P5** stack in Compose + CI |
| 8 | 50–56 | P7 Advanced + portfolio | P5 on k8s; quantization/LoRA labs; portfolio and interview readiness |

---

## 5. Three-day assignments

Each assignment's days follow the same rhythm: **Day 1 concepts + guided build ·
Day 2 independent build · Day 3 tests, failure scenarios, submission & review.**
An assignment counts as complete only when its acceptance criteria pass and the
review is done. Full specs are written to `assignments/Axx-*.md` when each one
starts, so they can adapt to how the previous one went.

### A01 · Days 1–3 · Environment & how LLMs really work
- **Objectives:** working toolchain; precise mental model of tokenization, embeddings, attention, the transformer forward pass, KV cache, sampling.
- **Reading:** Jay Alammar "The Illustrated Transformer"; Andrej Karpathy "Intro to LLMs" (1h talk); OpenAI tokenizer docs; Ollama API docs.
- **Build:** install uv/Python/Ollama; `infra/docker-compose.yml` (Postgres+pgvector, Redis); `experiments/llm-internals`: tokenizer explorer (tiktoken vs. a Llama tokenizer), sampling lab (temperature/top-p/top-k/seed sweeps with logprobs), local-vs-cloud comparison (latency, tokens/s, quality on 10 prompts).
- **Deliverables:** lab code + `experiments/llm-internals/FINDINGS.md`.
- **Acceptance:** you can explain, without notes, why temperature 0 is still not fully deterministic, why context length costs O(n²) in attention and how the KV cache changes inference cost; report includes measured numbers.
- **Challenge:** compute next-token probabilities manually from logprobs and reproduce top-p filtering in 20 lines of Python.

### A02 · Days 4–6 · Python for .NET engineers
- **Objectives:** idiomatic typed async Python; Pydantic; packaging; testing.
- **Reading:** FastAPI tutorial (first half); Pydantic v2 docs "Models" and "Validators"; Python `asyncio` docs (tasks, gather, TaskGroup, cancellation).
- **Build:** `packages/llmkit`: provider-agnostic async LLM client (`OpenAI`, `Anthropic`, `Ollama` adapters), Pydantic settings from env, timeouts, retries with jittered backoff (tenacity), token/cost accounting, streaming as `AsyncIterator`.
- **Deliverables:** package + pytest suite (unit with mocked HTTP via respx; one live integration test marked `@pytest.mark.integration`).
- **Acceptance:** `uv run pytest` green; `ruff` + `pyright --strict` clean; concurrent fan-out of 20 requests with a semaphore.
- **Challenge:** a circuit breaker per provider with fallback to the next provider (you've built this in Polly; now build it without a library).

### A03 · Days 7–9 · P1 AI Chat API (part 1)
- **Objectives:** chat API design; SSE streaming; conversation persistence; structured outputs.
- **Reading:** OpenAI "Structured Outputs" + Anthropic "Tool use" docs; MDN Server-Sent Events.
- **Build:** FastAPI service: `POST /conversations`, `POST /conversations/{id}/messages` (streaming + non-streaming), history in Postgres (SQLAlchemy 2 async + Alembic), JSON-schema structured responses validated by Pydantic, prompt templates versioned in code.
- **Deliverables:** service + Dockerfile + compose entry.
- **Acceptance:** client disconnect mid-stream doesn't leak or corrupt history; invalid structured output is retried and then fails with a typed error.
- **Challenge:** resumable streams (client reconnects with `Last-Event-ID`).

### A04 · Days 10–12 · P1 (part 2): tools, context, cost, .NET client
- **Objectives:** function/tool calling; context-window management; rate limits; cost control; .NET ↔ Python interop.
- **Reading:** provider docs on tool calling & parallel tool calls; "Lost in the Middle" paper (abstract + figures).
- **Build:** 2–3 tools (e.g. order lookup, FX rates); history strategies (sliding window, token-budgeted truncation, rolling summary); per-user token budget in Redis; `dotnet/ChatClient`: ASP.NET Core BFF with typed `HttpClient` consuming SSE and re-streaming to its caller; contract via OpenAPI.
- **Deliverables:** P1 complete; ADR on history strategy.
- **Acceptance:** conversation of 200 turns stays within the budget; 429 from provider handled with backoff; .NET integration test (Testcontainers) streams a real response.
- **Challenge:** compare gRPC vs. HTTP/SSE for the .NET↔Python boundary; justify the choice in an ADR.

### A05 · Days 13–15 · P2 RAG (part 1): embeddings & ingestion
- **Objectives:** what embeddings capture; distance metrics; ANN indexes (HNSW vs IVFFlat); parsing and chunking.
- **Reading:** pgvector README (indexing section); Pinecone "Chunking strategies"; MTEB leaderboard (how to read it).
- **Build:** ingestion pipeline: PDF/DOCX parsing (pymupdf / docling), chunkers (fixed, recursive, structure-aware), embeddings (local `nomic-embed-text` + one API model), pgvector schema with metadata; idempotent re-ingestion by content hash. .NET upload API publishes `DocumentUploaded` to RabbitMQ; Python worker consumes.
- **Deliverables:** worker + upload API + 20-document test corpus.
- **Acceptance:** re-ingesting the same file is a no-op; HNSW index used (prove with `EXPLAIN ANALYZE`); poison messages go to a DLQ.
- **Challenge:** benchmark recall vs. latency for HNSW `ef_search` values.

### A06 · Days 16–18 · P2 (part 2): retrieval quality
- **Objectives:** semantic vs. lexical vs. hybrid search; RRF; metadata filtering; reranking; query transformation; citations.
- **Reading:** Anthropic "Contextual Retrieval"; Qdrant hybrid-search docs; Cohere/BGE reranker docs.
- **Build:** hybrid search (pgvector + Postgres FTS, fused with RRF), metadata filters (department, date, ACL), cross-encoder reranker (local `bge-reranker`), answer generation with inline citations mapped to chunk IDs; the same retrieval on **Qdrant** for comparison.
- **Deliverables:** `/ask` endpoint; comparison note pgvector vs. Qdrant.
- **Acceptance:** each answer's citations resolve to real chunks; users never see chunks outside their ACL.
- **Challenge:** HyDE or multi-query rewriting; measure whether it actually helps.

### A07 · Days 19–21 · P2 (part 3): RAG evaluation & hallucination control
- **Objectives:** measure retrieval and generation separately; build a golden dataset; detect unsupported answers.
- **Reading:** Ragas docs (faithfulness, context precision/recall); "Judging LLM-as-a-Judge" paper (sections 1–3).
- **Build:** 50-question golden set (some unanswerable); metrics: recall@k, MRR, faithfulness, answer relevance; "I don't know" policy; eval runner producing a markdown report; tune chunking/top-k by data, not taste.
- **Deliverables:** P2 complete; eval report before/after tuning.
- **Acceptance:** measurable improvement on at least two metrics; unanswerable questions refused ≥ 90%.
- **Challenge:** calibrate the LLM judge against your own labels for 30 items (Cohen's κ).

### A08 · Days 22–24 · Agents from scratch
- **Objectives:** what an agent is (LLM + tools + loop + state + stop condition); ReAct; tool schemas; budgets; error recovery.
- **Reading:** Anthropic "Building effective agents"; ReAct paper (sections 1–3); OpenAI "A practical guide to building agents".
- **Build:** `projects/03-custom-ai-agent` core: loop in ~200 lines, no framework; tool registry from typed Python functions → JSON schema; tools: SQL (read-only, parameterised, row-limited), REST API, RAG search from P2; max-steps/time/token budgets; tool-error feedback into the loop.
- **Review exercise:** read the agent runtime of my earlier .NET agent platform (AgentSystem) and write a 1-page critique: is it an *LLM agent* or a *service orchestrator*? What's missing for agentic behaviour?
- **Acceptance:** agent completes 8/10 scripted multi-step tasks; never exceeds budgets; infinite-loop scenario is detected.
- **Challenge:** parallel tool calls with partial failure.

### A09 · Days 25–27 · Memory, planning, state
- **Objectives:** short-term vs. long-term memory; episodic/semantic memory; plan-and-execute; reflection; state checkpointing.
- **Reading:** "Generative Agents" paper (memory section); LangGraph persistence concepts; MemGPT/Letta overview.
- **Build:** conversation memory with summarisation; long-term memory store (pgvector + structured facts) with write policies; plan-and-execute mode vs. ReAct mode; checkpoint state to Postgres so a crashed run resumes.
- **Acceptance:** kill the process mid-task → resume completes it; memory recall test across sessions passes.
- **Challenge:** memory decay/importance scoring; show why "remember everything" fails.

### A10 · Days 28–30 · Frameworks: LangGraph, Semantic Kernel, build-vs-buy
- **Objectives:** graph-based orchestration; when frameworks pay for themselves.
- **Reading:** LangGraph docs (graphs, state, interrupts, checkpointers); Microsoft Agent Framework / Semantic Kernel agent docs.
- **Build:** re-implement the A08–A09 agent in LangGraph with a checkpointer and a human-approval interrupt on write tools; build a small equivalent agent in .NET (Microsoft.Extensions.AI / Agent Framework).
- **Deliverables:** P3 complete; ADR "scratch vs LangGraph vs .NET agent framework" with code-size, debuggability and testability data.
- **Acceptance:** both implementations pass the same task suite.
- **Challenge:** time-travel debugging: replay from a checkpoint with a modified state.

### A11 · Days 31–33 · MCP & agent security
- **Objectives:** MCP architecture (host/client/server, tools/resources/prompts, transports); least-privilege tools; indirect prompt injection.
- **Reading:** MCP specification (architecture + tools); OWASP Top 10 for LLM Applications; Simon Willison on "the lethal trifecta".
- **Build:** Python MCP server (FastMCP) for the P2 knowledge base; **C# MCP server** wrapping a .NET orders API; connect both to your agent and to Claude Desktop/Code; permission layer (per-tool scopes, user identity propagation, confirmation for side effects); injection test documents in the corpus.
- **Acceptance:** a poisoned document cannot cause a write action without approval; every tool call is audit-logged with user identity.
- **Challenge:** Streamable HTTP transport with OAuth-protected MCP server.

### A12 · Days 34–36 · Multi-agent systems (P4 part 1)
- **Objectives:** supervisor, handoff, orchestrator-worker, parallel fan-out, debate; when multi-agent is worse than one agent.
- **Reading:** Anthropic "How we built our multi-agent research system"; LangGraph multi-agent docs; OpenAI Agents SDK (handoffs, guardrails).
- **Build:** P4 claim-processing system: triage, research (RAG), policy-check, drafting agents under a supervisor; typed inter-agent messages (Pydantic); shared vs. private state.
- **Acceptance:** end-to-end on 10 sample claims; each agent independently testable.
- **Challenge:** implement the same flow with OpenAI Agents SDK handoffs and compare.

### A13 · Days 37–39 · P4 (part 2): HITL, durability, agent evaluation
- **Objectives:** human-in-the-loop design; durable long-running workflows; trajectory evaluation.
- **Reading:** LangGraph human-in-the-loop docs; Temporal "durable execution" concept page (compare with your saga experience).
- **Build:** approval step via .NET approval API (approve/edit/reject resumes the graph); timeouts & escalation; failure injection (tool timeout, bad JSON, agent loop, provider outage); trajectory evals (right tools, right order, cost per task).
- **Deliverables:** P4 complete with failure-scenario test suite.
- **Acceptance:** all injected failures end in a defined state (retry, escalate or fail-safe), never silent corruption.
- **Challenge:** cost-aware routing: cheap model for triage, strong model for drafting; measure quality/cost.

### A14 · Days 40–42 · Observability & evaluation pipelines
- **Objectives:** tracing LLM calls, tools and retrieval; online vs. offline evals; regression gates.
- **Reading:** OpenTelemetry GenAI semantic conventions; Arize Phoenix or Langfuse docs; Hamel Husain "Your AI product needs evals".
- **Build:** OTel instrumentation across .NET and Python (one trace from gateway to LLM call); Phoenix in Compose; dashboards for latency, tokens, cost, error rate; eval suite runs in CI and fails the build on regression.
- **Acceptance:** you can answer "why was this answer wrong?" for a given request ID from traces alone.
- **Challenge:** sample production traces into the golden dataset (data flywheel).

### A15 · Days 43–45 · Security, guardrails, hallucination mitigation
- **Objectives:** threat-model an AI system; input/output guardrails; PII; jailbreaks; grounding checks.
- **Reading:** OWASP LLM Top 10 (full); NIST AI RMF overview; Microsoft "Spotlighting" prompt-injection defense paper.
- **Build:** threat model (STRIDE + LLM-specific) for P5; guardrails: input classification, PII redaction (Presidio), output schema/grounding check, tool-call policy engine; red-team suite of 40 attacks run in CI.
- **Acceptance:** documented attack success rate before/after; no secrets or other tenants' data leak in any test.
- **Challenge:** a "dual LLM" / quarantined-LLM pattern for untrusted content.

### A16 · Days 46–48 · Performance, cost, caching (P5 part 1)
- **Objectives:** latency anatomy (TTFT, tokens/s); prompt caching; semantic caching; model cascades; batching.
- **Reading:** provider prompt-caching docs; "FrugalGPT" paper (abstract + method).
- **Build:** P5 stack: .NET YARP gateway (auth, per-tenant rate limits, routing) in front of P1–P4 services; Redis semantic cache with invalidation; prompt-cache-friendly prompt layout; model router; k6 load test.
- **Acceptance:** p95 latency and cost per request reported before/after; cache never serves across tenants.
- **Challenge:** speculative streaming of a cached answer while verifying freshness.

### A17 · Days 49–51 · P5 (part 2): deployment & CI/CD
- **Objectives:** shipping AI services: images, config, secrets, rollouts, eval-gated releases.
- **Reading:** Kubernetes probes & HPA docs; GitHub Actions environments & secrets docs.
- **Build:** multi-stage images; Helm or Kustomize manifests on Docker Desktop k8s; GitHub Actions: lint → unit → eval gate → build → deploy; secrets via K8s secrets / external secret manager pattern; prompt/model version as deployable config with rollback.
- **Deliverables:** P5 complete and running on local k8s.
- **Acceptance:** a prompt change that lowers eval scores is blocked by CI; rolling update without dropping streams.
- **Challenge:** canary release comparing two prompt versions on live traffic.

### A18 · Days 52–54 · Advanced: fine-tuning, quantization, inference
- **Objectives:** fine-tuning vs. RAG vs. prompting decision; LoRA/QLoRA/PEFT; quantization formats; serving engines; inference optimisations.
- **Reading:** LoRA paper (sections 1, 4); Hugging Face PEFT docs; vLLM "PagedAttention" blog; llama.cpp quantization README.
- **Build:** QLoRA fine-tune of a ~1B model on Colab/Kaggle GPU for a narrow task (e.g. ticket classification JSON) and evaluate against a prompted baseline; quantization lab on your CPU: same model at Q4_K_M / Q5 / Q8 (quality vs. speed vs. RAM); serve the adapter via Ollama.
- **Acceptance:** written decision record with numbers: when would you fine-tune in a real job?
- **Challenge:** distil a large-model task into a small model with synthetic data.

### A19 · Days 55–56 · Portfolio & interview readiness
- **Objectives:** turn the work into a portfolio and prove it in interviews.
- **Reading:** your own ADRs and eval reports.
- **Build:** polish READMEs, architecture diagrams, ADR index; demo GIFs/videos for P2–P5; two mock system-design interviews (e.g. "design an enterprise RAG for 10M docs", "design an agent that can issue refunds safely") plus a deep technical Q&A; final assessment vs. the baseline.
- **Deliverables:** public-ready GitHub portfolio; final assessment; agreed list of next topics.
- **Acceptance:** you can present each project's architecture and trade-offs in 5 minutes.
- **Challenge:** a blog post on one hard lesson from the program.


---

## 6. Review & publishing cadence

**Every session:** start from the day's file in [`tutorials/`](tutorials); at the end the mentor updates the tracker and writes the next session's tutorial.

**Every 3 days (assignment due date):**
1. Mentor review against the acceptance criteria; result recorded in [AI-ENGINEERING-PROGRESS.md](AI-ENGINEERING-PROGRESS.md).
2. Update docs: project README, learning notes in `docs/learning-notes/`, decisions, and the HTML guide if the plan changed.
3. Commit the milestone (feature branch → `main` when it builds and tests pass).
4. Push to GitHub after approval; verify the published repo matches the implementation.

**Every week:** review the repository as a technical recruiter would, then improve presentation, docs, architecture and code quality.

**Reminders:** a scheduled task (`ai-engineering-checkpoint`) in the Claude desktop app runs daily at 20:00 and, on every 3rd program day, writes a private checkpoint review to `reviews/` (git-ignored). It runs only while the app is open and the machine is awake; fallback is a recurring calendar event every 3 days.

## 7. Change log
| Date | Change |
| --- | --- |
| 2026-12-10 | Program created; environment inspected; roadmap, ADR-0001 and baseline assessment written. |
| 2026-12-10 | Decision: use both OpenAI and Anthropic as commercial providers (plus local Ollama). |
| 2026-12-10 | Start date set: Day 1 = 2026-12-11. First checkpoint (A01 due) = Day 3 = 2026-12-13. |
| 2026-12-10 | Environment installed (uv, Python 3.12, Ollama + 4 models, Postgres/pgvector, Redis). Interactive HTML guide added. |
| 2026-12-10 | Repo restructured as public portfolio `ai-engineering-journey`; tracker split into PROGRESS / DECISIONS / RESOURCES files. |
| 2026-12-10 | Published to GitHub (public). Added `tutorials/` with session quick-starts 00–03. |
