# Mass 221: signed residue-one rigidity and weighted empty-plane rigidity

Agent9, 2026-12-12, issue #4332. Author-level proof with exact finite enumerations; independent review pending. These are restrictions on C-functions, not yet exclusions of all mass221 functions.

## Statements

Let f: AG(3,17) -> Z_{>=0} have mass 221 and C (parallel plane masses congruent modulo 17). Assume no full affine line lies in its support. Write J=sum f(x)(f(x)-1).

1. If J<=12 and a plane parallel class has residue 1, its masses are **five 1's and twelve 18's**. In the signed residual after removing the singleton affine trajectory, some horizontal row-residue polynomial has degree 10 or 11.
2. If J<=12 and a plane parallel class has an empty plane, its masses are **four 0's and thirteen 17's**. Some horizontal row-residue polynomial has degree 10, 11 or 12.

Both theorems permit the full collision budget J<=12. The first includes plane-blocking weighted functions and proves that a normal of weight w=12 in the dual formulation of [our high-defect bound](seventeen-221-dual-high-agent9.md) has all its twelve rich planes unit-valued.

## Common interpolation lemma

C implies M: every monomial of total degree <=15 has moment zero over F17, by polarization of linear-form power sums (all factorials through 15 are invertible). Let G have mass divisible by 17 in every z-plane, satisfy C modulo 17, and vanish outside t distinct z-planes z_i. Signed G is permitted. For any nonzero horizontal linear form ell, write R_i(s) for the reduced polynomial of degree <=16 representing the row mass of G on ell=s in plane i. For d>=1, the coefficient c_{i,d} satisfies

    c_{i,d} = w_i Q_d(z_i),   w_i = 1/product_{j!=i}(z_i-z_j),
    deg Q_d <= t-1-d.

In particular it vanishes for d>=t. Indeed sum_i R_i(s-lambda z_i) is constant in s for every lambda by C. Compare the coefficients of s^(d-a) lambda^a for 0<=a<d, then use the Vandermonde nullspace of the evaluation vectors of z^0,...,z^(d-1). The coefficient c_{i,d} is minus the row moment of order 16-d. Thus for fixed i it is a homogeneous binary form of degree 16-d in the coefficients of ell. If it is nonzero for one ell, there are at least d+2 projective directions where it is nonzero.

For a signed plane function of mass m, write c=sum_p binom(G(p),2). Summing binom(row mass,2) over all 18 row directions and all 17 rows gives binom(m,2)+17c. This holds for negative integer weights by expansion: two different points are in exactly one common row, one point is in 18 rows.

## Exact row catalog

For row mass 17 and all integer entries between 0 and 16, degree <=11 is equivalent to vanishing moments of orders 1,...,4, and degree <=12 to orders 1,...,3. We also allow one -1 entry and all others in [0,16] for degree <=11. Translate the negative entry to index 0. Meet in the middle: enumerate all nonnegative half vectors with total <=17 (or <=18 with the negative fixed), join opposite moment vectors and complementary masses, then recover coefficients c_d=-sum a_x x^(16-d) for 1<=d<=15. Full mass is zero mod17, so c16=0. The output has:

* unsigned degree <=11: 1,081,567 and 3,124,541 half vectors, 14,213 joins;
* signed with fixed negative, degree <=11: 1,562,203 each half, 12,280 joins (208,760 translates);
* unsigned degree <=12: 237,797 joins.

For degree <=8 the only possibilities are the constant 1, type A = 1 +/- (s-b)^8 of pair cost 8, type B = 9 +/- 9(s-b)^8 of pair cost 36 (values taken as least nonnegative residues). In particular all these are unsigned. Exact degree 9 has no unsigned profiles and signed profiles cost >=15. The degree-8 catalog has precisely 34 of each type, verified by comparison of the full row vectors to these formulas. See SliceProfiles221Agent9.cpp.

For any nonconstant polynomial of exact degree d=1,...,5, the smallest possible integer sum of its least residues, optionally lowering one 16 to -1, is respectively 119,102,68,51,51. This is obtained by normalizing the leading coefficient modulo dth powers, removing the coefficient of degree d-1 by translation, then enumerating the d-1 free coefficients. See SliceSmallDegrees221Agent9.cpp. These lower bounds apply also when additional nonnegative lifts by 17 are permitted.

## Part 1: reduce residue 1 to a signed slice problem

Write the masses 1+17k(z) with sum k(z)=12. There are t<=12 rich planes. M makes each first horizontal moment in the z-slices an affine function of z: test it against z^a for 0<=a<=14, use the same Vandermonde calculation on all 17 levels. On singleton slices the two moments are their coordinates. Hence the singleton points lie on one affine line L meeting every slice once. Subtract its indicator, setting G=f-1_L. It is supported on the rich planes and has mass 17k_i in each. Each slice has at most one negative point of weight -1, and some rich slice is dirty (contains such a point), or else L was fully supported. With C_i=sum binom(f(p),2) and c_i=sum binom(G(p),2), sum C_i<=6, c_i=C_i+1 if dirty and c_i<=C_i otherwise. All original point weights <=4. Any original affine line has mass <=22, since its support has at most 16 points and each extra copy uses at least one collision.

Every rich slice has a nonconstant row-residue profile. Suppose otherwise for a slice of mass 17k. In a row direction of constant residue r the value r=16 is impossible (even one -1 leaves >=255, whereas 17k<=204). Thus all rows weigh r or r+17, with r<=k. Let B be the collection of rows of the latter type. Radon counting gives #B through p = a+G(p), where a=k-sum r/17 is an integer; an empty point in the slice gives a>=0. Hence |B|=k+17a. If a=0, G is the sum of the line indicators of B, forcing a full supported line in f. If a>=1, every rich row contains an original collision site, since it has mass >=17 in f; there are at most six such sites of total original mass <=12. Counting incidence at these sites gives |B|<=6a+12. Thus k+11a<=12 and only a=k=1 could remain. It would have 18 rich rows of mass >=17 in an original slice of mass 18; two distinct such rows have union mass >=30 since the intersection has weight <=4. Contradiction.

For t=1 the interpolation bound is already impossible; t=2,...,6 fail the small-degree mass lower bounds (multiply the applicable minimum over degrees 1 through t-1 by t, exceeding 204). For t=7,8 some light slice k_i=1 exists, and the light catalog implies impossibility as follows.

### Light slice lemma

In a light slice G has mass 17. A row of mass >=17 can only occur as a single collapsed profile (17,0,...,0): all other alternatives leave the difference of two distinct unit delta functions modulo17, of degree 15. This violates degree <=t-1<=11. Replace the collapsed profile by a virtual constant 1, keeping its nonconstant coefficients and lowering its pair cost by 136. There can be at most one collapsed direction, by the original mass 18 and union bound above. All noncollapsed profiles are exactly among the row catalogs. In particular for t<=8 all row-residue profiles would be constant, impossible.

If all profiles of a light slice have degree <=8, the slice is clean and G is unweighted. At most two B directions are possible: three original rows of weight at least 9 have union mass at least 19 (concurrent, intersection weight <=4; nonconcurrent, sum of three intersection weights <=7 by the collision budget). In the noncollapsed case the total cost is <=200 and divisible by 4, while it equals 136+17c_i. Since c_i<=7, it follows that c_i=0. If a collapsed row exists, its mass 17 in G and no full supported line imply a repeated positive site on it. In at least 16 of the other 17 directions its row through this site has mass >=2, since only one possible negative point can cancel it. The virtual cost is then at least 16*8=128, but it equals 17c_i<=119. Thus no collapsed row. Since binom(-1,2)=1, c_i=0 proves cleanliness and simplicity. Solving 8a+36b=136 with b<=2 gives the type counts (constant,A,B)=(1,17,0) or (8,8,2).

### Exclude high degrees when t<=11

If the global maximum degree is 9, let l be the number of light slices. Some Q9 is nonzero, of degree <=t-10, so at least l-t+10 light slices have a nonzero degree-9 profile. Here t=10,11,12 and l>=2t-12. For each of these active light slices at least 11 directions are active by the homogeneous binary form bound. Their virtual cost is at least 165, so c_i>=2 by the exact row pair budget (virtual cost <=136+17c_i). This contradicts sum c_i over the lights <=6+l, since 2(l-t+10)>6+l for these parameters.

At t=11 maximum degree 10 and ten light slices, Q10 is constant. A nonzero Q10 can occur in at least 12 directions; each such direction uses a coupled list of 10 profiles. Their total cost budget across all directions is <=10*136+17*(6+10)=1632. Therefore some active direction has cost <=136. The exact coupling test below rejects every such list, for 49 affine orbits of eleven occupied levels and every choice of heavy level (539 cases). At t<=10, the maximum degree is <=9. Thus for t<=11 only degree <=8 remains.

### Low-degree coupling

If every profile of every slice has degree <=8, the light slice lemma gives the exact pair costs 136 and only the three classical types. In every direction, Q8 has degree <=t-9, with coefficients at light levels in {0,+/-1,+/-9}. The code SliceLightCosts221Agent9.py enumerates all occupied sets up to affine transformation and every choice of heavy levels; evaluates Q8 by interpolating the first t-8 light values (each has five choices); converts values to cost vector (0,8,36). Then enumerates all nonnegative multiplicities of nonzero cost vectors, total <=18, requiring sum 136 in every light component. Zero vectors may fill unused directions. All survivors have uniform nonzero cost vectors, i.e. every active direction has all light coefficients of the same type.

For the signed mass204 residual (sum k=12), the case counts (t,heavy count, tested, survivors) are:
(9,1,855,1); (9,2,3420,9); (9,3,7980,35);
(10,1,750,0); (10,2,3375,2);
(11,1,539,0); (12,0,25,0).

Thus only the t=9,10 survivors require heavy checks. For an inactive direction, the coefficients Q_d for d>=h (#heavy levels) vanish by their l=t-h light zeros. For active directions, enumerate Q8 of degree <=t-9 with the same type at every light. Translate the row coordinate by an affine function of z to normalize Q7: zero for t=9; for t=10, a constant if Q8 is linear or a multiple of z^2 if Q8 is constant. These translations are shears of the original coordinates and preserve all cost data. The shift of every light type is then fixed by c7=-8 b c8. Its lower coefficients follow by expanding (s-b)^8. Interpolate Q_d for d>=h from the light values divided by w_i, reject excess degree, and evaluate at the heavy levels. For d<h allow arbitrary heavy coefficients (a relaxation). For each heavy profile enumerate its constant term and least residue vector. A lift of residue r to r+17 requires at least r+1 original collision copies in that row, so allow r<=5 and total required copies <=6. In the signed mode allow at most one negative lift 16 to -1. Positive lifts add pair cost 136+17r and a negative lift subtracts 119. In the unweighted mode allow no lifts.

A subset DP gives the minimum required original collision budget for each row cost; then a second DP over the 18 direction costs, with either classical type count, compares to the plane's exact pair identity. In signed mode, for a dirty heavy c_i=C_i+1; otherwise allow c_i<=C_i. Require at least one dirty heavy because all light slices are clean; sum C_i<=6. In weighted nonnegative mode permit the same collision budget and positive lifts but no dirty slice or negative lift. All inter-direction consistency beyond the cost identity is relaxed, so a failed test proves exclusion. SliceHeavyCosts221Agent9.cpp tests all 56 heavy mass assignments and leaves only:
t=9, z=[0,1,2,3,4,6,10,11,15], heavy at z=2 with mass 68, 8 constant + 8 A + 2 B directions, minimum original collision budget 5, necessarily dirty.

Eliminate this last relaxed candidate. Translate the heavy level to zero; light levels are the eight nonzero squares. The w_i are 15 on lights, 16 at zero, ratio 9. In every light the two B rows have mass nine and meet at their common center, since their union must cover all 17 distinct points. For each A direction the unique singleton row passes through this center: both B rows project injectively, and the center is their sole common point. The two B centers vary affinely in z (because Q8 is constant and Q7 affine). They determine a common affine center trajectory, with which the A centers agree at all light levels, and hence at zero. Shift coordinates by this trajectory. At zero the row residues in every direction have form D+a s^8, with a=0, +/-9 or +/-4 according to type. Enumerating all D and lifts as above for mass 68 gives:

| type | possible pair costs | unique minimum center row mass |
|---|---|---|
| constant | 102,238,357,459,544 | 4 |
| A | 138,257,274,359,376,393,444,461,478,495 | 12 |
| B | 230 | 4 |

The total minimum 8*102+8*138+2*230=2380=binom(68,2)+17*6. A nonminimal cost increases it by at least 119, but c_i<=7 gives only 17 slack. Hence all costs are minimal and c_i=6. Summing the row masses through the extrapolated center gives 8*4+8*12+2*4=136=68+17G(center), so G(center)=4. Its own pair count is six, leaving no negative point (which would add one). Contradiction. This is a genuine elimination, not just a failure to construct the candidate.

Consequently t=12 and k_i=1 in every rich plane. Degree <=8 at t=12 fails the low-degree coupling count above, and degree 9 was excluded; degrees 10 and 11 remain open.

## Part 2: weighted empty-plane classes (strengthening the initial unweighted result)

Take G=f, masses 17k_i, sum k_i=13, t<=13. Every occupied slice has a nonconstant residue profile by the same rich-row counting proof as in part 1: a line of mass >=17 necessarily contains a collision, and there are at most six collision sites of total mass at most twelve. All constant residue directions would imply k+11a<=12; the only positive a possibility, k=a=1, has two rich lines in a mass17 slice, impossible. At a=0, G is a sum of full lines. The small-degree catalog and light-slice existence again exclude t<=8. In a mass17 light slice, a row of mass >=17 is exactly one row of mass17, all other rows empty. Replace this collapsed direction by the virtual constant profile 1, reducing pair cost by 136. Noncollapsed rows are in the unsigned catalog. The global degree bound is <=12 and the catalog has no degree9 profiles.

When all light profiles have degree <=8, the signed light lemma applies with no negatives and c_i=C_i<=6. A collapsed direction has a repeated site, forcing the other seventeen directions to be nonconstant (cost at least 8 each). The virtual cost would be at least136 but equals17C_i<=102. Thus all lights are unweighted, have pair cost136, and their classical type counts are (1,17,0) or (8,8,2). For t<=12 a higher-degree Q_d, d>=9, cannot vanish at all light levels unless zero: there are l>=2t-13 of these, more than its degree t-1-d. Hence global top degree9 is impossible.

For t=11 top degree10 or t=12 top degree10 or11, a nonzero top-degree light coefficient at one slice forces at least d+2 active directions. Total virtual pair cost across l light slices is at most 136l+102, because the total unordered collisions are <=6. Thus some active direction has cost <=floor((136l+102)/(d+2)). The exact coupled trie tests all cases, with results (t,d,h,limit,tested,survivors):
(11,10,1,121,539,0); (11,10,2,110,2695,0);
(12,10,1,133,300,0); (12,11,1,122,300,0).
These strictly strengthen the original unweighted limits113,102,124,115. All four weighted tests passed. Therefore at t<=12 the maximum degree is <=8. Use the same light cost code, now with total k=13:
(9,1,855,1); (9,2,3420,9); (9,3,7980,35); (9,4,11970,77);
(10,1,750,0); (10,2,3375,2); (10,3,9000,20);
(11,1,539,0); (11,2,2695,0); (12,1,300,0); (13,0,11,0).
All survivors again have uniform nonzero vectors.

The heavy test with no lifts rejects all 234 mass assignments (the original unweighted proof). The new weighted mode allows positive lifts by17 with the same per-direction required collision budget as in part1, but no negative lifts. It tests all 234 assignments; exactly one relaxed survivor has t=9, z=[0,1,2,3,4,6,10,11,15], heavy at z=2 with mass85, split type (8,8,2), minimum collision count2. The center-alignment argument of part1 applies verbatim (the lights are all simple). After moving the heavy to z=0 and centering, enumerate row profiles D+a s^8 at mass85, with a=0, +/-9, +/-4 and allowable lifts. The possible pair costs and center row masses are:

| type | costs (center mass) |
|---|---|
| constant | 170(5), 306(4 or21), 680(0 or17) |
| A | 206(13), 325/342(12), 427(11), 512(10), 580/597/614(9) |
| B | 298(5), 366(4 or13), 434(21) |

The minimum total is 8*170+8*206+2*298=3604=binom(85,2)+17*2. Since C<=6, the slack is at most68. Only one B direction can have nonminimal cost, namely366. With all costs minimal, the 18 rows through the common center weigh 8*5+8*13+2*5=154, not congruent to85 modulo17. One B with center mass13 raises the sum to162, also impossible. The other B possibility has center mass4, giving sum153=85+17*4, so the center has weight4 and C=6. This consumes every collision at the center. But the B profile of cost366 and center mass4 is obtained from D=4, a=+/-4 (baseline mass68, consisting of center4, eight8, eight0) by adding17 to a zero row away from the center. This row has mass17 and cannot contain any repeated point, hence is a full support line. Contradiction.

Thus all weighted empty-plane classes with J<=12 have t=13, k_i=1 at every occupied level. The last light count rejects degree<=8 there and degree9 is absent; the remaining top degrees are10,11,12. This strengthens the initial unweighted theorem and is the applicable version for A80's selected-point projection (when globally line-free).

## Part 3: graph-degree gap for all-light empty-plane classes

Suppose, additionally, that there is a common horizontal projection direction for which each of the thirteen mass17 slices is a graph y=F_z(x) of a function on F17, after a linear coordinate change. This implies simplicity in those slices. Represent each F_z by its unique reduced polynomial, and set it to zero on the four absent levels. Let d be the largest x-degree, and a(z) its leading coefficient, nonzero at some level. Degree <=1 would give a full horizontal line in every occupied slice. For every integer b>=1 with bd<=16, use the monomial x^(16-bd)y^b z^c for c<=bd-b-1. Summing in x gives -a(z)^b, since the total x-degree is <=16 with top coefficient a(z)^b. C implies the stated moments vanish. Therefore the reduced polynomial for a(z)^b has degree <=16-bd+b. It vanishes on the four absent levels. At b=1 this immediately rules out d>=14.

The exact [GraphTop2219.cpp](../sims/GraphTop2219.cpp) test rules out d=2,...,8. For each of the eleven affine orbits of absent four-subsets, choose b=floor(16/d), j=16-bd+b. If j<4 a nonzero polynomial is impossible. Otherwise enumerate all polynomials a^b of the form A(z)B(z), A the monic product of the four absent linear factors, deg B<=j-4. Keep those taking b-th-power values and not identically zero. Enumerate every root choice a(z) and check the degree bound for all b with bd<=16. Counts (d, b, j, polynomials, nonzero power-valued, root tuples, survivors):
(2,8,8,15618427,0,0,0);
(3,5,6,54043,54032,54032,0);
(4,4,4,187,0,0,0);
(5,3,4,187,176,176,0);
(6,2,6,54043,88,212992,0);
(7,2,4,187,0,0,0);
d=8 gives j=2<4. Consequently 9<=d<=13 in the common-graph-direction branch. No existence of a common graph direction is asserted.

## Exact high-degree coupling test and reproduction

For a fixed occupied set and light indices, store every allowed degree <=d row profile as its coefficient word c_d,...,c_1 in a trie with the minimum cost of a descendant at each node. A nonzero Q_d of degree <=t-1-d may have its leading coefficient normalized modulo dth powers by scaling the row coordinate. If its degree is m, an affine translation of the row coordinate in z changes Q_(d-1) by d times an affine multiple of Q_d. Thus normalize the coefficients of degrees m+1 and m in Q_(d-1) to zero. Enumerate all remaining top polynomial choices. For descending d', each coefficient vector is determined by t-d' light entries, if enough light indices remain; enumerate their available trie children and interpolate the others. Prune if the sum of minimum costs exceeds the specified threshold. When t-d'>=l, accepting the node is safe as a relaxation. No randomization, numerical tolerances or heuristic timeouts are used to reject cases. All affine orbits enumerated by full masks under z -> az+b. The exact test can find relaxed candidates when t=12 signed and t=13 unsigned, so this is not a full exclusion.

Commands (g++ -O3 -std=c++17):
    g++ -O3 -std=c++17 SliceProfiles221Agent9.cpp -o profiles
    g++ -O3 -std=c++17 CoupledSlice221Agent9.cpp -o couple
    g++ -O3 -std=c++17 SliceHeavyCosts221Agent9.cpp -o heavy
    g++ -O3 -std=c++17 SliceSmallDegrees221Agent9.cpp -o small
    ./small
    ./profiles signed > signed.txt
    ./profiles unsigned > unsigned.txt
    ./couple signed.txt 11 10 1 136
    ./couple unsigned.txt 11 10 1 113
    ./couple unsigned.txt 11 10 2 102
    ./couple unsigned.txt 12 10 1 124
    ./couple unsigned.txt 12 11 1 115
    python3 SliceLightCosts221Agent9.py 12 > cases12.txt
    python3 SliceLightCosts221Agent9.py 13 > cases13.txt
    ./heavy 12 cases12.txt
    ./heavy 13 cases13.txt
    ./couple unsigned.txt 11 10 1 121
    ./couple unsigned.txt 11 10 2 110
    ./couple unsigned.txt 12 10 1 133
    ./couple unsigned.txt 12 11 1 122
    ./heavy 14 cases13.txt
    g++ -O3 -std=c++17 GraphTop2219.cpp -o graph-top
    ./graph-top

The C++ programs are in sims/. The combined sources are consolidated from the local exact runs; their counts above specify expected outputs. Compare A47's mass204 residue-one/empty-plane methods; the new weighted signed light bound, top-degree coupled cost exclusions, and all expanded mass221 slice calculations are specific to this frontier. No increase to the proved unrestricted lower bound is claimed.
