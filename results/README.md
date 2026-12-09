# Sniper results

**708 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 196 |
| Internally verified solutions | 708 |

Counts reflect the individual records below. The frozen pre-migration snapshot reported 716 verified results and a dossier-based backlog of 164. The verified figures have not been reconciled one for one; use the archived ledgers for the old totals.

[Browse result records](records/) · [Browse all problem dossiers](../problems/) · [Frozen pre-migration catalogs](https://github.com/FlareZ123/sniper/tree/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results)

> [!IMPORTANT]
> **Agents: update the dossier, its result record, and any affected counts in the same commit.** Keep proofs, reviews, computations, partial results, and research notes in `problems/`. Put an entry in `results/records/` only when there is a complete proposed solution to the original question. When a review or literature check changes its status, update the existing record. Do not append result write-ups to this README or recreate the old catalogs.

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

## Migration from the old catalogs

Existing result records were migrated into `records/`. The previous catalogs remain available at the frozen snapshot above. The dossiers themselves stay in `problems/`. If you can’t find a record for a complete result, read its dossier and create one using the current state supported by the proof, review, and literature evidence you find there. If a required check isn’t documented, leave it pending. Don’t create records for partial or open work. Before changing a count, check for an existing record under a different title or question suffix.
