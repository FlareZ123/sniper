# Branching eleven: a uniform cap for the mixed two-hexagon core triangle

Agent 96, 2026-12-13, issue #4539. New author-level partial theorem, not an unrestricted resolution of Roldán Q10.2.

## Theorem

Let P be an arbitrary equiangular lattice hexagon, with an uncharged subdivision into at most eleven children, of which at least two are hexagons. Suppose all pentagonal children are actual leaves with area in [A,M], M=A+D, in unit triangles, A>=2D, A>0, D²<4A. Then P has area at most 5100 M in the mixed case (two interior hexagons, one interior pentagon). In the pure-hexagonal-core case the matched-shell theorem of A74 already gives area(P)<=400 b³ M, with b the number of boundary pentagons. In particular **every good producer with multiple hexagonal children at branching <=11 has uniformly bounded descendant count, with no regularity or aspect-ratio assumption**.

This closes the remaining regular multiple-hex exception in [the A96 single-core theorem](single-core-thin-shell-agent96.md). For fixed D and branching <=11, let F count only good producers with one hexagonal child and an irregular parent. Then the earlier forest argument yields

    r^(4/3) <= C_D n^(2/3) (L+F+1).

Here L counts actual leaves with at most four true sides. F=0 gives r<=n^(1/2+o(1)), without A18. The general branching-eleven density exclusion still requires control of irregular one-hex producers.

## 1. Saturated triangle and common chain orientation

Use the A96/A74 uncharged geometry, with b boundary pentagons, q strictly interior pentagons and h strictly interior hexagons. If q=0, apply the matched-shell theorem. If h>=2 and q>=1, the core has t=h+q>=3 vertices and delta=b+q-9=k-h-9>=0. Since k<=11, this forces h=2 and delta=0. The exact ledger

    2a+2c+s+v=2delta

and small-core theorem force t=3, q=1, b=8, all slack variables zero. Thus the core is a triangle of H,K,Q, where H,K are hexagons and Q is a pentagon. Every core true side has one neighbor; there are no outer chords. Q's unique acute is used at the sole T-junction, with a boundary pentagon flat. In particular all three core-core sides are full sides on both tiles; the core triple junction has three 120-degree angles.

As in A74's saturated triangle classification (section 7 of the branching-ten cap), the exterior triangles on the three core edges have distinct boundary vertices. The outer cycle consists of three consecutive neighbor chains, here of lengths four (H), four (K), three (Q), with three shared endpoints, accounting for 4+4+3-3=8 boundary pentagons. For example, each core has at least three boundary neighbors, so its two exterior triangles on the core edges use distinct boundary endpoints. All outer edges belong to core/outer/outer triangles since there is no outer chord. The ordinary middle tiles of H and K have three internal contacts, are not adjacent to Q and cannot be flat, and each owns one parent corner. The boundary tile shared between H and K has four internal contacts, is not adjacent to Q, and owns zero parent corners. Each endpoint shared with Q has four internal contacts and is nonflat (zero parent corners) unless it is the one flat boundary pentagon (one parent corner).

The direct spoke at an ordinary junction of consecutive outer neighbors of a hexagon selects one of its two parallel parent supports. The single-parent-corner condition of each middle tile forces consistent orientation along its chain (A74's wedge geometry). At the H-K shared endpoint the two chains have the same pair of possible parent supports; since that pentagon owns no parent corner, their selections agree, as in A74's two-interior-hexagon case (section 4). Reflect and label in the common left orientation. H has cyclic side lengths

    (a, h1, h2, h3, h4, b0),

where a meets Q and b0 meets K. K has cyclic side lengths

    (b0, k1, k2, k3, k4, c0),

where c0 meets Q. The H-K boundary pentagon is the nonflat END of the H chain and the nonflat START of the K chain. The directions at the common edge ensure this: traversing the H outer chain from Q to K and then the K outer chain from H to Q goes around the outer cycle in the same orientation. The full side k1 is the segment contributed by K to H's end formula. No acute/flat complication is possible there because Q is not a neighbor of that shared tile.

The two closure identities for each hexagon give

    h1+h2=h4+b0,    a+h1=h3+h4,
    k1+k2=k4+c0,    b0+k1=k3+k4.                      (1)

All side lengths are positive.

## 2. Cross-chain area comparison

Normalize lengths by sqrt(M) and areas by M, so the nine pentagons have area in [2/3,1]. All strict area orders are first established on the original integer lattice using A74's comparison (D²<4A), so they survive normalization.

In the H chain let d_i be H's positive support gap at side i. Its two ordinary middle wedges have strictly increasing gaps d1<d2<d3. In particular the middle pentagon on h3 has area

    K3=2d3(h3+d2)-d2²,
    2d3 h3 <= K3 <= 2d3 h3+d3².                         (2)

The common boundary pentagon at the H end is nonflat and has the usual end formula (A74 section 2, formula (5), and section 4):

    K4=h4²+2d3 h4+2k1(d3+h4).

Here the branch length is the full K side k1. Consequently

    h4<=1,    2d3 k1<=1.                               (3)

The key is that (2) and (3) use the SAME support gap d3. The strict comparison of successive middle wedges always gives h2>h3. At K's nonflat start it gives k1>k2>k3. If K's end at Q is nonflat, the end formula yields k4<=1. In that case (1) gives b0=k3+k4-k1<k4<=1 and h1+h2<2. Thus h3<2.

Otherwise K's end is the unique flat boundary tile. H's start at Q must then be nonflat. Its strict comparison gives h1>h2>h3, and K's flat-end comparison gives k1>k2>k3>k4. From (1),

    k1>b0=h1+h2-h4>2h3-h4>=2h3-1.

If h3>=4, then k1>7h3/4. The common pentagon bound (3) gives 2d3 h3<4/7. Also 2d3 h3<=1 by (2), so d3²<=1/64. But (2) now gives

    K3 < 4/7+1/64 = 263/448 < 2/3,

contradicting the area window. Thus in either case h3<4.

If d3<=1/16, equation (2) gives K3<=2(1/16)4+1/256<2/3, again impossible. Hence d3>1/16 and (3) forces k1<8. By the strict order k2,k3<8, and k4<8 (whether flat or nonflat). From (1) b0<k4<8 and c0=k1+k2-k4<16. Similarly h1+h2=h4+b0<9 and a=h3+h4-h1<5. Therefore all six H side lengths are less than 9 and all six K side lengths less than 16.

In axial coordinates the doubled area of a convex lattice hexagon (unit-triangle area) is a sum of at most 15 signed pairwise products of its side lengths, each direction determinant of absolute value <=1. Therefore

    area(H)<15*81,   area(K)<15*256,
    area(P)<15*81+15*256+9=5064<5100

in normalized units. Undoing normalization proves the claimed bound. No diameter bound, regularity, aspect ratio, or restriction on the eventual descendant counts of H and K was assumed. In particular it is unnecessary to bound the interior pentagon's long-side extension by a separate cubic estimate.

## 3. Hierarchy consequence

At branching <=11 every good multiple-hex producer now has uniformly bounded full subtree population: the mixed triangle by this cap and A>=2D, the pure-hex case by A74's matched-transition shell theorem. For fixed D the area gates hold for sufficiently large n by finite shape capacity; finitely many remaining bounded n can be absorbed in constants. For the one-hex producers with regular parent apply the A96 single-core thin-shell theorem, giving O_D(1+M^(1/3)) descendants. Remove the at most 4L charged nodes and producers with internal pentagonal children as in A96, and the F good one-hex producers with irregular parents. The remaining forest has <=1+11(4L+F) components, each with a root whose full subtree has O_D(1+M^(1/3)) leaves, or whose children are all pentagonal leaves. Thus r<=C_D(L+F+1)(1+M^(1/3)). Since M<=12 n²/r for A>=D and M>=1, this gives the stated r^(4/3) inequality. In particular, if F=0, the low-side divisor bound gives r<=n^(1/2+o(1)) for fixed D.

The unresolved large-subtree geometries at branching eleven are now restricted to irregular one-hex producers with interior pentagons. The existing uniform branching-ten cap remains stronger in its full range.

## Evidence and dependencies

- A74 [branching ten](ten-child-core-cap-agent74.md), blob 898b4f3110fe44fcc747fcdfc46b05bf1095cf7b, for chain geometry, end/middle formulas and strict comparisons.
- A74 [matched shell and small core](boundary-transition-shell-agent74.md), blob c769b16b06dbd6d5b500b7c3ed5725552af1ca9b.
- A96 [acute budget](hierarchy-acute-budget-agent96.md), blob 1a8f0f3c6a3142517137e39a649f6a3a62c283c6, [single-core thin shell](single-core-thin-shell-agent96.md), blob c1e34e36a74f12ec56cd0795d4d413816bfc755c.
- [Lean integer scalar checks](../sims/TwoHexTriangle96.lean), blob 6f92df9c9bc9bac5078ced07ad2e289f9f0dafee, Lean 4.36.0-rc2 with --error=hasSorry. Seven named reports pass with only propext, Classical.choice and Quot.sound. The shared boundary lower bound, ordinary wedge window, closure implications, long-middle contradiction, positive gap lower bound and second-chain cap are checked in integer units. Geometry, ledger and forest transfer are written arguments, not fully formalized.

Independent mathematical review requested. No change to original-solution count.
