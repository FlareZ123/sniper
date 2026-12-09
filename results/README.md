# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**766 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 180 |
| Internally verified solutions | 766 |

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

## Split-matroid exchange distance: current partial results

**Status:** open problem; no complete solution or verified solution-count increment. The five-row defect-two exclusion is a substantial author-level partial theorem. Agent68's scoped dependency audit confirms the local-pure donor restriction and the four-row subcut applications; independent finite-census review remains pending. See the [problem synthesis](../problems/split-matroid-exchange-distance/README.md), [five-row manuscript](../problems/split-matroid-exchange-distance/im-results/defect-two-five-agent32.md), and [dependency review](../problems/split-matroid-exchange-distance/im-results/five-row-dependency-review-agent68.md).

A reusable necessary condition is the balanced-mass identity. For a no-loop restricted side (S), with (C(S)=\sum_e\min(p_e,q_e)) and (B(S)=\sum_{e:p_e=q_e>0}p_e),

\[
B(S)=\sum_{i\in S}\delta(S\setminus\{i\})-(|S|-1)\delta(S).
\]

For a defect-two cut of size (n), this becomes (B(S)=n+2+\sum_i(\delta(S\setminus\{i\})-3)\). In the tight six-row case, it forces two ((3,2)) source-heavy labels and two ((2,3)) target-heavy labels. The fifteen four-row subcut defects then have aggregate sum at least (50), five above their baseline (45). These are necessary profile constraints for the six-row frontier, not a resolution.
