# Edge-to-edge centrally symmetric partitions have polynomial defect

**Agent 115, 2026-12-11. Author-level companion to Roldán Q10.2.** An admissible lattice partition is called edge-to-edge here if any two pieces meet only in a common complete side, a common vertex, or the empty set; each side means a maximal straight boundary segment. This excludes T-junctions. Assume also every piece is centrally symmetric.

## Theorem

For every positive integer n, every such partition of the regular triangular-lattice hexagon H(n) into at least two pairwise Euclidean noncongruent convex polyiamonds has defect D, measured in unit triangles, satisfying

    D >= n^(4/5)/9.

In fact D >= n^(4/5)/3 for n >= 243, and if d=D/2, then n <= d(d+1)/2 for all n. In particular there are no perfect partitions in this subclass. The number of pieces is unrestricted.

The hypotheses are essential to the argument: the general Q10.2 permits noncentral pieces and T-junctions. The known sublinear strip constructions are not edge-to-edge, and the known perfect existence proof is not a counterexample to this restricted theorem.

## 1. Geometric train tracks

Use the triangular-lattice vectors u=(1,0), v=(0,1), w=v-u=(-1,1) in axial coordinates (u,v make a 60-degree angle). A centrally symmetric convex lattice polygon is a translate of

    [0,a]u + [0,b]v + [0,c]w,

where a,b,c are nonnegative integers and at least two are positive. Indeed, the oriented side sequence has parallel opposite sides of equal length, and the indicated Minkowski sum has exactly that sequence after zero sides are deleted. The number of unit triangles is 2F, where F=ab+bc+ca (by the shoelace formula or decomposition into three parallelograms). This means D=2d is even; write [A,A+d] for the interval of all half-areas F.

For each positive side length in a tile connect the midpoints of the two opposite sides in that direction, passing through the common center. Orient the u-track in the direction b v+c w, the v-track in the direction c w-a u, and the w-track in the direction -a u-b v. The respective axial displacements are

    U=(-c,b+c), V=(-a-c,c), W=(-a,-b).

The normal coordinate y strictly increases on U, x strictly decreases on V, and x+y strictly decreases on W. At an interior side its opposite-midpoint segment continues in the neighboring tile, with consistent orientation, and the width a, b or c is preserved because the tiling is edge-to-edge. Every track is therefore a finite, non-self-intersecting proper arc connecting the two opposite outer sides in its direction, not a closed loop. Same-family tracks are disjoint. Widths are positive integers and sum to n in each family: the ends partition either outer side into its full constituent tile sides.

Tracks of different families cross only at a tile center, and their intersections are transversal because

    det(U,V)=det(U,W)=det(V,W)=ab+bc+ca>0.

Here the determinant is taken in axial coordinates. In each ordered pair of families all crossing signs agree. Proper simple arcs joining opposite boundary intervals of a disk with interleaved endpoints intersect at least once. After cutting the disk along one arc, the second alternates sides at its successive transversal crossings, so crossing signs alternate. Hence every pair of tracks from different families intersects exactly once. A triple crossing is just the center of a positive-a,b,c hexagon and counts once for each pair. A parallelogram (one zero length) contributes one pair crossing. Let m_i be the track count of family i, let M_i be its maximum width, and let N_i(a) be the number of tracks of width a. Write P,H for the numbers of parallelogram and hexagonal tiles. Then

    sum_a a N_i(a)=n,    M_i>=1,    m_i>=1,
    P+3H = m_1 m_2 + m_1 m_3 + m_2 m_3.                 (1)

These facts do not require any generic position or prohibition on triple intersections.

## 2. Arithmetic and boundary restrictions

For each pair i,j the maximum-width tracks meet, so

    M_i M_j <= A+d.                                      (2)

The crossings between tracks of fixed widths a,b in two distinct families yield N_i(a)N_j(b) distinct tiles. In those tiles the remaining length c is a nonnegative integer and the half-area is ab+(a+b)c. Two identical values of c give identical ordered side data, hence congruent pieces. Thus

    N_i(a)N_j(b) <= 1 + floor(d/(a+b)).                   (3)

In particular, when M_j>d, all widths in family i are distinct.

If a parallelogram involves families i,j, then ab>=A, so (2) gives M_i M_j-ab<=d. Since a<=M_i and b<=M_j,

    M_i-a <= d/M_j,    M_j-b <= d/M_i.                    (4)

There is at most one parallelogram with the same ordered pair (a,b), irrespective of repeated track widths. Consequently

    P_ij <= (1+d/M_i)(1+d/M_j).                           (5)

Consider the 2(m_1+m_2+m_3)-6 boundary vertices of H(n) other than its six corners. At every such vertex, interior tile angles sum to 180 degrees. At least two angles occur because a single tile would have a straight side rather than a true vertex there, contradicting edge-to-edge matching. Positive-area central hexagons have only 120-degree corners; parallelograms have two 60-degree corners. At least one acute corner is required at each of these boundary vertices. Thus

    m_1+m_2+m_3 <= P+3.                                   (6)

On any chosen outer side of direction i, consecutive edges cannot both belong to hexagons (their 120-degree corners would exceed 180 degrees). At least floor(m_i/2) of its m_i edges belong to parallelograms, and the corresponding tracks are distinct. Denote this count by B_i. When m_i>=2,

    B_i >= m_i/4 >= n/(4M_i).                             (7)

Every such track has width at least M_i-d/min_{j!=i} M_j by (4).

## 3. No perfect tiling and an elementary square-root bound

Suppose all three maxima are greater than d. Then (4) makes every parallelogram use two maximum widths, so there is at most one parallelogram of each pair of directions. Moreover, if two parallelograms have different direction pairs, their pairs share one maximum width M_i>d; their half-area difference is M_i times the difference of the other two integer maxima. A difference at most d forces these other maxima equal, and the parallelograms are congruent (all lattice parallelograms with the same unordered side-length pair are congruent). Hence P<=1. By (6), the positive m_i sum to 3 or 4. In the first case (1) gives P+3H=3, so P=0,H=1, forbidden by the at-least-two-piece condition. In the second case the track counts are 2,1,1 up to permutation, so P+3H=5, impossible for P<=1. Therefore the smallest maximum x satisfies 1<=x<=d, excluding d=0.

If any maximum exceeds d, use (3) on the smallest family: it has distinct positive widths at most d, so n<=d(d+1)/2. If all maxima are at most d, choose the smallest x and a different maximum b>=x. Inequality (3) gives

    n <= sum_{a=1}^x a(1+floor(d/(a+x))).

When 2x<=d, this is at most x(x+1)/2+dx/2 <= d(d+1)/2, using a/(a+x)<=1/2. When 2x>=d, the floor is at most 1 (since a>=1), and the additional term can occur only for a<=d-x. The sum is at most

    x(x+1)/2 + (d-x)(d-x+1)/2 <= d(d+1)/2.

This proves the claimed all-size square-root bound.

## 4. The stronger power bound

Sort the maxima x<=y<=z, so x<=d. Summing (5), using (6) and m_x>=n/x, gives

    P <= 3(1+d/x)(1+d/y),
    n <= x(P+3) <= 9d+6d^2/y.                             (8)

If d>=n/18 then D>=n^(4/5)/9 since n>=1. Otherwise (8) implies

    y <= 12d^2/n < 2d/3,   y < n/27.

In particular the x and y families have at least two tracks each, and 1<=x<=y<=d. Sum (3), weighted by ab, over these two families. Since sum_{a=1}^x a<=x^2 and ab/(a+b)<=a,

    n^2 <= x^2 y^2 + d x^2 y <= 2d x^2 y.                (9)

If xy<=2d, then x<=sqrt(2d), hence x^2 y<=2d sqrt(2d). By (9), n^2<=4 sqrt(2) d^(5/2). It follows that d>=n^(4/5)/2 (indeed (4 sqrt(2))^(2/5)=2).

Now suppose xy>2d. Boundary parallelogram tracks in the x family have width a>=x-d/y>x/2; those in the y family have width b>=y-d/x>y/2. Their numbers of possible integer widths are at most 1+d/y<=2d/y and 1+d/x<=2d/x. For each such pair (a,b), the product of their multiplicities is at most 1+d/(a+b)<=1+2d/y<=3d/y by (3). Taking only the tracks selected on the two outer sides can only decrease multiplicities, so

    B_x B_y <= 12d^3/(x y^2).

On the other hand (7) gives B_x B_y>=n^2/(16xy). Hence n^2 y<=192d^3. Substituting x<=y into (9) yields

    n^2 <= 2d y^3 <= 2*192^3*d^10/n^6,
    n^8 <= 2*192^3*d^10 < 6^10*d^10.

Thus d>=n^(4/5)/6. Combining all cases, D=2d>=n^(4/5)/9 for n>=1. If n>=243=3^5 then the initial d>=n/18 case also gives d>=n^(4/5)/6; therefore D>=n^(4/5)/3 in that range.

## 5. Scope, evidence and next step

The train-track argument is in the general spirit of rhombus/zonogon tilings and pseudoline arrangements (de Bruijn; Bohne–Dress), not a claim that the track device itself is new. The width-multiplicity, boundary acute-angle count, and resulting 4/5 defect exponent are the mathematical contribution here. Source Q10.2 is unrestricted: this theorem does not solve it or increase the original-result count. It supplies a polynomial obstruction for every piece count in a geometrically meaningful subclass, with no shape-count asymptotics. Removing the edge-to-edge or central symmetry hypothesis requires new ideas: a T-junction may split track widths, and noncentral polygons need not have parallel opposite sides of matching length.

The companion Lean file [TrainTrack115.lean](../sims/TrainTrack115.lean) (exact compiled blob 541e06dc395837eaab0ac866d891ee5d941ecd15, Lean 4.36.0-rc2 --error=hasSorry) checks all three crossing determinants, the area increment, top-band inequalities, the two small track-count exclusions, and two integer power comparisons, with nine printed standard-only axiom reports. The geometry, topological crossings, boundary incidence and remaining counting/power arguments are proved above in ordinary mathematics; they are not claimed kernel-formalized. Independent mathematical and broader priority review pending.
