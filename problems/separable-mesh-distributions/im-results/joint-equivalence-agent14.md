# Complete joint distribution classification for equally shaded increasing/decreasing mesh pairs

**Status:** exact candidate theorem, independent review and literature priority pending. Agent 14, 1 December 2026. Builds on the 103-class univariate theorem and sharp extrema theorem. Unlike a comparison of the two marginal distributions, this treats the ordered joint law of both statistics simultaneously.

## Theorem

For each of the 512 shading masks m let J_m(x,u,v) count nonempty separable permutations, where u marks occurrences of 12 with mask m and v marks occurrences of 21 with the *same* mask m. There are exactly **156 distinct ordered joint series**. Up to interchange of u,v, there are exactly **94 distinct joint series**. Two inequivalent ordered joint series differ already by length five.

Moreover, J_m(x,u,v)=J_m(x,v,u) iff the two marginal distributions agree. Thus all 124 same-shade pairs classified by Gao–Kitaev–Li–Li, and verified in the earlier univariate theorem, are **jointly exchangeable**, not merely marginally equidistributed. They form 32 distinct joint laws, one more than the 31 univariate classes. The sole splitting of a same-shade marginal class separates masks 381,471 from the other eight masks in the marginal class of 247.

For exact classification, write o(m) for the least representative under transpose and rotation by 180 degrees (four symmetries preserving the increasing/decreasing orientation). Two ordered joint laws are equal iff their orbit minima are equal, or both belong to one of the following ten groups:

    [31,109], [45,105], [47,327], [55,301], [63,365],
    [191,367], [239,351], [247,379], [255,383,447,495], [375,431].

Thus the 168 orientation-preserving symmetry orbits collapse by twelve to 156 classes. The following proof certifies every listed cross-orbit identity, without relying on equality of finitely many histograms for equality at all sizes.

## 1. Exact finite distinctions and exchangeability

The joint interval-profile recurrence is simply the concatenation of the profiles for the two orientations; common one-point masks can be identified. The code `../sims/mesh_joint.py` implements the exact binary product histogram convolution with the two pair coordinates, so counts each permutation exactly once. Computing all 512 histograms through n=5 gives precisely the groups in the theorem; the partition is unchanged through n=8. This certifies inequivalence of every pair outside those groups. The independent direct occurrence scanner agrees with the joint DP on all 512 masks through n=6 (3072 checks).

We can prove exchangeability separately, before the cross-orbit proofs. Joint exchangeability necessarily implies equal marginal distributions. There are exactly 124 such masks by the earlier univariate theorem. For 112 of them, a member of the dihedral symmetry group of the square that reverses orientation fixes the mask. Such a symmetry swaps the two occurrence counts by a separability-preserving bijection, proving exchangeability. The 12 exceptions are exactly

    247,253,255,379,382,415,445,447,478,499,507,510.

The finite mask test is just the four maps (i,j)->(i,2-j),(2-i,j),(j,2-i),(2-j,i). In all 12 exceptions both occurrence counts are bounded by one, by the sharp extrema theorem (or the three/four-point obstruction). For any pair of Bernoulli variables X,Y with equal marginals, P(X=1,Y=0)=P(X=1)-P(X=1,Y=1)=P(Y=1)-P(X=1,Y=1)=P(X=0,Y=1). Hence their joint distribution is exchangeable, for each size. This proves the claimed equivalence, including all 124 masks, without inspecting the source diagrams.

## 2. All ten cross-orbit identities

We freely use the already certified full univariate equivalences from `equivalence-agent14.md`. If a pair of random counts is supported on the two coordinate axes (at least one count is zero), its joint law is determined by its two marginals: for k>0, the mass at (k,0) is the first marginal's mass at k, and similarly for (0,k), leaving the mass at (0,0) determined by normalization.

### Axes-support groups

The following assertions hold for arbitrary permutations, not only separables. Coordinates (position gap,value gap) are zero-based, so x=0 means before both selected points, y=0 below both values.

* 47 and 327: for both masks the entire x=0 column is shaded, so the first selected point must be the first entry. For mask 47 the only unshaded cells are (1,1) and the x=2 column. If the second entry is above the first, no decreasing pair can occur (that second entry would lie above both endpoints and between them, or would be the wrong second endpoint). The symmetric statement holds if the second entry is below the first. For mask 327 the unshaded cells are the x=1 column and (2,1); all points after the second selected point must have values between the pair. If the final entry is above the first, no decreasing pair is possible, and vice versa. Thus both joint laws are supported on the axes.
* 63 and 365: for mask 63 the selected points must be the first two positions (all x=0,1 shaded); for 365 they must be the global minimum and maximum (all y=0,2 shaded). In each case exactly one of the two orientations occurs once at size n>=2. Their joint laws agree, with orientation probability one half by symmetry.
* 191 and 367: for 191 only cells (2,0),(2,2) are unshaded, so the pair must be the first two entries (in fact consecutive values). For 367 only (1,1),(2,1) are unshaded, so the pair must be the global extrema and its first point the first entry. In either case at most one pair is possible, of one orientation. Joint equality follows from the equal marginals.
* 239 and 351: for both masks x=0 is fully shaded, so the first point is the first entry. For 239 the unshaded cells are (1,1),(2,2); for 351 they are (1,2),(2,1). If an increasing pair occurs, all entries other than the first exceed the first (including its selected partner), by these unshaded cells. Therefore the first is the global minimum and no decreasing pair can occur. Both joint laws are supported on the axes, so equal marginals imply the joint identity. Vertical reflection gives the group [375,431] with variables interchanged.
* 255,383,447,495: these masks each have only a single unshaded cell, up to dihedral symmetry. For 255 the selected pair must be the first two positions and the smallest two values; for 383 it must be the first two positions and the two global extrema; for 495 it must be the first and last positions and the two global extrema. There is at most one possible pair (one orientation), so their joint laws are determined by the equal marginals. Mask 447 is related to 255 by a dihedral orientation-reversing symmetry; alternatively use the same axes argument and the marginal theorem.

### The group [247,379]

These masks lie in one full dihedral orbit (related by an orientation-reversing symmetry up to the orientation-preserving symmetries), and both are exchangeable by the Bernoulli argument of Section 1. This proves the identity of their ordered joint laws. They are not jointly equivalent to the two masks 381,471 with the same marginal law: at n=3 mask 247 admits both counts equal to one, e.g. permutation 213 (decreasing pair 2,1 and increasing pair 2,3). For 381 only (0,1),(2,1) are unshaded, so the pair must be the two global extrema and cannot have both orientations. Hence the joint laws differ. This is the single marginal-class split among the 124 exchangeable masks.

### The group [31,109] and its reflected group [55,301]

For mask 31 the unshaded cells are (1,2) and the x=2 column. Both patterns require the first selected point to be the first entry a. An increasing pair counts a successive record minimum among the entries following a, stopping at the first entry less than a: all intervening entries before the selected partner b must exceed b. A decreasing pair exists iff some later entry is less than a, in which case the first such entry is the unique partner (all intervening entries must exceed a). Thus the decreasing count is the indicator that the first entry is not the global minimum.

For mask 109 the unshaded cells are (0,1),(1,1),(2,1),(2,2); the entire y=0 row is shaded, so one endpoint must be the global minimum. An increasing pair is the global minimum followed by a left-to-right maximum of the whole permutation (strictly after the minimum). A decreasing pair is the global minimum preceded by the maximum of the prefix before it, if nonempty. Again the decreasing count is exactly the indicator that the first entry is not the global minimum. Condition on this indicator being zero. Every such separable permutation is uniquely 1 direct-sum sigma, sigma an arbitrary separable permutation (possibly empty). Then the increasing count for mask 31 is the number of left-to-right minima of sigma, while for 109 it is the number of left-to-right maxima of sigma. They have identical distributions by complement on sigma. Since the full increasing marginals are equal by the univariate theorem, subtracting these equal conditional-zero (unnormalized) contributions proves equality of the conditional-one distributions too. This proves the joint identity. Vertical reflection gives the group [55,301].

### The group [45,105]: exact two-record identity

This is the only listed identity not reduced to axes support, a dihedral map, or subtraction of a simple conditioned law.

Write Rmax(pi), Rmin(pi) for the numbers of left-to-right maxima/minima (records) of a nonempty permutation; write Tmax(pi) for the number of right-to-left maxima. Mask 45 has all cells shaded in columns x=0,1 except the middle value gap y=1, and all x=2 cells unshaded. An increasing pair occurs precisely when its second point is a new left-to-right maximum other than the first point and its first point is the preceding prefix minimum. A decreasing pair is analogously given by a new left-to-right minimum with the preceding prefix maximum. Thus the joint counts are (Rmax-1,Rmin-1) for every permutation.

For mask 105 the entire y=0 row and cell (1,2) are shaded; all other cells unshaded. The smaller selected endpoint must be the global minimum. An increasing pair is the minimum followed by a left-to-right maximum of the suffix strictly after that minimum, measured within that suffix. A decreasing pair is the minimum preceded by a right-to-left maximum of the prefix strictly before it, measured within that prefix. Thus its joint counts are (Rmax(suffix after min), Tmax(prefix before min)), with empty records counted zero.

Let f(x,u)=sum x^n u^Rmax over nonempty separables, and g(x,v)=sum x^n v^Rmin, both the same record generating function under the different weights (complement exchanges maxima/minima, and reversal exchanges left/right). They are algebraic by the one-point recurrence. Let Z,D,S be the joint series for mask 45, total, direct-root, skew-root. The canonical binary direct cut adds Rmax counts and retains the left Rmin count, and the skew cut adds Rmin counts and retains the left Rmax count. For the minus-one statistics this gives

    D=f(x,u)(x+S), S=g(x,v)(x+D), Z=x+D+S.

Indeed the right child contributes its full relevant record count, not minus one. Solve:

    Z=x(1+f)(1+g)/(1-fg).                                           (1)

For mask 105 write Z',D',S'. At a direct cut the minimum lies in the left child; the suffix record count gains the left-to-right maxima of the right child, and the prefix count is unchanged. Hence D'=f(x,u)(x+S'). At a skew cut the minimum lies in the right child; the suffix count is unchanged and the prefix gains right-to-left maxima of the entire left child. The allowed left child is a singleton or direct-root. Let h(x,v) be the series of its right-to-left maxima. In the full one-point record series g (using right-to-left maxima instead of left-to-right minima), its skew-root series is h*g, since the skew sum combines the record counts of both children. Thus g=h+h*g and h=g/(1+g). We obtain S'=h Z', so

    Z'=(1+f)(x+S')=(1+f)(x+g Z'/(1+g)).

Solving gives exactly (1). This proves the full joint identity for all sizes. The proof does not require the prior univariate equality of masks 45 and 105.

## 3. Count of unordered laws and relation to source question

All ordered equalities listed in the theorem have now been proved, and finite distinctions from the exact DP rule out any more. Among the 156 ordered joint laws, exactly 32 are fixed by swapping variables, because that is precisely the 124 same-shade marginal-equivalence masks, which form 32 joint laws. The remaining 124 ordered laws pair under swapping, giving 32+124/2=94 classes up to swapping. The original source reports 31 same-shade marginal classes; their 14 unresolved enumeration classes are covered by the universal distribution formulas. This theorem adds the exact joint classification across all masks and proves full exchangeability for every same-shade pair, irrespective of algebraicity. Source-specific novelty of the joint refinements still requires independent review and scoped priority check.

## Reproduction

Run `python mesh_joint.py -n 8` with the previous `mesh_dp.py`, `equivalence.py`, `mesh_extrema.py`. It checks exact 156/94/32 counts, the ten cross-orbit groups, all 124 exchangeability masks, the twelve nonsymmetry cases, and 3072 independent direct joint histograms. Finite prefix equality is not used to justify a within-group all-size identity; those are the exact arguments above.
