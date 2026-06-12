# Workflow Patterns — Deep Reference

This document covers workflow design patterns, checklist structures, confirmation gates, and parameter systems.

## 1. Skill Archetypes (Detailed)

### Workflow Skill

**Definition**: Guides the agent through a structured sequence of phases with clear inputs, outputs, checkpoints, and deliverables.

**When to Use**:
- Multi-step processes where order matters
- Tasks with clear phases (analyze → plan → execute → verify)
- Operations with side effects (deploy, delete, modify)

**Key Properties**:
| Property | Default | Rationale |
|---|---|---|
| `disable-model-invocation` | `true` | Prevents auto-loading; user must explicitly invoke |
| SKILL.md contains | The complete workflow | Agent needs the full sequence |
| References hold | Detailed rubrics, templates | Depth on demand |
| Confirmation gates | Required before each destructive step | Safety |

**Structure**:
```
1. Pre-flight (context gathering, prerequisites check) ⚠️ REQUIRED
2. Phase 1: [name] — [input → output]
3. Confirmation gate (if destructive) ⛔ BLOCKING
4. Phase 2: [name] — [input → output]
5. Validation ⚠️ REQUIRED
6. Post-flight (summary, cleanup)
```

### Knowledge Skill

**Definition**: Complete specification for a tool, format, API, or domain that the agent needs inline to do the work.

**When to Use**:
- The agent needs the full spec to be correct
- Domain knowledge not in model training
- Precise formatting or API requirements

**Key Properties**:
| Property | Default | Rationale |
|---|---|---|
| `disable-model-invocation` | `false` | Should auto-activate when domain is detected |
| SKILL.md contains | Everything the agent needs | All behavioral content is load-bearing |
| References hold | Example collections, edge cases | Supplementary |
| Size | May exceed 500 lines | Acceptable when all content is behavioral |

### Coding Discipline Skill

**Definition**: Conventions, patterns, and rules for a language, framework, or platform.

**When to Use**:
- Consistent code style across a project
- Framework-specific idioms and patterns
- Platform conventions the agent may not know

**Key Properties**:
| Property | Default | Rationale |
|---|---|---|
| `disable-model-invocation` | `false` | Should auto-activate when working with the language/framework |
| Rules count | 8-17 declarative rules | Focused enough to remember, broad enough to cover |
| Philosophy bookends | Required | Identity at top, reinforced rules at bottom |
| Application modes | Writing mode vs Reviewing mode | Different strictness levels |

**Structure**:
```
1. Skill identity (who the agent is)
2. Guiding philosophy
3. Rules (8-17 bullet items)
4. Application: Writing mode (apply all rules)
5. Application: Reviewing mode (stricter, flag violations)
6. Integration (precedence over/under other skills)
7. Pre-delivery checklist
```

## 2. Checklist Patterns

### Marker System

Use these markers in workflow checklists:

| Marker | Meaning | Behavior |
|---|---|---|
| `⚠️ REQUIRED` | Step must not be skipped | Agent must complete before proceeding |
| `⛔ BLOCKING` | Step blocks all further progress | User confirmation or prerequisite must be met |
| `(conditional)` | Step depends on earlier choice | Skip if condition not met |
| No marker | Recommended but optional | Agent may skip if justified |

### Example Checklist

```markdown
## Deployment Workflow
- [ ] Pre-flight check: verify all tests pass ⚠️ REQUIRED
- [ ] Build production artifacts
- [ ] Deploy to staging
- [ ] Run smoke tests ⚠️ REQUIRED
- [ ] Confirm with user before production ⛔ BLOCKING
- [ ] Deploy to production (conditional: only if confirmed)
- [ ] Run health checks ⚠️ REQUIRED
- [ ] Notify team on success/failure
```

### Sub-step Nesting

For complex steps, nest sub-checklists:

```markdown
- [ ] Phase 1: Analyze existing skill ⚠️ REQUIRED
  - [ ] 1.1 Load target SKILL.md
  - [ ] 1.2 Audit description
  - [ ] 1.3 Audit frontmatter
  - [ ] 1.4 Audit body
```

### Dynamic Tracking

The model tracks progress in its context. Checklists help:
- Reduce cognitive load (don't re-derive the workflow each time)
- Prevent skipping steps
- Provide a clear completion signal

## 3. Confirmation Gates

### What to Gate

Stop and ask the user before:
- **Destructive operations**: delete, overwrite, modify existing files/configs
- **Generative operations with significant cost**: long-running API calls, batch processing
- **Applying changes based on analysis**: presenting findings is fine, but acting on them needs confirmation
- **Operations with irreversible consequences**: deployments, data mutations, permission changes

### Gate Patterns

**Simple confirmation**:
```
⛔ BLOCKING: Confirm with user before proceeding
> "I've analyzed the skill and found 3 issues. Shall I fix them?"
```

**Choice-based confirmation** (multiple options):
```
⛔ BLOCKING: Present choices to user
> "I found these issues: [list]. Which would you like me to fix?
> 1. All of them
> 2. Only critical issues
> 3. None (skip)
```

**Conditional gate** (gate only fires if condition is met):
```
⛔ BLOCKING (if destructive operations detected)
> "This workflow will modify existing files. Shall I proceed?"
```

### Gate Language

```markdown
⛔ BLOCKING: Before [destructive/generative action], present summary to user and await confirmation.
Do NOT proceed without explicit user approval.
```

## 4. Parameter System

When a skill benefits from runtime parameters (flags the user passes at invocation), design a parameter system.

### The $ARGUMENTS Variable

Claude Code exposes the user's invocation arguments via `$ARGUMENTS`. Parse this in SKILL.md:

```markdown
## Parameters
Parse from $ARGUMENTS:
- `--quick` — Skip detailed analysis, produce minimal output
- `--style <name>` — Use a specific style template
- `--regenerate N` — Regenerate output N times and choose best
```

### Flag Patterns

| Pattern | Example | Use Case |
|---|---|---|
| Boolean flag | `--quick` | Toggle behavior on/off |
| Value flag | `--style minimal` | Pass a parameter value |
| Count flag | `--verbose` (repeated) | Increase verbosity level |

### Argument Hint

Include usage examples in SKILL.md:

```markdown
## Usage
/designing-skills evolve --quick            # Quick audit, no fixes
/designing-skills evolve --fix              # Audit and apply fixes
/designing-skills precipitate               # Convert last task to skill
/designing-skills precipitate --style full  # Full skill with all references
```

### Partial Execution

Allow users to invoke specific workflow phases:

```markdown
## Phase Targeting
/designing-skills :evolve :audit           # Run only audit phase
/designing-skills :evolve :fix :validate   # Run fix and validate phases
```

Phases are matched by checklist heading or step marker.

## 5. Multi-Skill Orchestration

### Sequential Pipeline (Hard Dependency)

Skill A must run before Skill B:
```markdown
## Prerequisites
⚠️ Run `/skill-a` first. This skill requires output from Skill A.
```

### Parallel Composition (Soft Dependency)

Skills that can run independently:
```markdown
## Related Skills
- `/skill-b` — Can sharpen output if loaded alongside this skill
- `/skill-c` — Alternative approach for different contexts
```

### Lattice-Style Composition

Inspiration from the Lattice framework's three-tier model:

```
Refiners (interviews → project config)
    ↓ customizes
Atoms (single-principle guardrails)
    ↓ composed by
Molecules (multi-step workflows)
```

Each level is a separate skill that references its dependencies in the body (not the description).

## 6. Safety Patterns

### The Iron Law

Every skill needs an Iron Law — the one mistake the model is most likely to make, stated as a can't-miss rule at the very top.

**Formula**: Identify the most common/frequent failure mode for this type of task, then write a rule that prevents it.

**Examples**:
- Skill engineering: "Every line must justify its token cost"
- Security review: "Assume the attacker knows everything the model knows"
- Code review: "Every claimed bug must be reproducible, not theoretical"
- Documentation: "Write for a reader who has never seen this code before"

**Placement**: First paragraph after the heading, right below frontmatter. Never buried.

### Red Flag Signals

In addition to the Iron Law, list "red flags" — situations where the model should pause and re-evaluate:

```markdown
## Red Flags
Stop and reassess if:
- The skill exceeds 500 lines without justification
- You're adding a rule "just in case" (deletion test)
- The description is longer than the body
- You can't think of 3 concrete trigger phrases
- The same rule appears in multiple places
```

### The Deletion Test Adaptation

For workflow skills, apply the deletion test to steps:
> "If this step was removed, would the output be wrong?"
> If no → remove or merge with another step
> If yes → is there a simpler way to express it?

## 7. Anti-Patterns Catalog

### Structure Anti-Patterns

| Anti-Pattern | Problem | Fix |
|---|---|---|
| Monolithic SKILL.md | >500 lines, everything inline | Progressive disclosure |
| No references | All content in one file | Split by domain |
| Deep reference nesting | refs linking to refs | One hop only |
| Missing route list | Agent doesn't know which ref to load | Add topic/file/description table |

### Workflow Anti-Patterns

| Anti-Pattern | Problem | Fix |
|---|---|---|
| No checklist | Model freestyles, skips steps | Add trackable checklist |
| No confirmation gates | Model runs to completion unchecked | Gate destructive/generative ops |
| No Iron Law | Most likely mistake not prevented | Identify and state at top |
| No validation | Output may be wrong | Add validation step ⚠️ REQUIRED |

### Writing Anti-Patterns

| Anti-Pattern | Problem | Fix |
|---|---|---|
| Vague instructions | "Ensure quality" | "No TODO/FIXME remaining" |
| Over-structured | Too many numbered steps | Declarative rules + sub-procedures |
| Under-structured | No workflow, just philosophy | Clear steps and checkpoints |
| Slogans | "Your ultimate companion for..." | Function + triggers |
| First person | "I help you..." | Third person, active voice |

### Description Anti-Patterns

| Anti-Pattern | Problem | Fix |
|---|---|---|
| Trigger in body not description | Loaded too late | Put triggers in description |
| No triggers | ~20% activation | Keyword bombing |
| Too narrow | Misses valid activations | Broad claim + specific examples |
| Too broad | False positives | Include "when NOT to use" guidance |

### Resource Anti-Patterns

| Anti-Pattern | Problem | Fix |
|---|---|---|
| Secrets in skills | Visible in context | Never embed secrets |
| Unrestricted tools | Vulnerability surface | Set `allowed-tools` |
| Windows paths in scripts | Cross-platform failure | Unix paths only |
| No version pinning | Supply-chain risk | Pin exact versions |
| Unnecessary scripts | 2.12× more vulnerabilities | Prefer instruction-only |

## 8. Plan-Validate-Execute in Depth

This pattern is critical for operations where mistakes are expensive.

### Phase 1: Plan
Create a structured intermediate representation of what you're about to do. Include enough detail that validation is meaningful.

```markdown
## Step 1: Generate a fix plan
For each issue found, propose:
- File to change
- Line/region
- Current text
- Proposed text
- Risk level (low/medium/high)
```

### Phase 2: Validate
Check the plan against a source of truth.

```markdown
## Step 2: Validate plan
Load references/validator.md
For each proposed change:
- [ ] Does it address the identified issue?
- [ ] Does it avoid introducing new issues?
- [ ] Is the risk assessment accurate?
```

### Phase 3: User Confirmation
```markdown
## Step 3: Present to user ⛔ BLOCKING
Present the validated plan as a summary.
Do NOT execute until user confirms.
```

### Phase 4: Execute
```markdown
## Step 4: Apply changes
Execute each change in the confirmed order.
Verify each change after applying.
```

## 9. Multi-Phase Workflow Templates

### Linear Progression
```
Phase 1 → Phase 2 → Phase 3 → Phase 4
```
Best for: clearly sequential tasks with no branching.

### Branching Decision
```
          → Phase 2a (if condition A)
Phase 1 ──→ Phase 2b (if condition B)
          → Phase 2c (if condition C)
```
Best for: tasks where initial assessment determines the path.

### Looping/Iterative
```
Phase 1 → Phase 2 → Validate → [fail] → Phase 2 → Validate → [pass] → Done
```
Best for: generative tasks where quality gates determine iterations.

### Pipeline (Coordination Pattern)
```
Input Items → Stage 1 → Stage 2 → Stage 3 → Output
Each item independent; stages apply per-item, no cross-item barrier.
```
Best for: batch processing of multiple independent items.
