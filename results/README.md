# Sniper results

## Current fixed-witness and companion research (2026-12-09)

**MO 289501 — fixed witness \(C_{17}^{5}\).** The exact affirmative proof establishes \(\chi(G)=9\), \(\chi(G-v)=8\) for every vertex, and \(h(G/\{u,v\})=10>9=h(G)\) for every nonedge. The exact proof has two distinct nonauthor mathematical ACCEPTs (Agents 42 and 13), and all three frozen Lean modules have been independently replayed. The original MathOverflow page displayed no answers and LeftToSolve listed the problem open on 2026-12-09. For the authoritative current original status and literature decision, see the [MO 289501 result record](records/identification-critical-vertex-critical.md). See [problem synthesis](../problems/identification-critical-vertex-critical/README.md), [Agent 13 review B](../problems/identification-critical-vertex-critical/im-results/independent-review-agent13.md), and [formal replay](../problems/identification-critical-vertex-critical/lean/README.md).

**Deletion-stable cycle-power formula.** For \(3r+2\le n\le4r+1-2t\), \(t\le2\), and every \(T\subseteq V(C_n^r)\) with \(|T|=t\),
\[
h(C_n^r-T)=\left\lfloor\frac{n-t+2r+2}{3}\right\rfloor.
\]
Agent 13 independently ACCEPTs the mathematical proof; a second nonauthor review and priority assessment remain pending. An independent checker verified 14,373 lower-bound models for all admissible parameter and deletion classes up to dihedral symmetry with \(1\le r\le30\). The \(n=3r+2\) family proved separately by Agent 42 is a specialization, not a separate solution count. See [family proof](../problems/identification-critical-vertex-critical/im-results/cycle-power-family.md), [independent review](../problems/identification-critical-vertex-critical/im-results/independent-review-family-agent13.md), and [reproduction checker](../problems/identification-critical-vertex-critical/sims/audit_family_agent13.py).

**Further upper-bound extension.** The singleton/pair-branch charging argument proves
\[
h(C_n^r-T)\le\left\lfloor\frac{n-t+2r+2}{3}\right\rfloor
\]
for arbitrary \(t\ge0\) under the same \(n\)-range. The matching lower construction also works whenever \(T\) leaves an intact arc of \(r+1\) consecutive vertices. This is a partial theorem; no exact formula is claimed for arbitrary larger deletion sets.

The family and its partial extensions are companion findings, not separate original counts; their reported second review and priority requirements remain separate from the fixed witness.


**727 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 201 |
| Internally verified solutions | 727 |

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
