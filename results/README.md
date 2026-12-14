# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1319 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 231 |
| Internally verified solutions | 1319 |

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

## Generalized LCF family results (partial; no solution-count change)

[Agent 80's generalized odd-LCF theorem](../problems/subcubic-string-graph-obstacles/im-results/generalized-lcf-parity-agent80.md) proves that for (s\ge2) and odd (m\ge2s+3), the cubic bipartite graph ([2s+1,-(2s+1)]^m) is non-string and has girth six. Its strict Lean companion is linked in the problem dossier. Agent 49 independently reconstructed the offset, Eulerian-partner, crossing-parity, and girth arguments and recorded mathematical ACCEPT in [the review](../problems/subcubic-string-graph-obstacles/im-results/review-generalized-lcf-agent49.md). A second independent review is pending. The method is White's existing modified van Kampen obstruction; the new contribution is the explicit all-shift family application. This is not a new original-problem solution and is not included in the verified complete-solution count.

[Agent 49's even-(m) planarizing matchings](../problems/subcubic-string-graph-obstacles/im-results/even-string-subfamily-agent49.md) prove two further infinite positive string subfamilies: (m=3s+1) for odd (s), or (m=3s+2) for even (s), by contracting all (C_i) to obtain a planar (C_m^2); and (m=3s) for even (s\equiv1\pmod3), by contracting a periodic perfect matching to obtain the line graph of a prism. Independent review is pending. The already verified (s=2) case remains string for all even (m).

These are partial family results only. The remaining even-(m) classification and induced-minor minimality for generalized shifts (s>2) are open.
