# Target platform architecture

The architecture the five projects converge on (P5). Rendered by GitHub.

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
```

## Boundaries

| Boundary | Protocol | Why |
| --- | --- | --- |
| Gateway → AI services | HTTP/JSON + SSE | Simple, proxy-friendly streaming; OpenAPI contracts |
| .NET → Python async work | RabbitMQ | Decoupled ingestion; retries and DLQ |
| Agents → business systems | MCP | Standard tool discovery; permissions enforced in the server |
| Everything | OpenTelemetry (W3C trace context) | One trace per request across both runtimes |
