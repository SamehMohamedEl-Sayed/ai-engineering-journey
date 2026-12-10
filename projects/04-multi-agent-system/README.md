# P4 · Multi-Agent System

> **Status:** 🗓️ planned for Weeks 5–6 (A12–A13). Code is published here when it works, with tests and setup instructions.

## Business problem

Customer-claim processing: triage → research (RAG) → policy check → draft response → human approval.

## Planned technology

LangGraph supervisor + specialist agents · typed messages (Pydantic) · .NET approval API · OpenAI Agents SDK (comparison)

## Acceptance criteria

- End-to-end on sample claims; each agent independently testable
- Approve / edit / reject resumes the workflow
- Injected failures (timeouts, bad JSON, loops, outages) end in defined states
- Trajectory evals and cost per task reported

## Contents (when published)

- Architecture diagram and decisions
- Source code (Python and .NET) with unit and integration tests
- `docker compose` setup and run instructions
- Failure scenarios tested, technical challenges and how they were solved

See the [roadmap](../../AI-ENGINEERING-ROADMAP.md) for the detailed assignments.
