# Sniper results

## New established partial theorem: affine edge-sum 2-torsion obstruction

- **Sign-changing-cut lobe structure (author-level, unreviewed; no complete solution counted):** For every 1<alpha<beta<2, the signed-cut forcing Q has at most one zero, and the Wronskian quotient gives at most two zeros per cosine cell except one possible three-zero cell. The cut tail is eventually positive; sufficiently late negative-cosine lobes have unique minima m_n that strictly increase to infinity, so occupied tail lobes form an initial segment with at most one terminal double-zero lobe. On compact beta intervals, all sufficiently late lobe minima are also strictly increasing in beta, so the tail zero count is nonincreasing on compact beta intervals; finitely many early lobes remain uncontrolled. Lean checks the pointwise kernel positivity and algebraic Wronskian identity; differentiation under the integral and Rolle remain analytic. See the [CDH problem synthesis](../problems/chaudhary-diethelm-hashemishahraki-first-zeros/README.md) and [full derivation](../problems/chaudhary-diethelm-hashemishahraki-first-zeros/im-results/signed-cut-lobe-oscillation-agent69.md).

For odd q ≡ 5 (mod 8), no finite abelian group of order q²(q−1)/2 admits a bijective pair-sum labeling of q disjoint copies of K_q. The obstruction is method-specific: it rules out the transversal affine-block edge-labeling mechanism, not the existence of symmetric-unitary orthogonal bases. Proof: [problem-level theorem](../problems/symmetric-unitary-orthogonal-bases/results/affine-edge-sum-2torsion-obstruction.md).

An external Lean project reports additional constructions in dimensions 69 and 73 and a 9^d gluing theorem. These remain external claims pending independent review and are not counted as internally verified results.


> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1467 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 235 |
| Internally verified solutions | 1467 |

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
