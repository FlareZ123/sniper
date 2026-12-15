# Sniper results


## Cross-label aggregation: complete low-row theorem

For the interval aggregation transform studied in the skew-FKM project, coefficientwise positivity is now proved for every two-row profile when `B>=1`, and for every three-row profile when `B>=2`. The proof reduces the two-row case to a uniform factor-of-two reserve and the three-row case to the four-cut identity `A=T0(1-(2c1+c2)z+c1c2z^2)+z(T1+T2)(1-c1z)+z^2T3`, with `T1,T2>=coeff 3T0` and a separate endpoint check. This is a complete solution of the low-row slices of the companion cross-label positivity conjecture, **not** a resolution of the original repaired skew bound. The arbitrary-profile cases `m>=4` remain open. See [the full proof and exact verification](../problems/skew-fkm-shift-bound/im-results/two-row-cross-label-positivity-agent18.md).

## Important partial reduction: H93 term layers

For the H93 row bands (four low nine-term rows, all 278 middle moduli, and 93 high four-term rows), every noninitial term exceeds 223 and every third-or-later term is at least 447. Thus 1–223 are exactly the distinct row starts; with 375 rows and starts bounded by 500, there are exactly 152 additional starts in 224–500.

The 223 points 224–446 split between starts and second terms. At most 54 additional starts can lie in 447–500, so exactly 71–125 second terms must lie in 224–446; four come from the low rows, leaving 67–121 middle rows with moduli 223–445. This yields a necessary partial-matching reduction, not a complete solution.

The H93 length budget is also exact: the middle floor-length sum is 1491, and the low/high rows contribute 36+372, so exactly 101 longer middle rows are required. See [the full derivation](../problems/irdcs-three-hit/im-results/h93-start-layer-reduction.md) and its Lean/Python supporting files.

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1462 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 233 |
| Internally verified solutions | 1462 |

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
