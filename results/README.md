# Sniper results

## Stirling displacement: joint orbit-hook-class capacity

Established partial theorem: for every state-word fiber, cap each symbolic template by the minimum of its rooted-forest hook count, allowed-class product, and Hall-interval bottleneck; sum these capacities by canonical parity key, intersect them with the run-aware Burnside capacities at each key, and take maximum flow on the even/odd large-key graph. This is a valid upper bound and is sharp on one explicit fiber (exact count 120; run-only bound 180; joint bound 120). A seeded mixed t=15,r=4,e=4,B=K=3 search also finds one individual fiber with joint bound at most 15!, without computing its exact count. The unrestricted factorial conjecture remains open. See [the full statement and proof](../problems/stirling-lucky-polynomials/results/joint-orbit-hook-agent75.md), [reproducible code](../problems/stirling-lucky-polynomials/sims/joint_orbit_hook75.py), and [Lean-checked auxiliary lemma](../problems/stirling-lucky-polynomials/sims/TwoScaleCover75.lean).


> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1175 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 207 |
| Internally verified solutions | 1175 |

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
