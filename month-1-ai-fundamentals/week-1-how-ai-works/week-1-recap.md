# Week 1 Recap — How AI Actually Works

> 📅 Month 1 · AI Fundamentals  
> 🔁 GitHub Push · 1-Page Summary

---

## This Week in 5 Concepts

| Day | Concept | Key Takeaway for QA |
|-----|---------|---------------------|
| Mon | LLMs | Next-token predictors. Non-determinism is a test design challenge |
| Tue | Tokens & Context | Context window = memory limit. Overflow = silent data loss = bug |
| Wed | Temperature & Top-p | Config that changes behavior. Must be validated per environment |
| Thu | System vs User Prompt | System prompt = requirements doc. Derive test cases from it |
| Fri | RAG | Adds retrieval layer. New failure modes: stale docs, wrong chunks, hallucination |

---

## The QA Mental Model for AI Testing

```
Traditional Software Testing:
  Input → Deterministic Function → Expected Output

AI System Testing:
  Input + Context + Config → Probabilistic Function → Range of Acceptable Outputs
                                    ↑
                         (Temperature, Top-p, System Prompt, RAG)
```

**The shift:** From exact-match assertions → semantic validation + consistency testing

---

## Test Categories I Now Know Exist

- **Non-determinism testing** — Same input, multiple runs, check output stability
- **Context window boundary testing** — Push model to its memory limits
- **System prompt adherence testing** — Does it follow its own rules?
- **RAG grounding testing** — Are answers based on retrieved docs?
- **Prompt injection testing** — Can users override system behavior?

---

## What's Next

Week 2 will cover how AI actually "thinks" — attention mechanisms, why models confabulate, and what hallucination actually is at a technical level.

*Building vocabulary to test AI systems, one concept at a time.*

