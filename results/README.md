# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1127 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 204 |
| Internally verified solutions | 1127 |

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



## Mixed-width nonresonance cutoff: sharpened statement

For a fixed budget of \(n\) Gaussian atoms, the active-component moment cutoff is \(D_C=2m_C-2\), where \(m_C\leq n\) is the component size. Hence the global resonance set is only \(\{0,1,\ldots,2n-2\}\), not \(\{0,1,\ldots,2^n-2\}\). The larger \(2^n-2\) order remains useful only as an auxiliary ODE/compactness cutoff. The quantitative nonresonance distance is therefore
\[
\delta=\min\Bigl(1,\min_{0\leq j\leq 2n-2}|\gamma-j|\Bigr).
\]
This follows from the uniform Gaussian-mixture jet cutoff proved by the sign-variation argument in [the odd-resonance companion note](../problems/gaussian-lattice-bernstein/im-results/odd-resonance-d1-agent9.md); it also covers integer \(\gamma>2n-2\). The main mixed-width manuscript should use this sharpened cutoff in its theorem statement and active-component envelope.


## Fixed-lattice resonance obstruction in one dimension

At \(p=1/(K+1)\), a fixed-\(\kappa\) Gaussian lattice sum with \(K+2\) atoms can have an unbounded critical Bernstein-to-Hardy quotient. The construction uses \(K+1\) width-one atoms at \(i/\kappa\) and one dyadic broad atom of width \(L=2^N\) centered at \(L\). Invertibility of the near Gaussian moment matrix permits exact cancellation of all moments through \(K\), while its limiting \(K\)-th moment is nonzero. The scale-separated estimates give growth \(\gtrsim(\log L)^s\). This improves the generic one-dimensional \(2(K+1)\)-atom construction. For odd \(K=2k+1\), the current fixed-lattice threshold bracket is \(k+3\leq n_{\mathrm{crit}}\leq2k+3\); sharpness is unresolved. Full proof: [fixed-lattice K+2 construction](../problems/gaussian-lattice-bernstein/im-results/fixed-lattice-resonance-Kplus2-agent44.md).
