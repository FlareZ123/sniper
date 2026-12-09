# Sniper results

## Important partial findings

- **Ficarra linear-powers v-number conjecture:** an audit refutes Theorem 5.3 in the accessible Yang–Hu–Chu arXiv v1 via Terai's ideal (not a counterexample to Ficarra's conjecture); the squarefree base case is reformulated as a link-cover problem. See [the problem dossier](../problems/ficarra-v-number-linear-powers/README.md). No complete solution or solution-count increment is claimed.

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**751 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 186 |
| Internally verified solutions | 751 |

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


- **Odd wheels and clique joins — lower bound:** The clique-join lifting lemma gives HG_proper(K_r ∨ H) >= HG_proper(H)+r whenever H has a k-colour winning strategy. Together with the odd-cycle construction, this yields HG_proper(W_m) >= 5 for every odd m >= 3 and HG_proper(K_r ∨ C_m) >= r+4 for odd m. Lower bounds only; no exact wheel values are claimed. See [proof](../problems/proper-hat-guessing-wheels/im-results/clique-join-lifting-odd-wheels-agent64.md).