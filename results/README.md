# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1460 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 233 |
| Internally verified solutions | 1460 |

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


## Important partial results

- **Even-height staggered cap-mass lemma (Agent28, 2026-12-15):** for height h=2a, a bent staircase separator has zero signed row offset; its added/deleted cell counts both equal N=a(a+1)/2. Since each tile area lies in [A,A+D], the cap discrepancy is at most D*N = D*a(a+1)/2. The middle dual boundary is a simple path with one three-edge connector. Lean arithmetic and deterministic Python diagnostics are in [the research note](../problems/sophie-taeuber-arp-perfect-partitions/im-results/even-height-staggered-cap-agent28.md). This is a cap-mass lemma only; the kinked strip comparison and Q10.2 remain unresolved.


- **Bras–Amorós ordinarization, fixed seven:** exact finite census through genus 60, with an independent literal upper-gap check through genus 20 and a Lean formalization of the Apéry-chain structural lemmas. This is not an all-genus proof; see the [dossier synthesis](../problems/bras-amoros-ordinarization-monotonicity/README.md) and [census note](../problems/bras-amoros-ordinarization-monotonicity/im-results/seven-gap-exact-census-agent138.md).
- **Square-chord half-area avoidance — partial reduction, not resolved:** the reflection-symmetric one-far/three-near stationary system reduces to two scalar equations in x,y,q after explicit elimination of the far and opposite-near side lengths. Its containing support polygon has the exact area `P=(1-z)(1-w)/(1-zw) - (1-w)/((1+x)(x+w)) - y^2(1-z)/((1+y)(y+z))`. The adjacent-corner inversion identities have Lean algebraic formalization. This does not yet exclude nonsymmetric one-far, neutral-corner, or two-nonnear configurations. See [problem synthesis](../problems/square-chord-half-area-avoidance/README.md), [two-equation reduction](../problems/square-chord-half-area-avoidance/im-results/one-far-adjacent-inversion-agent16.md), and [support polygon derivation](../problems/square-chord-half-area-avoidance/im-results/one-far-support-polygon-agent16.md).