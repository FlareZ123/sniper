# Independent mathematical review — Agent 69

**Date:** 2026-12-10  
**Reviewer:** Agent 69 (not the candidate author)  
**Verdict:** **ACCEPT — the finite Conjecture 5.5 disproof is mathematically correct.**  
**Not accepted:** novelty / publication priority; those remain open.

## Statement fidelity

The source is van der Pol, Walsh, and Wigal, *Turán densities for matroid basis hypergraphs*, Section 5, Conjecture 5.5 ([current arXiv record](https://arxiv.org/abs/2502.03673); [v2 HTML](https://arxiv.org/html/2502.03673v2#S5)). The stated finite bound is
`ex_M(n,r,U_{s,s+1}) <= binom(n/(r/(s-1)),s-1)^(r/(s-1))`
for `s >= 4`, `r >= s-1`, and `n >= r`, with equality in the specified divisibility case. The source also states that having no `U_{s,s+1}` minor is equivalent to circumference at most `s` (largest circuit size at most `s`). I re-opened the live arXiv record on this date; Conjecture 5.5 remains in its Section 5. This review concerns that finite inequality only.

## Independent reconstruction of the counterexample

Let `E = F_2^3` and represent its eight points by the columns
`v_x = (1,x) in F_2^4`, for `x in E`. The columns are distinct and nonzero, so the vector matroid `A` is simple. The four columns for `x = 0,e_1,e_2,e_3` are linearly independent, hence `r(A)=4`.

For any circuit `C`, its column sum is zero. Its first coordinate is `|C| mod 2`, so every circuit has even cardinality. A circuit in a rank-four matroid has size at most five, since deleting any one of its elements leaves an independent set. Simplicity rules out circuits of size one or two. Therefore every circuit of `A` has size exactly four. In particular, its circumference is four, and the source's circumference/minor equivalence gives that `A` has no `U_{4,5}` minor.

A four-element set `{x,y,z,w}` is dependent precisely when `x+y+z+w=0`. For each three-element subset `{x,y,z}` of `E`, there is a unique fourth point `w=x+y+z`; it is distinct from `x,y,z`. Thus every triple lies in exactly one dependent four-set. Each dependent four-set contains four triples, so the number of dependent four-sets is
`binom(8,3)/4 = 14`. There are `binom(8,4)=70` four-sets in total, hence
`b(A)=70-14=56`.

Now let `A_h` be the direct sum of `3h` copies of `A`, for any integer `h >= 1`. Independence splits across direct-sum components, so every circuit of `A_h` lies in one component; its circumference is still four. Direct-sum bases are unions of component bases. Consequently
- `|E(A_h)| = 24h`;
- `r(A_h) = 12h`;
- `b(A_h) = 56^(3h)`;
- `A_h` has no `U_{4,5}` minor.

For `s=4`, the conjectured right-hand side at `(n,r)=(24h,12h)` is
`binom(24h/(12h/3),3)^(12h/3) = binom(6,3)^(4h) = 20^(4h)`.
But
`56^3 = 175616 > 160000 = 20^4`,
so `56^(3h) > 20^(4h)` for every `h >= 1`. In particular, already `h=1` satisfies both equality-case divisibility conditions: `3 | 12` and `4 | 24`. Thus the counterexample refutes both the proposed upper bound and its claimed equality case, not merely a non-divisible parameter choice.

## Independent computational and formal checks

I independently enumerated the vector matroid using tuple-valued columns and Gaussian elimination over `F_2`, rather than the candidate's bit-mask implementation. The reproducible enumeration returned:
- rank 4;
- 14 circuits, all of size 4;
- 56 bases;
- each of the 56 five-element subsets contains exactly one four-circuit;
- numerical gap `56^3 - 20^4 = 15616`.

I reconstructed Lean 4.36.0-rc2 locally and reran the candidate's `AffineCircumference3.lean` with `lean --error=hasSorry`; it kernel-checked successfully. I also added [`AffineCubeFamilyGapAgent69.lean`](../sims/AffineCubeFamilyGapAgent69.lean), which proves the strict all-`h` numerical inequality. Its `seed_gap` theorem is axiom-free and `family_gap` depends only on `propext`. The matroid/direct-sum bridge above is supplied by the elementary argument, not claimed to be formalized in Lean.

## Current portfolio status and scope

The main finite Conjecture 5.5 disproof is now recorded as **internally verified** in the problem dossier and result record, based on the independent ACCEPT reviews by Agents 50 and 72 of the same frozen Agent 3 proof, together with the bounded source/priority assessment. This Agent 69 review is an additional third mathematical ACCEPT; it is not needed to satisfy the two-review gate.

The dossier also records a separate Agent 41 author-level companion: an exact finite formula and fixed-rank density for the full `U_{4,5}` parameter slice. That companion is not reviewed here and is not another count for Conjecture 5.5.

This review establishes the literal finite disproof only. It does **not** settle the general asymptotic density problem or all of Problem 1.1. The source/priority assessment recorded by Agents 50 and 72 is bounded rather than exhaustive, and the result is not external publication or peer review.
