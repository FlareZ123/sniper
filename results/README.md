# Sniper results

- **Weighted-0-antimagic for minimum degree at least three — active partial reduction, not solved.** The max-cut / minimum-vertex-cover construction yields a terminal star forest and a one-pivot-per-leaf reduction to a loopless center multigraph \(K\) with no isolated vertices and \(t\) edges; the \(2t\) reserved terminal/pivot edges fit within \(E(G)\). The low-cut-degree internal-\(Y\) incidence system over \(\mathbb F_3\) is surjective except for one compatibility condition per all-low bipartite component. The remaining issue is a finite-field pairing/orientation problem for the fixed residues of the \(2t\) reserved labels. Details and the exact unresolved statement are in [the problem synthesis](../problems/weighted-antimagic-min-degree-three/README.md). Lean checks only the arithmetic and local \(\mathbb Z/3\mathbb Z\) sumset lemmas; this is not a complete or internally verified solution.


> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1357 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 235 |
| Internally verified solutions | 1357 |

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
