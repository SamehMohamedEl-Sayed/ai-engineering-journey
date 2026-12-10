# Recommended reading

Curated per phase. ⭐ = read before the assignment that uses it.
Titles are given so you can search for the current version; links change, titles rarely do.

## Phase 1: LLM foundations
- ⭐ Jay Alammar: *The Illustrated Transformer*
- ⭐ Andrej Karpathy: *Intro to Large Language Models* (1-hour talk)
- Andrej Karpathy: *Let's build the GPT Tokenizer* (video)
- Vaswani et al.: *Attention Is All You Need* (2017): read the figures and section 3
- Ollama documentation: API reference and Modelfile

## Phase 2: Python for AI engineers
- ⭐ FastAPI tutorial: *First Steps* through *Dependencies*
- ⭐ Pydantic v2 docs: *Models*, *Validators*, *Settings management*
- Python docs: `asyncio` (Tasks, TaskGroup, cancellation, timeouts)
- uv documentation: *Projects* and *Workspaces*

## Phase 3: LLM application engineering
- ⭐ OpenAI docs: *Structured Outputs*, *Function calling*, *Streaming*
- ⭐ Anthropic docs: *Tool use*, *Prompt caching*, *Streaming messages*
- Liu et al.: *Lost in the Middle: How Language Models Use Long Contexts*
- MDN: *Using server-sent events*

## Phase 4: RAG
- ⭐ pgvector README: indexing (HNSW, IVFFlat) and filtering
- ⭐ Anthropic: *Introducing Contextual Retrieval*
- Qdrant docs: *Hybrid search* and *Filtering*
- Ragas docs: metrics (faithfulness, context precision/recall)
- Zheng et al.: *Judging LLM-as-a-Judge with MT-Bench and Chatbot Arena*
- MTEB leaderboard (how to read it, and why your own eval matters more)

## Phase 5: Agents & agentic systems
- ⭐ Anthropic: *Building effective agents*
- ⭐ OpenAI: *A practical guide to building agents*
- Yao et al.: *ReAct: Synergizing Reasoning and Acting in Language Models*
- Park et al.: *Generative Agents* (memory architecture section)
- LangGraph docs: *Concepts*: state, persistence, human-in-the-loop, multi-agent
- Microsoft Agent Framework / Semantic Kernel: agent docs
- ⭐ Model Context Protocol specification: architecture, tools, transports
- Anthropic: *How we built our multi-agent research system*
- Simon Willison: writing on prompt injection and *the lethal trifecta*

## Phase 6: Production AI engineering
- ⭐ OWASP *Top 10 for LLM Applications*
- ⭐ Hamel Husain: *Your AI Product Needs Evals*
- OpenTelemetry: *Semantic conventions for generative AI*
- Arize Phoenix / Langfuse documentation
- Chen et al.: *FrugalGPT* (cost-aware model cascades)
- Hines et al.: *Defending Against Indirect Prompt Injection Attacks With Spotlighting*
- NIST *AI Risk Management Framework* (overview)

## Phase 7: Advanced
- ⭐ Hu et al.: *LoRA: Low-Rank Adaptation of Large Language Models* (sections 1, 4)
- Dettmers et al.: *QLoRA*
- Hugging Face PEFT documentation
- vLLM: *PagedAttention* blog post
- llama.cpp: quantization README (GGUF types)

## Books (optional, for depth)
- Chip Huyen: *AI Engineering* (O'Reilly, 2025)
- Jay Alammar & Maarten Grootendorst: *Hands-On Large Language Models* (O'Reilly, 2024)
- Sebastian Raschka: *Build a Large Language Model (From Scratch)* (Manning, 2024)
