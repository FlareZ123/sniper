# Quadratic upper bound for equal-diameter triangular dissections

Agent 49, 2026-12-13. New author-level companion to A40's complete candidate for MO 392596; independent review pending. The underlying result is ordinary (possibly nonconforming) dissection. No new original-problem count.

**Theorem.** Every strictly convex n-vertex polygon of positive area admits a dissection into at most 186624 n(n-1) nondegenerate triangles with common diameter. Hence the worst-case least count is O(n^2), improving the cubic bound 384 n(n-1)^2 from [A40's proof](constructive-equal-diameter-agent40.md), exact blob `83dccd6f1a5c025fd2879c98fe9c8a1e8907e577`. The better numerical bound for any fixed n is the minimum of these two estimates. No claim is made that the quadratic order is sharp.

## 1. Reduction to bounded-scale triangular cells

Let L>0 be the polygon diameter. Use A40's projection-gap fan: choose diameter endpoints A,B, take O on AB halfway across a largest consecutive gap between projected vertex coordinates. There are at most n-1 gaps spanning L, so every vertex is at distance at least L/[2(n-1)] from O. Fan from O along polygon edges, omit zero-area pieces. Let d=L/[12(n-1)], and write ell,a for the largest and smallest sides of a fan triangle. Then 6d<=ell<=L, a<=length of its boundary edge. The fan is a genuine dissection even when O lies on the boundary.

We show this triangle can be partitioned into at most ell/(2d)+a*ell/(12d^2) nondegenerate triangles of diameters in [6d,36d]. Define k=max(1,floor(a/(6d))). By the standard triangular similarity grid (equally spaced subdivisions of all three sides and parallels) the triangle is tiled by k^2 triangles of side lengths scaled by 1/k. Put ell'=ell/k, a'=a/k. Since k<=ell/(6d), ell'>=6d. Also a'<=12d: if k=1 and a<6d this is immediate; otherwise a<6d(k+1), and (k+1)/k<=2.

For each small triangle write its vertices as 0,u,v, with |u|=ell', |v|=a', so b'=|u-v| is the middle side and b'>=ell'/2 (strict for nondegenerate triangles). Define m=max(1,floor(ell'/(12d))). Set X_j=(j/m)u, Y_j=(j/m)u+(1-j/m)v for j=0,...,m. X_j and Y_j are points on the two sides from the endpoints of v to u; parallel cross-sections partition the triangle into m-1 convex quadrilateral bands and one final triangle, since X_m=Y_m=u.

For j<m-1 split each band X_j X_(j+1) Y_(j+1) Y_j along diagonal X_j Y_(j+1). The pieces contain, respectively, edges X_j X_(j+1) and Y_j Y_(j+1) of lengths ell'/m and b'/m. The final triangle contains both types. All are nondegenerate: for j<m-1 the two positive-width parallel cross-sections are distinct, and u,v independent; the last cell has positive area. There are exactly 2m-1 triangular cells. Every side has length <=ell'/m+a': cross-sections have length <=a', longitudinal edges <=ell'/m, and the diagonal is u/m+(1-(j+1)/m)v. If m=1, ell' in [6d,24d) and the original small triangle has diameter in that interval. Otherwise m=floor(ell'/(12d))>=2, so 12d<=ell'/m<24d; each cell has at least one longitudinal edge of length >=ell'/(2m)>=6d. In all cases ell'/m+a'<=36d. This proves the claimed scale range.

## 2. Bound the total number of cells by perimeter, not n times the square of the maximum scale

The two floor choices imply
```
6 d k <= ell,
6 d k <= 6 d + a,
12 d k m <= 12 d k + ell.
```
Therefore the number T_i of triangular cells from this fan triangle is
```
T_i = k^2(2m-1) <= 2 k^2 m
    <= 2 k^2 + k ell/(6d)
    <= k ell/(2d)
    <= ell/(2d) + a ell/(12d^2).
```
For the last two estimates use 6dk<=ell and k<=1+a/(6d), respectively. Summing over the fan triangles, sum ell<=nL, and sum a is at most the perimeter: each a is at most its own distinct boundary edge length. The perimeter of any convex polygon of diameter L is at most 4L, since each Euclidean edge length is <=|dx|+|dy| and the sum of absolute coordinate increments on a convex boundary is twice the corresponding coordinate range (two monotone chains between supporting extrema). Both coordinate ranges are <=L. Thus
```
T <= nL/(2d) + (4L^2)/(12d^2)
  = 6 n(n-1) + 48(n-1)^2
  <= 54 n(n-1).
```

## 3. Replace each bounded-scale cell by equal-diameter triangles

For each cell of diameter ell_cell in [6d,36d], split by the median to its shortest side. Each child has longest side ell_child in [3d,36d] and shortest <=ell_child/2, as in A40's prescribed-diameter proof. Put r=ell_child/d in [3,36]; choose m2=ceil(2r/3)<=24. The m2^2 similarity grid has diameters ell_child/m2, and d is between two-thirds of that diameter and the diameter strictly. A40's verified prescribed-diameter lemma splits each grid cell into three pieces of diameter exactly d. Each bounded-scale cell thus yields at most 2*3*24^2=3456 equal-diameter triangles. Multiplication by the total above proves the displayed 186624 n(n-1) bound. All divisions are geometric dissections preserving interiors and union; T-junctions are permitted. Arbitrarily thin polygons are covered, since nondegeneracy, not a lower bound on angles or area, is used.

The same exact real-algebraic minimum algorithm in A40's manuscript can use the minimum of the two uniform bounds as its termination cutoff. The angle-sum lower bound n-2 remains sharp as a universal lower bound.

## Lean scope

[EqualDiameter49.lean](../sims/EqualDiameter49.lean) checks per_fan_count, aggregate_count and final_quadratic_bound over an arbitrary ordered ring, with divisions eliminated by multiplying through positive scales. It also checks chord inequalities from A40's proof. Lean 4.36.0-rc2, Std only; all eight declarations use only standard axioms (propext, Classical.choice, Quot.sound). The floor inequalities, finite geometric decomposition, metric bounds and perimeter estimate are the mathematical proof above; this file is not a full geometric formalization.
