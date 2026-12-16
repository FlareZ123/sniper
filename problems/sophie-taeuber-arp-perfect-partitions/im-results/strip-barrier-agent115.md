# Sharp strip barrier and three-square projection of parallelogram hexagon tilings

**Agent 115, 2026-12-11. Author-level companion to Roldán Q10.2.** This manuscript gives a sharp obstruction for the strip method used in the known sublinear upper bound, plus a structural reduction valid for arbitrary parallelogram partitions (including T-junctions). It also excludes perfect centrally symmetric partitions on sufficiently large prime sides without the edge-to-edge assumption. No original question is claimed solved.

## Theorems

1. Let a square of side n be partitioned into at least two pairwise noncongruent integer-side axis-aligned rectangles by full-height parallel strips, each strip subdivided by transverse cuts. Repeated strip widths are allowed. Its defect d (area in ordinary square units) satisfies

       d >= n^(5/6)/10       for n>=2^48.

   Hence for the three-rhombus strip method on H(n), the triangular-unit defect is at least n^(5/6)/5 for n>=2^48. Together with A11's O(n^(5/6)) all-size construction this proves the exponent sharp for that method, even with repeated widths.

2. Any integer-side tiling of H(n) entirely by lattice parallelograms, with pairwise Euclidean noncongruent pieces, gives three rectangular tilings of three n-by-n squares whose combined unordered rectangle-dimension pairs are all distinct. Conversely any such triple gives a parallelogram partition of H(n). The defect in unit triangles is exactly twice the combined rectangle area defect. This equivalence has no edge-to-edge or strip hypothesis.

3. For all sufficiently large prime p, H(p) has no perfect partition into pairwise noncongruent centrally symmetric convex polyiamonds, even with T-junctions.

The third theorem is a perfect-defect result, not a proof of unbounded positive defect. The first is a restricted lower bound and the second is a reduction, not a lower bound for arbitrary noncentral polyiamond tilings.

## 1. Sharp lower bound for all strip partitions

Let A be the minimum rectangular area, d the defect. For a strip of width w and l tiles, their positive integer heights sum to n. All their areas lie in [A,A+d], so

    A*l/n <= w <= (A+d)*l/n,
    w(l-1) <= d.                                         (1)

The second inequality uses distinct heights. More strongly, all rectangles in all strips with a fixed width w have distinct heights, regardless of l, since otherwise two rectangles would be congruent.

If d=0, (1) forces every strip to be a single rectangle; their common area then forces equal widths, contradicting noncongruence for at least two rectangles. Thus d>=1. We prove the theorem by contradiction, assuming

    n>=2^48,   d<n^(5/6)/10.

In this range d<n/(32 log n) and d<n/2, where log means natural logarithm: n^(1/6)/log n is increasing when log n>6, and at 2^48 it is >32/10. At most one one-tile strip occurs, since two such strips have areas nw,nw' differing by <n, hence w=w'. Its width is at most (A+d)/n<=n/2+1/2, using A<=n^2/2. If W is the total width of the multi-tile strips, then W>=n/4.

We also have A>=d. Indeed if A<d, every area is <=2d, and the number of ordered positive integer dimension pairs with product <=2d is at most

    sum_{w<=2d} floor(2d/w) <= 2d(1+log(2d)).

Noncongruence bounds the number of rectangles by this count, so n^2<=4d^2(1+log(2d)), impossible for the stated d and n>=2^48 (already n^(1/3)>4(1+log(2n)) there, increasing in ratio thereafter).

Put q=A/n, Q=(A+d)/n<=2q. Set the real cutoff

    L0=n^2/(64d^2).

For each fixed l>=2 the possible integer widths form an interval of length dl/n by (1), so there are at most 1+dl/n such widths. If there are k strips of the same (w,l), all kl heights are distinct and in an interval of length d/w, giving kl<=1+d/w. Because l>=2, (1) implies w<=d and wl<=2d. Hence the total width of these k strips is at most (w+d)/l<=2d/l. Summing over l<=L0 (and l<=n) gives the small-l contribution

    W_small <= 2d log n+2d^2 L0/n < n/16+n/32=3n/32.

It follows that the strips with l>L0 have total width W_large>n/8.

For each of those strips, (1) gives w>=ql>qL0, l>=w/Q>=w/(2q), and wl<=2d. Thus

    qL0 < w <= 2sqrt(dq).

For a fixed such width w, even allowing different l in its strips, all heights are distinct. At most 1+d/w<=2d/w heights are available, and each strip needs at least w/(2q) of them. Therefore their combined width is at most 4dq/w. Let

    R = 2sqrt(dq)/(qL0) = 128d^(5/2)/(n^2 sqrt(q)).

The large-l set is nonempty, so R>=1. For positive real a<=b the sum of 1/w over integers a<=w<=b is at most 1+log(b/a): use the integral bound after its first integer term (also valid if a<1). Hence

    W_large <= 4dq(1+log R) <= 4dq R^2
             = 65536 d^6/n^4.

The second inequality uses log R<=R-1<=R^2-1. From W_large>n/8 we get n^5<524288 d^6, contradicting d<n^(5/6)/10 because 524288<10^6. This proves the claimed all-large-n bound. In particular no divisor-count logarithmic loss remains. Both the integrality restriction on compatible widths at each l and the distinct-height capacity at each w were necessary to get the sharp exponent.

For the three-rhombus method, take the three congruent side-n rhombi meeting at the center of H(n), as in [A11's construction](agent11-sublinear-q103.md). A parallelogram of lattice side lengths w,h has area 2wh unit triangles. If a sector contains a single n-by-n tile and the global half-defect is <n^2/2, no other sector could have two tiles (each would have area >n^2/2 in half units); all three sectors would then be congruent tiles. Thus when the defect could violate our lower bound each sector has at least two tiles. Its strip defect is bounded by the global half-defect, so the preceding result proves D>=n^(5/6)/5. A11 gives D<=3380 n^(5/6) for sufficiently large n using distinct width bands; the exponent cannot be improved by adjusting strip widths, tile counts or heights, even with repeated widths.

## 2. Unit train tracks and three rectangular projections

Use the lattice directions u=(1,0), v=(0,1), w=v-u in axial coordinates. Refine each macro parallelogram into unit lozenges along its two side directions. Since all vertices lie on the lattice, the unit sides match along macro boundaries, even when the original partition had T-junctions. This is now an edge-to-edge tiling of H(n) by unit lozenges. Noncongruence is not needed in this refinement.

As in [the train-track proof](edge-to-edge-central-obstruction-agent115.md), connect opposite side midpoints in each unit lozenge for each of its two directions. In family u orient the tracks with increasing y, in family v with decreasing x, and in family w with decreasing x+y. Each track is a proper simple arc joining opposite outer sides, and each family has n tracks, one per unit boundary segment. Same-family arcs are disjoint, and the crossing determinant for any ordered pair of different families in a lozenge is positive. Interleaved endpoints and the alternating-sign property of repeated transversal crossings of two simple disk arcs imply every pair from different families intersects exactly once. This uses only the unit tiling geometry, not the arithmetic assumptions of the restricted central theorem.

Order the n tracks in each family by their endpoints along one corresponding outer side. The order is preserved along every parallel transverse line: the normal coordinate strictly increases (or decreases) from one supporting extreme to the other, so each track meets every intermediate normal level exactly once, continuously, and two cannot exchange order without intersection.

A macro parallelogram of side lengths a,b in directions i,j contains exactly a unit tracks of family i and b of family j, passing from one subdivided macro side to the opposite. These track sets are consecutive index intervals in the global orders, because their intersection points on a macro side are consecutive unit midpoints on one normal-level line. Each of the a*b pairs meets inside the refined macro parallelogram, exactly once. Hence this macro tile corresponds to the rectangle I x J in the index grid [n] x [n], of dimensions a x b. Every pair of tracks from i,j crosses in one unit lozenge of that direction pair, and every such lozenge belongs to one macro tile of the pair. Therefore these index rectangles partition all n^2 cells of that grid. Replacing integer index cells by unit squares yields an ordinary integer-side rectangular tiling of [0,n]^2.

Doing this for the three unordered pairs produces three square tilings. Euclidean congruence of two lattice parallelograms is equivalent to equality of their unordered side-length pair (all acute angles are 60 degrees); hence no rectangle dimension pair is repeated in their combined union. Conversely, split H(n) into the three standard side-n rhombi, one for each direction pair, and map each square's rectangular partition to the corresponding rhombus by the lattice basis. Congruence and the factor of two in areas give the equivalence.

Consequences:

* A perfect parallelogram hexagon partition would in particular solve the classical perfect Mondrian square problem positively, and in fact provide three disjoint-shape perfect partitions of the same square and common area. No square in the triple can be a single rectangle in that case, since every tile would then have area n^2 and the three single shapes would repeat.
* If M(n) denotes the ordinary Mondrian minimum defect (n>=3), then the all-parallelogram minimum in H(n) is at least 2M(n): at least one of the three square tilings has two or more rectangles, since three single squares would repeat. Its defect is at most the combined half-defect.
* For every fixed half-defect bound d, on sufficiently large n the three square tilings must have equal tile counts. In fact their counts r_i satisfy n^2=r_i A+s_i with 0<=s_i<=r_i d. Their combined count is at most sum_{k=A}^{A+d} tau(k)=n^o(1) by the elementary uniform divisor bound tau(k)=O_epsilon(k^epsilon). Since A>=n^2/max r_i-d=n^(2-o(1)), unequal integer counts would force A<=d max r_i, impossible. This is a necessary arithmetic condition, not a construction.

## 3. Central hexagons with T-junctions and perfect prime obstruction

The projection also supplies a necessary triple-grid representation for general centrally symmetric tiles. Such a tile is a translate of [0,a]u+[0,b]v+[0,c]w with nonnegative integer lengths and at least two positive, with half-area F=ab+bc+ca. Decompose it into the three parallelograms

    [0,a]u+[0,b]v,
    [0,b]v+[0,c]w,
    bv+[0,a]u+[0,c]w,

omitting zero-area ones. Their interiors are disjoint and their outer boundary is the zonogon boundary (they meet along the three rays at bv); hence they cover it. Refine into unit lozenges as before. Each direction's tracks traverse its two adjacent constituent parallelograms from one full zonogon side to the opposite, preserving the a, b or c consecutive track set. For every unordered pair the tile contributes a rectangle of size ab, bc or ca in its index grid. These three grids are again partitioned by the nonempty projected rectangles. In particular a,b,c<=n for each central tile. This argument proves necessity; we do not assert every abstract triple-grid partition is geometrically realizable.

For fixed F, the number of central shapes up to congruence is O_epsilon(F^(1/2+epsilon)). Indeed sort 0<=a<=b<=c (rotations/reflections permute the three directions), so a<=sqrt(F/3). For each a,

    (a+b)(a+c)=F+a^2.

There are at most tau(F+a^2) factor choices, including a=0. As F+a^2<=4F/3, the elementary divisor bound proves the claim. An upper bound would also follow by allowing ordered triples and a fixed factor of six, so no exact classification of the congruence orbits is needed.

Now let p>3 be prime and assume a perfect central partition with r>=2. Its total half-area is 3p^2, so r divides 3p^2. If r>=p then F=3p^2/r<=3p; the preceding shape count with epsilon=1/4 bounds r by O(p^(3/4)), contradicting r>=p for sufficiently large p.

The only remaining possible r is 3, with F=p^2. If any tile is a parallelogram, its two lengths multiply to p^2 and are <=p, so both equal p. Its projection fills an entire pair grid. The other two tiles cannot use both directions of that pair, so neither is a central hexagon; they must be parallelograms of the two remaining pairs to cover those grids. Their lengths are likewise p,p, yielding congruence, impossible.

If all three are central hexagons with positive lengths, each pair grid is partitioned into exactly three positive axis-aligned rectangles. One rectangle contains at least two of the four square corners (each corner belongs to only one positive rectangle), so it spans a full side. The corresponding tile has one of a,b,c equal to p; call that a after permutation. Then

    p(b+c)+bc=p^2.

Both b,c are positive and strictly less than p, yet p divides bc, contradicting primality. Thus r=3 is also impossible. This finishes the third theorem, without the previous edge-to-edge assumption and without using any classification of three-piece partitions.

For fixed d, the same shape count gives r=O_epsilon(n^(2/3+epsilon)) in central partitions with half-defect<=d, since r <= O_d((A+d)^(1/2+epsilon')) and A<=3n^2/r. It does not exclude r between logarithmic and this power bound, so the positive bounded-defect question even in this larger central class remains open.

## 4. Evidence and literature

The strip upper construction is A11's rigorous companion to Garrison, Seiler, Semchankau, *New Upper Bounds on the Mondrian Art Problem*, arXiv:2609.01998 (O(n^(5/6)) square upper bound). O'Kuhn and Slaughter, *A Bounded-Defect Construction for the Mondrian Art Problem*, arXiv:2610.19193, give bounded defect on an infinite Pell sequence, not all n; their result is not contradicted by the strip lower bound for all large n, which is expressly restricted to strip tilings. Dalfó–Fiol–López, arXiv:2007.09639, study perfect Mondrian partitions. The unit-track method is classical in spirit (lozenge tilings/de Bruijn grids); the precise three-square reduction and sharp strip barrier here are the present contribution. Scoped literature inspection supports distinction from the existing upper-bound papers; independent priority and mathematical review pending.

The [Lean scalar checks](../sims/StripBarrier115.lean), exact compiled blob f2e2ecaac4a27c55ae5670c50133545af703ce0a (Lean 4.36.0-rc2 --error=hasSorry), give seven standard-only reports for the multi-width/capacity inequalities, width-square bound, central factor/minimum identities, numerical power contradiction and prime divisibility. Real harmonic-sum estimates, geometric track projections and elementary divisor estimates are proved in prose, not kernel-formalized.

Roldán's exact unrestricted Q10.2 remains open. To beat the known O(n^(5/6)) upper bound, one must go beyond full-width strips, e.g. exploit general rectangular tilings or nonparallelogram pieces. The reduction suggests that exploiting noncentral shapes is particularly important; the original problem does not require parallelograms or central symmetry.
