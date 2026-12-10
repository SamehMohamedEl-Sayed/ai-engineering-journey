# 03 · Day 3 (Sat Dec 13): local vs cloud models + A01 submission

**Assignment:** A01 **due today** · **Time:** ~4–5 h · **Needs:** OpenAI + Anthropic keys

## 🎯 Goal for today

Choose models with **evidence**, not hype: measure latency, throughput, cost and quality across local
and commercial models, then submit A01 for review.

## ⚡ Quick actions (10 min)

- [ ] Start-up commands; both API keys `set`
- [ ] Open the A01 acceptance criteria in the [roadmap](../AI-ENGINEERING-ROADMAP.md#a01--days-13--environment--how-llms-really-work)
- [ ] Start the session: *"AI Engineering session, Day 3, A01 submission day…"*

## 📖 Learn (~45 min)

- **Latency anatomy:** time-to-first-token (TTFT, dominated by prefill and queueing) vs tokens/second (decode).
- **Model selection axes:** quality on *your* task · latency · cost per 1M input/output tokens · context size · privacy/data residency · tool-calling reliability.
- **Open-weight vs commercial:** control and privacy vs capability and zero ops.
- Why public benchmarks are a starting point, never the decision.

## 🛠️ Build (~2.5 h): `model_comparison.py`

Location: `experiments/llm-internals/src/llm_internals/model_comparison.py`

1. Write **10 prompts** that matter to you: 3 coding (C#), 2 extraction-to-JSON, 2 reasoning, 2 summarization, 1 Arabic.
2. Run each against: `gemma3:1b`, `llama3.2:3b`, `qwen3:4b` (local), one small OpenAI model, one small Anthropic model.
3. Use **streaming** to measure TTFT and tokens/s; record input/output tokens from the usage fields and compute cost.
4. Score quality 1–5 yourself (blind if you can: hide the model names).
5. Save raw results as JSON and render a markdown table.

## 📄 Write `experiments/llm-internals/FINDINGS.md`

- Tokenizer findings (Day 1) with numbers
- Sampling findings (Day 2) with your sweep table
- Model comparison table and **your recommendation**: which model for which job, and why
- 3 things that surprised you

## ✅ Acceptance check (A01)

Explain **without notes**:

- [ ] Why temperature 0 isn't fully deterministic
- [ ] Why attention cost grows ~O(n²) with context length
- [ ] How the KV cache changes the cost of generating each new token
- [ ] FINDINGS.md contains measured numbers, not opinions

## 📝 Close: submission

- [ ] `uv run ruff check .` clean
- [ ] Tell the mentor **"A01 ready for review"**. The review is honest: pass or rework.
- [ ] After acceptance: commit `A01: LLM internals lab + findings`, push (with your OK), tick the guide's **"Mentor review passed"** box
- [ ] The checkpoint task writes `reviews/day-03-checkpoint.md` at 20:00
