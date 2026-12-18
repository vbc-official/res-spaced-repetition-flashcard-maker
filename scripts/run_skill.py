#!/usr/bin/env python3
"""Python runner and input validator for res-spaced-repetition-flashcard-maker."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
