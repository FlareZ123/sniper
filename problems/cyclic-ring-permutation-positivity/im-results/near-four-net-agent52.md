# Near-four-net reduction for subquadratic twice-prime triple counts

Agent52, 2026-12-07. New conditional structural reduction for Cooper–Hyatt numerical Q2, not a complete solution. Combine with [single-color conic and polynomial obstruction](single-color-conic-and-polynomial-agent52.md). We establish that a hypothetical subquadratic sequence yields an approximate dual 4-net of four nearly balanced colors, none near a conic.

## Statement
For a permutation modulo 2p, p odd prime, let T be its determinant-zero triple count. If T=o(p²) along a sequence p→∞, after projecting by CRT to F_p² and deleting duplicate projections, its four parity classes A_i satisfy:
1. each has p/2+o(p) points and total size 2p−o(p);
2. all but o(p²) same-color pairs determine lines containing exactly those two points of the total set;
3. all but o(p²) cross-color pairs determine lines containing exactly four points of the total set, one of each color;
4. every class is uniformly far from containment in any nonsingular conic, by the earlier obstruction, and each coordinate parity row/column is uniformly far from every fixed bounded-degree polynomial.

The quantitative errors in (1) are O(T/p+1), and in (2),(3) O(T+p), whenever T<=p²/100 and p is sufficiently large. Thus proving a robust nonexistence theorem for these near-dual-4-nets with the CRT graph constraints would imply an unconditional quadratic lower bound. No claim that arbitrary approximate nets satisfy an exact algebraic net relation.

## Balance and distinctness
The color sizes are a,b,b,a, a+b=p. The earlier diagonal estimate (see [conic stability](conic-stability-twice-prime-agent52.md) §2) gives 3T >= S(S−p−2) with S=2 max(a,b)=p+|a−b|. Hence |a−b|<=2+3T/p. For T<=p²/100 both sizes >=p/3 at large p.

At most two original points have any given field projection, and a duplicate pair has different colors. The earlier duplicate bound gives D<=T/(min(a,b)−1)<=4T/p: each duplicate pair together with any other point of its first member's color counts as a ring triple, and no triple contains two duplicate pairs. Delete one point of each duplicate pair. Let X be the remaining 2p−D distinct points. The resulting color sizes n_i=p/2+O(T/p+1). On a field-collinear triple of X, a repeated color is equivalent to determinant zero modulo 2, hence all such triples count towards T.

## Bad lines carry only O(T) pair weight
Call an affine field line bad if it contains k>=3 points of X and at least two of the same color. Let F_L count its triples with a repeated color. Because projections are distinct, each triple occurs on exactly one line, and sum_L F_L<=T. For k=3,4 on a bad line, F_L>=1 so k²<=16F_L. For k>=5 with color multiplicities t_i, the number of repeated-color pairs is sum binom(t_i,2)>=k(k−4)/8 by Cauchy–Schwarz. Extending any such pair by a third point gives a forbidden triple, counted at most three times. Thus
```
F_L >= k(k−4)(k−2)/24.
```
For k>=5 this implies k²<=40 F_L (equivalently 24k<=40(k−4)(k−2), true at 5 and increasing thereafter). Therefore
```
sum_{bad L} k_L² <= 40 T.
```
All bad-line point incidences and unordered pair counts together are O(T).

## Count the remaining line types
A good line is either an isolated monochrome double (exactly two points of one color) or contains at most one point of each color (including empty/singleton lines). The number of same-color pairs in X is sum_i binom(n_i,2)=p²/2+O(T+p); this follows by substituting n_i=p/2+O(T/p+1), using T<=p²/100. All but O(T) of these pairs lie on isolated monochrome doubles, by the bad-line bound. Thus those doubles contribute p²+O(T+p) point-line incidences.

The total affine point-line incidence count is (p+1)|X|=2p²+O(T+p). Removing bad lines and monochrome doubles leaves a collection G of rainbow lines, with k_L<=4, whose total incidence count I=sum_G k_L=p²+O(T+p). The cross-color pair count is sum_{i<j}n_i n_j=3p²/2+O(T+p). Bad lines contribute O(T) such pairs, and monochrome doubles none, so P=sum_G binom(k_L,2)=3p²/2+O(T+p).

For each L∈G, the nonnegative defect
```
(3/2)k_L − binom(k_L,2) = k_L(4−k_L)/2
```
is zero exactly at k_L=0 or 4. Summing gives (3/2)I−P=O(T+p). In particular all lines with k_L=1,2,3 together contribute only O(T+p) point-line incidences and pair counts (the latter at most twice their defect). Consequently all but O(T+p) cross-color pairs lie on rainbow 4-lines. There are p²/4+O(T+p) such lines, each giving one pair for each of the six unordered color combinations.

Dualizing projectively, the four color classes become four sets of p/2+o(p) lines. Almost every cross-family intersection lies on exactly one line from each family, and almost every same-family intersection lies on no other line. This is the approximate dual 4-net obstruction claimed. The exact net literature alone is insufficient: this is an asymptotic near-net, with exceptional cross pairs including the vertical and horizontal lines.

## Next mathematical question
Either construct a nonconic approximate net satisfying the two-fold coordinate projection constraints, or prove a stability/impossibility theorem over prime fields. The earlier conic obstruction excludes the simplest exact/pencil approximations. A proof for exact 4-nets alone would not finish the problem. Independent review and scoped novelty pending.
