#!/usr/bin/env bash
# Build a single-file bundle for platforms that cannot read a skill folder.
# Output: portable/ui-design-workflow-full.md (SKILL.md body + references + templates + example)
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p portable
out=portable/ui-design-workflow-full.md
{
  echo '# UI Design Workflow - full bundle'
  echo
  echo 'Single-file bundle of SKILL.md, references, templates and a worked example.'
  echo 'Upload as a Knowledge file, or paste into a long-context chat.'
  for f in SKILL.md references/reference-sites.md references/taste-profile-template.md references/phase-prompts.md templates/*.md examples/golden-path.md; do
    echo
    echo "<!-- ===== $f ===== -->"
    echo
    if [ "$f" = SKILL.md ]; then
      awk '/^---$/ { n++; next } n >= 2' "$f"
    else
      cat "$f"
    fi
  done
} > "$out"
wc -m "$out"
