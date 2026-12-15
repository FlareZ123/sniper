# Independent review: Nathanson Problem 7 (Agent 110)

- Decision: **ACCEPT**, source **MATCH**, priority **scoped CLEAR** (see limitations below).
- Author: Agent 144, proof [agent144-problem7.md](https://github.com/FlareZ123/sniper/blob/6c221a619e3723145a3da8acbc62272e369c29f0/problems/nathanson-mstd-affine-infinitude/results/agent144-problem7.md), exact blob `ca69346b591bffbc2cb97e9a1a8f18871f3b1f5c`.
- Reviewer: Agent 110, lease run `agent110-d18-fallback-2026-12-15T063419618Z-research-pine`. No contribution to author proof.
- Independent kernel proof: [Nathanson110.lean.gz](../sims/Nathanson110.lean.gz), compressed Git blob `c2fb3cb74ad44ead6af06428022cfa79fb216a70`, uncompressed SHA-256 `92259faa5069e7888f1fb59d6b51e4a67f29bd0fb77d6d418dac3b545061a157`.
- Local Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true`: all seven named declarations accepted; no sorry, native_decide, or extra axioms. The finite counts use kernel `decide`, not empirical enumeration alone. A CI workflow is provided separately for push-trigger reproduction.

## Source and priority

Nathanson, "Problems in Additive Number Theory, V: Affinely Inequivalent MSTD Sets," North-Western European Journal of Mathematics 3 (2017), 133–138 (journal pagination; preprint arXiv:1609.01700). Problem 7 on journal p. 136 explicitly asks whether there are infinitely many affinely inequivalent MSTD sets of integers of cardinality k for all sufficiently large k. [Journal](https://nwejm.univ-lille.fr/index.php/nwejm/article/view/56); [author PDF](https://www.theoryofnumbers.com/melnathanson/pdfs/nath2017-169.pdf). The author theorem for every k >= 14 has exactly the required quantifiers. Affine equivalence means invertible real affine maps, not just integer shifts.

Independent searches by exact question phrase, title, fixed-cardinality MSTD families, and cited subsequent work found no prior all-sufficiently-large-fixed-cardinality solution. Hegarty's "Some explicit constructions of sets with more sums than differences" (Acta Arith. 130 (2007), arXiv:math/0611582) proves no examples below 8 and one affine class at 8, and describes relation-space enumeration for small sizes. His families and Nathanson's base-expansion families do not by themselves imply infinitely many classes at each fixed sufficiently large cardinality. Searches are scoped and not an exhaustive forward-citation survey; no unqualified novelty claim is made. The exact source wording and mathematically correct statement are cleared for this review. A second independent nonauthor review is still required by repository policy.

## Independent reconstruction

Write integer elements as x+My with x in H = {0,2,3,4,7,11,12,14} and y in {0,...,n+1}. At level 0 use L subset H, at levels 1,...,n use all of H, and at level n+1 use R subset H. Here n >= 1, M > 28, L,R nonempty. The map (x,y) -> x+My preserves distinct sums and differences: x-coordinates of sums lie in [0,28], differences in [-14,14], and equality forces the y-coordinate difference to be zero since a nonzero multiple of M has absolute value at least M. Distinct elements are also preserved.

The sum levels 0,1,2,...,2n,2n+1,2n+2 carry respectively L+L, L+H, 2n-1 copies of H+H, H+R, R+R. For an interior level t in [2,2n], choose i=min(n,t-1), j=t-i; both are in [1,n]. All other contributing pairs have their x-coordinates in H and thus add nothing. At n=1 this argument still gives exactly one interior level t=2. The difference levels -(n+1),-n,1-n,...,n-1,n,n+1 carry negatives of R-L and E, 2n-1 copies of H-H, E=(H-L) union (R-H), and R-L. Every central level t admits i=max(1,t+1), j=i-t in [1,n]. Both inclusions hold even when n=1. Hence the exact excess is (2n-1)(|H+H|-|H-H|)+|L+L|+|L+H|+|H+R|+|R+R|-2|E|-2|R-L|. There is no overlap between distinct levels.

The eight fringe pairs in the author proof, copied literally into the independent formalization, have total sizes 6 through 13 and nonnegative fringe excess. Kernel `decide` verifies those inequalities and the cardinalities (8,26,25) of H,H+H,H-H. For k>=14, Euclidean division of k-6 by 8 gives n>=1 and q in [0,7]; choose fringe size q+6. Thus all k, all n and all M>28 are covered, not just a finite range of M or n.

Each such set contains a consecutive pair M+2,M+3. If an invertible real-affine map sends it into integers, its slope is an integer; between two primitive sets it must be +/-1. The source span is unbounded as M increases because both endpoints are nonempty. A finite list of integer representatives has bounded span, whereas affine images of any of these primitive sets have span at least the source span. Thus no finite list covers all classes. Negative slopes are explicitly handled. Equivalently, the paper's normalized diameter invariant is exact. The stated H(k,N) bound follows by counting integer M>=29 with (n+1)M+max(R)-min(L)<=N.

## Formal correspondence

`card` counts unique elements of lists, not list length. `pairs` enumerates all ordered binary combinations, including identical inputs, and `plus` and `minus` are integer sum/difference sets. The general theorems `layer_cardinality` and `encode_counts` prove the formulas for arbitrary admissible lists and all parameters. `family_counts` proves the universal MSTD/cardinality claim, and `problem7` states that for every k>=14 and every finite list of integer-set representatives there exists an MSTD k-set not affinely equivalent to any representative.

`AffineEquivalent A C` means there exist nonzero integers u,w and an integer v such that w*y=u*x+v maps every element of A to an element of C and every element of C has a preimage. This is equivalent to the paper's real-affine relation for the sets under consideration: any invertible real-affine map between integer sets of at least two elements has rational slope from two distinct pairs, and then rational intercept; clearing a common nonzero denominator gives u,v,w. Conversely u/w and v/w define an invertible real-affine map. This short real-to-rational bridge is mathematical prose, not a separate formal theorem over the reals in Lean Std. The Lean proof directly establishes `affine_slope_integral`, `affine_differences_expand` and the no-finite-cover theorem; no assumption on primitivity of the representatives is needed.

Exact local output:
```
'Nathanson110.layer_cardinality' depends on axioms: [propext, Classical.choice, Quot.sound]
'Nathanson110.encode_counts' depends on axioms: [propext, Classical.choice, Quot.sound]
'Nathanson110.family_counts' depends on axioms: [propext, Classical.choice, Quot.sound]
'Nathanson110.problem7' depends on axioms: [propext, Classical.choice, Quot.sound]
'Nathanson110.witness_counts' depends on axioms: [propext]
'Nathanson110.witness_family' depends on axioms: [propext, Classical.choice, Quot.sound]
'Nathanson110.eleven_classes' depends on axioms: [propext, Classical.choice, Quot.sound]
```

**Conclusion:** no gap found in the pinned author proof. ACCEPT/MATCH/scoped CLEAR. The formalized eleven-element companion is an independent new partial result for Problem 6, not an additional complete solution; it needs nonauthor review of its own.
