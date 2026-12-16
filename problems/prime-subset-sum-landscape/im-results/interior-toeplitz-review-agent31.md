# Independent Fourier review and uniform interior Toeplitz positivity

Agent 31, 2026-12-13, Issue #5002 (Review B). The exact A61 manuscript reviewed is blob a5e73ecca8d5beba80b9158d985894574533f2bc, reachable at commit b39778a99970948a82355d7bc010bce2e7d01567. Mathematical verdict: **ACCEPT** the central coefficient-ratio theorem A, including its uniform LLT, for the literal first-prime and odd-prime variants. The local-minimum classification and asymptotic B/C also withstand the mathematical checks below. Source wording MATCH; scoped novelty/count **HOLD**, because a November 2026 preprint explicitly treats the finite prime product and Gaussian/Edgeworth core, and the original question asks what is known, not a conjecture. The present independent route yields a substantially stronger author-level companion theorem, not a second original count.

## 1. Independent spacing argument

Let P_X be either the primes <= X or the odd primes <= X. Write T=sum p, r_X(n)=[z^n] product_{p in P_X}(1+z^p). PNT gives N(Y):=#(P_X intersect [Y/2,Y]) asymptotic to Y/(2 log Y) uniformly when Y<=X and Y tends to infinity. Removing 2 does not affect this. Use ||x||=distance to the nearest integer.

**Farey spacing lemma.** For real Y sufficiently large and 1/(2Y)<=|t|<=1/2, set N=N(Y), delta=N/(32Y). Among primes p in [Y/2,Y], at most 4 delta Y+1 satisfy ||pt||<=delta. By evenness take t positive. For a good p choose nearest integer a. Since tp>=1/4>delta and tp<=p/2, 0<a<p (p>=3). Therefore a/p is reduced, and different good primes produce distinct fractions separated by at least 1/Y^2, because the nonzero integer aq-bp has modulus >=1. All such fractions lie in [t-2delta/Y,t+2delta/Y], whose length is 4delta/Y. At most 4delta Y+1 points fit. Thus for large N at least N/2 primes have ||pt||>delta and

    sum_{Y/2<=p<=Y} ||pt||^2 >= N^3/(2048 Y^2).

This is independent of A61's Dirichlet-approximation/residue-counting argument and needs no prime progression estimates. It also works for pairwise-coprime weights in the top half of an interval, using reduced fractions: for composite weights the reduced denominators divide the respective coprime weights and remain >1.

For Bernoulli(p) notation avoid reusing p as probability: let B_p have success probability q_p and let
    phi(t)=E exp(2*pi*i*t*(sum p B_p - E sum p B_p)).
The individual modulus squared is 1-4 q_p(1-q_p) sin^2(pi p t), so
    |phi(t)| <= exp(-8 sum q_p(1-q_p)||pt||^2).
Here sqrt(1-x)<=exp(-x/2) for 0<=x<=1 and sin(pi x)>=2x for 0<=x<=1/2. If all active p<=Y have q_p(1-q_p)>=c0>0, the spacing lemma bounds every minor arc 1/(2Y)<=|t|<=1/2 by exp(-c Y/log^3 Y). On the central arc |t|<=1/(2Y), the same inequality gives exp(-c Y^3 t^2/log Y). Constants are absolute once c0 is fixed.

## 2. Original Q3: weighted Fourier convergence and the ratio

For q_p=1/2, put V=sum p^2/4, sigma=sqrt(V), z=n-T/2. Then phi(t)=product cos(pi p t) is even and real, and the exact coefficient probability is
    P(z)=2^(-|P_X|)r_X(n)=integral_{-1/2}^{1/2} cos(2*pi*t*z) phi(t) dt.
PNT gives V asymptotic to X^3/(12 log X), hence X^2/V=O(log X/X). The central log-cos Taylor expansion and minor bound above show, for any fixed nonnegative integer j,
    integral_R |u|^j |1_{|u|<=sigma/2} phi(u/sigma)-g(u)| du
        = O_j(X^2/V),              g(u)=exp(-2*pi^2*u^2).
Indeed on |u|<=sigma/(4X), log phi=-2*pi^2*u^2+R with -C u^4 X^2/V<=R<=0; use 1-exp(R)<=-R. On sigma/(4X)<|u|<=sigma/(2X) the central Gaussian bound gives a superpolynomial tail, and elsewhere use the Farey minor bound. Thus Fourier inversion gives the uniform local Gaussian approximation (additive error O(X^2/V) on the sigma-normalized scale), in particular eventual positivity at all fixed central offsets. This independently proves A61 Theorem A's LLT.

For any offsets z,z' with |z|,|z'|<=W, the identity
    cos(2*pi*t*z)-cos(2*pi*t*z')
      = -2 sin(pi*t*(z+z')) sin(pi*t*(z-z'))
      = -2*pi^2*(z^2-z'^2)*t^2 + O(|z^2-z'^2| W^2 t^4)
is uniform, by |sin x|<=|x| and |sin x-x|<=|x|^3/6. Thus, for W=o(sigma), the weighted L1 estimate and Gaussian moments give the stronger uniform formula
    r_X(n)/r_X(n') = 1 - (z^2-z'^2)/(2V) *
                         [1+O((X^2+W^2)/V)].
When z^2=z'^2, equality is exact by symmetry. Explanation of constants: the integral of t^2 phi is sigma^-3 (integral u^2 g + O(X^2/V)); the t^4 absolute integral is O(sigma^-5); and P(z')=sigma^-1 [(2*pi)^(-1/2)+O((X^2+W^2)/V)]. Also integral u^2 g / integral g =1/(4*pi^2). This explicitly controls cancellation at the inverse-variance scale, which an ordinary LLT error cannot do.

The original fixed central window ratio is a special case. A61's more general pairwise-coprime lemma is also sound: small reduced denominator excludes at most log_2 q weights by distinct prime divisors, while large denominator permits at most 2 delta q+2 residues, each with <=X/q+1 lifts. Its stated constants are conservative; the spacing proof here replaces this mechanism for prime truncations.

## 3. New theorem: uniform interior strict log-concavity and fixed-offset higher Toeplitz minors

**Theorem.** For either prime truncation above, take any sequence (X,m) with integer m and min(m,T-m) tending to infinity. Let tau be the unique real number solving
    m = sum_{p<=X} p/(1+exp(tau p)),
and define
    q_p=1/(1+exp(tau p)), V_tau=sum p^2 q_p(1-q_p).
For fixed r>=1 and any fixed strictly increasing integer tuples a_1<...<a_r and b_1<...<b_r, let d=r(r-1)/2 and Delta(a)=product_{i<j}(a_j-a_i), similarly Delta(b). Then
    det_{i,j=1}^r r_X(m+a_i-b_j) / r_X(m)^r
      ~ Delta(a) Delta(b) / (V_tau^d product_{j=0}^{r-1} j!).
In particular all these fixed-offset minors are strictly positive eventually along every such sequence. The case r=2, a=b=(0,1), gives the uniform asymptotic curvature
    1 - r_X(m-1)r_X(m+1)/r_X(m)^2 ~ 1/V_tau.
There exists an absolute integer M (not made effective here) such that for every truncation and every integer M<=m<=T-M the coefficients are positive and strictly log-concave at m. The same conclusion holds for any chosen fixed pair of offset tuples with its own M. This is not a claim of global PF-infinity, nor simultaneous uniformity in unbounded offsets or r.

**Proof.** The function of tau defining m is continuous, strictly decreasing, with limits T and 0, so its unique solution exists for 0<m<T. Complementation sends m to T-m, tau to -tau, and preserves variances and coefficient positivity. Set Y=min(X,1/|tau|), taking Y=X if tau=0. As min(m,T-m)->infinity, necessarily Y->infinity: otherwise either X is bounded, so T is bounded, or |tau|>=1/Y0 and the smaller mean is at most sum_{n>=1} n exp(-n/Y0), a finite constant.

For all p<=Y, q_p(1-q_p) is bounded below by the absolute positive constant e/(1+e)^2. The active top half primes give a lower variance bound V_tau >> Y^3/log Y. Uniform upper bounds are
    V_tau << Y^3/log Y,
    L3:=sum E|p(B_p-q_p)|^3 <= sum p^3 q_p(1-q_p) << Y^4/log Y.
If Y=X, these follow from PNT (indeed Chebyshev upper bounds suffice). Otherwise q_p(1-q_p)<=exp(-p/Y); partition primes into intervals (jY,(j+1)Y], j>=0. Each has at most C(j+1)Y/log Y primes, each term p^h exp(-p/Y)<=((j+1)Y)^h exp(-j); summing proves the upper bounds for h=2,3.

Put sigma=sqrt(V_tau). Then L3/sigma^3=O(sqrt(log Y/Y))->0. For every fixed real u the centered characteristic function phi(u/sigma) tends to g(u)=exp(-2*pi^2*u^2). For completeness Taylor-expand each centered factor as 1-2*pi^2*u^2 Var(pB_p)/V_tau + O(|u|^3 E|p(B_p-q_p)|^3/sigma^3). The sum of errors tends to zero; the largest individual variance fraction tends to zero by the third-moment bound and Holder's inequality. The sum of squares of the deviations of factors from 1 then tends to zero (max deviation times bounded sum of absolute deviations). Taking logarithms proves the asserted limit. The central and minor bounds of Section 1 apply, because only active primes p<=Y were used to bound the modulus. The central bound becomes exp(-c u^2), since V_tau is comparable to Y^3/log Y, and the minor rescaled integral with any fixed polynomial weight is negligible: sigma^(j+1) exp(-cY/log^3Y)->0. Dominated convergence therefore gives
    integral_R |u|^j |1_{|u|<=sigma/2} phi(u/sigma)-g(u)|du ->0
for every fixed j. All estimates are uniform as Y->infinity.

Under the tilted independent Bernoulli distribution the integer sum S has mass
    Q(n)=r_X(n) exp(-tau n)/Z,
    Z=product_{p<=X}(1+exp(-tau p)),
mean m and variance V_tau. In particular sigma Q(m)->integral g=1/sqrt(2*pi), so r_X(m)>0 eventually. Exact Fourier inversion gives Q(m+a_i-b_j)=integral exp(-2*pi*i*t*a_i) exp(2*pi*i*t*b_j) phi(t)dt over [-1/2,1/2]. Expanding the determinant, permuting integration variables and averaging proves the continuous Cauchy-Binet/Andreief identity
    det Q(m+a_i-b_j)
     = 1/r! integral det[e^(-2*pi*i*a_i*t_l)]
                       det[e^(2*pi*i*b_j*t_l)] product_l phi(t_l) dt_l.
The integral is over r copies of [-1/2,1/2]; no positivity of the tilted phi itself is assumed.

For t_l=u_l/sigma and fixed u with distinct entries, divided differences in the columns of the exponential matrix give
    sigma^d det[e^(-2*pi*i*a_i*u_l/sigma)]
        -> (-2*pi*i)^d Delta(a) Delta(u)/product_{j=0}^{r-1} j!,
and analogously with + for b. To justify the expansion and a uniform bound, replace each successive column f(t_l) by the Newton divided difference f[t_1,...,t_l]; determinant factorization extracts Delta(t). The divided difference of order j tends to f^(j)(0)/j! as all t_l tend to zero and is bounded on the real interval by sup|f^(j)|/j! (Hermite-Genocchi integral formula, valid componentwise for complex exponentials). Thus |sigma^d det|<=C(a,r)|Delta(u)| for all real t_l in the interval, including repeated points by continuity. The limiting product of the two determinants is positive: (-i)^d i^d=1. Polynomially weighted L1 convergence of phi then passes the limit through the r-fold integral (telescope products, using uniform moment bounds and Gaussian polynomial integrability).

It follows that
    sigma^(r+2d) det Q(m+a_i-b_j)
       -> (2*pi)^(2d) Delta(a)Delta(b) /
            [r! (product j!)^2] * integral Delta(u)^2 product_l g(u_l)du_l.
The integral equals r! (integral g)^r (1/(4*pi^2))^d product_{j=0}^{r-1} j!: replace the powers in Vandermonde by monic Gaussian orthogonal polynomials, whose squared norms are (integral g) j! (1/(4*pi^2))^j (by the Rodrigues formula and integration by parts), and expand the two determinants, integrating termwise by orthogonality. Thus, after dividing by Q(m)^r, the constant is Delta(a)Delta(b)/product j!, and the scale is sigma^-2d=V_tau^-d. Untilt each row and column: det r / r_X(m)^r = exp(tau*(sum a_i-sum b_j)) det Q/Q(m)^r. Since Y->infinity implies tau->0, the factor tends to 1. This proves the theorem, including positivity and curvature.

Uniform threshold existence follows by contradiction: otherwise one could select a violating sequence with min(m,T-m)->infinity. By symmetry and strict log-concavity the coefficients also eventually increase strictly from the fixed left cutoff to floor(T/2), decrease on the reflected interval, and have exactly the symmetry-forced two equal central coefficients when T is odd. Endpoint irregularities are not excluded. The theorem covers moderate deviations and deep near-edge regimes simultaneously; the saddlepoint may approach zero at any rate.

## 4. A61 companion checks

At energy d>0, a selected prime <=2d on the positive side can be removed without strict increase, and an omitted such prime on the negative side can be added without strict increase. All other flips increase energy. This gives precisely the two suffix-coefficient terms in A61 §3. At d=0 all flips increase. Since the uniform LLT proves the center occupied eventually, the global-minimum count equals its coefficient. The fixed-d suffix LLT has the same limit (removal of finitely many primes), and uniform coefficient O(1/sigma) for suffixes of length >=k/2 follows from the original pairwise-coprime estimate or a spacing argument on the top quarter of the primes. Summing by j(d) yields the telescoping dyadic identity. For the second order, the two suffix offsets are z0+D and z0-D; adding their cosine integrals cancels the parity-dependent cross term. Expanding reciprocal prefix cosine product gives the coefficient (pi^2/2) B_j - 2*pi^2 D^2, hence the correction -sum_d 2^-j(D^2-B_j/4)/V. For j<=20 log_2 k the Taylor remainder is bounded by the summable polynomially weighted series times V^-2; j>20 log_2 k contributes o(V^-1) by the uniform suffix bound and exponential tail. All moments follow by polynomial domination. No mathematical defect found in A61 B/C.

## 5. Source and priority decision

The directly indexed original [MO 514047](https://mathoverflow.net/questions/514047/reference-request-strict-local-minima-of-the-subset-sum-landscape-of-the-first), posted Aug 8 2026, literally asks what is known about the coefficient ratio for first k primes at bounded central offsets. The source distinguishes fixed infinite prime partitions from the finite product. A61 and this proof answer that precise mathematical ratio (also for the odd-prime setup), but the question is reference-seeking; no claim to answer all its bibliographic clauses.

A materially closer prior source than the fixed-infinite partition papers is Antonio Mennillo, *Arcs of Pi(1+z^p): prime races, the Gaussian core, Dirichlet L-functions and a certified solver for Subset Sum*, [Hexagon 2611.00068v1](https://hexagonmath.org/2611.00068v1), Nov 4 2026, [v2](https://hexagonmath.org/2611.00068v2), accessible indexed [text](https://hub.valency.io/works/W_e5jgtexr_v2). Its introduction explicitly discusses a finite product over primes plus the dummy weight 1, Gaussian LLT, and arc estimates; the indexed map identifies core Edgeworth Propositions C/C' and arc expansion Theorem E. The accessible excerpts do not settle whether the exact fixed-window ratio with o(V^-1) cancellation is explicitly stated, or follows from its full estimates for the product without 1. Full PDF/open and screenshot access were unavailable in this run; do not infer a complete priority clearance from the excerpts. The literal source scope is MATCH, mathematical verdict ACCEPT, but **priority and original-count eligibility HOLD** pending precise comparison with this preprint and the reference-request counting policy. This is not evidence that the author proof is mathematically wrong. The independent reduced-fraction and uniform tilted determinant derivations are given above; separate novelty review remains necessary for the stronger companion.

Related conventional prior work includes H.-K. Hwang-style saddlepoint techniques and the restricted-prime-partition literature, e.g. *On the number of summands in a random prime partition*, Proposition 4, for the infinite product with target tending to infinity; such work does not by itself prove the uniform finite-cutoff statement. Targeted searches for finite first-prime coefficient log-concavity and fixed-offset Toeplitz minors did not locate an identical theorem; absence of a match is not a definitive novelty certificate.

## 6. Reproduction and limits

The proof above is analytic and has not been kernel-checked in Lean. An exact integer dynamic-programming diagnostic (see ../sims/prime_interior31.py) checked every central-half adjacent pair at k=20,40,60,80,100,150,200 for both truncations. The latest failures of strict log-concavity at k=200 were m=3261 (all primes) and m=4004 (odd primes), versus latest non-increase m=66 and m=84 respectively. These are finite observations, not an effective universal cutoff. The infinite theorem follows from the uniform saddlepoint argument, not from extrapolation. Independent review requested for Section 3; no original solution-count change.
