# Sniper results

## Important partial results

- **Nested-binomial hypergraph log-concavity (partial; not internally verified):** established a uniform local product-factor expansion for odd (49\le t\le3L), (L=\log d\ge10^6), (M=td), with (log C_\sigma(v/\sqrt M)=-(t^2-1)v^2/24+O(50{,}000L^4e^{-L})) for (|v|\le16). This removes the fixed-(t\le47) restriction at that stage only. The relative Gamma/Laplace transfer, rising small-index curvature, uniform root-radius tail, and A15/A140 root exhaustion remain unresolved; no complete solution is counted. See [problem synthesis](../problems/nested-binomial-hypergraph-log-concavity/README.md) and [uniform-(t) derivation](../problems/nested-binomial-hypergraph-log-concavity/workplace/agent49-uniform-t-bulk-extension.md).

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1483 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 235 |
| Internally verified solutions | 1483 |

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

- **Awan five-row rank-two sumset problem — two-close-pair root separation (partial theorem).** In the large-pair-sum branch, shortestness forces the two close-root intervals onto opposite sides of the origin, separated by at least 4. This is a rigorous structural reduction, not a complete Q1 solution; the two-ear level-set estimate remains open. See [the proof](../problems/awan-sumset-popularity/results/two-close-pair-root-separation-agent119.md).
