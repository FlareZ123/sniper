# Projectively equivalent polynomials not CCZ-equivalent

Complete author-level answer to Huczynska–Klawuhn–Paterson, *The Intersection Distribution: New Results and Perspectives*, [arXiv:2510.04675v2](https://arxiv.org/html/2510.04675v2), §5 Open Problem 4: “Resolve whether there exist projectively equivalent polynomials that are not CCZ-equivalent.” Finite Fields Appl. 114 (2026), 102828, [DOI](https://doi.org/10.1016/j.ffa.2026.102828). Source v2 read; final publisher full text unavailable. Scoped searches on 2026-12-07 did not locate a subsequent answer; independent novelty/source review required.

For f:F_p→F_p let G_f be its affine graph and S_f its projective augmentation by [0:1:0]. CCZ over prime fields means equivalence by an invertible affine map of F_p²; projective equivalence means a projective collineation mapping the augmented sets.

## Explicit F_7 solution

In input order 0,...,6 take f=[0,1,4,5,6,2,4] and h=[0,1,3,6,2,2,4]. Reduced representatives are f=2X²+5X⁴+2X⁵+6X⁶ and h=2X²+6X³+X⁴+3X⁵+3X⁶. Write f(x)=xg(x) where g=[0,1,2,4,5,6,3] permutes F_7 fixing zero. Swap the last two homogeneous coordinates: for x≠0, [x:f(x):1] maps to [u:h(u):1] where u=1/g(x), h(u)=1/f(x). These u run exactly through F_7^*. The origin and [0:1:0] interchange. Direct substitution verifies the displayed values.

For each affine direction form the partition of 7 given by the nonzero intersection sizes with its parallel lines. Any affine bijection permutes directions and parallel lines and preserves the multiset of direction partitions. At slopes 0,...,6 the partitions are (digits list parts):
```
f: 111112 1123 124 1222 1222 111112 11122
h: 111112 11122 124 1123 11122 1222 11122
```
Both vertical partitions are 1111111. Partition (1,2,2,2) occurs twice for f and once for h. Thus they cannot be CCZ-equivalent. The Lean file independently proves the stronger no-surjective-affine-image property by exhaustive kernel reduction of a three-point interpolation parametrization, as well as both directions of the projective swap.

## Infinite family for every prime p>=11

Let g permute F_p by the cycle 1→2→3→1 and fix all other elements. Define f=xg(x), h(0)=0, h(1/g(x))=1/(xg(x)) for x≠0. The latter is well-defined and both functions have unique reduced polynomial representatives. The same coordinate swap proves projective equivalence.

Let C be the projective closure of y=x². The graph of f differs from the affine parabola at exactly x=1,2,3, with vertical deviations (1,2,-6). For h the exceptional coordinates 1/2,1/3,1 have new values 1/2,1/6,1/3, hence deviations (1/4,1/18,-2/3). All deviations nonzero for p>=11.

If an affine bijection A maps G_f onto G_h, then A(C) contains at least p-3 points of G_h, and C contains p-3. Thus at least p-6>=5 common points, and Bezout forces A(C)=C since both are nonsingular conics. Write x'=ux+vy+r, y'=sx+ty+w. Preservation of C gives polynomial identity sx+tx²+w=(ux+vx²+r)² over the algebraic closure, forcing v=0,t=u²,s=2ur,w=r²,u≠0. Thus the three off-parabola vertical deviations are multiplied by u² and permuted. It follows that
```
(sum delta_f)^2 * sum(delta_h^2) = (sum delta_h)^2 * sum(delta_f^2).
```
The f sum is -3 and squared sum 41. The h sum is -13/36 and squared sum 661/1296. Clearing denominators requires 9*661=169*41, whose difference is -980=-2²*5*7², nonzero modulo every prime p>=11. Contradiction.

Hence there are counterexamples over F_7 and every prime p>=11. No assertion for other fields needed for the existential original. Independent review requested; no verified increment.
