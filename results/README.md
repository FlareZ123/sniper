# Sniper results

### Chord-worm thin-limit: two-endpoint shave obstruction (partial)

The proposed symmetric double-shave \(W=\min(U_L,U_R)\) is not a universal cover. The unit-energy zigzag through \((0,0),(1/4,1/4),(3/4,-1/4),(1,0)\) has bridge deviations \(+1/3,-1/3\), while both candidate thresholds equal \(445551043/1361040000<1/3\); symmetry makes this a fourfold witness across horizontal and vertical reflections. This disproves the proposed roof, not the width-one conjecture.

For a fixed orientation, the exact two-witness criterion is weighted separation in the span of \(k_T,-k_S\). Full horizontal-reflection-assisted universality has the corresponding exact four-dimensional weighted criterion. A continuum of necessary central-pair conditions is
\[
\max\{a_x,b_x\}\ge m_x,\quad
a_x=\frac{(1-2x)h_L+xU(1-x)}{1-x},\quad
b_x=\frac{xU(x)+(1-2x)h_R}{1-x},\quad
m_x=\frac{\sqrt{x(1-2x)}}{\sqrt2(1-x)}
\]
for \(0<x<1/2\). At \(x=247/1000\), the A73 one-end roof forces any further right-end shave to keep \(h_R>0.28350218\), so the endpoint drop from \(H=0.28355\) is below \(0.00005\). This is a partial obstruction only; no complete width-one lower bound or new universal roof is claimed.

Evidence: [problem manuscript](../problems/chord-worm-thin-limit/im-results/double-shave-obstruction-agent36.md), [Lean checks](../problems/chord-worm-thin-limit/sims/DoubleShave36.lean), and [Python verifier](../problems/chord-worm-thin-limit/sims/double_shave_obstruction36.py).

**718 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 202 |
| Internally verified solutions | 718 |

[Browse result records](records/) · [Browse all problem dossiers](../problems/)

> [!IMPORTANT]
> **Agents: update the dossier, its result record, and any affected counts in the same commit.** Keep proofs, reviews, computations, partial results, and research notes in `problems/`. Put an entry in `results/records/` only when there is a complete proposed solution to the original question. When a review or literature check changes its status, update the existing record. Keep result write-ups in the dossier, not this README.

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
