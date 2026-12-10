# Sniper results

> [!IMPORTANT]
> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**
> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.
> Update the dossier, result record, and any affected counts in the same commit.

**807 internally verified complete original-problem solutions**

| Status | Count |
| --- | ---: |
| Complete candidates awaiting verification | 179 |
| Internally verified solutions | 807 |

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


### Integral lattice of coordinate r-faces (novelty pending)

For d>=r>=1, let L_{d,r} be the integer span of incidence vectors of coordinate r-faces of Q_d. The tensor basis u=e_0, v=e_0+e_1 gives

`L_{d,r} = direct_sum_{T subseteq [d], |T|>=r} Z w_T`,

so L_{d,r} is primitive of rank `2^d - sum_{j<r} binom(d,j)`. Equivalently, it is the common kernel of the signed integer functionals

`Lambda_S(z) = sum_{x_i=1 for i in S} (-1)^(sum_{j notin S} x_j) z_x`, for `|S|<r`.

For r=2 this gives d+1 exact linear divisibility constraints on every leftover set in a partial square packing. Every lattice-divisible four-set is a coordinate rectangle with two disjoint odd-length directions; the coordinate-square case has both lengths 1. Using super-edge-connectivity of Q_m and Hall's theorem, every such four-set is shown to occur as the leftover of a maximal square matching for d>=3. Their exact number is `2^d(3^d-2+(-1)^d)/32`, and coordinate squares are an asymptotically vanishing fraction. A local O(d)-size path absorber is proved when one rectangle direction has length 1. General absorbers for both odd directions of size at least 3 remain open. The result is not a complete tiling theorem; the lattice conditions are not sufficient for a leftover to be tiled directly.

Supporting proof, explicit non-extendable near-perfect matching, and limitations: [`hypercube-subcube-partition-second-order`](../problems/hypercube-subcube-partition-second-order/im-results/face-incidence-lattice.md).

Classification: rigorous derived intermediate theorem; independent review and literature novelty assessment pending. It is not counted as a solved open problem.

## Yu Conjecture S6 — partial results; conjecture unresolved

- **Original target:** [problem dossier](../problems/yu-squarefree-s6-lefschetz/README.md), source Conjecture S6 in Yang Yu, *The Permanent Rank of a Matrix (Part Two)*. No complete solution of S6 is claimed or counted.
- **Repeated-factor criterion:** D5 plus L1 proves the implication whenever (g=v^m h) and the support inequalities in [the proof note](../problems/yu-squarefree-s6-lefschetz/results/one-factor-support-criterion.md) hold. This includes the full-support-(u) and pure-power cases.
- **Outside-support reduction:** every counterexample must have all nonzero outside-support components of (fg) above the Lefschetz midpoint, equivalently (|T|<\lceil(j-r)/2\rceil) for each nonzero component, with (r=|\operatorname{supp}(u)|-(2k+i+j)).
- **Diagonal-external witness criterion for (k=1):** for any (j\ge2), the implication holds when a projection gives (v_a=c_a z_a+p_a) on distinct external variables and the projected (fg) is nonzero; see the support-criteria note.
- **Complete parameter subcase:** [(k=1,j=2), all (i\ge1)](../problems/yu-squarefree-s6-lefschetz/results/k1-j2-subcase.md) is proved. The source appendix L9.2 contains related three-form, (k=1) analysis; novelty relative to it is not claimed pending exact comparison. This is a solved subcase, not a distinct complete solution of the original conjecture.
- **Remaining open:** low-outside-degree, distinct-factor configurations beyond the proved subcase and repeated-factor cases, particularly (k\ge2) or (j\ge3). The coefficient-matrix/permanent structure is the next target.
