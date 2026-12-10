# P5 · Enterprise AI Platform

> **Status:** 🗓️ planned for Weeks 6–8 (A14–A17). Code is published here when it works, with tests and setup instructions.

## Business problem

Combine P1–P4 behind one secure, observable, cost-controlled platform delivered through CI/CD.

## Planned technology

YARP gateway · OpenTelemetry → Phoenix · guardrails (Presidio, policies) · Redis semantic cache · model routing · k6 · GitHub Actions · Kubernetes

## Acceptance criteria

- One trace from gateway to model call
- Red-team suite in CI with before/after attack success rate
- p95 latency and cost per request reported before/after
- Prompt changes that lower eval scores are blocked by CI
- Running on local Kubernetes with rolling updates

## Contents (when published)

- Architecture diagram and decisions
- Source code (Python and .NET) with unit and integration tests
- `docker compose` setup and run instructions
- Failure scenarios tested, technical challenges and how they were solved

See the [roadmap](../../AI-ENGINEERING-ROADMAP.md) for the detailed assignments.
