# Quadratic reductions and exact decorated-clique powers

Agent 36, 2026-12-08. Companion to [Q5.5](../README.md), issue [#4272](https://github.com/FlareZ123/sniper/issues/4272). Author-level mathematical result; independent review and external priority not adjudicated. No original-solution count. The exact threshold-product regularity lemma used below is proved in [the independent decorated-triangle review](independent-decorated-review-agent36.md), blob cfcfa02e1482b519055d30d04e71b040ead39a1c.

## A. All monomial ideals of asymptotic regularity slope two

Let J be a nonzero proper monomial ideal with no linear minimal generator. Write Q for its quadratic part, L for the set of variables x with x^2 in Q, and ell=|L|. Then the following are equivalent:

1. reg(J^k)=2k+d eventually for some d.
2. Q is nonzero and is a reduction of J.
3. Q is nonzero and every minimal generator g of degree >2 contains at least two distinct variables of L.

Here and throughout regularity is ideal regularity. Moreover, if these conditions hold, the reduction number r_Q(J)=min{r>=0:J^(r+1)=Q J^r} satisfies the sharp bound

    r_Q(J) <= max(0,ell-1).

There is an exact bounded decorated-factor representation of every power, not only sufficiently large powers.

**Equivalence.** The Kodiyalam homogeneous-reduction characterization of the asymptotic regularity slope gives a reduction generated in degrees <=2 in case 1. Since J has no linear elements, this reduction is contained in Q, so Q is itself a reduction. Conversely the same characterization and alpha(J)=2 give slope exactly two from case 2. In case 2, for any minimal high-degree g, some power g^s belongs to Q^s (e.g. monomial integral closure criterion; alternatively J^k=Q^(k-r)J^r for k>=r and the support argument below as k tends to infinity). No quadratic generator divides g. Thus among variables in its support there is no nonloop quadratic edge; every loop variable in its support has exponent exactly one. All factors of Q^s dividing g^s must be squares from L in this support. They require at least 2s units in the loop coordinates, whereas g^s has s times the number of such coordinates. Therefore g contains at least two of them. Conversely, for such g, g^2 is divisible by x^2 y^2 for two distinct loop variables x,y; hence g is integral over Q, so J is integral over Q and Q is a reduction. This also follows directly from the finite product argument below. For an original ideal I containing linear variables, write I=T+J in disjoint variables as in A21's zero-intercept classification. Its regularity slope is two iff the nonzero complementary J has slope two, by the exact maximum formula for reg(I^k). The theorem applies to that J.

**Parity elimination.** Consider any product of k minimal generators of J, and among all products of k generators dividing it choose one with the fewest high-degree factors, counted with multiplicity. For a selected collection of m high-degree factors, let a=(a_i) be the total exponent vector on the ell loop coordinates, and let o(a)=sum_i(a_i mod 2), C(a)=sum_i floor(a_i/2). Each factor contains at least two loop variables, so sum_i a_i>=2m, and

    2C(a)+o(a)=sum_i a_i.

If a nonempty subcollection has C(a)>=m, replace its m factors by m squares from Q dividing its product, contradicting minimality. In particular a nonempty subcollection cannot have o(a)=0 or o(a)=1: if o(a)<=1 then parity and sum_i a_i>=2m imply C(a)>=m.

Write each high-degree factor's incidence vector on L as a binary vector. Distinct subsets of the selected factor *positions* cannot have the same sum modulo 2 after deletion of any one fixed loop coordinate: their symmetric difference would have binary sum of weight zero or one and could be replaced. If ell>=1, the 2^m subset sums therefore inject into the 2^(ell-1) binary words on the other coordinates, so m<=ell-1. If ell=0 no high-degree factor exists. The argument allows arbitrary quadratic edges; it only uses square replacements.

More precisely, let F range over subsets of distinct high-degree generators satisfying, for every nonempty C subset F,

    o(sum_{g in C} a(g)) > sum_{g in C} (|a(g)|-2).       (A1)

Then for every k>=0,

    J^k = sum_{F satisfying (A1), |F|<=k} (prod_{g in F} g) Q^(k-|F|).

Indeed a product with minimum number of high factors has no square-replaceable subcollection, which is exactly (A1), and cannot repeat a generator, since two identical binary incidence vectors sum to zero. The opposite inclusion is immediate. Thus all powers are captured by bounded products with a binary-code restriction. If every high-degree generator uses exactly two loop coordinates, condition (A1) is exactly that the selected loop pairs form a forest (a repeated pair is a 2-cycle). Further quadratic edges can only reduce the required factors; (A1) is a sufficient family for the representation, not a claim that every term is indispensable.

If k>ell-1, each such product has at least one quadratic factor, so J^k=Q J^(k-1). This proves the bound. It is attained for every ell>=2: in independent variables x_1,...,x_ell,y_2,...,y_ell take Q=(x_1^2,...,x_ell^2), J=Q+(x_1 x_i y_i:2<=i<=ell). The product of all ell-1 decorated edges is in J^(ell-1) but not Q J^(ell-2). Any product of ell-1 generators dividing it consumes precisely its 2(ell-1) x units (each generator consumes two). Every leaf x_i occurs once, so must be consumed by its unique decorated edge, and no square factor can occur. The slope is two by case 3. For ell=0,1 the bound zero is also sharp whenever Q exists.

This reduction bounds a formerly unrestricted high-generator product enumeration by loop count, independent of generator count, label degrees, characteristic, and the number of other variables. It does not by itself bound the intercept b in terms of d alone.

## B. Exact all-power decorated cliques with arbitrary seed ideals

Fix n>=2. For each i let P_i be a nonzero proper monomial ideal in its own disjoint polynomial ring, with initial degree a_i, ideal regularity rho_i, and v-number w_i. Introduce independent loop variables x_1,...,x_n. Define

    J_n = (x_i^2 : i in [n])
          + (x_i x_j x_l : i<j<l)
          + sum_{i<j} x_i x_j P_i P_j.

For n=3 this is exactly the A92 decorated-triangle model (but seeds may differ). For every monomial x^u y with y in the seed variables put q=sum floor(u_i/2), R={i:u_i odd}, r=|R|, B={i in R:y_i notin P_i}, b=|B|, and c=ceil(b/3). Then

    ord_J(x^u y) = q + floor((r-c)/2).                      (B1)

Here ord means largest j>=0 for which the monomial belongs to J^j. No assumption on powers or resolutions of P_i is needed.

**Proof of (B1).** A packing of f generators uses 2f+t x units, where t is the number of pure triple factors; let U be its unused x units. Every bad odd vertex needs either at least one triple unit or an unused unit, since no decorated pair at this vertex can occur when y_i is not in P_i and squares consume even amounts. Thus b<=3t+U, whence c<=t+U and 2f+c<=2q+r. This proves the upper bound. For attainment first use q squares. Let g=r-b good odd vertices. Form floor(b/3) triples among bad vertices; if b mod 3=2 and g>0, form one more triple from the two remaining bad and one good vertex. Then pair as many remaining good vertices as possible. Each pair uses each vertex at most once, so the seed-variable divisibility conditions are simultaneous. The number of additional factors is floor((b+g-ceil(b/3))/2) in all cases (the three residues of b and g=0 or >0 suffice). This proves (B1).

**Exact v-number.** Put

    C = min( sum_i a_i - 1, min_{i!=j}(a_i+w_j) ).

Then

    v(J_n^k)=2k+C                                      (B2)

for every k>=1.

For the proof use monomial prime-colon witnesses. Any such witness must be outside J^k and multiplication by every x_i must enter J^k because x_i^(2k) is in J^k. A single-variable multiplication increases the monomial order by at most one (remove one factor using the extra unit from any packing), so ord=k-1. Let e=r-c. For a good odd or good even coordinate, (B1) increases by one exactly when e is odd. For a bad odd coordinate, c drops by one exactly when b mod 3=1 and the order increases iff e is odd or c drops. For a bad even coordinate, c increases by one exactly when b mod 3=0, and the order increases iff e is odd and c does not increase. These assertions follow by replacing (q,r,b) with (q+1,r-1,b-delta) at an odd coordinate or (q,r+1,b+delta) at an even coordinate, delta=1 for bad and 0 for good.

If e is even, all vertices must be bad odd and b=n=1 mod 3. Since n>=2, b>=4. To enter J^k without multiplying any x coordinate, one must decrease c by at least two, i.e. activate at least four of the b bad seed blocks. The y-colon is a threshold product of the nonzero proper colons P_i:y_i, so cannot be prime: choose four elements from distinct required blocks; their product enters and no factor does. This excludes e even.

If e is odd and b=0, bad even vertices are forbidden by the increment criterion, so all n seeds are active. The x-degree is 2k-1, the y-degree is at least sum_i a_i, and the y-colon is zero. Equality is attained with r=1, q=k-1 and minimum-degree generators of every P_i; the full colon is (all x_i).

If e is odd and b>0, y-only entry requires decreasing c by at least one. This requires activating at least h0=b-3(c-1) of the bad odd seed blocks. The y-colon is precisely the h0-th threshold product of the colons P_i:y_i on these bad blocks. It is prime iff h0=1 and each such block colon is prime. For h0>=2 use the same product-of-elements contradiction; for h0=1 the sum in disjoint variable sets is prime precisely when every summand is prime (for monomial primes this follows from the variable generators). Thus b=1 mod 3; since e is odd and b-c is even, there is at least one good odd vertex i, and at least one bad odd vertex j. The x-degree is 2k-1+c>=2k, and the y-degree is at least a_i+w_j. Conversely, choose any ordered i!=j, take R={i,j}, with i good and j bad, choose a minimum-degree generator of P_i and minimum-degree prime-colon witness of P_j, all other seed monomials 1, q=k-1. Then b=1,c=1,e=1, all x increments enter and the y-colon is exactly P_j:y_j, prime. The degree is 2k+a_i+w_j. Minimizing the two cases proves (B2).

**Exact regularity.** For every k>=1,

    reg(J_n^k) = 2k + max [ 4h + sum_{i in R}(rho_i-2) ],
    where 1<=h<=k, R subset [n], 2h<=|R|<3h.            (B3)

In the quotient by J_n^k all x_i are nilpotent, so local cohomology may be computed on the y variables alone, where the quotient is the direct sum of its x-degree slices. Fix x^u, q,r,R as above and h=k-q. If h<=0 the slice is zero. If h>0 and r<2h the slice is the free y ring shifted by x-degree 2q+r<=2k-1. If r>=3h it is zero, because even with every odd seed bad, (B1) gives order at least k. If 2h<=r<3h, entry is equivalent to b<=3(r-2h), i.e. at least s=6h-2r active seed blocks within R. Here 1<=s<=r. The y-ideal of the slice is the threshold product L_{r,s}. The exact threshold regularity lemma gives reg(L_{r,s})=sum_{i in R}(rho_i-1)+s, so this slice contributes

    (2q+r)+reg(L_{r,s})-1
      = 2k+4h+sum_{i in R}(rho_i-2)-1

to quotient regularity. All feasible h,R are realized by a choice of x exponents, and h=1,r=2 gives at least 2k+2 in ideal regularity since rho_i>=1. Thus the free slices cannot exceed the maximum. Converting quotient regularity to ideal regularity proves (B3).

The homogeneous seed case a_i=rho_i=w_i=3 gives particularly simple exact formulas. Write H=min(k,floor(n/2)), M=min(n,3H-1). Then

    v(J_n^k)=2k+min(3n-1,6),
    reg(J_n^k)=2k+4H+M.

Indeed the maximum of 4h+r over the feasible pairs is attained at h=H,r=M: both maxima are monotone in h and that pair satisfies 2H<=M<3H. For I=(z)+J_n the exact disjoint-sum formulas give

    v(I^k)=k+1+min(3n-1,6),
    reg(I^k)=2k+4H+M.

The regularity offset 4H+M is nondecreasing in k. The triangle n=3 therefore yields b=7,d=6; n=2 gives b=d=6; every n>=4 has b=7 and eventual d>=12. So merely adding more loop vertices, all pure triples and all pair decorations with the same cubic seed cannot improve the A92 intercept gap. This is a solved, general family and an obstruction to that particular extension, not a bound for unrestricted decorations.

## Evidence and scope

[Lean](../sims/QuadraticDecorations36.lean) checks 16 named declarations with standard axioms only: parity mass and square-replacement lemmas; exact packing upper bound and constructive residual arithmetic; exact threshold translation, increment and activation cases, homogeneous maximum and attainment. The combinatorial incidence injection, monomial/prime-colon and local cohomology bridges are analytic above, not kernel-certified algebra. [Python checker](../sims/check_quadratic_decorations36.py) exhaustively checks 299,584 literal packing states (n=2..6, exponent coordinates 0..3, every active subset), plus 198 abstract exact v-number minima over homogeneous and heterogeneous seed costs. Finite tests are diagnostics, not the proof.

The homogeneous reduction characterization is classical (Kodiyalam 2000, as credited in the dossier). The threshold-product regularity has prior substitution-complex antecedents. A limited search on monomial reduction numbers found the two-variable studies Herzog–Moradi–Rahimbeigi–Soleyman Jahan, arXiv:1908.03765, and Al-Ayyoub, DOI 10.1142/S0219498820502011; it did not adjudicate novelty of the general loop-count parity bound. No claim of external originality or internally verified status is made. The sharp general non-Artinian intercept envelope remains open.
