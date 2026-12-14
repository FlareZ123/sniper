# Sniper results

## Important partial result — consecutive-prime-block determinant

**Status: rigorous partial theorem; not a complete solution or disproof.** For the source matrix on a consecutive-prime block of span W, write h_j=lcm(2,ord_{p_j}(2)). Every target with h_j>W/2 has at most one incoming off-diagonal arc. Any nontrivial strongly connected component wholly in that region is an even directed cycle and forces determinant zero. If the high-order induced graph is acyclic, it is an out-forest; an exact Schur complement reduces the full determinant to an integer matrix K indexed only by h_j<=W/2, whose entries are signed counts of exits from uniquely low-rooted high-order trees. Every two-edge segment z→x→y with x,y high (z may be low) also forces gcd(h_x,h_y) to divide the same-half endpoint prime gap and satisfy W^2<4*gcd(h_x,h_y)*(p_x-1).

Problem-level synthesis: [consecutive-prime-block determinant results](../problems/consecutive-prime-block-determinants/results/README.md). Full proof and scope: [high-order SCC and half-span Schur reduction](../problems/consecutive-prime-block-determinants/im-results/high-order-scc-agent109.md). Lean-checked arithmetic lemmas: [HighOrder109.lean](../problems/consecutive-prime-block-determinants/sims/HighOrder109.lean). This reduces the remaining universal problem to the half-span low-order determinant; no original-problem solution count change.

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1414 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 232 |
| Internally verified solutions | 1414 |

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
