---
name: res-spaced-repetition-flashcard-maker
description: >-
  Use when: Converting study notes, API references, medical/legal facts, or language material into Anki, RemNote, or Quizlet decks. Transforms dense notes, textbooks, and technical documentation into high-retention, atomic spaced-repetition flashcards following cognitive science and SuperMemo principles. Produces: Atomic flashcard set in requested export format (CSV/TSV, Anki-ready, or Markdown). | Kích hoạt khi cần: Tạo Flashcard Active-Recall nguyên tử cho ghi nhớ dài hạn - Chuyển đổi ghi chú dày đặc, giáo trình và tài liệu kỹ thuật thành thẻ ghi nhớ lặp lại ngắt quãng nguyên tử đạt hiệu quả lưu giữ cao theo khoa học nhận thức..
---

# Generating Atomic Active-Recall Flashcards for Long-Term Retention (Tạo Flashcard Active-Recall nguyên tử cho ghi nhớ dài hạn)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Research, Learning & Critical Thinking | **Repository:** `vbc-official/res-spaced-repetition-flashcard-maker`
> **VI Summary:** Chuyển đổi ghi chú dày đặc, giáo trình và tài liệu kỹ thuật thành thẻ ghi nhớ lặp lại ngắt quãng nguyên tử đạt hiệu quả lưu giữ cao theo khoa học nhận thức.

## 1. When to Use / Khi nào kích hoạt
- Converting study notes, API references, medical/legal facts, or language material into Anki, RemNote, or Quizlet decks.
- Fixing bloated, hard-to-remember flashcards that cause review fatigue and high lapse rates.
- Building durable long-term recall for certifications, interviews, or foundational domain knowledge.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Minimum Information Principle: Each card must test exactly one atomic fact, relationship, or decision rule.
- Active Recall Over Recognition: Prompts must force retrieval from memory without giving away the answer in the question.
- Context & Discrimination: Include enough context to make the prompt unambiguous, and add contrast cards for easily confused concepts.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Source Material** | Text, lecture notes, documentation, or concept list to convert into cards. |
| **Target Platform** | Deck format such as Anki (Basic/Cloze), CSV/TSV, Markdown, or Quizlet. |
| **Learner Level** | Prior background so cards skip trivial basics and focus on high-value knowledge. |
| **Card Type Preference** | Mix of Q&A Basic cards, Cloze deletions, and scenario/application cards. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
### Step 1: Distill Core Knowledge Units
  - Read the source material and filter out fluff, keeping only facts, mechanisms, formulas, and edge cases worth remembering long-term.
  - Group related concepts so dependencies (definitions before applications) are clear.

### Step 2: Decompose into Atomic Prompts
  - Split multi-part lists or paragraphs into single-fact questions or targeted cloze deletions.
  - Ensure each answer can be recalled and graded in under 5-8 seconds.

### Step 3: Enforce Retrieval Cues and Contrast
  - Rewrite vague prompts ('What about X?') into specific, unambiguous questions ('What is the time complexity of X in the worst case?').
  - Create paired discrimination cards for similar terms that learners commonly confuse.

### Step 4: Add Mnemonics and Source Context
  - Include brief 'Extra/Notes' context, memory hooks, or 'why' explanations on the back of the card.
  - Tag cards by topic, difficulty, and source reference for filtered study.

### Step 5: Export and Quality-Audit the Deck
  - Format into clean import-ready CSV/TSV or Markdown blocks.
  - Audit for orphan cards, yes/no binary guesses, and overly long answers.

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Answer Length Limit: Keep standard card answers <= 15 words (or 1-2 short clauses) to preserve atomicity.
- No Yes/No Rule: Avoid binary yes/no questions; reframe as 'What happens when...' or 'Why does...'.
- Cloze Restraint: Use at most 1-2 cloze deletions per sentence so surrounding context remains intact.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Creating 'mega-cards' that ask for a 7-item list on a single card, causing constant review failures.
- [!] Copying raw textbook sentences into cloze cards without understanding, leading to pattern-matching instead of recall.
- [!] Writing ambiguous prompts where multiple valid answers exist.

### Verification Checklist
- [ ] Atomic flashcard set in requested export format (CSV/TSV, Anki-ready, or Markdown).
- [ ] Topic and difficulty tags attached to every card.
- [ ] Discrimination cards for high-confusion concept pairs.
- [ ] Quality check confirming zero mega-cards and zero binary yes/no prompts.
