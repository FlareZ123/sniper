# Collision-aware projection at mass 204 (Agent 47)

**New theorem.** Every line-free set of 204 points in AG(4,17) has a point x and a one-dimensional quotient such that the projected weight at x is 1, no full support line passes through its image, and the number of ordered collisions is at most 12. No congruence or moment assumption is needed.

This improves the previous 16-collision selected-point bound at this mass. In particular, assuming the established author-level mass-187 weighted decomposition for J<=12 (Agent 5), to exclude 204-point line-free C-sets in arbitrary dimension it now suffices to exclude line-free **plane-blocking** weighted C-functions of mass 204 in AG(3,17) with J<=12. The empty-plane classification and no-lift theorem in seventeen-204-empty-plane-agent47.md remove the other case. No extension of the mass-187 decomposition to J=16 is required.

## Proof

Write N=204, q=17. For a projective direction v, let C_v count unordered pairs of points of H whose difference has direction v. Then the sum over all 5220 directions is choose(204,2)=20706. Call v forbidden at x if it merges x with another point or creates a full support line through its image. If every allowed direction has C_v>=7, then

  7*5220-20706 = 15834 <= sum_{v forbidden} (7-C_v).

We will find x for which the right-hand side, even with negative summands replaced by zero, is strictly smaller.

Directions merging x contribute at most 6*203. For the other forbidden directions there is an affine plane P through x whose n other points of H project onto the other 16 points of a full line. In particular n>=16. Partition these n points into their radial groups (lines through x), of sizes a_i, let a=max a_i, and D_P=sum_{i<j} a_i a_j. The following two elementary bounds are from the selected-point projection argument:

* There are at most n-a such forbidden directions in P. Indeed, pick a radial line of size a. Each of its 16-a missing positions must project to a point from off that radial line, giving (16-a)(n-a) possible pairs; every bad direction uses at least 16-a pairs. Here 16-a>0 by line-freeness.
* D_P >= n(n-a)/2. Each pair of H points from distinct radial groups determines its plane with x uniquely. Thus sum_P D_P <= choose(203,2)=20503.

Any direction creating a full image line in P has C_v>=n-16, since n+1 points project onto 17 positions. If n>=23 its positive contribution is zero. For 17<=n<=22, the total positive contribution from P is bounded by

  (23-n)(n-a) <= (12/17) D_P,

using 34(23-n)<=12n.

For n=16, all such directions are undetermined directions of the 17-point noncollinear set S=H intersect P. We use the Rédei–Megyesi theorem: S determines at least 10 of the 18 directions. Its equality classification by Lovász and Schrijver says that an extremal S is affine-equivalent to the graph of t -> t^9, consisting of two 9-point radial half-lines with a common center. (References below.)

We verify the bound 7 B_P <= (12/17) D_P, where B_P counts these directions, except for one explicitly identified case.

* If a>=10, B_P<=16-a and D_P>=a(16-a), which suffices.
* If a=9, D_P>=63. If every other group is singleton, D_P=84 and B_P<=7 by the equality classification (the selected point cannot be in a group of size 9 in the extremal set). Otherwise choose a second group with at least two points. Parametrize the two radial lines by nonzero scalar sets A,B of sizes 9 and >=2. Cross-chord directions are parametrized by A/B in the multiplicative group of order 16. Its size is at least 10: equality of its size with 9 would force A invariant under multiplication by the nonidentity ratio of two elements of B, impossible since the order of that ratio is a nontrivial divisor of 16 and would divide 9. These directions are distinct from the two radial directions, so B_P<=6, sufficient even with D_P=63.
* If a<=8 and S is not extremal, B_P<=7. Except for radial sizes (8,8), D_P>=71: for a<=7 use D_P>=16(16-a)/2>=72; for a=8, the remaining 8 points are split into at least two groups, giving at least 7 cross-pairs among themselves in addition to the 64 pairs with the largest group. Thus the bound holds.
* If S is extremal and x is not its center, the radial sizes are 8 and eight singletons. Consequently D_P=92 and B_P<=8, again sufficient.
* In the exceptional radial case (8,8), D_P=64 and B_P<=8, giving 7 B_P <= (12/17) D_P + 184/17. We use this bound even if S is not extremal.

Let E_x count exceptional planes through x, i.e. planes meeting H in exactly 17 points on two 9-point lines through x. Such a plane has exactly one possible exceptional center (the intersection of its two 9-point lines), and contains 512 noncollinear triples, since choose(17,3)-2 choose(9,3)=512. Each noncollinear triple lies in a unique affine plane. Thus sum_x E_x <= choose(204,3)/512 < 14*204, and some x has E_x<=13.

For this x, counting a bad direction in several planes only enlarges the sum of its nonnegative contributions. Summing all bounds,

  17 sum_{v forbidden} max(7-C_v,0)
    <= 17*6*203 + 12*choose(203,2) + 184*13
    = 269134
    < 269178 = 17*(7*5220-20706),

a contradiction. Hence some allowed v has C_v<=6, as required. Its ordered collision J is 2 C_v<=12. QED.

## Dimension descent

For dimensions >=5 the ordinary selected-point projection estimate gives a collision-free allowed quotient: there are >=88741 directions, <=203+floor(203*202/16)=2765 forbidden directions, and <=20706 directions with collisions. Preserve the selected point. If an injective image contains a full line not through this point, subtract that line; the remaining unweighted mass-187 C-set decomposes into eleven full lines by the author-level mass-187 theorem (and its lower-mass induction), contradicting the selected-point condition. Thus repeat until dimension 4 and choose a new point using the theorem above. For the final weighted quotient, if a full line exists away from the selected point, subtract its indicator and apply the mass-187 J<=12 decomposition (J does not increase); contradiction again. Therefore the quotient is line-free. C descends under linear projection. The new mass-204 empty-plane theorem and its no-unweighted-lift result force this quotient to meet every plane.

The argument does not assert that a plane-blocking weighted mass-204 function is impossible; that is the remaining obligation. The actual singleton set of an irreducible partition satisfies C and is line-free.

## Reproducibility and references

Projection20447.lean gives eight kernel-checked scalar inequalities (Lean 4.36.0-rc2, only propext and Quot.sound for the omega inequalities; the two numerical budget checks are axiom-free). The finite geometry, pair accounting, and classical direction theorems remain analytic, not formalized.

* G. Somlai, A new proof of Redei's theorem on the number of directions, Arch. Math. 122 (2024), 575–580, Theorem 1.1, DOI 10.1007/s00013-024-01979-x (prime-field direction theorem).
* Lovasz and Schrijver equality classification, stated for prime q in the Handbook of Finite Fields, Theorem 14.2.36, and B. Csajbok, Functions determining (q+3)/2 directions over the finite field with q elements, arXiv:2610.31516, abstract (original prime-field classification attributed to Lovasz and Schrijver).
* A30 uniform-half-plus-one-agent30.md, §9, blob 6e1791a51dc0369bea000bc91b162714eb8a66d6.
* A5 seventeen-weighted-exclusion-agent5.md and the associated mass-187 descent proof; dependency remains author-level pending independent review.
