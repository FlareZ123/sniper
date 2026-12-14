# Sniper results

## MPF one-error regular-union obstructions (provisional)

A new conditional structural reduction is established for one-error factorizations P=BC of a simple undirected target. If the factor union H=B∪C is connected d-regular with edge-connectivity lambda and the exceptional endpoints have B-degree gap delta, then
`|alpha|*delta >= 2*d+(delta-2)*lambda` and `|alpha| <= floor((d+delta)/2)`.
Consequences proved in the problem note: no connected cubic factor union is possible; no connected 4-regular factor union is possible; for every d>=4, lambda>=d-2 is impossible; and the connected 2-regular case is exactly C4 with opposite-star factors and empty target. The remaining connected regular-union regime is d>=5 and lambda<=d-3. This is a partial theorem, not a complete solution or an original-count increment. The coarea, maximum-principle, and neighbourhood-isolation arguments are analytic; scalar consequences are checked in Lean 4.36.0-rc2.

Proof: [problem synthesis](../problems/maghsoudi-miraftab-suda-approx-mpf/im-results/superedge-regular-union-agent54.md). Lean scalar checks: [MaxEdgeUnion54.lean](../sims/MaxEdgeUnion54.lean).


> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1365 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 231 |
| Internally verified solutions | 1365 |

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

## Longest path / longest cycle intersection — seven-site reduction

- **Established partial result:** the 21 seven-site cyclic orders that have a disjoint opposite-single pair but for which no such pair admits the two-complementary-Hamilton-path exchange are eliminated by two refined alternating-4-cycle partitions and one parallel-track weight argument.
- **Proof and evidence:** [problem-level manuscript](../problems/longest-path-cycle-intersection/results/seven-site-extreme-orbit-reduction.md); exhaustive classifier and path checker under `problems/longest-path-cycle-intersection/sims/`; Lean core certificates under `problems/longest-path-cycle-intersection/formal/`.
- **Status:** partial finite reduction only. 112 mixed cyclic orders remain; no complete k=8 proof or verified-solution increment is claimed.
