#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
  "id": "460",
  "slug": "res-spaced-repetition-flashcard-maker",
  "title": "Generating Atomic Active-Recall Flashcards for Long-Term Retention",
  "description": "Transforms dense notes, textbooks, and technical documentation into high-retention, atomic spaced-repetition flashcards following cognitive science and SuperMemo principles.",
  "category": "Research, Learning & Critical Thinking",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Source Material",
      "detail": "Text, lecture notes, documentation, or concept list to convert into cards."
    },
    {
      "field": "Target Platform",
      "detail": "Deck format such as Anki (Basic/Cloze), CSV/TSV, Markdown, or Quizlet."
    },
    {
      "field": "Learner Level",
      "detail": "Prior background so cards skip trivial basics and focus on high-value knowledge."
    },
    {
      "field": "Card Type Preference",
      "detail": "Mix of Q&A Basic cards, Cloze deletions, and scenario/application cards."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Distill Core Knowledge Units",
      "actions": [
        "Read the source material and filter out fluff, keeping only facts, mechanisms, formulas, and edge cases worth remembering long-term.",
        "Group related concepts so dependencies (definitions before applications) are clear."
      ]
    },
    {
      "stepTitle": "Decompose into Atomic Prompts",
      "actions": [
        "Split multi-part lists or paragraphs into single-fact questions or targeted cloze deletions.",
        "Ensure each answer can be recalled and graded in under 5-8 seconds."
      ]
    },
    {
      "stepTitle": "Enforce Retrieval Cues and Contrast",
      "actions": [
        "Rewrite vague prompts ('What about X?') into specific, unambiguous questions ('What is the time complexity of X in the worst case?').",
        "Create paired discrimination cards for similar terms that learners commonly confuse."
      ]
    },
    {
      "stepTitle": "Add Mnemonics and Source Context",
      "actions": [
        "Include brief 'Extra/Notes' context, memory hooks, or 'why' explanations on the back of the card.",
        "Tag cards by topic, difficulty, and source reference for filtered study."
      ]
    },
    {
      "stepTitle": "Export and Quality-Audit the Deck",
      "actions": [
        "Format into clean import-ready CSV/TSV or Markdown blocks.",
        "Audit for orphan cards, yes/no binary guesses, and overly long answers."
      ]
    }
  ],
  "rules": [
    "Answer Length Limit: Keep standard card answers <= 15 words (or 1-2 short clauses) to preserve atomicity.",
    "No Yes/No Rule: Avoid binary yes/no questions; reframe as 'What happens when...' or 'Why does...'.",
    "Cloze Restraint: Use at most 1-2 cloze deletions per sentence so surrounding context remains intact."
  ],
  "pitfalls": [
    "Creating 'mega-cards' that ask for a 7-item list on a single card, causing constant review failures.",
    "Copying raw textbook sentences into cloze cards without understanding, leading to pattern-matching instead of recall.",
    "Writing ambiguous prompts where multiple valid answers exist."
  ],
  "checklist": [
    "Atomic flashcard set in requested export format (CSV/TSV, Anki-ready, or Markdown).",
    "Topic and difficulty tags attached to every card.",
    "Discrimination cards for high-confusion concept pairs.",
    "Quality check confirming zero mega-cards and zero binary yes/no prompts."
  ]
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
