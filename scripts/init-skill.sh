#!/usr/bin/env bash
set -euo pipefail

# init-skill.sh — Bootstrap a new Claude Code skill directory
# Usage: bash scripts/init-skill.sh <skill-name> [--path <output-dir>]
#
# Creates a standard skill directory structure with a starter SKILL.md.
# Idempotent: will not overwrite existing files unless --force is passed.

SKILL_NAME="${1:-}"
OUTPUT_DIR="."
FORCE=0

# Parse arguments
shift 2>/dev/null || true
while [[ $# -gt 0 ]]; do
    case "$1" in
        --path)
            OUTPUT_DIR="$2"
            shift 2
            ;;
        --force)
            FORCE=1
            shift
            ;;
        *)
            echo "Unknown option: $1"
            echo "Usage: bash scripts/init-skill.sh <skill-name> [--path <output-dir>] [--force]"
            exit 1
            ;;
    esac
done

# Validate skill name
if [[ -z "$SKILL_NAME" ]]; then
    echo "❌ Error: skill-name is required"
    echo "Usage: bash scripts/init-skill.sh <skill-name> [--path <output-dir>] [--force]"
    echo ""
    echo "Naming rules:"
    echo "  - Format: verb-ing-noun (gerund), e.g. processing-pdfs"
    echo "  - Lowercase letters, numbers, hyphens only"
    echo "  - Max 64 characters"
    echo "  - No reserved words: anthropic, claude"
    exit 1
fi

# Validate format
if ! echo "$SKILL_NAME" | grep -qE '^[a-z][a-z0-9-]{1,63}$'; then
    echo "❌ Error: Invalid skill name '$SKILL_NAME'"
    echo "   Must start with a letter, contain only lowercase letters, numbers, and hyphens."
    echo "   Max 64 characters."
    exit 1
fi

# Check for reserved words
if echo "$SKILL_NAME" | grep -qiE '(anthropic|claude)'; then
    echo "❌ Error: Skill name contains reserved word: 'anthropic' or 'claude'"
    exit 1
fi

SKILL_DIR="$OUTPUT_DIR/$SKILL_NAME"

# Check if directory already exists
if [[ -d "$SKILL_DIR" && $FORCE -eq 0 ]]; then
    echo "⚠️  Directory '$SKILL_DIR' already exists. Use --force to overwrite."
    exit 1
fi

# Create directory structure
mkdir -p "$SKILL_DIR/references"
mkdir -p "$SKILL_DIR/scripts"
mkdir -p "$SKILL_DIR/assets"

# Create SKILL.md
SKILL_FILE="$SKILL_DIR/SKILL.md"
if [[ ! -f "$SKILL_FILE" || $FORCE -eq 1 ]]; then
    cat > "$SKILL_FILE" << SKILL_EOF
---
name: $SKILL_NAME
description: |
  [What it does]. Invoke whenever [broad domain claim].
  Triggers: "trigger1", "trigger2", "trigger3".
---

# $(echo "$SKILL_NAME" | sed 's/-/ /g' | sed 's/\b\(.\)/\u\1/g')

IRON LAW: [The one mistake to prevent]

## Instructions
[Core rules or steps]

## Pre-Delivery Checklist
- [ ] Behavioral self-sufficiency: SKILL.md alone works
- [ ] Anti-patterns address non-obvious mistakes
- [ ] Deletion test: every line justifies its token cost
- [ ] References: one level deep (if used)
- [ ] Description includes trigger keywords

## References
| Topic | File | When to Load |
|---|---|---|
| Examples | \${CLAUDE_SKILL_DIR}/references/examples.md | Need concrete scenarios |
SKILL_EOF
    echo "✅ Created: $SKILL_FILE"
else
    echo "⏭️  Skipped: $SKILL_FILE (already exists)"
fi

# Create reference stubs
for ref in "examples.md" "troubleshooting.md"; do
    REF_FILE="$SKILL_DIR/references/$ref"
    if [[ ! -f "$REF_FILE" || $FORCE -eq 1 ]]; then
        echo "# $(basename "$ref" .md)" > "$REF_FILE"
        echo "" >> "$REF_FILE"
        echo "Content for $(basename "$ref" .md)." >> "$REF_FILE"
        echo "✅ Created: $REF_FILE"
    else
        echo "⏭️  Skipped: $REF_FILE (already exists)"
    fi
done

echo ""
echo "🎉 Skill '$SKILL_NAME' initialized at: $SKILL_DIR"
echo ""
echo "Structure:"
echo "  $SKILL_DIR/"
echo "  ├── SKILL.md"
echo "  ├── references/"
echo "  │   ├── examples.md"
echo "  │   └── troubleshooting.md"
echo "  ├── scripts/"
echo "  └── assets/"
echo ""
echo "Next steps:"
echo "  1. Edit SKILL.md with your frontmatter, Iron Law, and workflow"
echo "  2. Fill in reference files with depth material"
echo "  3. Run the pre-delivery checklist from references/evaluation.md"
echo "  4. Install: cp -r $SKILL_DIR ~/.claude/skills/"
