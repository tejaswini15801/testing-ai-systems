# Day 3 — Temperature & Top-p

> 📅 Week 1 · Month 1 · AI Fundamentals  
> 🎯 Resource: Beginner blog on LLM parameters

---

## 🧠 In My Own Words

**Temperature** controls how "adventurous" the model is when picking the next token.  
- High temp (0.8–1.0) → Creative, varied, sometimes unpredictable  
- Low temp (0.0–0.3) → Deterministic, focused, repeatable  

**Top-p** (nucleus sampling) limits the pool of tokens the model can pick from.  
- Top-p 0.9 → Only consider tokens that together make up 90% of probability mass  
- Lower Top-p = more focused output pool  

They work together to shape output randomness. Most production apps tune both.

---

## 🔑 Key Concept

> **Temperature controls randomness of output**

```
Temp 0.0  →  "The interest rate is 7.5%"  (always)
Temp 1.0  →  "Rates hover around 7-8% depending on..."  (varies)
```

---

## 🧪 QA Tester's Perspective — FinTech AI Use Case

**When would FinTech AI need LOW temperature?**

| Feature | Temp Setting | Reason |
|---------|-------------|--------|
| Loan eligibility checker | 0.0–0.1 | Regulatory compliance. Same input must give same output |
| EMI calculator explanation | 0.1–0.2 | Math-adjacent. No creative interpretations |
| Fraud alert messages | 0.0 | Legal text. Zero variation acceptable |
| Customer support chatbot | 0.5–0.7 | Some natural variation is fine for conversational feel |
| Marketing copy generator | 0.8–1.0 | Creativity is the goal |

**My test strategy for temperature validation:**

```
Given: Same prompt sent N=20 times
When: Temperature = 0.0
Then: All responses should be semantically identical (>95% similarity score)

Given: Same prompt sent N=20 times  
When: Temperature = 1.0
Then: Responses should vary meaningfully (diversity score > threshold)
```

This is **output consistency testing** — a real AI QA skill set.

---

## 💡 Must Remember

Temperature is a **deployment config**, not a model property.  
Developers set it. Testers need to **know what it's set to** in each environment — because the same model behaves differently across dev/staging/prod if configs differ.

**Test to add to your regression suite:**  
*"Validate that temperature config in staging matches production."*

---

## 📎 Resources Used

- Any beginner blog on LLM parameters (search: "LLM temperature top-p explained simply")
