# P2 · Enterprise RAG Assistant

> **Status:** 🗓️ planned for Week 3 (A05–A07). Code is published here when it works, with tests and setup instructions.

## Business problem

Employees ask questions over policy and technical documents (PDF/DOCX) and get grounded answers with citations, respecting document permissions.

## Planned technology

.NET upload API · RabbitMQ · Python ingestion worker · docling/pymupdf · nomic-embed-text · pgvector (HNSW) + Postgres FTS · RRF · cross-encoder reranker · Qdrant (comparison) · Ragas

## Acceptance criteria

- Idempotent ingestion, poison messages to a DLQ
- Hybrid search with metadata/ACL filtering
- Every citation resolves to a real chunk
- Eval report: recall@k, MRR, faithfulness, before/after tuning
- Unanswerable questions refused ≥ 90%

## Contents (when published)

- Architecture diagram and decisions
- Source code (Python and .NET) with unit and integration tests
- `docker compose` setup and run instructions
- Failure scenarios tested, technical challenges and how they were solved

See the [roadmap](../../AI-ENGINEERING-ROADMAP.md) for the detailed assignments.
