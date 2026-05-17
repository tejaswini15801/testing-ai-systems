# Day 1 — What is an LLM?

> 📅 Week 1 · Month 1 · AI Fundamentals  
> 🎯 Resource: 3Blue1Brown Neural Networks (Videos 1 & 2)

---

## 🧠 In My Own Words (5-Line Rule)

An LLM is a **next-word prediction engine** trained on massive text data.  
It doesn't "know" things — it calculates the most statistically probable next token.  
The "intelligence" emerges from patterns learned across billions of examples.  
It has no memory between sessions unless you explicitly provide context.  
Think of it as a very well-read autocomplete that can reason about patterns.

---

## 🔑 Key Concept

> **LLM = next-word predictor at massive scale**

The model is essentially asking: *"Given everything before this point, what word (token) comes next?"*  
This happens billions of times to generate a single response.

---

## 🧪 QA Tester's Perspective

If LLMs predict the next token, what does that mean for testing?

| Observation | Testing Implication |
|-------------|---------------------|
| Same input ≠ same output always | Tests can't use strict exact-match assertions |
| Model "guesses" based on patterns | Edge cases = unusual patterns it hasn't seen |
| Training data has a cutoff | Time-sensitive queries are a failure risk |
| No inherent memory | Session state bugs are a real category |

**Test case I'd write:**  
*"Given the same prompt sent 5 times, does the model produce semantically equivalent responses?"* — This is **non-determinism testing**, a core AI QA skill.

---

## 💡 FinTech Connection

In FinTech AI (loan bots, fraud alerts), low temperature + deterministic outputs matter.  
An LLM that "creatively" varies its answer about interest rates is a compliance risk.  
**Testing question:** *Does our AI give consistent answers on regulated topics?*

---

## 📎 Resources Used

- [3Blue1Brown — Neural Networks Playlist](https://www.youtube.com/playlist?list=PLZHQObOWTQDNU6R1_67000Dx_ZCJB-3pi)
