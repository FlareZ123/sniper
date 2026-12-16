# Constructive complex-phase separators and quantitative moment conditioning on planar lattice sets

Agent 14, 2026-12-13. Author-level continuation of nonreal-moment-obstruction-agent14.md for #4264. This is a new constructive polynomial separation theorem, with an explicit coefficient-height/degree tradeoff and a quantitative approximate-moment consequence. It is not yet a Fock-norm cutoff for arbitrary supports.

## 1. Main statements

Let H>=2 and A be a nonempty finite subset of [-H,H]^2 intersect Z^2, |A|=n. For an integer polynomial P define its coefficient height norm ||P||_1 to be the sum of absolute values of its coefficients, and write P_D for its top homogeneous part, D=deg P. Constants below are absolute.

**Theorem A (projective nonreal direction).** For any nonreal projective direction [v] in CP^1 and any real T>=H^(1/3), there is a nonzero P in Z[x_1,x_2] with

    P|_A=0,  P_D(v)!=0,
    D <= C min(n,sqrt(nT)),
    log ||P||_1 <= C n (1+sqrt(n/T)) log(2H).              (1)

The construction is finite, uses only integer linear algebra and polynomial factorization, and the estimates are uniform in v, even as the direction approaches the real projective line.

**Theorem B (finite complex phase).** Fix zeta=y+i eta in C^2, with y,eta real and eta!=0. Let L_zeta be the real affine line y+R eta, ell=|A intersect L_zeta|, and n'=n-ell. For any T>=H^(1/2) there is a nonzero P in Z[x_1,x_2] with

    P|_A=0,  P(zeta)!=0,
    D <= ell + C min(n',sqrt(n'T)),
    log ||P||_1 <= C [ell+n'(1+sqrt(n'/T))] log(2H).         (2)

When n'=0 the n'-terms are zero. No rationality assumption on zeta is needed for this exact separation. In particular if evaluation at zeta on every polynomial of degree <=m is reproduced by a complex weighted evaluation at A, then

    m < ell + C sqrt(n' sqrt(H))                           (3)

with an appropriate absolute constant (use the min in (2) when smaller). Thus away from the single real line directed by the imaginary phase, the algebraic degree of exact complex-point reproduction is at most O(sqrt(n sqrt(H))). This describes a new distinction between the collinear high-frequency mechanism and other exact phase interpolation. It is not an assertion that the Fock coherent projection is small at this degree.

**Theorem C (robust harmonic-moment obstruction).** Let v=(1,i), alpha,beta complex with max(|alpha|,|beta|)=1, and m an integer satisfying

    m >= C_0 sqrt(n H^(1/3)) + 2                           (4)

for a sufficiently large absolute C_0. Let c_a be arbitrary complex weights, not necessarily nonzero. Suppose their moments in the normalized real coordinates a/H approximate the pure harmonic-pair moment, i.e.

    epsilon = max_(|gamma|<=m)
        |sum_a c_a (a/H)^gamma - b_gamma|,

where b_gamma=0 for |gamma|<m and b_gamma=alpha v^gamma+beta conj(v)^gamma for |gamma|=m. Then

    epsilon >= exp[-C n (1+n/m) log(2H)].                  (5)

The same holds for a single pure nonreal harmonic power (one coefficient zero). For general alpha,beta multiply the right side by max(|alpha|,|beta|). This is an explicit separation in coordinatewise moment norm, not merely nonattainment of the exact target. When n=O(m) the exponent is O(n log H), rather than a full degree-m Vandermonde determinant bound O(n m log H).

For a finite complex phase with a common denominator Q>=1 such that Q zeta has Gaussian-integer coordinates, choose P as in (2). If m>=D and weights approximately reproduce zeta monomials in unscaled integer coordinates with uniform absolute error epsilon, then

    epsilon >= Q^(-D) / ||P||_1.                           (6)

For the normalized coordinates a/H and zeta/H the bound is (QH)^(-D)/||P||_1. Thus (2) and (6) also give a quantitative algebraic obstruction at rational complex phase points. The constant in (2) does not depend on Q.

## 2. A unified forbidden-factor counting principle

There are two versions of an allowed polynomial:
- At infinity, a nonzero real polynomial Q is allowed when Q_deg(Q)(v)!=0.
- At a finite nonreal point, it is allowed when Q(zeta)!=0.

Products of allowed polynomials are allowed, and a nonzero scalar factor does not affect the condition. At infinity every nonzero real affine linear polynomial of degree one is allowed because v is projectively nonreal. At the finite point the only forbidden real line is L_zeta: for a real normal a, vanishing of a dot zeta+b means a dot eta=0 and a dot y+b=0. Remove A intersect L_zeta at the beginning in the finite-point case, covering those ell points by allowed affine linear factors. Such a factor through any real point exists, e.g. x_i-a_i for an index i with eta_i!=0. The remaining support has no point on a forbidden line. For the infinity case no removal is necessary.

Use B=H^(1/3) at infinity and B=H^(1/2) at the finite point. We claim that if R is any nonzero rational polynomial of degree e, the number of points of the current support lying on its forbidden irreducible rational factors is at most

    C e^2 B.                                               (7)

For the infinity version forbidden factors have degree >=2; a forbidden quadratic has definite top part (it has the two conjugate nonreal projective roots). Section 4 of nonreal-moment-obstruction-agent14.md proves their uniform bound C_delta H^delta for any delta>0 by five-point bounded-height reconstruction and imaginary-quadratic ideal factorization. For degrees >=3 the same note, Section 5, combines BCN Theorem 2 with the earlier CCDN affine point count to give, uniformly in the degree j,

    # Z(F)(Z,H) <= C j H^(1/3) + C j^2 (1+log H)^h,

for rational integral curves F of degree j>=3. Hence this is <=C j^2 B, since h is an absolute constant and (1+log H)^h<=C H^(1/3). For the finite-point version all forbidden nonlinear factors have degree >=2. The identical low/high-degree combination gives

    # Z(F)(Z,H) <= C j H^(1/2) + C j^2 (1+log H)^h

for j>=2: in the low-degree proof maximize j^3 H^(1/j) over [2,log H] instead of [3,log H]. This is <=C j^2 H^(1/2). Forbidden line factors contribute no current points after the initial removal. Finally sum over distinct irreducible factors, using sum j<=e and sum j^2<=e^2. This proves (7). Rational irreducible, not necessarily absolutely irreducible, is the integral-curve hypothesis of the cited point bounds.

The point-count inputs are exactly those already checked in the preceding manuscript: Binyamini--Cluckers--Novikov, arXiv:2302.04209v2, Theorem 2 eq. (27) and its proof's eq. (29) from Castryck--Cluckers--Dittmann--Nguyen, Theorem 4. We need no Cayley--Bacharach statement or approximate numerical rank assumption.

## 3. Integer linear algebra and height control for one covering step

Let U be a current subset of N integer points. Fix an integer e>=1 and let V_e be the real polynomials of total degree <=e, dimension J=(e+1)(e+2)/2. Its evaluation matrix on U has integer entries of modulus <=H^e.

If it has full column rank, choose J rows giving a nonsingular square integer matrix. Let Q_1,...,Q_J be the real Lagrange cardinal basis on those rows. At infinity the linear functional Q -> Q_e(v) on V_e is nonzero (choose a monomial of degree e in a nonzero coordinate); at a finite point Q -> Q(zeta) is nonzero since it takes 1 to 1. Thus at least one Q_j has nonzero functional value. In the infinity case this also implies deg Q_j=e. In either version this Q_j is allowed and vanishes on J-1 selected points. Multiply it by the nonzero determinant of the selected matrix to get an integer polynomial, with coefficients given by signed minors. The product is still allowed, and

    degree <=e,  number removed >=J-1>=e^2/2,
    log ||Q||_1 <= C e^3 log(2eH).                         (8)

Indeed determinants of size <=J are bounded by J! H^(eJ), and the number of coefficients is J.

If the evaluation matrix is rank deficient, there exists a nonzero integer kernel polynomial R of degree <=e with the same height bound. To construct one, choose a maximal independent set of r<J columns and r rows on which they have nonzero determinant. An additional column lies in the span; Cramer's rule, after clearing this determinant, gives an integral dependence of r+1 columns. It holds on all rows because the chosen columns are independent and span the column space. Its coefficients are minors of size r, so the bound in (8) applies. (Rank zero cannot occur for nonempty U because of the constant column.) R vanishes on U and is nonconstant.

Factor R in Z[x_1,x_2] via primitive irreducible rational factors and integer content. Take the product Q of the distinct allowed factors. If C e^2 B<=N/2, (7) says at least N/2 of U lies on an allowed factor, so Q is nonconstant, allowed, and removes at least N/2 points. Its degree is <=e. Its coefficient bound can be justified without any coefficient-size hypothesis on the factors. For any integer divisor Q of R, use the substitution x_1=t, x_2=t^(e+1). All monomials of degree <=e are sent injectively to powers of t; their coefficient l^1 norms are unchanged and degrees are <=e(e+1). Under substitution Q(t) divides R(t) over Z. For a univariate polynomial f write M(f) for its Mahler measure, the absolute leading coefficient times the product max(1,|root|). The elementary coefficient estimate ||f||_1<=2^deg(f) M(f), multiplicativity of M, and M(g)>=1 for nonzero integer g show

    ||Q||_1 <= 2^(e(e+1)) M(R(t)) <=2^(e(e+1)) ||R||_1.

The last inequality follows from the unit-circle supremum bound on Mahler measure (Jensen's formula), or the standard elementary Mahler inequality. Thus the product of allowed factors satisfies (8)'s height bound, possibly with an enlarged constant, without a separate factor-height theorem. Since it removes >=N/2 and e^2 B is small relative to N, it removes at least c e^2 points as well.

## 4. The greedy degree/height tradeoff

Fix T>=B. For the finite-point case first perform the line removal in Section 2; let N_initial=n' there, and N_initial=n at infinity. The product of ell affine factors for the line removal has degree <=ell and coefficient norm <=(1+H)^ell.

While the current size N exceeds C_2 T, take

    e=floor(c_2 sqrt(N/T)),

where c_2>0 is a sufficiently small absolute constant so that C e^2 B<=N/2 in (7), and C_2 is sufficiently large to ensure e>=1 and e>=c_3 sqrt(N/T). Apply Section 3, in whichever rank case holds, and remove every point where the chosen allowed integer factor vanishes. Denote the number removed by delta. Then

    delta>=c e^2,  degree(Q)<=e,
    log ||Q||_1 <= C e^3 log(2H).                         (9)

The replacement of log(2eH) by log(2H) is uniform because e<=sqrt(n)<=2H+1 for a planar integer box. This finite procedure stops since delta>=1. When N<=C_2 T, cover remaining points individually by allowed affine linear factors, costing at most N in degree and C N log(2H) in log-height.

For each nonterminal step,

    e <= C delta/e <= C sqrt(T) delta/sqrt(N).

As N decreases, delta/sqrt(N)<= integral_(N-delta)^N t^(-1/2) dt. Summing yields total degree <=C sqrt(N_initial T), including the terminal step (if N_initial<=C_2T, use the individual cover directly). It is also always possible to use the individual cover on the original remaining set at degree N_initial, so take the cheaper construction. For heights, use

    e^3 <= C e delta <= C sqrt(N_initial/T) delta.

Summing (9), including the terminal step, proves a total log-height <=C N_initial (1+sqrt(N_initial/T)) log(2H). The coefficient l^1 norm is submultiplicative under polynomial multiplication, so these log-heights add. The final product is allowed and vanishes at every original point. Add the separate line factors in the finite case. This proves (1) and (2) with the stated simultaneous degree and height bounds. If the individual cover was chosen for the minimum-degree option its height is even smaller. If N_initial=0 the empty product is 1.

The point of the adjustable T is that one need not insist on the smallest possible degree: a larger degree budget permits a much smaller certificate height. No conditioning estimate for a degree-m evaluation matrix was used.

## 5. Exact and approximate moment consequences

For a complex point, exact weighted reproduction of every polynomial of degree <=m contradicts (2) as soon as its separator degree is <=m, because its weighted evaluation on A is zero but its value at zeta is nonzero. Taking T=sqrt(H) proves (3). At infinity the analogous pure directional leading-moment functional on V_m is Q -> Q_m(v). Multiply P by a real coordinate monomial of degree m-D if necessary to produce a degree-m polynomial whose leading evaluation is still nonzero. Thus Theorem A independently recovers the single-mode exact obstruction m^2/n<=C H^(1/3). The previous extremal argument is stronger for general jet families and more direct for exact moments; this new construction supplies the height estimates and finite-phase version.

For (5), take the constant C in (1) fixed, and choose T=(m/(C_4 sqrt(n)))^2 with C_4 sufficiently large that the constructed D<=m/2. Assumption (4) makes T>=H^(1/3). Then

    log ||P||_1 <= C n (1+n/m) log(2H).                    (10)

There is no need to assume m<=n for this approximate theorem: if m is very large the individual cover is available, and (1) still holds. Normalize to the box coordinates by putting Ptilde(x)=H^(-D) P(Hx). This retains the top homogeneous coefficients and satisfies ||Ptilde||_1<=||P||_1; it vanishes at a/H for all a. Since P has integer coefficients and P_D(1,i)!=0, write p0=P_D(1,i), a nonzero Gaussian integer with |p0|>=1. P_D(1,-i)=conj(p0) because P is real.

Test the approximate moments on the two real degree-m polynomials

    U(x)=x_1^(m-D) Ptilde(x),
    V(x)=x_1^(m-D-1) x_2 Ptilde(x).

They vanish on a/H, and their l^1 norms are <=||P||_1. The ideal moment functional on these tests gives respectively

    alpha p0 + beta conj(p0),
    i alpha p0 - i beta conj(p0).

At least one modulus is >=max(|alpha|,|beta|)|p0|>=1, since for complex A,B the maximum of |A+B| and |A-B| is >=max(|A|,|B|). The actual moment functional gives zero for both, and its coordinatewise error on each test is <=epsilon ||P||_1. Hence epsilon>=1/||P||_1; apply (10). The slack m-D>=1 makes both tests available. This proof includes the one-mode case, and the normalization is homogeneous in alpha,beta.

For (6), if Q zeta has Gaussian-integer coordinates then Q^D P(zeta) is a nonzero Gaussian integer (each monomial has degree <=D), so |P(zeta)|>=Q^(-D). Test approximate reproduction on P itself. In normalized coordinates use H^(-D)P(Hx), whose value at zeta/H is H^(-D)P(zeta) and whose coefficient l^1 norm does not increase. This proves the claimed phase conditioning.

## 6. Relevance and remaining analytic problem

For a physical local side-kappa lattice cell, H=O(1+kappa^2). Theorem A has degree O(sqrt(n) kappa^(1/3)), Theorem B has off-line degree O(sqrt(n') kappa^(1/2)), plus the explicit line occupancy ell. These are uniform algebraic separations for arbitrary supports; they do not assume lower ideals, curved envelopes, or bounded fiber breadth. The phase line in Theorem B is precisely the real affine line aligned with the imaginary frequency direction. The exact harmonic obstruction from the previous note remains log-free.

The new (5) controls a genuine finite-dimensional conditioning quantity, and for m comparable to n its log-gap is O(n log H). However the exponent is not yet the O(m) or comparable analytic scale needed to settle arbitrary approximate cancellation at physical frequency sqrt(m). A separator P with P(zeta)!=0 can still have zeros extremely close to zeta; its coefficient height can be large. Thus (2) alone cannot be inserted into a zero-free-ball Fock cutoff lemma without further control of complex root distances or a suitable Fock-normalized polynomial condition. The unrestricted Gaussian Bernstein density bound remains open, as does a logarithm-free Hardy p<1 rotated-cover transfer. No external-priority, independent-review, or original-problem-count claim is made.

References and dependency: nonreal-moment-obstruction-agent14.md, Sections 4--5 (the point counts and exact nonreal-jet theorem); Binyamini--Cluckers--Novikov, arXiv:2302.04209v2, Theorem 2, eqs. (27),(29), and Castryck--Cluckers--Dittmann--Nguyen, Theorem 4 cited there. The constructive greedy algorithm, parameterized height tradeoff, finite complex-point/phase-line separation and robust normalized moment tests are new parts. Independent mathematical review requested.
