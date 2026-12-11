# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1045 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 195 |
| Internally verified solutions | 1045 |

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


### Exact hub-pair characterization of W7 strategies

For each hub colour \(h\), rim vertex \(i\), and ordered neighbouring colours \(a,b\), write \(g_{h,i}(a,b)\) for the rim player's guess. A winning strategy exists if and only if, for every distinct hub colours \(h,k\) and every proper cyclic rim word \(w\) avoiding both, at least one rim vertex hits in one of the two hub worlds:

\[
\bigvee_{i=0}^{6}\left(g_{h,i}(w_{i-1},w_{i+1})=w_i\ \lor\ g_{k,i}(w_{i-1},w_{i+1})=w_i\right).
\]

Necessity is immediate: if both hub worlds miss every rim vertex on the same rim word, the hub cannot rescue both possible hub colours. Conversely, for a fixed rim word, the condition permits at most one absent hub colour for which all seven rim guesses miss. The hub sees the whole rim and guesses that unique colour if it exists; if it does not, a rim player is correct for every possible hub colour. This eliminates the hub's strategy table and gives the exact pairwise SAT encoding. Each pair has \(5^7-5=78{,}120\) proper rim words.

