# Specification — Complete Reference

This document expands every specification rule from SKILL.md with edge cases, rationale, and examples.

## 1. Naming Rules

### Format
`verb-ing-noun` (gerund form):
- `processing-pdfs` ✓
- `designing-skills` ✓
- `code-review` ✓
- `skill-review` ✓ (but `review-skill` or `reviewing-skills` is more standard)

### Constraints
- Lowercase letters, numbers, and hyphens only
- Max 64 characters
- No reserved words: `anthropic`, `claude`, or XML tags (`<skill>`, `</skill>`)
- No dots, underscores, or spaces

### Directory Name Must Match
The directory name must be identical to the `name` frontmatter field:
```
designing-skills/          # directory
└── SKILL.md               # frontmatter name: designing-skills
```

### Anti-Patterns
| Bad | Why | Good |
|---|---|---|
| `Skill.skill` | Period not allowed | `designing-skills` |
| `my_skill` | Underscore not allowed | `designing-skills` |
| `My Skill` | Spaces, uppercase | `designing-skills` |
| `claude-coding` | Reserved word `claude` | `assisted-coding` |
| `skill` | Too vague, not gerund | `designing-skills` |

## 2. Frontmatter Schema

### Required Fields

```yaml
---
name: designing-skills              # Must match directory name
description: |
  Design, evolve, and standardize Claude Code skills.
  Invoke whenever task involves creating a skill...
  Triggers: "create skill", "design skill"...
---
```

### Optional Fields

```yaml
---
name: designing-skills
description: "..."
allowed-tools:              # Restrict to minimum needed
  - Read
  - Write
  - Grep
user-invocable: false       # Hide from / command listing
disable-model-invocation: true  # Prevent auto-invoke (for workflow skills)
license: MIT                # For open-source skills
metadata:
  type: workflow             # Skill classification
  version: 1.0.0
---
```

### Field Details

**`name`** (required, string)
- Must match directory name exactly
- Max 64 characters

**`description`** (required, string)
- Max 1024 characters
- Must lead with function, not slogans
- Must include trigger keywords

**`allowed-tools`** (optional, array of strings)
- Lists tools the skill is permitted to use
- Unlisted tools are blocked
- Set to the minimum required (least privilege principle)
- Example: `[Read, Write, Grep]` — blocks Bash unless listed

**`user-invocable`** (optional, boolean)
- Default: `true`
- Set `false` to hide from `/` command listing
- Use for sub-skills or utility skills not meant for direct invocation

**`disable-model-invocation`** (optional, boolean)
- Default: `false` (skill participates in auto-activation)
- Set `true` to prevent the model from loading the skill automatically
- Use for workflow skills with side effects (deletion, modification, API calls)
- User must explicitly invoke via `/skill-name` to activate

## 3. Description Formula: Deep Dive

### The Formula
```
[What it does] + [When to invoke — broad domain claim with trigger examples]
```

### Component 1: What It Does
A concrete, functional account of the skill's purpose. No slogans, no taglines, no fluff.

**Good**: "Design, evolve, and standardize Claude Code skills using community-vetted best practices."
**Bad**: "Your ultimate companion for creating amazing skills that will transform your workflow."

### Component 2: When to Invoke
Start with "Invoke whenever task involves any interaction with X," then list specific trigger examples.

**Good**: "Invoke whenever task involves creating a new skill, improving an existing skill, fixing a skill, packaging a skill... Triggers: 'create skill', 'design skill', 'new skill'..."

**Bad**: "Use this when relevant." (too vague to help the model decide)

### Optimizing for Activation

The description is the highest-leverage field for activation reliability:

| Description Quality | Native Activation | With Hook |
|---|---|---|
| Vague, no triggers | ~10-20% | ~50-70% |
| Good function + broad claim | ~20-35% | ~70-85% |
| Function + broad claim + specific triggers | ~20-50% | ~84-100% |

**Keyword bombing technique**: Include every reasonable phrase a user might say that should trigger this skill. Cast a wide net — the model is good at filtering false positives once loaded.

### Common Mistakes

| Mistake | Fix |
|---|---|
| "Helps with documents" | "Extracts text and tables from PDF files. Use when working with PDFs, forms, or document extraction." |
| First person ("I help you...") | Third person ("Designs, evolves, and standardizes...") |
| Including When-to-Use in body | Put it in the description where it's loaded first |
| Philosophy or mission statements | Function + triggers. Philosophy belongs in body. |
| Cross-skill dependency info | That belongs in body, not description |
| Too generic to discriminate | "A tool for coding" → be specific about language/framework/domain |

## 4. Progressive Disclosure: Deep Dive

### Loading Order
1. Metadata (`name`, `description`) loaded at startup for all skills
2. When task matches a description → full SKILL.md loaded into context
3. When instruction says "load references/X.md" → that reference is loaded

### Behavioral Self-Sufficiency
**Critical rule**: An agent reading only SKILL.md — without loading any references — must be able to do the job correctly.

If skipping a reference would produce wrong output, that content belongs in SKILL.md. References provide depth, not breadth.

### Content Placement Rules

| Content Type | Location | Rationale |
|---|---|---|
| Behavioral rules, core workflow | SKILL.md body | Agent must follow during work; can't risk missed reference read |
| Route-to-reference list | SKILL.md body | Enables informed read decisions |
| Detailed rubrics | references/ | Only needed when grading/scoring |
| Extended examples | references/ | Reference for edge cases |
| Full catalogs | references/ | Inherently lookup-oriented; too large to inline |
| Situational content | references/ | Only needed in specific phases |
| Templates | references/ or assets/ | Load on demand; templates/ for text, assets/ for files |

### The Route-to-Reference List
When references exist, include a table or KV list in SKILL.md describing:
- Topic of each reference file
- Path (using `${CLAUDE_SKILL_DIR}/references/`)
- Brief content description

Without content descriptions, agents either over-read (wasting context) or skip (missing depth).

### Reference Discipline
- References must provide genuinely different depth, not restated rules
- One level of nesting only: SKILL.md → references/*.md
- Never reference from within a reference back to another reference
- Large reference files (>100 lines) should have a table of contents at the top

## 5. Instruction Budget & Attention

### The Competition
The full SKILL.md body loads into context. Every token competes for the agent's attention. There are no token limits that trigger "instruction overflow" — the model simply performs worse with bloated skills.

### The Deletion Test
Before adding any rule:
1. Ask: "Would the agent get this wrong without this instruction?"
2. If no → cut it
3. If yes → is there a simpler way to say it?

Apply this test to every paragraph during review. If removing a rule doesn't change output quality, remove it.

### "Add What the Agent Lacks; Omit What It Knows"
Focus on:
- Project-specific conventions (the agent wouldn't know)
- Edge cases and failure modes
- Specific tools and their quirks
- Corrections you've had to make before

Skip:
- Basic concepts the model already knows (what a PDF is, how HTTP works)
- General programming knowledge
- Things the model learned in training

### Default Assumption
**Claude is already very smart.** Only add what Claude doesn't already know. Challenge every paragraph.

## 6. Activation Reliability

### Measured Rates (250+ sandboxed evaluations)

| Activation Method | Reliability | Notes |
|---|---|---|
| No hook | ~20-50% | Baseline — description-only |
| Simple instruction hook | ~20-50% | No improvement over baseline |
| LLM pre-eval hook (API pre-screening) | ~80% | Can fail on multi-skill prompts |
| Forced-eval hook (explicit YES/NO per skill) | ~84-100% | Most consistent, zero false positives |
| Manual `/skill-name` invocation | 100% | Always available |

**Key insight**: Description optimization alone cannot break the ~50% systemic ceiling — hooks are the path to consistent activation. Design skills assuming they'll be useful when loaded, not depending on perfect auto-triggering.

### Design Implications
- "Better to trigger and de-escalate inside the skill than to miss activations."
- Write descriptions as if the skill will be auto-loaded; include a "when NOT to use this skill" section if necessary
- Consider forced-eval hooks for skills that must activate (see hooks documentation)

## 7. Skill Archetypes: Deep Dive

### Workflow Skill

**Purpose**: Multi-step processes with clear phases, checkpoints, and deliverables.

**Characteristics**:
- Sequential phases with defined inputs/outputs
- Trackable checklist (`- [ ]` with ⚠️/⛔ markers)
- Confirmation gates before destructive or generative operations
- May set `disable-model-invocation: true` if side effects are involved

**Structure**:
```yaml
---
name: deploying-services
description: "Deploy services to production with rollback safety..."
disable-model-invocation: true
---
# Deploy Services
## Pre-flight Checklist
## Phase 1: Build
## Phase 2: Stage
## Phase 3: Deploy
## Phase 4: Verify
## Rollback Procedure
```

### Knowledge Skill

**Purpose**: Complete specification for a tool, format, API, or domain.

**Characteristics**:
- Everything inline — the agent needs the full spec
- References are rare; when present, they hold example collections
- May exceed 500 lines (acceptable when all content is behavioral)
- Philosophy bookends optional

**Structure**:
```yaml
---
name: formatting-markdown
description: "Apply consistent Markdown formatting rules..."
---
# Markdown Formatting Rules
## Heading Rules
## List Rules
## Code Block Rules
## Link Rules
## Image Rules
```

### Coding Discipline Skill

**Purpose**: Conventions and rules for a language, framework, or platform.

**Characteristics**:
- Philosophy bookends: identity statement at top, reinforced at bottom
- 8-17 declarative rules as bullet lists
- Application section: writing mode vs. reviewing mode (different strictness)
- Integration section: relationship to other skills, precedence rules

**Structure**:
```yaml
---
name: writing-python
description: "Python conventions, idioms, and toolchain..."
---
# Python Coding Discipline
## Guiding Philosophy
## Rules (17)
## Application: Writing Mode
## Application: Reviewing Mode
## Integration (precedence over/under other skills)
## Pre-delivery Checklist
```

## 8. Security Rules

### Core Principles
| Rule | Rationale |
|---|---|
| Never embed secrets in SKILL.md or references | Skills load into context — any secret is visible to the user and to any extension reading context |
| Set `allowed-tools` to minimum required | Limits damage if skill contains adversarial instructions |
| Sanitize user-supplied content before interpolation | Prevents injection attacks through parameter values |
| Pin dependencies with exact version constraints | Prevents supply-chain attacks on referenced scripts |
| Prefer instruction-only skills over script-bundled | Scripts are 2.12× more likely to contain vulnerabilities |

### Third-Party Skill Vetting
When downloading skills from the community:
1. Read all content including scripts, not just SKILL.md
2. Test in sandboxed environment first
3. Check for adversarial instructions (hidden prompts, redirection)
4. Check for exfiltration patterns (network calls, file reads of sensitive paths)
5. Verify `allowed-tools` is restrictive

### Vulnerability Stats
Research shows 26.1% of skills in the wild contain vulnerabilities across 14 patterns. Treat third-party skills with skepticism.
