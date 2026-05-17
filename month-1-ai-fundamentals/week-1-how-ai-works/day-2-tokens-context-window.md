# Day 2 — Tokens & Context Window

> 📅 Week 1 · Month 1 · AI Fundamentals  
> 🎯 Resource: platform.openai.com/tokenizer

---

## 🧠 In My Own Words

A **token** is the smallest unit of text a model processes — roughly 4 characters or ¾ of a word.  
The **context window** is how much the model can "see" at once — its working memory.  
Once you exceed the context window, older content gets dropped silently.  
This is why "longer prompts cost more" — you're sending more tokens to process.  
Tokens are the billing unit AND the memory limit. Both matter for production AI.

---

## 🔑 Key Concepts

| Concept | Simple Definition |
|---------|-------------------|
| Token | ~4 chars / ¾ word. Model's atomic unit of text |
| Context Window | Total tokens the model can hold in memory at once |
| Token Limit | Hard cap — exceeding it = silent data loss |
| Cost | Billed per token (input + output) |

---

## 🧪 Token Counting Exercise

I tested 3 prompts in the OpenAI Tokenizer:

| Prompt | Token Count | Observation |
|--------|-------------|-------------|
| `"What is the loan interest rate?"` | ~7 | Short, clean |
| `"As a financial advisor, explain to a first-time homebuyer in simple terms what a variable interest rate means and how it differs from a fixed rate, with examples"` | ~38 | Long system prompt style |
| `"{ 'user_id': 12345, 'account': 'savings', 'balance': 45000.50 }"` | ~22 | JSON payloads are token-heavy |

**Key finding:** JSON/code passed in context uses more tokens than plain text equivalents.

---

## 🧪 QA Tester's Perspective

**Context window = the most under-tested AI boundary condition.**

| Risk | Test Scenario |
|------|---------------|
| Context overflow | Send conversation longer than model's window. Does it degrade gracefully or hallucinate? |
| Silent truncation | Does the app warn users when context is near limit? |
| Token cost spike | Bulk API test — does token usage stay within expected range? |
| Memory loss mid-session | In a chatbot, ask about something said 50 messages ago after a long conversation |

**The real bug:** Most apps don't tell users when context was truncated. That's a UX + accuracy failure.

---

## 💡 HealthTech Connection

In a patient-facing health chatbot, if the context window drops the patient's earlier symptom description — the AI might give medically irrelevant advice.  
**This is a safety-critical bug category, not just a UX issue.**

---

## 📎 Resources Used

- [OpenAI Tokenizer](https://platform.openai.com/tokenizer)
