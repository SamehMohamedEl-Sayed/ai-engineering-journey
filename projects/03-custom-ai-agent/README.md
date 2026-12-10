# P3 · Custom AI Agent

> **Status:** 🗓️ planned for Weeks 4–5 (A08–A11). Code is published here when it works, with tests and setup instructions.

## Business problem

An ops assistant that queries an orders database, calls REST APIs, remembers context and executes multi-step tasks safely.

## Planned technology

Agent loop from scratch · LangGraph · Postgres checkpointer · pgvector memory · MCP servers (Python FastMCP + C# SDK) · Microsoft.Extensions.AI

## Acceptance criteria

- Same task suite passes on the scratch and LangGraph implementations
- Budgets (steps/time/tokens) never exceeded; loops detected
- Crash mid-task → resume from checkpoint
- Poisoned documents cannot trigger writes without approval
- Every tool call audit-logged with user identity

## Contents (when published)

- Architecture diagram and decisions
- Source code (Python and .NET) with unit and integration tests
- `docker compose` setup and run instructions
- Failure scenarios tested, technical challenges and how they were solved

See the [roadmap](../../AI-ENGINEERING-ROADMAP.md) for the detailed assignments.
