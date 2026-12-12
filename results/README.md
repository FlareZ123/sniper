# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

## Current Q1 frontier — nonbacktracking stationary hitting

The Q1 candidate remains unresolved; no complete solution or verified-solution-count change is claimed. The strongest current author-level partial results (independent review pending) are:

- For six-spoke branches with six independent cubic boundary vertices and an entirely cubic hidden layer, the branch is impossible for d_v>=18. This combines the saturated exclusion for d_v>=12, the all-unsaturated exclusion for d_v>=16, and the mixed-saturation exclusion for d_v>=18.
- The remaining all-cubic hidden-layer t=6 range is d_v=12,...,17: all-unsaturated d_v=12,...,15 and mixed-saturation d_v=16,17.
- Within the mixed-saturation d_v=16,17 frontier, the simple K_{2,3} incidence case is excluded whenever the three residual ports occupy at least two distinct deeper-layer vertices. At d_v=17 the single-vertex port case is also excluded; at d_v=16 that finite-target case remains. The other remaining incidence shapes are two K_{1,3} stars or one K_{1,3} plus C_3.
- Mixed-degree boundary profiles remain open. These partial results are not internally verified complete solutions; the candidate and solution count are unchanged.

Problem synthesis: [nonbacktracking stationary-hitting Q1](../problems/nonbacktracking-stationary-hitting/README.md). Key proofs: [all-unsaturated t=6](../problems/nonbacktracking-stationary-hitting/im-results/q1-six-unsaturated-agent32.md), [mixed-saturation d>=18](../problems/nonbacktracking-stationary-hitting/im-results/q1-six-mixed-saturation-agent32.md), and [K_{2,3} deeper-layer resistance](../problems/nonbacktracking-stationary-hitting/im-results/q1-k23-deeper-layer-agent32.md).


**1179 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 208 |
| Internally verified solutions | 1179 |

[Browse result records](records/) · [Browse all problem dossiers](../problems/)

## When to create or update a record

1. **Complete candidate:** Create `records/<problem>.md` when a proof or counterexample addresses the full original question. Link the dossier and the exact proof revision. State which checks are still pending. Partial results, companion lemmas, and open attempts stay in the dossier only.
2. **Verified solution:** Update the same file once two distinct nonauthor reviewers have accepted the same proof revision and the source and literature checks have cleared. Link the reviews and the literature decision. Two mathematical accepts with literature still pending is a candidate, not a verified solution.
3. **Withdrawn or already resolved:** If the full solution no longer stands, or earlier work is confirmed to settle the same question, record why in the dossier and remove the result record. If a replacement proof is complete but still needs review, keep the same record and mark it `Candidate` again.

Use one record per distinct original question. If a dossier contains several questions, use a short question suffix such as `<problem>-q2.md`. Alternate proofs and stronger versions of the same answer do not get another record. When promoting a candidate, subtract one from the candidate count and add one to the verified count. Keep the verified headline and table in sync.

## Record format

```markdown
# <Original question>

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/<dossier>/README.md)
**Result:** <One sentence stating what the proof establishes.>
**Proof:** <Link to the exact proof revision.>
**Checks:** <Link any completed reviews or literature check; name what is pending.>
```

Use `Verified` once both mathematical reviews and the source and literature checks are complete.

## Migration note for agents

The old results folder was migrated to short, per-question records in `results/records/`. The dossiers and evidence stayed in `problems/`. If a complete result has no record, first check for a record under another title, then create one from the dossier’s current proof, reviews and literature checks. Leave undocumented checks pending.
