# Task Extraction — The Precipitate Process

This guide covers how to convert a completed task or conversation into a reusable, standard-compliant skill. This is the full implementation of the `precipitate` mode.

## Why Extract Tasks Into Skills

| Benefit | Why |
|---|---|
| Reusability | Next time the task arises, Claude already knows how |
| Consistency | Every run follows the same proven process |
| Shareability | Team members benefit from your discoveries |
| Improvement | Each extraction documents what worked and what didn't |
| Standardization | Converts tacit knowledge (in-context learning) into explicit skill |

## When to Precipitate

Good candidates for skill extraction:
- You completed a task involving 3+ steps that you'd do again
- You made corrections that would be useful next time
- The task follows a pattern (not one-off)
- The task had specific formats, tools, or conventions
- The task required knowledge Claude didn't have by default

## The Extraction Process

### Step 1: Audit the Task Transcript ⚠️ REQUIRED

Review what happened and capture these categories:

#### What Was the Goal?
```markdown
Task: [one-line description]
Input: [what you started with — file, URL, question, etc.]
Output: [what was produced — file, analysis, summary, etc.]
Tools used: [Read, Write, Bash, Grep, WebSearch, etc.]
```

#### What Steps Were Taken?
List in order. Number important. Mark which steps were:
- ⚠️ Critical (can't skip)
- (info) Only needed for context
- 🔁 Repeated (loop/iteration)

#### What Corrections Were Made?
These are THE MOST VALUABLE signals for skill rules. Every correction is a rule waiting to be written.

```markdown
Correction 1: "I suggested X, you told me to use Y instead"
→ Rule: "Always use Y for this task" (or "Prefer Y over X")

Correction 2: "I used format A, you wanted format B"
→ Rule: "Output must follow format B"
```

#### What Did the Agent Get Wrong Without Guidance?
These become the Iron Law and critical rules.

```markdown
Failure: "Agent chose the wrong library"
→ Iron Law: "Use library X for all Y operations"

Failure: "Agent made files outside the project directory"
→ Rule: "All operations must stay within the project root"
```

#### What Did the Agent Do Well?
These become defaults — things the skill should do without being told.

```markdown
Success: "Agent correctly identified the error from the log"
→ Default: Include "analyze error logs" as a standard step
```

### Step 2: Identify Generalization Boundaries

A task extraction produces a skill, not a transcript. Generalize specifics into patterns.

| Specific (from task) | Generalized (for skill) |
|---|---|
| "Fix the SELECT * in users.sql" | "Review SQL queries for SELECT * anti-pattern" |
| "Use React 18's useDeferredValue" | "Apply React performance patterns for expensive renders" |
| "Deploy to staging-01 server" | "Execute deployment checklist before production push" |

**The Generalization Question**: "Would this instruction be correct for a similar but different instance of this task?"

- If yes → keep as a rule
- If no → make it an example, not a rule
- If maybe → make it conditional with context markers

### Step 3: Define the Skill Boundaries

Ask these three questions:

1. **What is this skill FOR?** (positive scope)
   - "Extracting text from PDFs" — not "document processing"
   - "Reviewing Python code for PEP 8 compliance" — not "code review"

2. **What is this skill NOT for?** (negative scope — prevents overactivation)
   - "Not for scanned images (use OCR skill)"
   - "Not for architectural review (use design-review skill)"

3. **How specific should it be?** (degrees of freedom)
   - High: Multiple valid approaches exist (text summarization)
   - Medium: Preferred pattern, some variation OK (code structure)
   - Low: Exact commands required (CLI operations)

### Step 4: Choose the Archetype

Based on the task structure, pick:

| If the task... | Choose |
|---|---|
| Has clear phases with ordering | Workflow skill |
| Is about knowing rules/conventions | Coding Discipline skill |
| Is about knowing a tool/format/spec | Knowledge skill |
| Is a simple repeatable process | Simple skill (workflow subset) |
| Involves interviewing/adapting | Refiner skill (Lattice-style) |

### Step 5: Write the Skill (following specification rules)

Follow the appropriate template from `references/templates.md`:

1. **Frontmatter**: name (verb-ing-noun), description with trigger keywords
2. **Iron Law**: The one mistake to prevent (from the corrections category above)
3. **Workflow/Instructions**: The critical steps, ordered and checklisted
4. **Confirmation Gates**: Stop before destructive/generative operations
5. **Anti-Patterns**: The mistakes that were made (from the corrections)
6. **Pre-Delivery Checklist**: Concrete verifiable checks

### Step 6: Add Context-Specific References

If the task involved:
- A specific format → `references/spec.md` with format rules
- Specific examples → `references/examples.md`
- Troubleshooting → `references/troubleshooting.md`
- Commands/scripts → `scripts/` directory

### Step 7: Validate ⚠️ REQUIRED

Run the pre-delivery checklist from `references/evaluation.md`:
- [ ] Name: verb-ing-noun, lowercase, hyphens only
- [ ] Name: max 64 chars, no reserved words
- [ ] Description: explains WHAT and WHEN to use
- [ ] Description: third person, max 1024 chars
- [ ] Description: includes trigger keywords
- [ ] SKILL.md: under 500 lines (ideally under 300)
- [ ] Iron Law or core constraint at top
- [ ] Trackable workflow checklist with ⚠️/⛔ markers
- [ ] References: one level deep from SKILL.md
- [ ] Behavioral self-sufficiency: SKILL.md alone works
- [ ] Critical rules dual-placed (top + bottom 20%)
- [ ] KV lists used where appropriate
- [ ] Degrees of freedom matched to fragility
- [ ] Confirmation gates before destructive ops
- [ ] Anti-patterns address non-obvious mistakes
- [ ] Deletion test passed
- [ ] No secrets
- [ ] Consistent terminology throughout
- [ ] No time-sensitive info (dates, versions)
- [ ] Paths: Unix-style only

### Step 8: Present to User ⛔ BLOCKING

```markdown
## Skill Summary

**Name**: verb-ing-noun
**Archetype**: [Workflow | Knowledge | Coding Discipline]
**Description**: [one-line summary]

**Trigger keywords**: [keyword1], [keyword2], [keyword3], ...

**Files created**:
- SKILL.md (NN lines)
- references/[file].md (NN lines) — [purpose]
- scripts/[file].sh (NN lines) — [purpose]

**Pre-delivery checklist**: [N/N passed]

Shall I finalize and install this skill?
```

## Working with Existing Code or Output

Sometimes the "task" isn't a conversation but existing code or output. In that case:

1. **Read the code/output** to understand what it does
2. **Extract the implicit rules**: what patterns appear consistently?
3. **Interview approach**: If unclear, ask the user:
   - "What were the key decisions in this implementation?"
   - "What would you do differently next time?"
   - "What mistakes did you avoid or fix along the way?"

## Example Extraction Walkthrough

### Source Task
A user asked Claude to "review this Python file for bugs," and the conversation involved:
1. Claude found a potential SQL injection
2. User corrected: "We use parameterized queries everywhere, check for that"
3. Claude then found 3 places where f-strings were used instead of parameters
4. User said: "Also check for outdated type hints — we use Python 3.10+ syntax"

### Extracted Skill Profile

```
Name: auditing-python-security
Archetype: Coding Discipline

Iron Law: SQL injection is the #1 security risk — check every database interaction.

Rules extracted:
1. Flag any f-string or concatenation in SQL queries → must use parameterized
2. Check type hints are Python 3.10+ syntax (X | Y, not Union[X, Y])
3. [From what Claude did well]: Check for hardcoded secrets

Triggers: "security review python", "python audit", "check python for bugs"

Correction → Rule: "I missed SQL injection → check every DB interaction"
Correction → Rule: "Outdated type hints → enforce 3.10+ syntax"
Success → Default: "Correctly found hardcoded secrets → always check for this"
```

### Generated SKILL.md (Abbreviated)

```markdown
---
name: auditing-python-security
description: |
  Security audit Python code for common vulnerabilities.
  Invoke whenever reviewing Python code for bugs, security issues, or quality problems.
  Triggers: "security review", "python audit", "check python for bugs",
  "python security", "audit python", "review python code".
---

# Python Security Audit

IRON LAW: SQL injection is the #1 security risk — check every database interaction.

## Audit Checklist
- [ ] Scan for SQL injection vectors ⚠️ REQUIRED
  - [ ] f-strings in SQL queries
  - [ ] string concatenation in SQL queries
  - [ ] .format() or % formatting in SQL queries
- [ ] Check type hints are Python 3.10+ syntax ⚠️ REQUIRED
  - [ ] Flag Union[X, Y] → suggest X | Y
  - [ ] Flag Optional[X] → suggest X | None
- [ ] Scan for hardcoded secrets
  - [ ] API keys, tokens, passwords
  - [ ] Connection strings with credentials

## Anti-Patterns
| Instead of This | Do This |
|---|---|
| f"SELECT * FROM users WHERE id = {user_id}" | "SELECT * FROM users WHERE id = %s" with params=[user_id] |
| Union[str, int] | str \| int |
| Hardcoded "password = 'abc123'" | Environment variable or secret store |
```
