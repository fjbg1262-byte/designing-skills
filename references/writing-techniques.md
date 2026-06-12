# Writing Techniques — Deep Reference

This document covers the refined writing techniques that measurably improve skill effectiveness.

## 1. Description Optimization

### The Keyword Bombing Technique

The description is evaluated by the model to decide whether to load the skill. Include every reasonable trigger phrase:

```
Triggers: "create skill", "design skill", "new skill", "write skill",
"skill specification", "skill standard", "skill best practices",
"make a skill", "evolve skill", "precipitate skill", "generate skill",
"skill template", "skill from task", "skill engineering", "skill quality"
```

Cover these trigger categories:
- **Action phrases**: "create X", "design X", "write X"
- **Problem statements**: "X not working", "need to X", "how to X"
- **Domain terms**: "X specification", "X standard", "X pattern"
- **Industry jargon**: specific terms your target users would use

### The Activation-Value Test

Every token in the description must increase activation probability. Test each token:
- Does this help the model decide YES to load?
- Does this help the model decide NO to load? (equally valuable — prevents false positives)
- If neither → remove it

### Good vs Bad Descriptions

**Bad** (vague, no triggers, first person):
> "I help you create better skills for Claude Code. This skill contains best practices and patterns."

**Good** (function + triggers + third person):
> "Design, evolve, and standardize Claude Code skills using community-vetted best practices. Invoke whenever task involves creating a new skill, improving an existing skill, fixing a skill, packaging a skill, converting a completed task into a skill, or learning how skills work. Triggers: 'create skill', 'design skill', 'new skill', 'write skill'..."

### Description Checklist
- [ ] Leads with function (what it does), not a slogan
- [ ] Starts "Invoke whenever..." or equivalent broad claim
- [ ] Lists 8+ specific trigger keywords
- [ ] Third person, active voice
- [ ] Under 1024 characters
- [ ] Every token could plausibly affect activation

## 2. U-Shaped Attention Strategy

### The Attention Curve

Research shows models allocate attention following a U-shaped curve:

```
┌────────────────────────────────────────────┐
│  TOP 20% │        MIDDLE 60%      │ BOTTOM │
│ (primacy)│                        │ (recency)
├──────────┼────────────────────────┼─────────┤
│ Iron Law │ Detailed rules         │ Checklist│
│ Identity │ Route-to-reference list│ Reinforced│
│ Philosophy│ Examples              │ rules    │
│ Critical │ Edge cases             │ Quality  │
│ constraints│ Anti-patterns        │ checks   │
└──────────┴────────────────────────┴─────────┘
```

### Primacy Zone (Top 20%)
Place here:
- Iron Law or core constraint (the ONE mistake to prevent)
- Skill identity: who the agent is when this skill is loaded
- Guiding philosophy
- Critical must-follow rules

### Recency Zone (Bottom 20%)
Place here:
- Reinforced critical rules (rephrase from top, don't copy)
- Pre-delivery checklist
- Quality checks
- Final reminders

### Dual-Placement Strategy
For must-follow rules, state at the top AND reinforce at the bottom using different phrasing:
- **Top (primacy)**: Principle — "Every line must justify its token cost"
- **Bottom (recency)**: Checklist item — "Run deletion test: would removing each rule change output?"

## 3. Structured Data Format Rules

### Accuracy Impact
Format choice affects LLM accuracy by up to 16pp on identical content. Choosing the right format matters.

### Decision Tree

```
Is the data comparing items across multiple criteria?
├── YES → Is removing a column would lose comparative meaning?
│   ├── YES → Use a Markdown table (decision matrices, feature comparisons)
│   └── NO  → Use a KV list
└── NO  → Is order important?
    ├── YES → Use a numbered list
    └── NO  → Is it a single rule/constraint?
        ├── YES → Use a bullet list
        └── NO  → Use a KV list (preferred) or bullet list
```

### KV Lists (Preferred for Independent Data)

```markdown
| Content Type | Location |
|---|---|
| Behavioral rules | SKILL.md body |
| Detailed rubrics | references/ |
```

**Never** for independent entries:
```markdown
| Rule | Applies To | Priority | Notes |
|---|---|---|---|
| Use KV lists | All skills | High | Better than tables |
| U-shaped attention | All skills | High | Dual-place rules |
```

KV list version (+8.8pp more accurate):
```markdown
- **Use KV lists**: for independent-entry data. Better than tables (+8.8pp).
- **U-shaped attention**: place critical rules in top and bottom 20%.
```

**Why KV lists win**: The model reads each entry independently. Tables require cross-referencing column headers and tracking which row you're in — cognitive load per item is higher. KV lists are "what is this → what about it," a natural model reading pattern.

### Tables (Only for 2D Comparisons)

```markdown
| Archetype | SKILL.md Size | References | Best For |
|---|---|---|---|
| Workflow | <500 lines | Yes | Multi-step processes |
| Knowledge | May exceed 500 | Rare | Specs, formats |
| Coding Discipline | <500 lines | Optional | Conventions |
```

The table test: "If removing a column loses comparative meaning → table. Otherwise → KV list."

### Numbered Lists (Only for Sequential Steps)

```markdown
1. Analyze the target SKILL.md
2. Check description against spec
3. Check frontmatter against spec
4. Check body against spec
5. Apply fixes
6. Validate
```

### Bullet Lists (For Non-Ordered Rules)

```markdown
- Lead with function, not slogans
- Claim broadly, then list specifics
- Include concrete trigger keywords
- Third person, active voice
```

## 4. Degrees of Freedom

### The Principle
Match specificity to fragility. Not every instruction needs the same level of prescriptiveness.

| Freedom Level | When to Use | Example |
|---|---|---|
| **High** | Multiple approaches valid, context-dependent | Text generation, creative tasks, code structure |
| **Medium** | Preferred pattern exists, some variation OK | Pseudocode, parameter conventions, naming |
| **Low** | Fragile operations, consistency critical | Exact CLI commands, API sequences, security protocols |

### How to Express Each Level

**High freedom**: Explain *why*, not just *what*. Provide guiding principles, not step-by-step.
> "When designing the skill's workflow, choose a structure that matches the task's natural phases. Consider the user's mental model — what would they expect to happen first? For most tasks, a linear checklist works well, but branching workflows may be needed for complex decisions."

**Medium freedom**: State the preferred pattern, note acceptable variations.
> "Use KV lists for independent data. Markdown tables are acceptable when you're comparing 2+ items across shared criteria — but if removing a column loses comparative meaning, use a table; otherwise use KV lists."

**Low freedom**: Be prescriptive with exact instructions.
> "Set `allowed-tools` to `[Read, Write]`. Do not add Bash unless the skill explicitly requires it. Run the init script with: `bash scripts/init-skill.sh <name>` — no flags, no arguments other than the name."

## 5. Declarative vs Procedural

### Default to Declarative

Declarative instructions (bullet-list rules, constraints) work better for most cases because:
- Models use factual constraints more reliably across varied inputs
- They generalize better to edge cases
- They don't break when input differs from expected

**Declarative**:
> - Description must lead with function
> - Description must include trigger keywords
> - Description must be third person, active voice
> - Description must be under 1024 characters

**Procedural** (same content, worse):
> 1. Write a description that leads with function
> 2. Make sure to include trigger keywords
> 3. Use third person and active voice
> 4. Keep it under 1024 characters

### When to Use Procedural

Use numbered steps ONLY when:
1. Order genuinely matters (Step B depends on Step A)
2. Skipping a step produces wrong output
3. The sequence is not obvious

Keep procedures to 10-15 steps max. Decompose longer procedures into sub-procedures (Hierarchical Task Networks):

```markdown
## Main Workflow
1. Analyze
2. Fix
3. Validate (load references/evaluation.md for checklist)

## Sub-procedure: Analyze
1. Load target SKILL.md
2. Check description...
3. Check frontmatter...
```

## 6. Positive Directives

State rules as positive, contextually relevant directives:

**Instead of**: "Don't make the description vague"
**Write**: "Lead the description with a concrete function statement"

**Instead of**: "Don't use first person"
**Write**: "Use third person, active voice"

### When Anti-Patterns Help

Anti-pattern tables are valuable when the "don't" side is genuinely non-obvious from the positive rule. Use sparingly.

**Good anti-pattern** (the wrong way is not obvious):
| Instead of This | Do This |
|---|---|
| One massive SKILL.md (>500 lines) | Progressive disclosure: SKILL.md + references/ |
| Tables for independent entries | KV lists (+8.8pp accuracy) |

**Unnecessary anti-pattern** (the wrong way is obvious from the positive rule):
| Instead of This | Do This |
|---|---|
| Vague description | Specific description |

## 7. Question-Style Instructions

Instead of giving vague directives, ask specific questions the model must answer:

**Vague directive**: "Ensure the skill description is good."
**Question-style**: "Could this description be more specific about what triggers the skill? Does it list the tools the user might mention?"

**Vague directive**: "Check for quality issues."
**Question-style**: "Is there any instruction the model could misinterpret? Are the examples specific enough to guide the right behavior?"

This works because models are trained to answer questions accurately. A question forces evaluation; a vague directive gets glossed over.

## 8. Templates in Output

When the skill generates output (documentation, plans, code), provide a concrete template rather than describing the format in prose:

**Instead of describing**: "Write a skill with frontmatter, an Iron Law, a workflow checklist, and a pre-delivery checklist at the bottom."

**Provide a template**:
```markdown
---
name: skill-name-here
description: |
  [What it does]. Invoke whenever [broad domain]...
  Triggers: [keyword1], [keyword2]...
---

# Skill Name

IRON LAW: [The one mistake to prevent]

## Workflow
[...]
```

Models pattern-match well against concrete structures. Short templates go inline; longer ones go in `assets/`.

## 9. Validation Loops

Pattern: Do → Run validator → Fix issues → Repeat until passes.

For skills that generate code or structured output, include a validator reference and a loop instruction:

> 1. Generate the output
> 2. Load `references/validator.md`
> 3. Check each validation rule
> 4. Fix any violations
> 5. Repeat steps 2-4 until no violations remain

## 10. Plan-Validate-Execute Pattern

For batch or destructive operations:
1. Create a structured intermediate plan
2. Validate the plan against a source of truth (script or reference)
3. Present to user for confirmation ⛔
4. Execute the validated plan

The key is a validation step that gives the agent enough information to self-correct before involving the user.
