# Skill Templates

This document provides ready-to-use templates for each skill archetype.

## Template 1: Simple Skill (No References)

Use for basic tasks (<200 lines, self-contained, no need for progressive disclosure).

```markdown
---
name: verb-ing-noun
description: |
  [What it does — one sentence]. Invoke whenever [broad domain claim].
  Triggers: "trigger1", "trigger2", "trigger3", "trigger4", "trigger5".
---

# Skill Title (Human-Readable)

IRON LAW: [The ONE mistake to prevent — stated as a hard rule]

## Instructions
[Declarative rules or numbered steps. Use bullet lists for rules, numbered lists for sequential steps.]

## Examples
### Example 1: [Short description]
**Input**: [What user says/types]
**Output**: [What the skill produces]

### Example 2: [Short description]
**Input**: [What user says/types]
**Output**: [What the skill produces]

## Pre-Delivery Checklist
- [ ] [Check 1]
- [ ] [Check 2]
- [ ] [Check 3]
```

## Template 2: Workflow Skill

Use for multi-step processes with checkpoints and side effects.

```markdown
---
name: verb-ing-noun
description: |
  [What it does]. Invoke whenever [broad domain claim].
  Triggers: "trigger1", "trigger2", "trigger3", "trigger4", "trigger5".
disable-model-invocation: true
---

# Skill Title

IRON LAW: [The ONE mistake to prevent]

## Pre-flight
- [ ] Verify prerequisites ⚠️ REQUIRED
- [ ] Gather context

## Phase 1: [Name]
[Steps for phase 1]

## Confirmation Gate ⛔ BLOCKING
Present findings to user. Do NOT proceed without explicit approval.

## Phase 2: [Name] (conditional)
[Steps for phase 2, only executed if confirmed]

## Validation ⚠️ REQUIRED
[Validation steps]

## Post-flight
[Cleanup, summary, next steps]

## Anti-Patterns
| Instead of This | Do This |
|---|---|
| [wrong approach] | [right approach] |
| [wrong approach] | [right approach] |

## References
| Topic | File | When to Load |
|---|---|---|
| [topic] | `${CLAUDE_SKILL_DIR}/references/[file].md` | [condition] |
```

## Template 3: Knowledge Skill

Use for complete specifications where all content is behavioral.

```markdown
---
name: verb-ing-noun
description: |
  [What it does — comprehensive spec reference]. Invoke whenever [broad domain claim].
  Triggers: "trigger1", "trigger2", "trigger3", "trigger4", "trigger5".
---

# [Domain] Specification

## Core Concepts
[Key concepts the agent needs to understand]

## Rules
[8-17 declarative rules as bullet items]

### Rule 1: [Name]
[Explanation and examples]

### Rule 2: [Name]
[Explanation and examples]

## Formats
[Specific format rules with examples]

## Common Patterns
[Patterns and idioms]

## Edge Cases
[What to do in unusual situations]

## References
| Topic | File | When to Load |
|---|---|---|
| Extended examples | `${CLAUDE_SKILL_DIR}/references/examples.md` | Need more example variety |
```

## Template 4: Coding Discipline Skill

Use for language/framework/platform conventions.

```markdown
---
name: verb-ing-noun
description: |
  [Language/framework] conventions, idioms, and toolchain. Invoke whenever working with [language/framework].
  Triggers: "write [language]", "review [language]", "[framework] code", "[language] style", "[framework] pattern".
---

# [Language/Framework] Coding Discipline

## Guiding Philosophy
[One paragraph: what this discipline values — readability, performance, safety, etc.]

## Rules

### 1. [Rule name]
[One-sentence rule + brief explanation + optional example]

### 2. [Rule name]
...

## Application: Writing Mode
[When generating new code — slightly relaxed]
- Apply all rules from above
- Default to [preferred pattern]
- [Additional guidance]

## Application: Reviewing Mode
[When reviewing existing code — strict]
- Flag every rule violation
- [Additional review criteria]
- Suggest fixes for each violation

## Integration
[Relationship to other skills]
- This skill takes precedence over [skill] for [domain]
- [Skill] takes precedence over this skill for [other domain]
- Compatible with [skill] when loaded together

## Pre-Delivery Checklist
- [ ] No TODO/FIXME placeholders
- [ ] All examples compile/parse correctly
- [ ] Rules are consistent with each other
- [ ] Each rule has at least one concrete example
```

## Template 5: Skill with References Only

Use when converting a task into a skill — start with a lean structure, add references as needed.

```markdown
---
name: verb-ing-noun
description: |
  [What it does]. Invoke whenever [broad domain claim].
  Triggers: "trigger1", "trigger2", "trigger3", "trigger4", "trigger5".
---

# [Skill Title]

IRON LAW: [The ONE mistake to prevent]

## Instructions
[4-8 key rules or steps that cover 80% of cases]

## Anti-Patterns
[2-4 critical anti-patterns]

## References
| Topic | File | When to Load |
|---|---|---|
| Full specification | `${CLAUDE_SKILL_DIR}/references/specification.md` | Default — always load for complete instruction |
| Examples | `${CLAUDE_SKILL_DIR}/references/examples.md` | Need concrete scenarios |
| Edge cases | `${CLAUDE_SKILL_DIR}/references/edge-cases.md` | Unusual inputs or conditions |

## Pre-Delivery Checklist
- [ ] Behavioral self-sufficiency: SKILL.md alone produces correct output
- [ ] Reference files provide genuine depth, not restated rules
- [ ] Route-to-reference list describes when to load each file
- [ ] Anti-patterns address non-obvious wrong approaches
```

## Template 6: Directory Bootstrap

The complete directory structure for a new skill:

```
skill-name/
├── SKILL.md
├── references/
│   ├── spec.md              # Detailed rules, edge cases
│   ├── examples.md          # Extended examples
│   └── troubleshooting.md   # Common issues and fixes
├── scripts/
│   └── tool-name.sh         # Deterministic helper scripts
└── assets/
    └── template-file.txt    # Output templates, never loaded into context
```
