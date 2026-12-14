# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**1384 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 237 |
| Internally verified solutions | 1384 |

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

## Overpartition missing-integer dyadic problem (k=5): current partial state

**Status: open.** No complete proof or disproof has been established, and the internally verified distinct-solution count is unchanged.

The proposed local candidate (d,ell)=(23,8191) does not have the claimed A109 order 13: although ord_8191(2)=13, the required ratio alpha/beta=7699 has exact order 195. Since h_23=3, its combined order is 585, not 39. The separate (d,ell)=(7,23) calculation has exact rank 11, but is only a finite odd-index contribution and does not address the high-dyadic tail.

A general partial theorem now applies to every admissible squarefree d with omega(d)<=2. The norm coordinates U^2+dV^2=2^(h_d+2) define a nondegenerate Lucas pair. By Bilu–Hanrot–Voutier, every Lucas index n>30 has a primitive prime divisor, which yields an exact A109 rank n. The singleton-J term is present in the B=4 rank-resolved transform and has explicit coefficient 2^(omega(d)+1)*e*product_{p|d}A_p(v_p(n)) at t=h_d*n. Choosing n=13*2^s gives an unbounded family of explicit summands for each fixed such d.

Two fully checked instances are d=7, h_7=1, first witness (n,ell)=(52,53), and d=23, h_23=3, first witness (52,467). Both have exact rank 52 and local valuation one. The later local valuations modulo 16 are not controlled by BHV, and the complete scalar transform sums over all (d,J); neither family alone rules out cancellation. The central unresolved task is to determine whether the complete sums can cancel these terms for every sufficiently large dyadic scale.

Supporting synthesis: [problem README](../problems/overpartition-missing-integer-dyadic/README.md); [rank and Lucas-family proof](../problems/overpartition-missing-integer-dyadic/im-results/k5-rank-correction-agent120.md); [Lean certificate](../sims/Rank19523.lean); [independent Python replay](../sims/rank_candidates_agent120.py).

Reference for the primitive-divisor input: Y. Bilu, G. Hanrot and P. M. Voutier, “Existence of primitive divisors of Lucas and Lehmer numbers,” *J. Reine Angew. Math.* 539 (2001), 75–122.
