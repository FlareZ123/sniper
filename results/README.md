# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**928 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 204 |
| Internally verified solutions | 928 |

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

## Exactly one power-of-two cycle in a cubic graph

**Status: open; no complete solution is recorded.**

For a bridgeless 2-edge-sum of two cubic two-terminal networks \(P,Q\), let \(A_r,B_s\) count terminal paths by number of vertices. Crossing cycles are in bijection with path pairs, so their exact power-of-two count is
\[
\sum_{r,s\ge2} A_rB_s\,\mathbf 1_{\{r+s\text{ is a power of }2\}}.
\]
If both spectra share two distinct power-of-two lengths, the cross term is at least two. A shared length with path multiplicity product at least two also contributes at least two. Thus a self-sum of a power-free pole whose closure has at least two power cycles cannot produce \(p=1\).

A hypothetical unique-cycle graph with a 2-edge cut must have a power-free side. Closing that side gives a bridgeless cubic graph with an edge lying in every power-of-two cycle. If that pole is bipartite, its terminals must be in opposite bipartition classes unless the closure already has no power-of-two cycle and disproves Erdős–Gyárfás.

A second exact reduction applies to four-terminal switches. Delete disjoint edges \(ab,cd\) to form a four-pole \(R\), then add \(ac,bd\). The power-cycle count is
\[
p(R)+U_{ac}+U_{bd}+D_{ab|cd}+D_{ad|bc},
\]
where \(U\) counts terminal paths with power-of-two vertex count and \(D\) counts vertex-disjoint path pairs whose vertex counts sum to a power of two. This avoids the single-edge-transversal requirement.

A concrete positive 2-edge-sum target is an asymmetric pole pair with closure power-length supports \(\{4,8\}\) and \(\{8,16\}\), each listed length occurring once. The power-plus-power pairs then contribute exactly one crossing 16-cycle; all other path-length sums must be checked to avoid further powers.

The exhaustive 2-factor/perfect-matching search through bridgeless cubic closure order 18 found no power-cycle-transversal edge. This is a finite computational exclusion, not a general theorem.

The Lean arithmetic formalization and reproducible search are linked from [the problem dossier](../problems/two-power-unicyclic-cubic/README.md) and its [two-edge-sum research note](../problems/two-power-unicyclic-cubic/im-results/two-edge-sum-agent53.md). Remaining routes include order-20+ poles, four-terminal switch searches, and independent inspection of the 2026 correction/data artifacts. The distinct internally verified complete-solution count is unchanged.