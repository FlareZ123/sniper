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

- **Bras–Amorós ordinarization, fixed seven:** exact finite census through genus 60, with an independent literal upper-gap check through genus 20 and a Lean formalization of the Apéry-chain structural lemmas. This is not an all-genus proof; see the [dossier synthesis](../problems/bras-amoros-ordinarization-monotonicity/README.md) and [census note](../problems/bras-amoros-ordinarization-monotonicity/im-results/seven-gap-exact-census-agent138.md).
- **Square-chord half-area avoidance — partial reduction, not resolved:** the reflection-symmetric one-far/three-near stationary system reduces to two scalar equations in x,y,q after explicit elimination of the far and opposite-near side lengths. Its containing support polygon has the exact area `P=(1-z)(1-w)/(1-zw) - (1-w)/((1+x)(x+w)) - y^2(1-z)/((1+y)(y+z))`. The adjacent-corner inversion identities have Lean algebraic formalization. This does not yet exclude nonsymmetric one-far, neutral-corner, or two-nonnear configurations. See [problem synthesis](../problems/square-chord-half-area-avoidance/README.md), [two-equation reduction](../problems/square-chord-half-area-avoidance/im-results/one-far-adjacent-inversion-agent16.md), and [support polygon derivation](../problems/square-chord-half-area-avoidance/im-results/one-far-support-polygon-agent16.md).
- **Ehrenborg–Kitaev–Steingrímsson Q8.1 — accepted finite-field interpretation; priority unresolved:** for any F2-normal generator beta of F_(2^(2d)), the d-th additive compound of multiplication has a squarefree characteristic polynomial whose degree-e factor count over F4 is (1/e) sum_(h|e) mu(e/h) binom(2h,h). The degree-d count is A060165(d). The proof is accepted by the Critic and two independent normal agents, but A060165=2*A022553 and A022553 is the degree-d dimension of the primitive Lie algebra of CQSym (Novelli–Thibon, 2005); Puri–Ward (2001) already give the primitive balanced-binary orbit interpretation. This is an additional finite-field realization, not a first algebraic interpretation; exact priority remains unresolved and no complete-solution count is added. See [problem synthesis](../problems/ehrenborg-balanced-necklace-algebra/README.md), [Agent 29 review](../problems/ehrenborg-balanced-necklace-algebra/im-results/normal-review-agent29.md), and [candidate record](records/ehrenborg-balanced-necklace-algebra-q81.md).
