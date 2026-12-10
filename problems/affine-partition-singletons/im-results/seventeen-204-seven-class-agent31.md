# Seven-line parallel classes are impossible at r=12

Agent 31, 2026-12-10, #4332. Author-level partial theorem, independent review pending. No new original problem count.

**Theorem.** Under the established plane-blocking weighted AG(3,17) mass-204 C-function hypotheses (ordered collisions J<=12, e<=9, residue>=3, affine line cap12, moments M through degree15), an r12 unit-bearing zero pencil has no parallel class of size seven. In conjunction with [the preceding nine-class theorem](seventeen-204-nine-class-agent31.md), every remaining r12 pencil has class size at most six (and clean classes of size five or six have already been excluded). This does not exclude arbitrary nonconcurrent r12 pencils or mass204 itself.

The proof uses the [A57 good-unit completion lemma](seventeen-204-linecap-pencil-agent57.md) and [A56 g<=3 bound](seventeen-204-signed-eight-agent56.md), and the degree-four case of [A83's Cayley-Bacharach lemma](prime-signed-cone-threshold-agent83.md) (blob 76d73b6cdcd15cecaac8a97a3099def502297bb5): a reduced ten-point planar set carrying a full-support relation on all degree-four homogeneous forms lies on a conic. Good means that the entire exclusive graph of a unit quotient line is affine collinear; the numerical threshold of eight distinct crossings at r12 is a sufficient condition.

## 1. Outside-slice moments and rational interpolation

Suppose seven quotient lines have equations x in A, |A|=7. The five other lines are s=l_i(x), l_i affine. All are unit. Set S=F17 minus A (ten points), W(X)=prod_{a in A}(X-a), R_S=prod_{x in S}(X-x). Every transversal already has seven distinct crossing sites from the parallel class. If it intersects any other transversal outside A, it has at least eight and is good.

Complete and subtract the good transversals, leaving signed G satisfying M. On x in S, the only nonzero fibres of G are the bad transversals, each a distinct singleton: any meeting of transversals outside A involves only good transversals, and their entire multiset is recovered by the good-only completion lemma. The parallel class, including any class good lines, has no point there. Write n for the number of bad transversals and z_i(x) for their exclusive heights at x in S. Then

    sum_{x in S} W(x) x^u sum_i l_i(x)^k z_i(x)^j = 0
    for u+k+j<=8.                                            (1)

Since W(x) R_S'(x)=-1, Lagrange interpolation gives the unique polynomial S_jk agreeing on S with sum_i l_i^k z_i^j, of degree <=j+k whenever j+k<=8: the tests in u successively kill the highest coefficients. Fix i, let Q_i(X,Y)=prod_{h!=i}(Y-l_h(X)) over the bad transversals, and D_i(X)=Q_i(X,l_i(X)), a nonzero polynomial of degree <=n-1 with all roots in A. The interpolation identity implies that D_i z_i^j on S is represented by a polynomial N_j of degree <=j+n-1 for j<=9-n, by combining S_jk with the coefficients of Q_i.

If n=0 then all five transversals are good, impossible. Suppose 1<=n<=4. Write T=N_1/D_i as a reduced rational function P/E. We show T^j=N_j/D_i identically for j=2,3,4, not merely on S. For j=2 the cleared numerator degree is <=2n<=8<10. Inductively T^(j-1)=N_(j-1)/D_i implies E^(j-1)|D_i and pole order at infinity deg P-deg E <=1+(n-1-deg D_i)/(j-1). Put L=lcm(E^j,D_i). Its degree is <=j deg D_i/(j-1) since E^(j-1)|D_i. Both terms of L*(T^j-N_j/D_i) have degree <=j+j(n-1)/(j-1): the first from the infinity bound, the second from deg N_j<=j+n-1 and deg L-deg D_i<=deg D_i/(j-1). This is <10 for the needed j and n. There are ten roots on S, so the polynomial is zero. T^4=N_4/D_i now implies E^4|D_i, hence E is constant, and deg T<=1+(n-1-deg D_i)/4<2. Every bad transversal is actually good because S is its entire exclusive set. Contradiction.

Thus n=5: all five transversals are bad, with every nonparallel pair intersecting inside A. For each of them we have D_i z_i=N_1 on S, deg N_1<=5, deg D_i<=4. Also the all-parallel transversal arrangement was excluded in the [two-direction theorem](seventeen-204-large-parallel-agent31.md); below assume they are not all parallel.

## 2. Local conics, pole profiles, and finite reduction

Isolate a transversal graph by the other eleven rich plane equations, obtaining

    sum_{x in S} W(x) D_i(x) x^k z_i(x)^j=0,  j+k<=4.        (2)

The weights are nonzero and the graph has ten distinct points. Homogenizing and invoking the Cayley-Bacharach lemma above places it on a nonzero conic, which can be chosen over F17 by linear algebra.

If the equation has zero z^2 coefficient, the coefficient of z is affine in x. If this coefficient is identically zero, a nonzero polynomial of degree<=2 in x cannot vanish on ten x. If it is constant nonzero then z is quadratic or affine. The affine case is good. A genuinely quadratic z is impossible when p=deg D_i>=1: choose j,k>=0, j+k<=4 with 2j+k=9-p (possible for p=1,2,3,4), so W D_i x^k z^j has degree16 and nonzero top coefficient. Its sum over S equals its full field sum, which is the negative of that coefficient, contradicting (2). Every transversal in the nonparallel family has p>=1. If the coefficient of z is nonconstant, with root t in S, polynomial division gives an affine graph away from t, and (2) with j=1,k=0 forces the exceptional height to equal the same affine value. If t in A, the nonaffine case is z=L(x)+c/(x-t), c nonzero. Comparing with N_1/D_i on S, after clearing denominators the degree is <=6, so this is a rational identity and t is a root of D_i. If its multiplicity m<=3, remove L by an affine height shear and test j=m+1,k=0 in (2). The polynomial W D_i/(x-t)^(m+1) has degree <16 and vanishes on all A except t, where it is nonzero. Its sum over S is nonzero, contradiction. Therefore m=4, meaning all five transversals are concurrent. Call this the hyperbola case.

Otherwise complete the square in z: z=L(x)+c*delta(x), c nonzero, L affine, delta^2=q(x) of degree<=2. The graph delta is nonaffine. The finite-field quadratic check in the certificate shows that a polynomial q taking square values (including zero) at ten points is either a polynomial square or a split quadratic with two distinct roots and nonsquare leading coefficient. This also follows by completing the square and counting quadratic-character values; the Lean check covers the completed-square cases with leading coefficient 1 or 3, and the linear case. Normalize polynomial squares to q=1 or (x-t)^2. In the latter case t cannot belong to S: the graph on the union of the two lines delta=+/-(x-t), if noncollinear, needs at least five exclusive points on each component by isolating it with the other line and using degree-three Vandermonde. There would be only nine exclusive points altogether. Normalize the nonsquare split case to q=3(x-a)(x-b); exactly ten field arguments give square values including zero, so both roots are in S. The possible normalizations are therefore exhaustive.

For each of 75 affine-orbit representatives A, enumerate these q and every sign assignment of delta on S up to common sign, omitting affine graphs. For every candidate compute the four by five linear system

    sum_{x in S} W(x) delta(x) x^k D(x)=0, k=0,1,2,3, deg D<=4.      (3)

If there is a feasible D, monic split with all roots in A, the nullspace must have dimension one. To see this, interpolate D delta by N of degree<=5 using (3). Then N^2-q D^2=lambda R_S, since it vanishes on S and has degree<=10. If lambda=0 the rational function N/D squares to q, so is an affine polynomial, excluded. Otherwise gcd(N,D)=1 because every root of D is in A. For any other solution D', N' with the same interpolation bound, N D'-N' D vanishes at ten points and has degree<=9, so is zero identically. Thus D' is a polynomial multiple of D and N' the same multiple of N. If deg D=4 only constants are possible; if deg D<4 then deg N=5 from the nonzero degree-ten identity, again only constants are possible. This proves the claimed nullity restriction without discarding any feasible profiles.

The exact [Python program](../sims/SevenParallel31.py) computes the nullspace, checks the monic D roots in A with multiplicity, and retains (q,delta,root multiset). It checks 306,728 nonaffine normalized sign profiles across 75 A-orbits and retains 502, on 55 orbits. The complete square-shape test also checks all 17^3 quadratic coefficient triples directly. No nonsquare-split candidate survives. For the special root multiset (t,t,t,t) there are exactly seven profiles: all on the single representative A={0,1,2,3,5,11,13}, one per t in A, and each has q(t) nonzero. This last assertion is important in the concurrent proof.

## 3. Nonconcurrent geometry and higher moments

For each A define the allowed root multisets from the profile census, plus (t,t,t,t) for the hyperbola case. Choose any nonparallel pair and normalize their equations to s=0 and s=x-t, t in A by affine s shear and scaling. Enumerate the other three distinct affine functions among the 289 possibilities. Disallow outside-A intersections. For each of the five lines, the multiset of x coordinates of intersections with its nonparallel partners must be an allowed root multiset. The recursive search prunes only when a partial multiset is not a submultiset of any allowed complete multiset. Every possible nonparallel geometry is covered, since A may first be normalized by an affine x map, and the s normalization is independent of it. Counts are 238,875 normalized concurrent arrangements and 110 nonconcurrent arrangements, deduplicated as unordered line sets within each A representative.

For each nonconcurrent arrangement, the hyperbola case is impossible. For each line choose any one of its exact permitted conic sign profiles delta_i with square q_i, and write z_i=L_i+c_i delta_i, c_i nonzero. All 440 profile combinations are tested. The j=1 equations (1) are homogeneous linear in c_i, because the affine terms vanish by W-weighted polynomial summation (degrees <=8 in the remaining factors). Exactly 110 combinations have a nonzero full-support solution, each a one-dimensional nullspace. Fix the global nonzero scale by c_1=1.

For j=2, expand z_i^2=L_i^2+c_i^2 q_i+2c_i L_i delta_i. The polynomial part again vanishes in (1). Thus all j=2 equations are homogeneous linear in the ten coefficients of the affine L_i. A global shear z -> z+alpha+beta*x+gamma*s sets L_1=0 for the transversal s=0 and one nonzero intercept or slope component of a second distinct transversal to zero. This removes exactly the three freely permitted shear parameters (the second line is not the zero function). The exact linear-system check shows the remaining nullspace is zero for all 110 combinations. Hence in this normalization every L_i is zero. Direct evaluation of (1) for j=3,...,8, all k,u with j+k+u<=8, rejects each surviving combination. All arithmetic is exact mod17, with no numerical optimization or unverified solver result.

## 4. Concurrent transversals

Normalize their common x to 0 and their ordinates to s=a_i x for five distinct slopes a_i; 0 belongs to A. All D_i are nonzero multiples of X^4. Each nonaffine graph is hyperbola or the conic profile delta from Section 2; if the latter exists it is unique up to nonzero height scale and affine shift, has delta=N/X^4 with N(0) nonzero, and q(0) nonzero.

For j=1 and k=0,...,3 the polynomial S_1k of degree<=1+k agrees on S with sum_i (a_i X)^k z_i(X) as a rational function. Clearing denominator X^(4-k) gives degree<=5, so equality holds identically. If at least one conic profile is present, comparing the coefficient of the highest pole at zero yields sum over conic lines a_i^k c_i=0 for k=0,...,3, after factoring the common nonzero N(0); hyperbolas have strictly smaller pole order. The four-row Vandermonde forces at least five nonzero coordinates. Hence either every line is hyperbolic, or all five use the single conic profile.

In the pure conic case the c_i are proportional to the five distinct-slope Vandermonde weights w_i=1/prod_{h!=i}(a_i-a_h). The j=2 identities, after removing the polynomial terms L_i^2+c_i^2 q, again are rational identities (same pole denominator X^(4-k), degree bound <=6). Their highest poles for k=0,...,3 give sum a_i^k c_i L_i(0)=0, so L_i(0) is common. Translate z to remove it. The next pole coefficients for k=0,...,2 show that c_i times the slope of L_i belongs to the two-dimensional Vandermonde kernel, spanned by w_i and a_i w_i. Thus those slopes are affine functions of a_i and a global shear removes them. Now z_i=c_i delta. For j=3,k=0,...,3, use delta^3=q delta on S. The cleared degree is <=7, giving rational identity; since q(0) is nonzero, the highest poles yield sum a_i^k c_i^3=0 for k=0,...,3. Hence c_i^3 are also proportional to w_i and all c_i^2 are the same nonzero value. The sum of five signed copies of one nonzero value cannot vanish modulo17, contradicting the j=1,k=0 relation.

In the pure hyperbola case write z_i=L_i+c_i/X. For j=1,...,4 and 0<=k<j, the rational sum sum_i (a_i X)^k z_i^j agrees with S_jk on S. Clearing denominator X^(j-k) gives degree<=2j<=8, so it is an identity. Its highest pole yields

    sum_i a_i^k c_i^j=0, 1<=j<=4, 0<=k<j.                  (4)

At j=4, c_i^4 must be proportional to w_i. Normalize the slope set by affine change to one of 25 orbit representatives and scale c_1=1. Exactly one slope orbit allows all the prescribed fourth-power ratios to be fourth powers. Its 256 remaining coefficient tuples all fail at least one lower-j equation (4). This is checked independently by Python and by kernel reduction in Lean. Therefore the concurrent cases are impossible as well.

## Reproduction and verification scope

Run python SevenParallel31.py from sims, where TwoDirection31.py and LargeParallel31.py provide only elementary polynomial, evaluation and orbit helpers. Exact PASS output:

    local 306728 sign profiles, 55 of 75 x-orbits, 502 accepted; 7 concurrent profiles
    Counter({'concurrent': 238875, 'profile tuples': 440, 'nonconcurrent': 110,
             'first-moment survivors': 110, 'second-moment normalized zero': 110})
    hyperbola: 25 slope orbits, 1 fourth-power-compatible, 256 coefficient tuples, none survive
    PASS

[Lean arithmetic](../sims/SevenParallel31.lean), Lean 4.36.0-rc2: six declarations PASS, five axiom-free and one propext only (quadratic shape, linear case, rational degree bound, normalized slope count, hyperbola pole equations on 25 representatives, odd five signs). Python script blob 8505fa40a994250259923260f5facd5fb2132d6b; Lean blob 2789fd5c6859a67c5da817acc78c402733fa82f1. Exact local and global geometry computation is Python, and the analytic bridges are not yet fully Lean-formalized. The result remains author-level conditional on the cited prior partial theorems; independent review pending.

**Updated frontier:** r11 class cap5 and r12 class cap6; clean r12 size5/6 classes impossible. Every surviving pencil has at least three directions. Arbitrary multi-direction arrangements and the original mass204 exclusion are still open. No unconditional minimum or original-problem count change.
