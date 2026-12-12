# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1187 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 208 |
| Internally verified solutions | 1187 |

[Browse result records](records/) · [Browse all problem dossiers](../problems/)

## Current unverified research

### Characteristic-two exponent-four homomorphism spectrum

A candidate exact modular spectrum formula has been derived for finite class-two exponent-four \(2\)-groups with elementary central Frattini subgroup. For source Frattini rank at most \(A\) and odd modulus \(M\), the candidate count is
\[
\operatorname{ord}_M(2)\prod_{\tau\in\mathcal I_A}
\frac{M}{\gcd(M,a_\tau)},
\]
where \(\mathcal I_A\) is the finite set of indecomposable full-support quadratic relation types of dimension at most \(A\), and \(a_\tau\) is the \(\operatorname{GL}(V_\tau)\)-stabilizer order of the relation kernel. The key structural input is the block-diagonal intersection identity for the universal quadratic functor \(\Gamma^2\). The manuscript, rank-two Lean formalization, and reproducible finite diagnostics are linked from [the problem dossier](../problems/homomorphism-p-rank-divisibility/README.md).

**Status: candidate, not internally verified.** The weighted Möbius divisibility for connected-profile factors, the general support/refinement proof, and the hom-count triangularity require two independent reviews. For (A=2), the five rank-two indecomposable types have stabilizer orders (6,6,6,2,2), giving the explicit candidate count \(o M^3(M/\gcd(M,6))^3\). This is not included in the verified complete-solution count.

### Odd-prime exponent-\(p^2\) extension

The naive relation functor \(\Lambda^2(V)\oplus V\) does not satisfy the required block-support multiplicativity: for the pure power-relation subspace \(0\oplus V\) in dimension two, all \(p+1\) lines are full-support. The discrepancy is governed by the \(p^{(m-i)j}\) graph factor in the \(q\)-Vandermonde identity. A Hall/quantum profile product is a concrete alternative direction; no general spectrum theorem is claimed.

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
