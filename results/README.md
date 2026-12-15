# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1420 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 235 |
| Internally verified solutions | 1420 |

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

## Open-problem partial results

### Ternary Hamming-product maximum-degree jump (open; partial result)

Popova's arXiv:2609.32903, Conjecture 2 asks whether the jump in the minimum maximum induced degree at \(m=2\cdot3^{n-1}\) is unbounded but \(o(n)\). Agent 105 proved a q-ary one-hole extension theorem for independent sets of size \(q^{n-1}-1\), and a quadratic trade obstruction: if \(A\) is the complement of a candidate on \(2\cdot3^{n-1}+1\) vertices and its minimum external degree is \(\mu\), then for every maximum independent set \(C\),
\[
|A\setminus C|\ge {\mu\choose2}+2 \quad(\mu\ge2).
\]
Thus a candidate with jump \(g\) must differ from every maximum independent set in at least \({n-g\choose2}+2\) vertices. This is a partial structural obstruction, not a resolution. Full statement and proofs: [problem dossier](../problems/ternary-hamming-maximum-degree-jump/README.md).
