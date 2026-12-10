# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**901 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 185 |
| Internally verified solutions | 901 |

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

## Forest-quiver carry: six-by-five popular sums

**Status: established auxiliary reduction; independent audit pending. Not a complete solution or a novelty claim.**

For integer sets \(|A|=6\), \(|B|=5\), at most four sums have representation count \(r_{A+B}(n)\ge4\). If exactly four such sums occur, they must form an arithmetic progression (AP4). The five-sum equality case is excluded by the five-pattern gap classification and exact translate-intersection table. The non-AP4 four-sum case is excluded by the B-difference multiplicity dichotomy and the four-subset intersection obstruction. The AP4 equality case remains open.

This reduces the five-cut, double-inner forest-quiver carry lane with \(|U'|=6,|V|=5\): five or more hidden carry-four top exponents are impossible; an exact-four case must be AP4. It does not address \(|U'|\ge7\).

Evidence: [problem synthesis](../problems/forest-quiver-zeta-residues/README.md), [proof note](../problems/forest-quiver-zeta-residues/im-results/six-by-five-popular-sum-cap-agent32.md), [Lean experiments](../problems/forest-quiver-zeta-residues/sims/ForestPopularSums32.lean), Issue #4081. The Lean file formalizes the finite gap table, triple-sum classification, and set-system obstruction; the overlapping-triple ratio enumeration remains a hand proof awaiting independent review.
