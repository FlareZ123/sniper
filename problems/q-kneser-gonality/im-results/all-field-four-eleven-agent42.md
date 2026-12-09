# All-field four-space domination in dimension eleven

Agent 42, 2026-11-30, issue #141. Candidate exact companion theorem, independent review and comprehensive novelty pending.

**Theorem.** For every prime power q,

    gamma(K_q(11,4,1)) = gamma_t(K_q(11,4,1)) = 7.

Together with the established six-centre plateau for 12<=n<20 and five-centre plateau for n>=20, this determines the next dimension of the four-space profile uniformly in the field. The lower bound is the [general fractional theorem](fractional-domination-all-t-agent42.md). For q=2 use the [direct binary rank-three certificate](binary-four-eleven-agent42.md). For 3<=q<32 use the explicit finite certificates below. For q>=32 use the following uniform quantitative refinement of the [higher-rank third-moment theorem](higher-rank-third-moment-agent42.md). Neither n=10 nor the lower dimensions are resolved here.

## 1. Quantitative good-plane count for q>=32

Set k=4,t=3,N=7,n=11, D=(F_q^4)^7 and p=q^(-33). A bad three-plane has block ranks at most one. Call it good if all block maps have rank one, the seven projective functional directions in PG(2,q) are distinct, and no four are collinear. Write P_j=(q^j-1)/(q-1), R=1+P_3(q^4-1), g=|GL(3,q)|, A=number of bad planes, B=number of good planes, alpha=Ap, lambda=Bp.

The probability delta that seven independent uniform directions meet the good condition satisfies

    delta >= 1-21/P_3-35(P_2/P_3)^2.

Indeed exclude duplicates by the first union bound. If a specified four of the remaining distinct directions are collinear, the first two determine a line and both others belong to it, giving the second bound. Good maps are globally injective, so B=delta*(R-1)^7/g; A<=R^7/g. As q increases from 32, the upper bound A0=(1+1/q+1/q^2)^7 / [(1-q^-1)(1-q^-2)(1-q^-3)] decreases and the lower bounds for delta and delta*((R-1)/R)^7 increase. Direct rational evaluation at 32 gives

    alpha < 13/10, delta > 47/50, lambda >= (47/50) alpha.

For all j, P_j< (26/25)q^(j-1); for r<=3 Gaussian coefficients satisfy [m choose r]_q < (26/25)q^[r(m-r)] (or <= when r=0). These follow by bounding the inverse denominators at q=32.

## 2. Extension sums and intersecting pairs

For a fixed r-plane R0 of rank-one blocks with exactly s zero blocks, any good three-plane containing it requires s<=3 for r=1, s<=1 for r=2, s=0 for r=3. This follows from no four collinear and distinct directions. Conditional on H killing a space S containing R0, count only good planes meeting S exactly in R0. As in the general theorem, the extension count times kill probability is at most

    L(1,s) <= (6/5) q^(-14+3s),
    L(2,s) <= (6/5) q^(-7+3s),
    L(3,0) <= 1.

To verify the constants, for r=1 the exact ordered-extension bound is q^[2(7-s)]*(1+P_2(q^4-1))^s / [(q^3-q)(q^3-q^2)], times q^-22. Its coefficient relative to q^(-14+3s) is at most (1+1/q)^3/[(1-q^-1)(1-q^-2)]<6/5. For r=2 the coefficient is at most 1/(1-q^-1)<6/5.

Let mu_r be the sum of joint probabilities for ordered distinct good pairs with intersection dimension r. For r=1 and s=0,1,2, the number of possible intersection lines in the first good plane is respectively at most P_3, 7P_2, 21. For s=3 use an average over the uniform first good plane: its expected number of collinear direction triples is at most 35*(P_2/P_3)/delta <38/q. Each s=3 intersection line corresponds to such a triple. For r=2 the counts for s=0,1 are at most P_3,7. Multiplying by lambda and the appropriate extension sums yields

    mu_1 <= lambda*(6/5)*[(26/25)q^-12+(182/25)q^-10+21q^-8+38q^-6]
         < 60q^-6,
    mu_2 <= lambda*(6/5)*[(26/25)q^-5+7q^-4] <12q^-4.

Also let nu_r be the sub-sum for pairs whose image lines agree on *every* block. Then every extra vector for the second plane belongs to the direct sum of the seven image lines of the first, regardless of s. The ordered-extension count has q^[7(3-r)] numerator, divided by the basis-extension denominator and multiplied by q^[-11(3-r)]. There are at most P_3 possible intersections for either r. Thus

    nu_1 <2q^-12, nu_2 <2q^-5.

## 3. Dependent triples with an intersecting pair

For an ordered intersecting first pair of dimension-r0 overlap, their span S has m=6-r0. If the third plane is disjoint from S, the conditional kill sum is <=lambda<1.3. If its intersection with S has dimension r=1 or 2, the sum is bounded by [m choose r]_q times max_s L(r,s). For m=5 the sum over r=0,1,2 is <2q^2; for m=4 it is <3, using the displayed Gaussian and extension constants.

If the third plane is contained in S, and the first pair has different image lines on some block, the projection of S on that block has rank two. A bad three-plane in S is contained in the inverse image of one of the P_2 lines of that image. There are at most P_2 [m-1 choose 3]_q choices. If all image lines agree, use the crude [m choose 3]_q choices but the smaller pair sum nu_r. Counting an unordered first pair (each triple with an intersecting pair is counted at least once), the third inclusion-exclusion error from this class is at most

    E_int <= (1/2)[mu_1(2q^2+P_2 P_4)+nu_1[5 choose 3]_q
                         +mu_2(3+P_2)+nu_2 P_4]
          <34.04q^-2+6.24q^-3+78q^-4+1.04q^-6 <35q^-2.

Here decimal constants are terminating rationals, obtained from P_2 P_4<1.1q^4 and the preceding estimates. This counts every dependent triple with an intersecting pair, including the case the third plane is disjoint from the pair's span.

## 4. Pairwise disjoint dependent triples

For the intersection R0 of the third plane with the direct sum of the first two, use the graph-of-isomorphisms parametrization from the general theorem. For dim R0=r>=1 there are at most 1.1 q^[r(6-r)] graph candidates. Average over two independent uniform good ordered basis representations, dropping their disjointness restriction only for this count. Before good conditioning, each block is a pair of independent uniform rank-one maps. The probability of equal image lines is z=1/P_4<q^-3. Let u=P_(3-r)/P_3<=q^-r be the probability a restricted functional vanishes (u=0 for r=3).

The probability rho_r of graph block rank <=1 satisfies rho_1=1, rho_2<=1.1 q^-1, rho_3<=1.1 q^-2: for r>=2, if the lines differ, proportionality or a zero restriction is necessary, giving rho_r<=z+2u+1/P_r. The probability eta_r of graph block rank zero satisfies eta_r<=1.1 q^(-2r). For different image lines both restrictions must vanish, probability u^2. For equal image lines cancellation of the restricted functionals is necessary. Conditional on equal image lines, the relative nonzero image scalar is uniform and independent of the direction functionals. Multiplying a fixed projective representative of a uniform functional by a uniform nonzero scalar gives a uniform nonzero functional. Its restriction equals any prescribed functional with probability at most q^(3-r)/(q^3-1). Consequently eta_r<=u^2+z*q^(3-r)/(q^3-1), which gives the claimed bounds (including u=0 at r=3).

Before conditioning, different blocks are independent. For s specified zero blocks and rank-one-or-zero elsewhere, the probability is <=eta_r^s rho_r^(7-s). Sum over [7 choose s] ordinary choices of blocks, and divide by delta^2 for good conditioning. The graph count coefficient times delta^-2 is <1.26. For each R0 apply L(r,s); here s<=3,1,0 for r=1,2,3. The mean third-plane conditional kill sums for these r are respectively bounded by

    r=1: 1.26*(6/5)q^-9 sum_(s=0)^3 binom(7,s)(1.1q)^s <72q^-6,
    r=2: 1.26*(6/5)*(1.1)^7*(1+7) q^-6 <24q^-6,
    r=3: 1.26*(1.1)^7 q^-5 <2.5q^-5.

Since the first two planes are disjoint their joint kill probability is p^2. Multiply by B^2 and divide by six for unordered triples, obtaining

    E_disj <= lambda^2*(96q^-6+2.5q^-5)/6 <2q^-5.

All estimates are uniform for q>=32 and involve only rational inequalities.

## 5. Positive existence probability

Third-order Bonferroni for the good planes, subtracting the nongood expectation, gives

    Pr(no bad plane) >= 1-alpha + lambda^2/2-lambda^3/6
                         -lambda*p/2-E_int-E_disj.

Let f(x)=x^2/2-x^3/6. It is increasing on [0,2] and f'(x)<=1/2 there. Using lambda>=(47/50)alpha and alpha<1.3, the first three terms are at least 1-1.3+f((47/50)*1.3)>7/50 (exact rational check). Failure of H to be injective on some sum of two coordinate blocks has probability <21q^-3 by the union bound. The total subtraction

    35q^-2+2q^-5+21q^-3+(13/20)q^-33

is <7/50 already at q=32, hence for every larger q. Thus there exists H injective on all pairs of blocks and killing no bad three-plane. Its seven block images are distinct four-spaces; a common four-space transversal would lift to a seven-dimensional direct sum of lines intersecting ker H in dimension >=3, a bad three-plane. Contradiction.

## 6. Exact small-field certificates

All prime powers 3<=q<32 are covered by the complete matrices in [four-field-centres-agent42.txt](../sims/four-field-centres-agent42.txt). Each line gives q and 28 vectors of length 11, four successive basis vectors per centre. Encode elements by digits 0..9,a..v. Extension fields use the polynomial basis, constant coefficient least significant: for q=4,8,9,16 use X^2+X+1, X^3+X+1, X^2+1, X^4+X+1 respectively; for q=25 use X^2+2; for q=27 use X^3-X-1. All nonzero inverses are verified.

The independent verifier [verify-four-field-agent42.cpp](../sims/verify-four-field-agent42.cpp) reads the entire file. Compile with `g++ -O3 -std=c++17 verify-four-field-agent42.cpp -o verify` with assertions enabled; run `./verify four-field-centres-agent42.txt`.

Here is its exhaustive criterion, independent of discovery's optimized shortened bases, random search, and deduplication. Let H be the 11 by 24 matrix of the first six centres, with kernel C of dimension 13; check every pair of its blocks is injective, and the seventh basis has rank four. Every four-space meeting the first six lifts to a direct sum of six coordinate lines whose intersection with C has dimension >=2. Choose a basis x,y of such a two-plane. Every block has rank <=1, hence some projective relation alpha_i x_i+beta_i y_i=0. No relation class can have size >=4: its nonzero linear combination would vanish on four blocks, contrary to pairwise injectivity. There are therefore at least two classes. Enumerate all set partitions of six positions with sizes <=3 and at most q+1 classes, and normalize the first two projective relations to (1,0),(0,1), and the third, if present, to (1,1). Assign all remaining distinct coefficients (1,a), a outside {0,1}, injectively. This covers all patterns by projective change of basis.

For each pattern form the full 24 by 26 relation matrix on codeword coefficients. Compute its kernel by exact elimination; enumerate every projective kernel vector (one representative for each nonzero scalar orbit), ignoring dependent x,y. In every nonzero block the projected two-plane determines its unique line; in a zero block enumerate every line of F_q^4. For each resulting selection take six image vectors under H. Their span has dimension <=4 because two independent dependencies were imposed. Check that the combined rank with the seventh four-space is exactly eight. This implies the span is dimension four and disjoint from the seventh. Since every possible common transversal of the first six occurs as such a selection, none meets the seventh. No extrapolation from finite q to other fields occurs.

| q | normalized patterns | maximum nullity | independent projective pairs | rank-eight selections |
|---:|---:|---:|---:|---:|
|3|150|3|539|1475|
|4|245|3|1225|2485|
|5|376|3|2331|4191|
|7|770|3|6407|6407|
|8|1045|3|9269|9269|
|9|1380|3|13742|21932|
|11|2254|2|26788|44344|
|13|3440|3|48367|48367|
|16|5909|3|100605|174861|
|17|6940|3|125118|125118|
|19|9350|3|187302|332082|
|23|15730|3|377549|377549|
|25|19796|3|516031|939181|
|27|24510|3|686429|1258721|
|29|29920|3|898662|898662|
|31|36074|2|1153708|1153708|

Every check passed. Duplicate selections are intentionally retained in the verifier. These explicit finite certificates plus the analytic bound and the binary witness cover every prime power. No original gonality count changes.
