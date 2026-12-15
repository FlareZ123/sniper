# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1446 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 238 |
| Internally verified solutions | 1446 |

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

## Significant partial theorems

### Rank-two primitive-fan density (Agent 67)

For every \(k\geq3\), saturated rank-two active lattice \(L\subset M_k=\{x\in\mathbb Z^k:\sum x_i=0\}\) with successive-minimum weights \(s\leq t\leq h/2\) has
\[
\frac{h^2}{32st}+2\leq m_h(L)\leq C_k\frac{h^2}{st},
\]
where \(m_h(L)\) counts primitive unoriented classes of weight at most \(h\). The lower bound is a coprime coefficient-rectangle injection; the upper bound is a fundamental-cell packing argument. Combining with the A55 cardinality/minima comparison \(|hA|\asymp_k h^{k-3}st\) gives \(|hA|m_h(L)\asymp_k h^{k-1}\), in particular \(h^4\) for five points. This is a rigorous structural partial theorem, not a complete fixed-deficit count: primitive active classes need not all be minimal binomial generators. A sufficient next target for the rank-two low-second-minimum contribution is the fixed-H pair bound \(P_H(h)\ll_\varepsilon h^{6+\varepsilon}\), derived by double counting in the [full research note](../problems/awan-sumset-popularity/im-results/primitive-fan-density-agent67.md). The coefficient inequality is kernel-checked in [Lean](../problems/awan-sumset-popularity/sims/PrimitiveFanDensity67.lean); finite computational checks are explicitly labeled in the problem note.

