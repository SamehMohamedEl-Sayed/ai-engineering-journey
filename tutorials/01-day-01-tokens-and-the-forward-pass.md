# 01 · Day 1 (Thu Dec 11): from prompt to next token

**Assignment:** A01 (Days 1–3) · **Phase:** AI foundations · **Time:** ~4–5 h

## 🎯 Goal for today

By tonight you can draw, from memory, the path from a text prompt to the next token,
and you have a working **tokenizer explorer** that shows why token counts drive cost and limits.

## ⚡ Quick actions (do these first, 10 min)

- [ ] Start-up commands from [00-environment-ready](00-environment-ready.md); `verify-env` all green
- [ ] Send your **baseline assessment** answers if you haven't yet
- [ ] Start the session with Claude: *"AI Engineering session, Day 1…"*

## 📖 Learn (~90 min)

1. **Watch:** Karpathy, *Intro to Large Language Models*, first 40 min.
2. **Read:** Jay Alammar, *The Illustrated Transformer*, up to "The Residuals".
3. **The mental model**, which the mentor will walk you through:

```mermaid
flowchart LR
    T[Text] --> TK[Tokenizer<br/>BPE → token IDs]
    TK --> E[Embedding lookup<br/>ID → vector]
    E --> B[N × transformer block<br/>attention + MLP]
    B --> L[Logits<br/>one score per vocab token]
    L --> S[Softmax + sampling<br/>temperature · top-p]
    S --> N[Next token]
    N -- append & repeat --> TK
```

| Concept | .NET / systems analogy |
| --- | --- |
| Tokenizer | A serializer: the model never sees characters, only integer IDs |
| Embedding table | A lookup table: `Dictionary<int, float[]>` learned during training |
| Attention | A learned, weighted join of every token against all previous tokens |
| Prefill vs decode | Batch-processing the prompt once, then a streaming loop of one token per step |
| KV cache | Memoization of attention keys/values so each new token doesn't recompute the past |
| Context window | A hard buffer size, and attention cost grows ~quadratically with it |

## 🛠️ Build (~90 min): tokenizer explorer

Location: `experiments/llm-internals/src/llm_internals/tokenizer_explorer.py`

1. Load two tokenizers:
   - OpenAI: `tiktoken.get_encoding("o200k_base")`
   - Open model: `tokenizers.Tokenizer.from_pretrained("Qwen/Qwen2.5-0.5B")`
2. For each input, print token count, the token IDs, and each token as text:
   - `"unbelievable"` vs `" unbelievable"` (leading space!)
   - An English paragraph vs **the same paragraph in Arabic**
   - A C# method, a JSON object, a long number like `12345678901234`
3. Compute **chars per token** for each input and tokenizer, and print a table (use `rich`).
4. Run it: `uv run python -m llm_internals.tokenizer_explorer`

Write the code yourself. Ask the mentor for hints, not solutions. Starter shape:

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class TokenStats:
    tokenizer: str
    text_label: str
    n_tokens: int
    chars_per_token: float
    pieces: list[str]

def analyze(...) -> TokenStats: ...
```

## ✅ Check yourself (answer out loud or in chat)

1. Why does Arabic text usually cost more tokens than the same English text? What does that mean for cost and context limits in a bilingual product?
2. Why are `"unbelievable"` and `" unbelievable"` different tokens?
3. Where in the pipeline does the model "know" word meaning: tokenizer, embeddings, or attention layers?
4. Why can't you count tokens for Claude with `tiktoken`?
5. What happens to latency when the prompt doubles? And when the *output* doubles?

## 📝 Close (10 min)

- [ ] Write `docs/learning-notes/day-01.md`: 5 bullets on what you learned and 1 open question
- [ ] Tick Day 1 items in [AI-ENGINEERING-GUIDE.html](../AI-ENGINEERING-GUIDE.html)
- [ ] Tell the mentor **"end of session"** → commit `A01: tokenizer explorer`
