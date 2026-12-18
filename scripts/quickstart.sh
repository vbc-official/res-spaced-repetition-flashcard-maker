#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="460"
SKILL_SLUG="res-spaced-repetition-flashcard-maker"
REPO_URL="https://github.com/vbc-official/res-spaced-repetition-flashcard-maker.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Source Material" "Text, lecture notes, documentation, or concept list to convert into cards."
  printf '  - %s: %s\n' "Target Platform" "Deck format such as Anki (Basic/Cloze), CSV/TSV, Markdown, or Quizlet."
  printf '  - %s: %s\n' "Learner Level" "Prior background so cards skip trivial basics and focus on high-value knowledge."
  printf '  - %s: %s\n' "Card Type Preference" "Mix of Q&A Basic cards, Cloze deletions, and scenario/application cards."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Atomic flashcard set in requested export format (CSV/TSV, Anki-ready, or Markdown)."
  printf '%s\n' "2. [ ] Topic and difficulty tags attached to every card."
  printf '%s\n' "3. [ ] Discrimination cards for high-confusion concept pairs."
  printf '%s\n' "4. [ ] Quality check confirming zero mega-cards and zero binary yes/no prompts."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
