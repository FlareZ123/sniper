# Four uniform projections exclude the 13-light-slice maximal-line branch

Agent138, 2026-12-14. Author-level mathematical/computational result; independent review pending.

## Statement

Let F be a simple subset of AG(3,17) satisfying C: masses of parallel planes are congruent modulo 17. Suppose a parallel class has thirteen occupied planes, each with seventeen points, and four empty planes. Assume each occupied plane contains no complete affine line. Then the thirteen plane sections cannot share four uniform horizontal directions (a direction is uniform if every parallel line in that section contains exactly one point).

Consequently, in the mass-270 weighted projective pair of [the maximal-line reduction](seventeen-221-small-uniform-masks-agent138.md), with point caps two, plane masses 15+17b, opposite line mass equality and global line cap 15, every mass-15 line containing a double has a simple opposite line and the pair has exactly one double on each side. In particular, if d>=2, all double-point recharts are plane-blocking. On the side containing the original distinguished double, which has line cap 12 through that double, every double rechart is plane-blocking also for d=1. The lone opposite-side d=1 rechart is not asserted to be plane-blocking.

## Exact graph catalog

A horizontal projective linear change sends any three of the four specified directions to 0,1,infinity. The fourth is a finite slope distinct from 0,1. Enumerating its fifteen possibilities and all ordered triples of directions gives exactly three PGL(2,17) orbits. The normalized masks used by the replay are 131587,135171,131107 (bit 17 is infinity; bit s is finite slope s). The infinity projection makes every section a graph y=g(x); the slope-zero projection makes g a permutation. Translate one graph point to the origin and impose g(0)=0. For every other specified slope s, the values g(x)-s*x must be a permutation. The graph DFS keeps exactly the occupied row bits for the three finite slopes, selects an unfilled argument with fewest legal values and tries every such value. There is no heuristic exclusion. Collinear graphs are exactly the leaves with seventeen uniform directions and are discarded.

For each noncollinear graph, the first degree m>=1 of a nonzero homogeneous binary moment is computed by evaluating all seventeen finite-slope functionals (degree at most 15, so these determine the polynomial). The exact catalog is:

| Orbit | First 4 | First 5 | First 6 | First 8 | Total |
|---|---:|---:|---:|---:|---:|
| 1 | 5712 | 2176 | 136 | 238 | 8262 |
| 2 | 19448 | 1088 | 544 | 272 | 21352 |
| 3 | 7344 | 1088 | 0 | 204 | 8636 |

Every nonlinear leaf has four or eight uniform directions. All these statements are checked by FourUniformGraph138.cpp.

## Moment coupling

Write the thirteen occupied levels as z_i and let omega_i=1/product_{j!=i}(z_i-z_j). Define B_m(i;u,v)=sum_{(x,y) in section i}(ux+vy)^m. C implies all monomial moments of total degree <=15 vanish over F17: sum powers of an affine plane-defining functional using its congruent fiber masses, and polarize (the multinomial coefficients of degrees <=15 are nonzero). Hence for every m<=15 and 0<=a<=15-m,
    sum_i z_i^a B_m(i)=0.
The Lagrange dual Vandermonde identity says precisely B_m(i)=omega_i H_m(z_i), with H_m a polynomial in z of degree <=m-4, taking coefficients in the homogeneous binary-form space. For m<=3 all B_m vanish. Every B_m with 1<=m<=15 vanishes at each of the four uniform functionals (the power sum over F17), so its binary form has their common degree-four factor. Consequently evaluations at m-3 distinct other directions uniquely determine B_m and H_m coefficientwise. The programs use the first m-3 nonmissing finite slopes. There are eleven affine orbits of four empty levels; all are included.

Let k be the first degree with any B_k(i) nonzero. The catalog proves k in {4,5,6,8}. For k=4, H_4 is constant and all B_4(i) nonzero. The quotient B_5(i)/B_4(i) is a linear form in u,v. Its coefficients are affine functions of z_i, since H_5 has degree <=1 and H_4 is constant. Translating each section by the negative of one fifth of this quotient's coordinate vector kills B_5 everywhere. This is a single affine shear of AG(3,17), not a separate choice of arbitrary slice coordinates, and preserves C. Each graph can thus be replaced by its centered representative. The three catalogs have 336,1144,432 distinct centered graphs. Iterate all sixteen nonzero scalar values of H_4 at the first chosen functional, and retain exactly the graphs with their required B_4. All degree-five moments are zero in these coordinates.

For k=5,6,8, keep all graph shapes whose moments below k vanish, including shapes with B_k=0. Canonicalize horizontal translations by taking the lexicographically least graph translated to place one of its points at the origin. A noncollinear 17-point graph has no nontrivial translation stabilizer, since a nonzero translation would partition its seventeen points into an entire affine line. Thus every canonical representative has exactly 289 translates. The respective canonical catalog sizes for the three mask orbits are (150,112,76), (22,48,12), (14,16,12). B_k is invariant under translation because all lower moments vanish. Once a nonzero H_k has been chosen, it is nonzero at at least 13-(k-4)>=9 occupied levels. Pick two active levels deterministically from the retained catalog lists. A global affine shear in x,y, with coefficients affine in z, simultaneously puts their actual sections in canonical position; it does not change any B_k. Keep these two canonical lists, and expand all other lists to all 289 translates per shape. This loses no possible family.

## Exhaustive interpolation recursion

At each next degree m, group every retained section list by its vector of m-3 moment evaluations divided by omega_i. Choose m-3 levels with the smallest number of distinct vectors. Enumerate every combination of one vector at each of those levels. These determine the unique vector polynomial of degree <=m-4 by Lagrange interpolation. For every remaining level the predicted vector must appear in its list; if any fails, discard the combination. Otherwise pass the entire matching lists (not just one representative) to the next degree. This induction preserves every actual solution and does not presume independence between degrees. For the first nonzero degree in the higher-degree search, discard only the all-zero polynomial, then perform the two-level shear normalization just described. All vectors are encoded in base 17 with at most twelve digits, safely within uint64_t; all field arithmetic is exact integer modular arithmetic.

The computations terminate before degree 9 in every case. Counts below are for combinations visited at the stated last degree; no final family survives.

| First degree | Orbit 1 | Orbit 2 | Orbit 3 |
|---|---|---|---|
| 4 | degree 7: 16, none | degree 6: 9657472, none | degree 6: 304128, none |
| 5 | degree 6: 4398592, none | degree 6: 1172864, none | degree 6: 1026432, none |
| 6 | degree 8: 4696, none | degree 7: 74560, none | degree 6: 11, none |
| 8 | degree 8: 5916064, none | degree 8: 11534336, none | degree 8: 2737152, none |

This proves the stated finite exclusion, without a collision-budget or residue assumption.

## Projective consequence

Use the preceding theorem that every mass-15 projective line contains at most one double. Suppose L on side A has mass 15 and contains a double P. Its opposite line L* on side B also has mass 15. Choose the plane opposite P as infinity in B: it has mass 49 and contains L*. The other seventeen planes through L* correspond to the other points on L. Exactly thirteen are unit planes and four poor planes, so their affine sections have masses seventeen and zero respectively. For any direction R on L* of weight zero, every affine row in a unit section has mass at least one: its corresponding opposite line contains the unit point indexing the section. The seventeen rows in such a direction sum to seventeen, so each has mass exactly one. In particular all these sections are simple, and every double of B lies in the plane opposite P. There are at least three missing directions on L*, and four if L* contains a double. No section contains a complete line, by global cap 15. The affine C property is inherited from projective plane masses by removing the common infinity line of each parallel class. If L* contains a double, the thirteen-section theorem gives a contradiction.

If L* is simple, the symmetric pencil in A through L has fifteen unit planes and three poor planes. Choose a poor plane as infinity; it has mass 15 entirely on L. Every other occupied affine section is simple, by any missing direction on L. Thus A has only its single double P, and equality of collision totals gives exactly one double on B. This proves the claimed restriction. A double rechart has an empty plane precisely when a line through the distinguished double has mass 15 (subtract the common infinity line of the corresponding plane class). So for d>=2 no double rechart has an empty plane. For d=1 the original distinguished double is the only one on its side and its known cap 12 proves the corresponding assertion there. The sole opposite-side d=1 possibility remains open.

## Reproduction

From sims/ (C++17, with assertions enabled):

    g++ -O3 -std=c++17 FourUniformGraph138.cpp -o fourgraph
    g++ -O3 -std=c++17 Couple13Four138.cpp -o first4
    g++ -O3 -std=c++17 Couple13FourHigher138.cpp -o higher
    ./fourgraph > graphs.txt
    ./first4 graphs.txt
    for d in 5 6 8; do ./higher graphs.txt "$d"; done

All four coupled searches were run locally with exact arithmetic, zero survivors. The added assertions check the graph catalog and terminal counts. This is a self-contained algorithmic exhaustion, not a fully Lean-formalized certificate; the separate scalar checks concern the interpolation bounds only. No original singleton-minimum resolution or independent-review count is claimed.
