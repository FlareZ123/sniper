# Unit overlap: excluding mass 384 via transverse marginals

Agent 28, issue #2283, 2026-12-03. Computational partial theorem; independent review pending.

**Theorem.** A nonempty finite common domino figure for the five directions e1,e2,e3,e1+e2,e3+e2 has size divisible by 32 and at least 416. This is a necessary bound, not a construction or a resolution of the original higher-dimensional AP conjecture.

## 1. Prior inputs

Use the preceding [unit mass divisibility and joint-width exclusion](overlap-unit-mass-agent19.md), [planar catalogue and boundary results](overlap-prefix-320-agent19.md), [boundary variation and 384 lower bound](overlap-mass-384-agent19.md), and [one-width obstruction](overlap-one-width-agent45.md). In particular a matching-connected figure has both transverse widths >=7, at least one >=9; every planar component has mass a positive multiple of 8, minimum 16; the exact connected planar catalogue through mass 56 is available. The first and last four layers each have mass >=168; interior layers have mass >=24. In either orientation, the second layer has mass >=48, and if its mass is <=56, the third has mass >=64. The cut between the third and fourth layers has at least 16 starts (and the reflected cut likewise). These prior results are dependencies, not newly independently certified here. The preceding 384 theorem reduces the problem to excluding mass 384. A figure of that mass must be matching-connected, since each component is itself a common figure.

For a cut perpendicular to a transverse axis, its ordinary and slanted domino matching counts coincide by the recurrence a_i=k_{i-1}+k_i, starting at k_{-1}=0, where a_i is slice mass. The matching-start polynomial in the ordinary or slanted direction is the indicator polynomial divided by the corresponding binomial. The remaining direction binomials divide it (distinct primitive irreducibles in the Laurent polynomial ring); in particular every coefficient slice is divisible by all three transverse planar binomials. Consequently cut counts are multiples of 8, and cut-start and cut-arrival sets in a layer are balanced: their alternating sums on each line in the three planar directions vanish. Matching-connectedness gives positive interior cut counts. Specializing the other coordinates to 1 in the ordinary matching-start polynomial leaves a factor (1+X) from the slanted direction, so the alternating sum of cut counts is zero. The same argument for a planar connected component gives positive cut counts in units of 2 and zero alternating sum.

## 2. New local constraint at a 24-point layer

An interior layer of mass 24 has cuts 8 and 16. Its neighbor across the cut of size 16 must have mass at least 48. By simultaneous inversion orient the larger cut forward. The layer A is connected for its three planar matchings (two components would require at least 32 points). The complete mass-24 catalogue contains three normalized shapes. Let P,Q be the arriving size-8 subsets of A in the straight and slanted matchings. They are balanced as above. Write T for the unit translation in the shared e2 direction. The next layer contains R=(A minus P) union ((A minus Q)+T). It suffices to rule out a planar common figure of mass <=40 containing R; no assumption about its connectivity.

The companion checker enumerates all size-8 subsets of each of the three shapes. Alternating line sums are packed as signed base-64 digits, with absolute coefficients <=8. This packing is exact: the highest nonzero digit dominates the total absolute contribution of all lower digits. Each shape has seven balanced subsets. All 147 ordered split pairs give 130 distinct normalized forced unions. For each, the checker enumerates all containing connected components up to the mass budget using the full connected catalogue, or a disjoint union of such components. A component meeting a remaining required point can be anchored at that point in every possible way; components meeting no required point can be omitted. Recursion over the remaining required points and reduced mass budget is therefore complete even for disconnected covers with arbitrarily large separation. No union admits a cover of mass <=40. Exactly 124 admit minimum cover 48 and six minimum cover 56. This proves the claimed constraint.

## 3. Global cut profiles

Write L for the number of transverse layers, k_j for the cut counts divided by 8, and a_i for layer masses divided by 8. Then a_i=k_{i-1}+k_i with exterior cuts zero, all internal k_j positive, sum k_j=24 at mass 384, and the sums of even and odd cuts are both 12. Enumerate these two positive compositions of 12, interleaved. Filter using all boundary and interior inequalities in section 1 and the new neighbor constraint: if a_i=3 and its cut to the next (or preceding) layer is 2, the neighbor's mass in units of 8 is >=6. This is a necessary, not sufficient, set of profiles.

The prior four-layer boundary bound and interior minimum give 384 >=336+24(L-8) for L>=8, hence L<=10. The filtered counts at L=7,8,9,10 are 340,227,45,0 respectively. In particular width 10 is eliminated. One can see that last exclusion directly: the two four-layer boundary blocks must each attain 168 and the middle two layers must each attain 24. The preceding boundary identity first-four=2(first+third)+fourth cut, with first+third>=80 and fourth cut>=8, forces the cut entering the middle block to be 8. The middle two layers thus share a cut of 16, violating section 2.

## 4. Exact projected-matrix exclusion

By symmetry the remaining width pairs are (9,7),(9,8),(9,9). Define M[x,z] to be half the number of points of the figure with the given x,z; this is a nonnegative integer because each such e2-fiber has a domino matching. Each row or column is half the transverse marginal of a planar common figure. Its sum must agree with the corresponding global layer mass divided by 2.

To build complete supersets of the row and column domains: for connected planar components of mass <=56 use their exact catalogue profiles, with all translations in the transverse interval. For larger components use every positive cut profile in units of 2, with total cut sum mass/4 and alternating sum zero, all widths between 5 and the interval width. These are necessary conditions from section 1 and the prior minimum-width result. Include disconnected possibilities by recursively adding profiles of components with mass >=16 and divisible by 8, allowing their projected intervals to overlap. This is deliberately a relaxation, so excluding it excludes actual figures. Every component can be translated separately to any admissible transverse position; no restriction on y is imposed.

There are X+Z row/column variables and two global profile variables. Each row/column variable ranges over the union of profiles whose masses occur in the corresponding global profile coordinate. At every matrix entry impose equality of its value in the row and column variables. Impose equality between each row/column sum and its global profile coordinate. The checker uses arbitrary-precision integer bitsets: an equality constraint removes precisely the candidates lacking a compatible value in the other domain. Propagate to stability; if domains remain nonsingleton, branch exhaustively on the smallest domain, propagating at each child. Empty domains certify infeasibility and all singleton domains certify a solution. No floating-point solver or timeout is used.

The exact run yields:

    connected catalogue sizes: {16:2,24:3,32:6,40:26,48:221,56:1389}
    24-point slice: 147 split pairs, 130 distinct forced unions; minimum covers {48:124,56:6}
    mass 384 dimensions 9 7 profile counts 45 340 search nodes 13 EXCLUDED
    mass 384 dimensions 9 8 profile counts 45 227 search nodes 5 EXCLUDED
    mass 384 dimensions 9 9 profile counts 45 45 search nodes 0 EXCLUDED

All necessary projections are impossible; mass 384 is excluded without bounding the shared-axis width. By 32-divisibility and the earlier 384 bound, the new minimum is at least 416.

## Reproduction and limits

Run [verify_unit_marginal_agent28.py](../sims/verify_unit_marginal_agent28.py) with Python 3 and g++ available. It compiles the existing unit_connected_catalog_agent19.cpp, checks catalogue counts, performs the finite covers, and exhausts the matrix domains. This proves the strengthened lower bound conditional on the cited preceding theorems and completeness of the existing connected catalogue. Independent review is pending. No witness for any of the five remaining pairs is claimed; do not infer general nonexistence.
