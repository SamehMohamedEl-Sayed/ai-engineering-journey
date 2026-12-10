# AI Engineering: Progress Tracker

> Live status of the [8-week roadmap](AI-ENGINEERING-ROADMAP.md). Updated after every
> mentor session and at each three-day checkpoint.

| | |
| --- | --- |
| **Current day** | 0 (pre-program). Day 1 = 2026-12-11 |
| **Current phase** | Phase 0: environment setup & baseline |
| **Current assignment** | A01 starts 2026-12-11 (due 2026-12-13) |
| **Today's tutorial** | [tutorials/01-day-01](tutorials/01-day-01-tokens-and-the-forward-pass.md) |
| **Overall** | ![progress](https://img.shields.io/badge/progress-0%25-lightgrey) 0 / 19 assignments |

## Assignments

| # | Title | Days | Due | Status | Review |
| --- | --- | --- | --- | --- | --- |
| A00 | Baseline assessment | 0 | 2026-12-10 | ⏳ awaiting answers | – |
| A01 | Environment & how LLMs really work | 1–3 | 2026-12-13 | ⬜ | – |
| A02 | Python for .NET engineers | 4–6 | 2026-12-16 | ⬜ | – |
| A03 | P1 AI Chat API (part 1) | 7–9 | 2026-12-19 | ⬜ | – |
| A04 | P1 (part 2): tools, context, cost, .NET client | 10–12 | 2026-12-22 | ⬜ | – |
| A05 | P2 RAG (part 1): embeddings & ingestion | 13–15 | 2026-12-25 | ⬜ | – |
| A06 | P2 (part 2): retrieval quality | 16–18 | 2026-12-28 | ⬜ | – |
| A07 | P2 (part 3): RAG evaluation & hallucination control | 19–21 | 2026-12-31 | ⬜ | – |
| A08 | Agents from scratch | 22–24 | 2027-01-03 | ⬜ | – |
| A09 | Memory, planning, state | 25–27 | 2027-01-06 | ⬜ | – |
| A10 | Frameworks: LangGraph, Semantic Kernel, build-vs-buy | 28–30 | 2027-01-09 | ⬜ | – |
| A11 | MCP & agent security | 31–33 | 2027-01-12 | ⬜ | – |
| A12 | Multi-agent systems (P4 part 1) | 34–36 | 2027-01-15 | ⬜ | – |
| A13 | P4 (part 2): HITL, durability, agent evaluation | 37–39 | 2027-01-18 | ⬜ | – |
| A14 | Observability & evaluation pipelines | 40–42 | 2027-01-21 | ⬜ | – |
| A15 | Security, guardrails, hallucination mitigation | 43–45 | 2027-01-24 | ⬜ | – |
| A16 | Performance, cost, caching (P5 part 1) | 46–48 | 2027-01-27 | ⬜ | – |
| A17 | P5 (part 2): deployment & CI/CD | 49–51 | 2027-01-30 | ⬜ | – |
| A18 | Advanced: fine-tuning, quantization, inference | 52–54 | 2027-02-02 | ⬜ | – |
| A19 | Portfolio & interview readiness | 55–56 | 2027-02-04 | ⬜ | – |

Legend: ⬜ not started · 🟦 in progress · ⏳ submitted / awaiting review · ✅ accepted · 🔁 rework required

## Project milestones

| Project | Status | Path | Published |
| --- | --- | --- | --- |
| P1 AI Chat API | ⬜ planned (Week 2) | [`projects/01-ai-chat-api`](projects/01-ai-chat-api) | – |
| P2 Enterprise RAG Assistant | ⬜ planned (Week 3) | [`projects/02-enterprise-rag`](projects/02-enterprise-rag) | – |
| P3 Custom AI Agent | ⬜ planned (Weeks 4–5) | [`projects/03-custom-ai-agent`](projects/03-custom-ai-agent) | – |
| P4 Multi-Agent System | ⬜ planned (Weeks 5–6) | [`projects/04-multi-agent-system`](projects/04-multi-agent-system) | – |
| P5 Enterprise AI Platform | ⬜ planned (Weeks 6–8) | [`projects/05-enterprise-ai-platform`](projects/05-enterprise-ai-platform) | – |

## Weekly milestones

| Week | Milestone | Status |
| --- | --- | --- |
| 1 | LLM internals explained end to end; `llmkit` tested | ⬜ |
| 2 | P1 AI Chat API complete | ⬜ |
| 3 | P2 Enterprise RAG complete with eval report | ⬜ |
| 4 | Agent from scratch + LangGraph version | ⬜ |
| 5 | P3 complete; MCP servers (Python + C#) | ⬜ |
| 6 | P4 complete with HITL; tracing + evals | ⬜ |
| 7 | Guardrails, red-teaming, caching; P5 in Compose + CI | ⬜ |
| 8 | P5 on Kubernetes; advanced labs; portfolio ready | ⬜ |

## Topics

- **Completed:** environment setup (uv, Python 3.12, Ollama + 4 local models, Postgres/pgvector, Redis, GitHub CLI); public repo published.
- **In progress:** none.
- **Pending:** Phases 1–7 (see roadmap).

## Proficiency

0 none · 1 aware · 2 can use with help · 3 independent · 4 can design & teach

| Area | Baseline | Now | Target |
| --- | --- | --- | --- |
| LLM internals & model selection | ? | ? | 3 |
| Python (typed, async, FastAPI) | ? | ? | 3 |
| LLM app engineering (tools, streaming, structured output) | ? | ? | 4 |
| RAG | ? | ? | 4 |
| Agents & orchestration | ? | ? | 4 |
| MCP | ? | ? | 3 |
| Evaluation | ? | ? | 3 |
| AI security & guardrails | ? | ? | 3 |
| AI observability & production ops | ? | ? | 4 |
| Fine-tuning / quantization / serving | ? | ? | 2 |

Baseline is filled in after the A00 assessment.

## Technical gaps

Honest list, updated after each review.

- To be determined by the baseline assessment.

## Next steps

1. Answer the baseline assessment (A00).
2. Create OpenAI and Anthropic API keys with monthly spend limits; put them in `.env` (never in chat, never committed).
3. Day 1 (2026-12-11): A01 begins: theory of the forward pass, then the tokenizer lab.
