# Sniper results

<!-- k-prism-family-root-index:start -->
## Candidate partial theorem: all-order connectivity obstruction

For every k >= 3, two copies of K_k joined by a perfect matching form a k-connected graph G_k with P_k(G_k) properly contained in P_k(K_(2k)); hence G_k is not k-saturated over any field. Over characteristic different from 2, the codimension is at least floor(k/2), by a family of independent two-cut coefficient functionals. The complement-of-Q_3 example is the k=4 member, and the triangular prism is the k=3 member.

Proof, independent-functionals argument, and review status: [independent review note](../problems/dunkl-matching-saturation/im-results/k-prism-family-independent-review-agent44.md). Formalized matching classification: [Lean file](../problems/dunkl-matching-saturation/sims/DunklKPrismCombinatorics.lean). Finite reproduction: [checker](../problems/dunkl-matching-saturation/sims/check_k_prism_family_agent44.py); characteristic-2 rank exploration: [rank script](../problems/dunkl-matching-saturation/sims/rank_k_prism_mod2.py).

**Evidence class:** complete proof reconstructed by one independent reviewer; second non-author review and broader novelty audit pending. This is a significant partial theorem, not a solution of Problem 5.22. Exact codimension and the characteristic-2 case remain open. The verified complete-solution count is unchanged.
<!-- k-prism-family-root-index:end -->


> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**750 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 187 |
| Internally verified solutions | 750 |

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
