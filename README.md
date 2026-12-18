# Generating Atomic Active-Recall Flashcards for Long-Term Retention (Tạo Flashcard Active-Recall nguyên tử cho ghi nhớ dài hạn)

> **Category / Danh mục:** Research, Learning & Critical Thinking | **Repository:** `vbc-official/res-spaced-repetition-flashcard-maker` | **License:** MIT

- **EN:** Transforms dense notes, textbooks, and technical documentation into high-retention, atomic spaced-repetition flashcards following cognitive science and SuperMemo principles.
- **VI:** **Tạo Flashcard Active-Recall nguyên tử cho ghi nhớ dài hạn** - Chuyển đổi ghi chú dày đặc, giáo trình và tài liệu kỹ thuật thành thẻ ghi nhớ lặp lại ngắt quãng nguyên tử đạt hiệu quả lưu giữ cao theo khoa học nhận thức.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Generating Atomic Active-Recall Flashcards for Long-Term Retention** (**Tạo Flashcard Active-Recall nguyên tử cho ghi nhớ dài hạn**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Converting study notes, API references, medical/legal facts, or language material into Anki, RemNote, or Quizlet decks.
- Fixing bloated, hard-to-remember flashcards that cause review fatigue and high lapse rates.
- Building durable long-term recall for certifications, interviews, or foundational domain knowledge.

**Sample Prompts (EN / VI):**
- *"Use `res-spaced-repetition-flashcard-maker` to execute Generating Atomic Active-Recall Flashcards for Long-Term Retention for my current project."*
- *"Áp dụng skill `res-spaced-repetition-flashcard-maker` (Tạo Flashcard Active-Recall nguyên tử cho ghi nhớ dài hạn) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Generating Atomic Active-Recall Flashcards for Long-Term Retention."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Minimum Information Principle: Each card must test exactly one atomic fact, relationship, or decision rule.
- Active Recall Over Recognition: Prompts must force retrieval from memory without giving away the answer in the question.
- Context & Discrimination: Include enough context to make the prompt unambiguous, and add contrast cards for easily confused concepts.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Source Material** | Text, lecture notes, documentation, or concept list to convert into cards. |
| **Target Platform** | Deck format such as Anki (Basic/Cloze), CSV/TSV, Markdown, or Quizlet. |
| **Learner Level** | Prior background so cards skip trivial basics and focus on high-value knowledge. |
| **Card Type Preference** | Mix of Q&A Basic cards, Cloze deletions, and scenario/application cards. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Source Material": "<Text, lecture notes, documentation, or concept l>",
  "Target Platform": "<Deck format such as Anki (Basic/Cloze), CSV/TSV,>",
  "Learner Level": "<Prior background so cards skip trivial basics an>",
  "Card Type Preference": "<Mix of Q&A Basic cards, Cloze deletions, and sce>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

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

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Answer Length Limit: Keep standard card answers <= 15 words (or 1-2 short clauses) to preserve atomicity.
- No Yes/No Rule: Avoid binary yes/no questions; reframe as 'What happens when...' or 'Why does...'.
- Cloze Restraint: Use at most 1-2 cloze deletions per sentence so surrounding context remains intact.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Creating 'mega-cards' that ask for a 7-item list on a single card, causing constant review failures.
- [!] Copying raw textbook sentences into cloze cards without understanding, leading to pattern-matching instead of recall.
- [!] Writing ambiguous prompts where multiple valid answers exist.

### Verification Checklist
- [ ] Atomic flashcard set in requested export format (CSV/TSV, Anki-ready, or Markdown).
- [ ] Topic and difficulty tags attached to every card.
- [ ] Discrimination cards for high-confusion concept pairs.
- [ ] Quality check confirming zero mega-cards and zero binary yes/no prompts.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/res-spaced-repetition-flashcard-maker.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\res-spaced-repetition-flashcard-maker` (Windows) or `~/.gemini/config/plugins/res-spaced-repetition-flashcard-maker` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/res-spaced-repetition-flashcard-maker/` into `.agents/skills/res-spaced-repetition-flashcard-maker` or `.claude/skills/res-spaced-repetition-flashcard-maker`.

### Repository Layout / Cấu trúc tệp
```text
res-spaced-repetition-flashcard-maker/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/res-spaced-repetition-flashcard-maker/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
