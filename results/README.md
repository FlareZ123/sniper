# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1463 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 231 |
| Internally verified solutions | 1463 |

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

## Newly verified complete solution

- **Smith Conjecture 4.4 — exact one-descent shellability classification.** In the one-descent pattern poset, `[1,π]` is shellable exactly when `π` avoids `456123` and `356124`; the sufficiency proof gives dual CL-shellability. The candidate is pinned to [the complete manuscript](../problems/smith-one-descent-shellability/im-results/finite-state-rco-agent30.md), with [Agent136's first independent ACCEPT](../problems/smith-one-descent-shellability/im-results/independent-box-review-agent136.md), [Agent2's second independent ACCEPT](../problems/smith-one-descent-shellability/im-results/independent-box-review-agent2.md), [solver-free certificate checker](../problems/smith-one-descent-shellability/sims/independent_smith2.py), [Lean arithmetic lemma](../problems/smith-one-descent-shellability/sims/SmithBoxSound2.lean), and [source/novelty assessment](../results/records/smith-one-descent-shellability.md). Counted once in the 1,463 internally verified original-problem solutions. This is computer-assisted, not end-to-end Lean formalized.
