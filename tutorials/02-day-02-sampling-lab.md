# 02 · Day 2 (Fri Dec 12): sampling lab

**Assignment:** A01 (Days 1–3) · **Time:** ~4–5 h · **Needs:** OpenAI API key in `.env`

## 🎯 Goal for today

Turn "temperature makes it creative" into a **measured** understanding: what temperature, top-p,
top-k and seeds do to the probability distribution, and why temperature 0 is still not fully deterministic.

## ⚡ Quick actions (10 min)

- [ ] Start-up commands; `verify-env` shows `OPENAI_API_KEY set`
- [ ] Re-read your Day 1 note; bring your open question to the mentor
- [ ] Start the session: *"AI Engineering session, Day 2…"*

## 📖 Learn (~60 min)

- Softmax with temperature: `p_i = exp(z_i / T) / Σ exp(z_j / T)`. Lower T sharpens, higher T flattens.
- **Top-k:** keep the k most likely tokens. **Top-p (nucleus):** keep the smallest set whose probability sums to ≥ p.
- **Logprobs:** the log-probability the model assigned to each chosen token (and the runner-up alternatives).
- Why T=0 can still vary: floating-point non-associativity on GPUs, batching with other requests, and model/version changes behind an API.
- Read: OpenAI API reference for `logprobs` / `top_logprobs`; Ollama API `options` (temperature, top_p, top_k, seed).

| Concept | Engineering analogy |
| --- | --- |
| Temperature | A "jitter" knob on a weighted random choice |
| Seed | A seeded `Random`: reproducible only if *everything else* is identical |
| Logprobs | Confidence telemetry per token: useful for evals and detecting guesses |

## 🛠️ Build (~2 h): `sampling_lab.py`

Location: `experiments/llm-internals/src/llm_internals/sampling_lab.py`

1. **Temperature sweep (Ollama, free):** same prompt × T ∈ {0, 0.5, 1.0, 1.5} × 5 runs each.
   Measure: number of **distinct** outputs, average length.
2. **Seed test:** T=0.8 with a fixed seed, 5 runs. Identical? Now change only `num_ctx`. Still identical?
3. **Logprobs (OpenAI, a few cents):** ask a short factual question with `logprobs=True, top_logprobs=5`.
   Print each token with its probability and the top alternatives.
4. **Implement it yourself:** from the top-5 logprobs of one position, convert to probabilities,
   apply temperature, then apply top-p=0.9 filtering by hand. ~20 lines, no libraries beyond `math`.
5. Use **async** (`asyncio.gather` + a `Semaphore(3)`) for the sweeps. This is a preview of A02.

## ✅ Check yourself

1. You need the same answer for the same input in a test suite. What settings do you use, and what *still* can't you guarantee?
2. A token was chosen with probability 0.31 and the runner-up had 0.29. What does that tell you?
3. When would you use top-p instead of top-k?
4. How could logprobs help detect hallucinations, and where does that idea break down?

## 📝 Close

- [ ] `docs/learning-notes/day-02.md` with your sweep table
- [ ] Tick Day 2 items in the guide; **"end of session"** → commit `A01: sampling lab`
