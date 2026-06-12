---
name: designing-skills
description: |
  Design, evolve, and standardize Claude Code skills using community-vetted best practices.
  Invoke whenever task involves creating a new skill, improving an existing skill, fixing a skill,
  packaging a skill, converting a completed task into a skill, or learning how skills work.
  Triggers: "create skill", "design skill", "new skill", "write skill",
  "skill specification", "skill standard", "skill best practices",
  "make a skill", "evolve skill", "precipitate skill", "generate skill",
  "skill template", "skill from task", "skill engineering", "skill quality",
  "skill review", "skill audit", "skill validation", "skill checklist",
  "meta-skill", "designing-skills".
---

# Skill Design Specification

IRON LAW: Every line in a skill must justify its token cost. If it doesn't make the model's output better, more consistent, or more reliable — cut it.

This meta-skill encodes the collective community wisdom on designing high-quality Claude Code skills. It operates in **two modes**.

## Modes

- **`evolve`** — Bring an existing skill up to current specification standards. Analyze its SKILL.md, check every spec rule, report gaps, fix them, then validate.
- **`precipitate`** — Convert a completed task or conversation into a reusable, standard-compliant skill. Extract patterns from what worked, generalize, and structure as a skill.

## Specification (Core Rules)

### 1. Naming
- Format: `verb-ing-noun` (gerund), e.g. `processing-pdfs`, `designing-skills`
- Lowercase letters, numbers, hyphens only
- Max 64 characters
- Reserved words prohibited: `anthropic`, `claude`, XML tags

### 2. Directory Layout
```
skill-name/
├── SKILL.md           # Required: workflow + instructions (<500 lines, <5000 tokens)
├── references/        # Optional: loaded into context on demand (one level deep only)
├── scripts/           # Optional: deterministic, repeatable operations
└── assets/            # Optional: used in output, never loaded into context
```

### 3. Frontmatter
Required:
- `name` — matches directory name
- `description` — max 1024 chars, leads with function

Optional:
- `allowed-tools` — restrict tools to minimum required (least privilege)
- `user-invocable` — set to `false` to hide from `/` listing
- `disable-model-invocation` — set to `true` for workflow skills with side effects

### 4. Description Formula
`[What it does] + [When to invoke — broad domain claim with trigger examples]`

- Lead with function, not slogans
- Claim broadly, then list specifics ("Invoke whenever task involves any interaction with X")
- Include concrete trigger keywords users might say
- Third person, active voice
- Every token must increase activation probability

### 5. Progressive Disclosure
- SKILL.md must be behaviorally self-sufficient: an agent reading only SKILL.md must do the job correctly
- References provide depth, not breadth — skip them and the skill still works
- References load on demand; tell the agent *when* to load each file
- One hop only: all reference files link directly from SKILL.md, never from other references

### 6. U-Shaped Attention
Models allocate attention unevenly:
- **Top 20% (primacy zone)**: Identity, philosophy, critical constraints, Iron Law
- **Middle (60%)**: Detailed rules by topic, route-to-reference list, examples
- **Bottom 20% (recency zone)**: Reinforced critical rules, quality checks, pre-delivery checklist

Dual-placement: state must-follow rules at the top AND reinforce at the bottom with different phrasing.

### 7. Structured Data Format
- **KV lists** — default choice for independent-entry data. +8.8pp accuracy vs tables.
- **Markdown tables** — only for genuinely 2D comparisons (decision matrices, feature comparisons)
- **Numbered lists** — only for sequential steps where order matters
- **Bullet lists** — for rules, directives, conventions with no ordering

The table test: "if removing a column loses comparative meaning → table. Otherwise → KV list."

### 8. Degrees of Freedom
Match specificity to task fragility:
- **High freedom** — multiple approaches valid, context-dependent (e.g. text generation)
- **Medium freedom** — preferred pattern exists, some variation acceptable (e.g. pseudocode/params)
- **Low freedom** — fragile operations, consistency critical (e.g. exact commands, scripts)

### 9. Declarative > Procedural
- **Declarative** (bullet-list rules, constraints) — for behavioral boundaries, conventions, safety guardrails. Default choice.
- **Procedural** (numbered steps) — for tasks with strict ordering. Cap at ~10-15 steps; decompose beyond that.

### 10. Positive Directives
State rules as positive, contextually relevant directives. List anti-patterns only when the "don't" side is genuinely non-obvious from the positive rule.

### 11. Skill Archetypes
- **Workflow Skill** — sequential phases with clear inputs/outputs and checkpoints. Use `disable-model-invocation: true` for skills with side effects.
- **Knowledge Skill** — complete specification for a tool, format, or API. Everything inline; may exceed 500 lines when all content is behavioral.
- **Coding Discipline Skill** — conventions and rules for a language/framework/platform. Philosophy bookends, 8-17 declarative rules, application/review modes.

### 12. Dependency Tiering
- **Hard dependency** — skipping produces wrong output. Use explicit `<prerequisite>` block or load-bearing step.
- **Soft dependency** — only sharpens output. Name in prose (Related Skills bullet) with no invoke pointer.

### 13. Security
- Never embed secrets anywhere in the skill
- Set `allowed-tools` to minimum required
- Sanitize user-supplied content before interpolation
- Prefer instruction-only skills over script-bundled (scripts are 2.12× more likely to contain vulnerabilities)
- When vetting third-party skills: read all content, verify in sandbox, check for adversarial instructions

## Workflow: Evolve an Existing Skill

```
[ ] Step 1: Load target SKILL.md
[ ] Step 2: Audit the description
    - [ ] Is it `[What it does] + [When to invoke]`?
    - [ ] Does it list concrete trigger keywords?
    - [ ] Is it third person, active voice?
    - [ ] Is it under 1024 chars?
[ ] Step 3: Audit the frontmatter
    - [ ] Does name match directory (verb-ing-noun, lowercase, hyphens)?
    - [ ] Is `allowed-tools` set to minimum?
    - [ ] Should `user-invocable: false` or `disable-model-invocation: true` apply?
[ ] Step 4: Audit the body
    - [ ] Is Iron Law or core constraint stated in top 20%?
    - [ ] Are critical rules dual-placed (top + bottom 20%)?
    - [ ] Are KV lists used instead of tables for independent data?
    - [ ] Are degrees of freedom matched to fragility?
    - [ ] Are rules declarative by default, procedural only when order matters?
    - [ ] Is behavioral self-sufficiency achieved (or references properly gated)?
    - [ ] Is the route-to-reference list present (if references exist)?
    - [ ] Does every line pass the deletion test?
[ ] Step 5: Apply fixes
[ ] Step 6: Validate against pre-delivery checklist (load references/evaluation.md)
[ ] Step 7: Present summary to user ⚠️ REQUIRED
```

## Workflow: Precipitate a Task into a Skill

```
[ ] Step 1: Collect task context
    - [ ] What was the goal?
    - [ ] What steps were taken?
    - [ ] What corrections were made (these are high-signal for skill rules)?
    - [ ] What tools were used?
    - [ ] What was the output format?
[ ] Step 2: Extract patterns ⚠️ REQUIRED
    - [ ] Identify 3+ concrete usage examples
    - [ ] Identify trigger scenarios and keywords
    - [ ] Identify what the agent got wrong without guidance (these become rules)
    - [ ] Identify what the agent did well (these become defaults)
[ ] Step 3: Choose archetype
    - [ ] Workflow? → sequential phases, checkpoints, potentially `disable-model-invocation`
    - [ ] Knowledge? → complete spec inline, reference for examples
    - [ ] Coding Discipline? → conventions, philosophy bookends, 8-17 rules
[ ] Step 4: Design architecture
    - [ ] What goes in SKILL.md? (core rules, workflow, must-know)
    - [ ] What goes in references/? (depth, edge cases, extended examples)
    - [ ] Are scripts needed? (deterministic, repeatable operations)
    - [ ] Are assets needed? (templates, files used in output)
[ ] Step 5: Write SKILL.md
    - [ ] Frontmatter (name, description with triggers)
    - [ ] Iron Law
    - [ ] Workflow checklist with ⚠️/⛔ markers
    - [ ] Confirmation gates before destructive/generative ops
    - [ ] Core rules (declarative, KV lists, matched DoF)
    - [ ] Anti-patterns (what NOT to do)
    - [ ] Route-to-reference list
    - [ ] Pre-delivery checklist at bottom
[ ] Step 6: Write references
[ ] Step 7: Validate against pre-delivery checklist ⚠️ REQUIRED
[ ] Step 8: Present to user for confirmation ⛔ BLOCKING
```

## Anti-Patterns

| Instead of This | Do This |
|---|---|
| One massive SKILL.md (>500 lines) | Progressive disclosure: SKILL.md + references/ |
| Vague description like "A tool for X" | `[What it does] + [When to invoke]` with trigger keywords |
| No workflow — model freestyles | Trackable checklist with ⚠️/⛔ markers |
| No confirmation gates | Stop before destructive/generative ops |
| Vague "ensure good quality" | Specific checks: "no TODO/FIXME remaining" |
| Tables for independent entries | KV lists (+8.8pp accuracy) |
| Numbered steps for non-sequential rules | Bullet lists (declarative) |
| Including README, CHANGELOG | Pure SKILL.md + references/ + scripts/ + assets/ |
| Hard-dependency pointer on soft dependency | Name in prose; no invoke pointer |
| Secrets anywhere in the skill | Never embed secrets; use allowed-tools |
| "When to Use" section in body | Put that in the description field |
| Arbitrary default → menus | Pick a single default; mention alternatives briefly |
| Telling what without explaining why | For freedom tasks, explain why; for fragile ops, be prescriptive |

## References

Load these on demand based on what the task needs:

| Topic | File | When to Load |
|---|---|---|
| Full specification rules | `${CLAUDE_SKILL_DIR}/references/specification.md` | Need complete spec reference with examples and edge cases |
| Writing techniques | `${CLAUDE_SKILL_DIR}/references/writing-techniques.md` | Crafting descriptions, optimizing attention placement, choosing format |
| Workflow patterns | `${CLAUDE_SKILL_DIR}/references/workflow-patterns.md` | Designing multi-step workflows, confirmation gates, parameter systems |
| Skill templates | `${CLAUDE_SKILL_DIR}/references/templates.md` | Need a starting template for a specific skill archetype |
| Task extraction | `${CLAUDE_SKILL_DIR}/references/task-extraction.md` | Running `precipitate` mode — extracting skill from task transcript |
| Evaluation & checklist | `${CLAUDE_SKILL_DIR}/references/evaluation.md` | Validating a skill before delivery, quality scoring |
| Init script | `${CLAUDE_SKILL_DIR}/scripts/init-skill.sh` | Bootstrap a new skill directory structure |
