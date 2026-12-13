# Sniper results

<!-- BEGIN elementary-source-valuation candidate -->
## Candidate partial result: elementary-source p-group valuation spectra

A one-author proof candidate gives a central-twisting divisibility theorem and exact p-adic valuation spectra for sources (C_p^2) (all primes), (C_p^d) when (p\ge d+1), and (C_2^3). For (p=2,d\ge3), it also realizes every exponent in \(\langle d,d+1,d+2\rangle\). The first unresolved low exponents in this investigation are 5 for (C_3^3) and 7 for (C_2^4).

**Verification status:** provisional; not counted as an internally verified complete solution. Independent reviews and novelty assessment are pending. See the [full candidate manuscript](../problems/homomorphism-p-rank-divisibility/im-results/elementary-source-pgroup-valuation-spectrum-agent34.md), [Python reproduction](../problems/homomorphism-p-rank-divisibility/sims/verify_elementary_source_valuation.py), and [Lean arithmetic checks](../problems/homomorphism-p-rank-divisibility/sims/ElementarySourceValuation.lean).
<!-- END elementary-source-valuation candidate -->

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1285 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 226 |
| Internally verified solutions | 1285 |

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

