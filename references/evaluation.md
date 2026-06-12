# Evaluation & Pre-Delivery Checklist

This document covers the validation process for ensuring a skill meets specification standards.

## Pre-Delivery Validation Checklist

Run this checklist before delivering any skill. Each check must pass.

### Structural Checks

| # | Check | Pass/Fail |
|---|---|---|
| 1 | Name: gerund format (`verb-ing-noun`) | |
| 2 | Name: lowercase, hyphens only | |
| 3 | Name: max 64 characters | |
| 4 | Name: no reserved words (`anthropic`, `claude`, XML tags) | |
| 5 | Description: explains WHAT (function) and WHEN (triggers) | |
| 6 | Description: third person, active voice | |
| 7 | Description: max 1024 characters | |
| 8 | Description: includes 5+ trigger keywords | |
| 9 | SKILL.md: under 500 lines | |
| 10 | SKILL.md: under 5000 tokens (approximate: lines × 10) | |
| 11 | Directory: name matches frontmatter `name` | |
| 12 | References: one level deep from SKILL.md (no nested refs) | |
| 13 | References: each file has a route-to-reference entry in SKILL.md | |
| 14 | No README.md, CHANGELOG.md, or other unnecessary files | |
| 15 | No example/placeholder files left from initialization | |

### Quality Checks

| # | Check | Pass/Fail |
|---|---|---|
| 16 | Has an Iron Law or core constraint at the top | |
| 17 | Has a trackable workflow checklist with ⚠️/⛔ markers | |
| 18 | Confirmation gates before destructive/generative operations | |
| 19 | Critical rules dual-placed (top 20% + bottom 20%) | |
| 20 | KV lists used for independent-entry data (not tables) | |
| 21 | Degrees of freedom matched to task fragility | |
| 22 | Rules are declarative (bullet list) by default, procedural only when order matters | |
| 23 | Uses question-style instructions, not vague directives | |
| 24 | Lists anti-patterns (what NOT to do) | |
| 25 | References loaded progressively with clear "when to load" instructions | |
| 26 | Behavioral self-sufficiency: SKILL.md alone produces correct output | |
| 27 | Deletion test passed: every rule justifies its token cost | |
| 28 | Positive directives: rules stated as "do this" not "don't do that" | |
| 29 | Consistent terminology throughout | |
| 30 | No time-sensitive info (dates, version numbers unless pinned) | |

### Resource Checks

| # | Check | Pass/Fail |
|---|---|---|
| 31 | No secrets anywhere in the skill | |
| 32 | `allowed-tools` set to minimum required | |
| 33 | Paths are Unix-style only (forward slashes) | |
| 34 | Scripts tested and executable (if present) | |
| 35 | Scripts pinned with exact version constraints (if present) | |
| 36 | No unnecessary scripts (prefer instruction-only) | |
| 37 | Large reference files (>100 lines) have a table of contents | |

### Completeness Checks

| # | Check | Pass/Fail |
|---|---|---|
| 38 | 3+ concrete usage examples exist (inline or in references) | |
| 39 | Skill knows what it is NOT for (negative scope) | |
| 40 | Pre-delivery checklist present at the bottom of SKILL.md | |

## Quality Rubric

For a more nuanced evaluation, score each dimension from 1-5.

### Dimension 1: Activation

| Score | Criteria |
|---|---|
| 5 | Description leads with function, includes 10+ triggers, third person, under 1024 chars |
| 4 | Description has function and triggers, third person, under 1024 chars |
| 3 | Description has function but few triggers, or exceeds 1024 chars |
| 2 | Description is vague, no triggers, or first person |
| 1 | Description is missing or useless |

### Dimension 2: Structure

| Score | Criteria |
|---|---|
| 5 | Perfect progressive disclosure: SKILL.md <300 lines, references one level, route-to-reference list |
| 4 | Good disclosure: SKILL.md <500 lines, references present |
| 3 | Acceptable: SKILL.md under control, references exist but could be better organized |
| 2 | Bloated: SKILL.md >500 lines, no references |
| 1 | Chaotic: no clear structure, everything inline |

### Dimension 3: Instructions

| Score | Criteria |
|---|---|
| 5 | Declarative default, KV lists for data, DoF matched, dual-placed critical rules, Iron Law present |
| 4 | Mostly declarative, good format choice, some attention to placement |
| 3 | Mix of good and poor instruction design |
| 2 | Too many numbered steps, tables for everything, no Iron Law |
| 1 | Rambling prose, no structure, no rules |

### Dimension 4: Safety

| Score | Criteria |
|---|---|
| 5 | `allowed-tools` set, confirmation gates present, no secrets, scripts minimal |
| 4 | Confirmation gates present, no secrets, but `allowed-tools` missing |
| 3 | Some safety concerns: missing gates or unrestricted tools |
| 2 | Significant safety gaps |
| 1 | No safety measures; secrets present |

### Dimension 5: Workflow

| Score | Criteria |
|---|---|
| 5 | Trackable checklist with ⚠️/⛔ markers, validation step, iteration loop if needed |
| 4 | Good checklist, validation present |
| 3 | Some workflow structure but no markers or validation |
| 2 | Minimal workflow — mostly freestyle |
| 1 | No workflow at all |

### Dimension 6: Examples

| Score | Criteria |
|---|---|
| 5 | 3+ concrete input/output examples covering happy path and edge cases |
| 4 | 2-3 good examples covering main use cases |
| 3 | 1 example or examples are vague |
| 2 | Examples don't match real usage patterns |
| 1 | No examples |

### Overall Scoring

| Total (out of 30) | Rating | Action |
|---|---|---|
| 27-30 | 🏆 Production-ready | Install and use |
| 22-26 | ✅ Good | Minor improvements, then install |
| 16-21 | ⚠️ Needs work | Address gaps before install |
| 10-15 | ❌ Major issues | Restructure before install |
| <10 | 🚫 Not viable | Start over |

## Evaluation Methodology

### Automated Checks (can be run as scripts)

1. **Line count**: `wc -l SKILL.md` → must be <500
2. **Description length**: Check first 1024 chars of frontmatter description
3. **Reserved words**: `grep -i 'anthropic\|claude' SKILL.md` — flag if in name/description
4. **Naming format**: Check for lowercase, hyphens only in directory name

### Manual Review

For each skill, a human (or the model acting as reviewer) should:

1. **Read the description first**: Does it make you want to load the skill? Does it cover what you'd type?
2. **Scan the Iron Law**: Is it the right one? Would a new user make the mistake it prevents?
3. **Walk through the workflow**: Are any steps missing? Are there obvious gaps?
4. **Verify an example**: Hand-simulate running the skill on an example input. Does it produce the expected output?
5. **Check for contradictions**: Do any rules conflict with each other? With the harness's default behavior?
6. **Test in isolation**: Run the skill in a fresh context without other skills loaded. Does it work correctly?

### Observer's Paradox

When testing skills, be aware that "the executing model smooths over contradictions silently." A skill that works when you're watching may fail in production because the model compensated for ambiguity during testing.

**To mitigate**:
- Test in fresh context with no other skills loaded
- Write deterministic test cases with expected outputs
- Use the pre-delivery checklist, not just "does it feel right"

## Continuous Improvement

After installation, track:

| Metric | How to Measure | Target |
|---|---|---|
| Activation rate | How often does the skill load when relevant? | >60% (native) or >90% (with hook) |
| Correction rate | How often do you need to correct the skill's output? | <20% |
| Skipped steps | How often do you find yourself adding steps the skill missed? | 0 after 3 iterations |
| User satisfaction | Would you use this skill again? | Yes |

For each correction, feed it back into the skill:
1. Add a new rule or anti-pattern
2. Update the pre-delivery checklist
3. Re-validate
4. Re-install

This turns the skill into a **living document** that improves with use.
