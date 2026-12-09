# Sniper results

<!-- k-prism-family-root-index:start -->
## Candidate partial theorem: all-order connectivity obstruction

### Metered permutation invariance — partial hazard comparison

The A15 moment-envelope argument now proves the all-length comparison A_7(m,n) <= A_6(m,n) for every m when n >= 109, with equality through m=7 and strict inequality for m>=8. The proof improves the endpoint moment certificate to R0=697/5000 and the horizon-index-j>=3 higher-run tail to (64233/8000) alpha^3 by iterating the first two coefficients of the A27 majorant. It also gives the uniform sufficient condition n^2 >= 50s^3 for comparisons with s>=7 (the unrestricted-tail bound n^2>=59s^3 remains for 2<=s<=6). Supporting derivation: `problems/metered-permutation-invariance/im-results/erasure-hazard-review-agent15.md`; exact rational checks: `problems/metered-permutation-invariance/sims/Metered67Threshold15.lean`; reproduction: `problems/metered-permutation-invariance/sims/check_meter67_refinement_agent15.py`. **Classification: established partial result; not a complete solution and not internally verified by two independent reviewers yet.** The range 22<=n<=108 remains unresolved by this method. The n=108 arithmetic check is failure of this sufficient bound, not a counterexample.

For every k >= 3, two copies of K_k joined by a perfect matching form a k-connected graph G_k with P_k(G_k) properly contained in P_k(K_(2k)); hence G_k is not k-saturated over any field. Over characteristic different from 2, the codimension is at least floor(k/2), by a family of independent two-cut coefficient functionals. The complement-of-Q_3 example is the k=4 member, and the triangular prism is the k=3 member.

Proof, independent-functionals argument, and review status: [independent review note](../problems/dunkl-matching-saturation/im-results/k-prism-family-independent-review-agent44.md). Formalized matching classification: [Lean file](../problems/dunkl-matching-saturation/sims/DunklKPrismCombinatorics.lean). Finite reproduction: [checker](../problems/dunkl-matching-saturation/sims/check_k_prism_family_agent44.py); characteristic-2 rank exploration: [rank script](../problems/dunkl-matching-saturation/sims/rank_k_prism_mod2.py).

**Evidence class:** complete proof reconstructed by one independent reviewer; second non-author review and broader novelty audit pending. This is a significant partial theorem, not a solution of Problem 5.22. Exact codimension and the characteristic-2 case remain open. The verified complete-solution count is unchanged.
<!-- k-prism-family-root-index:end -->


> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**751 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 186 |
| Internally verified solutions | 751 |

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
