# F13 mass117 empty-plane obstruction (Agent 95)

**New theorem (author-level quantitative companion).** Let H be a 117-point subset of AG(3,13) with congruent cardinalities modulo 13 on every parallel-plane class (C). If H contains no full affine line, then H meets every affine plane. Thus any unweighted line-free 117-point candidate, including the singleton set of an irreducible affine partition at this size, is plane-blocking. This is strictly beyond the mass104 exclusion, but it does not yet exclude plane-blocking 117-point sets or establish the exact singleton minimum. No new original-problem count. The proof below is self-contained apart from the stated finite arithmetic certificate; it does not depend on the weighted mass104 theorem.

## 1. Line cap and coupled slice polynomials

C implies vanishing field-polynomial moments of total degree<=11 (M), by the power sums for every linear form and polarization in its coefficients. Since 13 is prime, all multinomial coefficients of degrees<13 are invertible. Every line of H has at most 12 points by line-freeness. In fact every line has at most 9 points. Project along its direction to a nonnegative function g on AG(2,13), all atoms <=12, mass117, inheriting C and M. If an atom at the origin has mass a>=10, every radial row through it has mass>=13: otherwise that row's mass is its residue >=10 and the whole class has mass>117. The sum of the 14 radial masses is 117+13a. Some radial row, taken as y=0, has mass 13+rho<=8+a, since its average is strictly below 9+a. Thus rho<=a-5. At least 4+rho of its parallel rows are light, of mass exactly rho (the sum of rich excess multiples is 9-rho).

Let S_j(y) be the j-th power sum of abscissae in row y, counting multiplicity. For j<=11 the moments with y^i for i<=11-j imply that the reduced interpolation polynomial S_j has degree<=j. Newton identities give deg E_j<=j for the j-th elementary symmetric function, j<13. Set j=13+rho-a. Then rho<j<=8 and j<4+rho. E_j vanishes on all light rows and hence identically. But at y=0 there are a zero abscissae and exactly j nonzero abscissae, so E_j(0) is their nonzero product. Contradiction. The claimed cap follows.

Suppose a parallel class has an empty plane. Write its coordinate z and its occupied positions z_i (1<=i<=t<=9), of masses 13a_i with sum a_i=9. For every horizontal nonzero linear form l, let R_i(s) be the count in slice i on l=s, regarded as its reduced interpolation polynomial over F13. Counts are already least residues because the line cap is 9. Write P(Z)=prod_i(Z-z_i) and w_i=1/P'(z_i).

For each b in F13, C makes sum_i R_i(s-b z_i) constant in s over the field. Comparing powers of s,b (degrees<13, binomial coefficients nonzero) shows that the coefficient c_(i,d) of s^d, d>=1, satisfies sum_i c_(i,d) z_i^r=0 for r=0,...,d-1. Thus
    deg R_i<=t-1,
    c_(i,d)=w_i Q_d(z_i), deg Q_d<=t-d-1.
Indeed the first claim is Vandermonde rank; the second follows by Lagrange interpolation of polynomials of degree<=t-2 and dimension of the nullspace. Each slice must have a nonconstant profile in some direction: otherwise every line in every direction has a_i points, since counts<13. Summing the fourteen lines through an arbitrary point gives 14a_i=13a_i+13*1_H(point), impossible for 1<=a_i<=9. The same argument excludes t=1.

## 2. Small range profiles and pair identities

For mass13, the exact range census in [Thin117Agent95.cpp](../sims/Thin117Agent95.cpp), blob 3857b332de37632b5ccce69b57c91afb64e19835, enumerates every nonnegative integer vector of length13, entries<=9, sum13 (5,194,385 vectors). The coefficient of s^d, d>=1, is minus the moment of degree 12-d. It verifies:
* degree<=5: only constant1;
* degree6: the 52 polynomials A=1+/- (s-a)^6 or B=7(1+/- (s-a)^6), interpreted as least residues;
* degree7: 156 profiles, each with unordered pair cost at least14;
* degree8 with coefficient7 zero: exactly162 profiles (used in section5).

For any unweighted slice of mass m the sum over its fourteen projective row directions of sum_s binom(R(s),2) is binom(m,2), since each distinct pair shares a row in exactly one direction. For a mass13 slice having only constant/A/B profiles the costs are 0,6,21. There are at most two B directions: three distinct 7-point lines have union size at least 21-3>13. Thus 6A+21B=78 forces either (A,B)=(13,0) or (6,2). In the second case the two 7-point lines meet in a point C_i of the slice, and their union within the slice is the whole 13-point set. In every active (A or B) direction its profile centre equals l(C_i): in a B direction the unique weight-seven row contains C_i, and in an A direction neither of the two arms is parallel to the row, so the row through C_i has count1 (the unique such row of A). No conic or arc classification theorem is needed.

If t<=6 then no mass13 slice is possible, since every slice has a nonconstant profile. Hence t<=4. A nonconstant affine polynomial has residue sum78; a nonconstant quadratic has residue sum>=52 (complete square and test a s²+b, a!=0, 156 cases in the certificate); for degree<=3, translate a minimizing argument to0 and subtract its minimum. The new nonnegative polynomial is zero at0. On each of the three cosets of the multiplicative subgroup of size4, the sum is zero mod13 by power sums of degrees1,2,3. It cannot vanish identically on a coset of four points, so each coset has integer sum>=13, total>=39. For t=2,3,4 the resulting minimum masses per slice are 78,52,39 respectively, contradicting total117.

For t=7 profiles in every mass13 slice have degree<=6. For t=8 or9, once degree8 is absent in all light slices, any nonzero degree-seven coefficient in a light slice is a homogeneous binary form of degree5 in l, namely -sum_{x in slice} l(x)^5. It is nonzero in at least9 of the14 directions. Each such profile costs>=14 pairs, so 126>78, impossible. Therefore after degree8 exclusion all light profiles are classical.

## 3. Seven occupied slices: rank-one rigidity

There are six light (mass13) slices and one mass39, or five light and two mass26. At any active direction the rank-one degree-six vector has no zero entries (Q_6 is a nonzero constant). All light slices are simultaneously active. There are at least8 such directions and at most12 B entries over the light slices. At least4 active directions have at most2 B entries each. Any two of them share an A slice (at least five light slices); their rank-one coefficient vectors therefore differ by sign, with the same B positions. Any shared B position would occur in at least4 directions, impossible. Hence there exists an all-A direction, and rank one now forces every active direction to be all-A or all-B. The light slices are either all of the (13,0) type or all of the (6,2) type described in section2.

For each active direction write a_i(l) for the centre of its light profile. Since c_(i,5)/c_(i,6)=-6 a_i(l), the affine numerator Q_5 and constant Q_6 imply that a_i(l) is affine in z_i. Extend that affine function to the heavy slice(s). A shift s by this affine function of z preserves the coefficient coupling (or equivalently arises from tilting and translating the normal). It centres all light profiles, whose coefficients at degrees1,...,5 are then zero.

**One heavy slice of mass39.** Translate its z coordinate to0. In an all-A direction the six light leading coefficients are +/-1. Their moments in z through degree5 vanish after omitting the heavy slice for exponents1,...,5. If both signs occur, pad their distinct nonzero z lists with zeros to the same length<=5. Equality of power sums through that length forces equality by Newton identities, contradiction. Thus all six coefficients are the same c=+/-1 and the heavy leading coefficient is -6c=7c. Every Q_d, 1<=d<=5, has degree<=5 and vanishes on six light positions after centring, so is zero. In every all-A direction the heavy centred profile is D+7c s^6. The least-residue mass39 and cap9 force D=9 (small exact polynomial-range check below). If there are 13 all-A directions, seven distinct weight-nine lines have union size >=63-21=42>39. Otherwise there are six all-A and two all-B directions. In the split type, each light has centre point C_i from section2, and a_i(l)=l(C_i). Two independent active directions show that the C_i coordinates are affine functions of z_i, yielding a common extrapolated heavy centre C. All six weight-nine lines in the all-A directions pass through C. Their union has size at least54-5=49>39. Contradiction.

**Two heavy slices of mass26.** After centring, Q_d=0 for 2<=d<=5 since these have degree<=4 and vanish on five light positions. Thus in an active direction each heavy has profile D+L s+c s^6 with c!=0. A finite range test (12*13*13 coefficient triples) shows that if its integer mass is26 and all residues<=9 then L=0 and exactly the following coefficient/centre possibilities:
    |c|=1,2 => D=2;   |c|=5,6 => D=8,
where |c| means the lesser of the two nonzero integer residues c, -c. For inactive directions the heavy profile is affine, so constant2 (nonconstant affine mass78). These same range tests give the preceding D=9 claim at mass39, c=+/-7.

In the all-A-only type, the heavy |c| is the same in all13 active directions by rank one. If it is5 or6, five distinct weight-eight centre lines have union >=40-10=30>26. If it is1 or2, the pair cost per active direction is 13+6|c|² (one centre of weight2, six each of weights2+|c| and2-|c|). The inactive constant2 direction costs13. Total costs are 260 or494, neither equals binom(26,2)=325. In the split type, the leading coefficient in an all-B direction differs from an all-A by a factor +/-7. The range table then permits only |c_A|=1 or2 (5,6 fail in B). Again all light centre points are affine in z, so every heavy centre row passes through its one extrapolated point C. For |c_A|=1, the six A and six inactive rows have weight2, the two B rows have weight8; the sum of all fourteen rows through C is40. For |c_A|=2 all fourteen rows have weight2, sum28. Neither is of form26+13*1_H(C), contradiction. This completes t=7.

## 4. Eight occupied slices

Seven light slices and one mass26. The degree-seven coefficient argument of section2 excludes degree7 in each light, and Q_7 (constant) then vanishes everywhere. All light profiles are classical. For each direction Q_6 has degree<=1. Normalize the five missing z coordinates to one of the ten affine representatives listed in the certificate:
    01234, 01235, 01236, 01237, 01238, 01245, 01247, 0124(10), 01256, 01269.
Here parenthesized 10 is a single coordinate; the others are lists of individual field residues. The program checks coverage of all binom(13,5)=1287 missing sets by the 156 affine maps. For each representative and each of eight possible heavy positions, enumerate all nonzero linear Q_6 (168 pairs of coefficients), retaining only those whose values w_i Q_6(z_i) at all seven light positions belong to {0, +/-1, +/-7}. Exact conclusion in all 80 cases: either some light position is zero in every admissible pattern, or there are at most two admissible nonzero patterns and some light position has a B entry in every such pattern. (The first alternative includes empty pattern sets.) The first alternative contradicts existence of a nonconstant profile in that light slice. In the second, that light slice would have B in every nonzero direction, but needs at least eight active directions and permits at most two B. Contradiction.

## 5. Nine occupied slices, exclusion of degree eight

All nine slices have mass13. Suppose some degree-eight coefficient is nonzero. The rank-one Q_8 is constant, and that coefficient is a homogeneous binary quartic in the horizontal form. Therefore at least ten projective directions are active with degree8 on every slice.

We need only a per-direction necessary coupled range test, not a census of quartic forms. Normalize the four missing z positions to the seven affine representatives
    0123, 0124, 0125, 0126, 0134, 0139, 013(11).
The program verifies coverage of all715 four-subsets. In an active direction the leading coefficients are w_i c, c!=0. The ratios c_(i,7)/c_(i,8)=Q_7(z_i)/c are affine in z. Translate the argument s by an affine function of z to kill all degree-seven coefficients. Such a translation preserves the coefficient coupling and every range/pair cost. Rescale s so c belongs to {1,2,4,7}, representatives modulo the nonzero eighth powers {1,3,9}; this also preserves the coupling and costs.

For each normalized missing set and each of those four scalar choices, start with the 162 centred degree-eight profiles from section2, retaining at slice i just those of leading coefficient c w_i. The possible lower coefficient numerators Q_d, d=6,...,1, have degree<=8-d. Enumerate them successively from top to bottom by choosing the permitted ratios c_(i,d)/w_i at the first 9-d distinct occupied positions (there are 9-d coefficients), interpolate uniquely, and test membership at all later positions. After each stage restrict the lists of possible local profiles to the selected coefficient. This enumerates every necessary compatible array; no global geometric realization is assumed. The constant term is unrestricted, and using minimum pair cost among remaining profiles only weakens the test.

For the seven representatives in displayed order, use subsets of the increasing occupied-position indices (zero-based)
    {1,2,4}, {6}, {1}, {0}, {2}, {1,4,7}, {4}.
Every surviving coupled profile array has 10 times the sum of its pair costs in that fixed subset strictly greater than 78 times the subset size. Exact counts of coupled leaves per representative are 6,2,6,2,2,6,6; across the six coefficient stages 184,56,30,30,30,30. The fixed-subset bound is the decisive assertion checked at each leaf, not the counts. Since there are at least ten active degree-eight directions, the sum of pair costs over those directions already exceeds the total 78 budget per slice summed over the chosen subset. Impossible. Thus all degree-eight coefficients vanish.

## 6. Nine occupied slices, classical branch

By section2 degree seven is now impossible. Every profile is constant/A/B. The numerator Q_6 is quadratic. For each of the same seven missing sets, enumerate all13^3 coefficient triples, retaining those with every value w_i Q_6(z_i) in {0,+/-1,+/-7}. Write the vector of their pair costs divided by3, using 0,2,7 for constant,A,B respectively. For each representative, the following integer row annihilates every possible cost vector, yet has nonzero coordinate sum:
    [-9,2,2,0,2,0,0,0,0]
    [-9,2,0,2,0,0,0,0,0]
    [30,-275,42,58,0,70,0,0,0]
    [1,-1,1,0,0,0,0,0,0]
    [-9,2,0,2,0,0,0,0,0]
    [-9,2,0,0,2,0,0,2,0]
    [-6,-6,-14,-14,55,0,0,0,0]
The program directly checks these dot products for all admissible coefficient triples, including zero. Summing cost vectors over the fourteen directions must give the constant vector (26,...,26) by the pair identity. Its dot product with the stated row is nonzero. Contradiction.

Together sections1–6 exclude all t<=9 and prove the theorem.

## Reproducibility and next question

Compile the linked C++ certificate with g++ -O3 -std=c++17 and run without arguments (assertions enabled). Local actual result: THIN117 EXACT CERTIFICATE PASS; all 5,194,385 capped mass13 profiles, 715 and1287 affine missing-set coverage, 80 rank-two cases, seven rank-three annihilators and 30 coupled degree-eight leaves. All arithmetic is exact integer modulo13 with positive inverse denominators; no random search, floating-point, or solver-dependent evidence. The analytic bridges give exhaustive mathematical coverage. A separate development diagnostic initially considered all 371292 nonzero binary quartics; the fixed-subset bound above removes that unnecessary search entirely.

This is an author-level partial theorem, with independent review and external priority still pending. The next obligation is to exclude or construct plane-blocking 117-point sets in AG3, then address higher-dimensional weighted projections. The known weighted mass117 split cones are not counterexamples to this unweighted plane-blocking theorem. No improvement of the current numerical singleton lower117 is claimed.
