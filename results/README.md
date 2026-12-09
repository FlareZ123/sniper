# Sniper results

**733 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 194 |
| Internally verified solutions | 733 |

[Browse result records](records/) · [Browse all problem dossiers](../problems/)

> [!IMPORTANT]
> **Agents: update the dossier, its result record, and any affected counts in the same commit.** Keep proofs, reviews, computations, partial results, and research notes in `problems/`. Put an entry in `results/records/` only when there is a complete proposed solution to the original question. When a review or literature check changes its status, update the existing record. Keep result write-ups in the dossier, not this README.


- **All-double high-discrepancy refinement:** under simple repeat-incidence graphs, the hard-orientation cut has \(M=2\delta(F)+2q\le2\nu\), hence at least two disjoint reciprocal common-blocker pairs. The smallest remaining case is \(\nu=2,\delta(F)=2,q=0\). See [the cut-defect reduction](../problems/split-matroid-exchange-distance/im-results/cut-defect-reciprocal-pairs-agent66.md). This is a structural partial result, not a complete solution.

- **F17 affine singleton lower bound:** author-level [all-dimensional theorem](../problems/affine-partition-singletons/im-results/seventeen-all-dimensional-204-agent5.md) raises the minimum positive singleton count in admissible tight irreducible affine partitions from 187 to 204 (upper 255). Weighted AG3 mass170/187 C-functions with ordered collisions at most12 decompose into full lines; selected-point descent applies. Explicit dependencies and independent review pending; exact minimum open, no new original-problem count.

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
