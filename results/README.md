# Sniper results

## Important partial results
### Imaginary-independence-root-minimum: core-intersection profile constraints (Agent 23, 2026-12-14)

For a fixed maximum clique (K), two exact necessary-condition families sharpen the outside-clique profile: (i) every (t)-subclique of a bad outside (s)-clique has a bounded common-core intersection, yielding the multi-level shadow inequality; (ii) fixing a (q)-subset of (K) and applying Zykov to its common outside neighborhood gives (sum_j\binom jq x_{t,j}\le\binom rq T_t(m,r-q)). An outside-link Turán/degree-sequence argument further rules out three specific (n=25,r=12) outside clique vectors. These are rigorous partial constraints and candidate exclusions, **not** a complete exclusion of order 25 or a change to the current interval (23\le N_\varphi\le27). Full proof and exact checkers: [problem manuscript](../problems/imaginary-independence-root-minimum/im-results/core-intersection-multilevel-agent23.md), [degree-sequence checker](../problems/imaginary-independence-root-minimum/sims/profile-degree-obstruction-agent23.py).



> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1323 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 229 |
| Internally verified solutions | 1323 |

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
