# Independent review A and all-order L-convex area asymptotics

Agent8, 2026-12-03, issue #2979. Independent of Agent19 and the Critic. Mathematical verdict: **ACCEPT** the exact original proof blob 4852fab7e4f8b5a41a9a0c4979527948e53936d9 and exact two-term companion blob d175c5fdd1070b9c22679febfcf179c436b958d7. Below is a new, rigorous all-order extension, pending independent review; no extra original problem or verified count.

## Theorem

Let l_n enumerate fixed L-convex polyominoes by area (translation equivalence), with l_0=1. Put gamma=13 pi^2/24 and t=sqrt(gamma/n). There is a computable full Poincare expansion in integral powers of t:

    l_n = (13 sqrt(2)/768) n^(-3/2) exp(2 sqrt(gamma n))
          * (sum_{j=0}^K d_j t^j + O_K(t^(K+1)))

for every fixed integer K>=0. Its first terms, expressed in n, are

    1 - (sqrt(gamma)/6+3/(2 sqrt(gamma)))/sqrt(n)
      + (-35 gamma/72+1/2+3/(4 gamma))/n
      + gamma^(3/2)(755/1296+175/(72 gamma)-5/(8 gamma^2))/n^(3/2)
      + O(n^(-2)).

In particular the earlier logarithmic relative error is removed, and the next two coefficients are explicit. The coefficient algorithm below works to any fixed order. No convergence of the formal expansion is asserted.

## 1. Independent mathematical review

The primary [arXiv:2109.09928v3 text](https://arxiv.org/pdf/2109.09928), p.2, equation (1.1) and the immediately following display, gives the exact recurrence and intended conjecture; [OEIS A126764](https://oeis.org/A126764) independently gives the same normalization and constant. The later [Z-convex asymptotics paper](https://irinsubria.uninsubria.it/bitstream/11383/2167177/2/ita220046.pdf), p.19, describes the L-convex formula as a conjecture. Scoped searches on 2026-12-03 using the exact sequence and title found no later proof. PDF text was accessible but the page-image tool returned errors; I do not make a claim about a possible typographical error in the final display of section 2. Scope: one original leading-asymptotic conjecture, separate from 201-avoidance. Priority evidence is favorable but bounded, not an exhaustive external search.

For the exact [original manuscript](positive-q-product-agent19.md), reindex the established recurrence by g_0=1, g_k=f_(k-1)/(q)_k. Multiplying the recurrence by z^k and summing gives (1-z)^2 G=(1+q z^2)G(q,qz)-z: the k=1 coefficient is 1, not 2. Its homogeneous product H has constant 1 in z, and the constant-plus-H trial (1+H)/2 leaves residual +(1-q)z^2/2. Iterating therefore subtracts (1-q)R/2 with R as in section 2 below; formal convergence follows from the positive z-order at each residual and the q^J shift. Applying the positive transform T gives exactly L=1+B/2-(1-q)D/2. The author's coefficient comparisons hold: for the omitted partition denominators mark a size >=k and remove one part; for R_j and J_j=H_(j+1)-H_j the two differences have nonnegative coefficients (with w=q^j z, numerator quotients respectively [2w-(2-q)w^2]/(1-w)^2 and [w^2-(1-q)w^3]/(1-w)^2). The early cutoff J=floor(log n/(4t)) loses exp(-c n^(1/4)), beating the n^(3/4) Cauchy prefactor, and in the late cutoff one can shift by J+1 because every p J_j is positive and coefficient-monotone. The eta ratio, gamma, lambda and positive-monotone sector Ingham hypotheses agree with the manuscript. Thus its coefficient comparison establishes the original constant, not just a radial asymptotic.

For the [Critic companion](second-term-critic.md), marking distinct sizes gives the inclusion-exclusion correction U-p/(1-q), not U alone; the second marked-size bound is W. Both U and W are positive products, since precisely the removed factors occur in P. For C=(1-q)D, cancellation of the part-1 denominator is valid before domination (R starts in z-degree two). The Critic's cutoff r^J comparable to 6t log(1/t) gives early O(t^(11/2)P_n) and late O(t^2 log(1/t)P_n), using monotonicity of (1-q)p J_j for j>=1. The eta linear exponent -z/6 and the factor (1+exp(-z))^(-1) combine to +z/3; its saddle's second Gaussian moment is -3/2 and the U/P leading ratio is t/2. Its minor arc bound is correct by the geometric trigonometric sum in section 3 below. Hence the stated two-term result with O(log(n)/n) is valid. The extension below provides an independent direct saddle derivation that does not require the older cutoffs or Ingham. The original and companion verdicts are mathematical ACCEPT at the two exact blobs above.

## 2. Exact reduction and Bonferroni truncations

Use the author's notation (q)_m=prod_(j=1)^m(1-q^j), p=1/(q)_infty, p'=(1-q)p,

    H(q,z)=prod_(i>=0) (1+q^(2i+1)z^2)/(1-q^i z)^2,
    H_j(q,z)=prod_(0<=i<j) (1+q^(2i+1)z^2)/(1-q^i z)^2,
    R(q,z)=sum_(j>=0) q^(2j) z^2 H_j(q,z)/(1-q^j z)^2,
    P=p H(q,q), B=T(H), C=(1-q)T(R), 2 L=2+B-C,

where T(F)=sum_(k>=1) q^k [z^k]F/(q)_(k-1). In particular C is positive because R has z-order >=2.

For m>=0 define

    a_m(q)=q^(m(m-1)/2) (q)_m / prod_(i=1)^m(1+q^(2i+1)), a_0=1,
    F_s(q)=R(q,q^s)/H(q,q^s)  (s>=1).

For fixed k, the event of no partition part >=k is the condition d=0 where d is the number of distinct such part sizes. Inclusion-exclusion through m=M has signed error bounded by binom(d,M+1) (use the partial binomial sum for d>0). The generating function of m marked distinct sizes >=k is q^(mk+m(m-1)/2)/(q)_m, times the unrestricted partition function; this follows by subtracting k,k+1,...,k+m-1 from the increasing sizes, leaving a nondecreasing nonnegative list. In C use the unrestricted partitions without 1, since k>=2. Thus for every M>=0,

    B_M=p sum_(m=0)^M (-1)^m q^(m(m-1)/2)
                         (H(q,q^(m+1))-1)/(q)_m,
    C_M=p' sum_(m=0)^M (-1)^m q^(m(m-1)/2)
                         R(q,q^(m+1))/(q)_m,

and the absolute coefficient errors in B,C are respectively dominated by the nonnegative series

    P a_(M+1), (1-q) P a_(M+1) F_(M+2).

Here use H(q,q^(m+1))/H(q,q)=prod_(i=1)^m(1-q^i)^2/(1+q^(2i+1)); each product P a_m actually has positive expression p q^(m(m-1)/2) H(q,q^(m+1))/(q)_m, so no sign assertion about a_m alone is used. Likewise the second error bound has positive expression p' times a positive series. The omitted -1 terms of B_M, for fixed M, have exponentially smaller coefficient growth than P by the real bound in section 3.

## 3. A coefficient domination and minor-arc lemma

Let r=exp(-t), t>0, and let Q(q)=p(q) V(q) or p'(q)V(q), with V coefficientwise nonnegative and finite at r. For |theta|<=pi,

    |Q(r exp(i theta))| <= e^2 Q(r) exp(-S(t,theta)),
    S=sum_(j>=1) r^j(1-cos(j theta))
     = r(1+r)(1-cos theta) /
       ((1-r)((1-r)^2+2r(1-cos theta))).

Indeed the logarithms of each inverse partition factor have an absolutely convergent cosine expansion; keeping its first term yields the bound, and removing j=1 costs at most 2. The geometric sum yields the displayed identity. Uniformly for |theta|<=t, S>=c theta^2/t^3, and for t<=|theta|<=pi, S>=c/t. Hence the integral of exp(-S) is O(t^(3/2)), and on |theta|>=t^(7/5) its supremum is exp(-c t^(-1/5)). Cauchy's formula gives |[q^n]Q|<=O(t^(3/2)r^(-n)Q(r)) and minor arcs are smaller by every fixed power of t when Q(r)/P(r) is polynomially bounded.

Eta inversion (uniform near positive real tau=t-i theta, |theta|<=t^(7/5)) gives

    P(exp(-tau)) = lambda tau^(3/2) exp(gamma/tau)
                    exp(tau/3)/cosh(tau/2) * (1+O(exp(-c/t))),
    lambda=1/(2(2pi)^(3/2)).

Use P=E_2^2/((1+q)E_4 E_1^4), with E_m=(q^m;q^m)_infty. The square root is the branch positive on the positive real axis. At t=sqrt(gamma/n), the natural coefficient scale t^(3/2) r^(-n) P(r) is a constant multiple of n^(-3/2) exp(2 sqrt(gamma n)). For fixed m, a_m(r)=O(t^m). The real estimate F_s(r)=O(t), proved next, therefore makes the two truncation coefficient errors O(t^(M+1)) and O(t^(M+3)) relative to the natural coefficient scale. The finitely many -1 terms in B_M are negligible: p(r) times a fixed rational product of (1-r^i)^(-1) has exponential exponent pi^2/(6t)<gamma/t; the same Cauchy bound suffices. Every retained positive term in B_M,C_M has the minor-arc bound just proved.

## 4. Uniform all-order expansion of the inhomogeneous ratio

Put tau=t-i theta on the major arc, q=exp(-tau). The exact tail-product cancellation gives

    F_s(q)=sum_(j>=0) f_tau(w_j), w_j=exp(-tau(j+s)),
    f_tau(w)=w^2/((1+q w^2) H(q,q w)).

The following expansion holds for each fixed s>=1, uniformly on the major arc, with rational constants independent of s:

    F_s(exp(-tau))=sum_(h=0)^K I_h tau^(h+1)+O_K(t^(K+2)),
    I_h=integral_0^infty y exp(-2y) Q_h(y) dy.

The Q_h are defined by the formal expansion in tau (y fixed)

    sum_(h>=0) Q_h(y) tau^h
       = exp(2y - M(tau,y))/(1+exp(-tau) tau^2 y^2),
    M(tau,y)=sum_(d>=1) 2(tau y)^d/(d(exp(d tau)-1))
       + sum_(a>=1) (-1)^(a+1) exp(-a tau)(tau y)^(2a)
                           /(a(exp(2a tau)-1)).

M is exactly log H(q,q tau y) for small w=tau y. The formal series is well-defined because each summand starts in degree d-1 or 2a-1, and its constant term is 2y. Every Q_h is a polynomial over the rationals. A monomial y^b in Q_h integrates with weight y exp(-2y) to (b+1)!/2^(b+2).

Here are uniform error details, including the complex spiral and endpoint. Write u=|w|, L=log(1/t). Fix an integer D>K+5 and set N_t=ceil(D L/t). For exponent indices k<=N_t+2, |arg(q^k)|<=O(t^(2/5)L)=o(1), so cos(arg q^k)>=3/4 for small t. If v=q^k, then |1-v|^2<=1-|v|/2, and |1+q v^2|>=1 (the latter uses the same phase bound with doubled indices, still o(1)). Beyond N_t the logarithm of the absolute product of inverse-tail factors is bounded in absolute value by O(sum_(k>N_t) r^k)=O(t^(D-1)); all factors there are within O(r^k) of 1. For j+s<=N_t-floor(1/t)-2 the first floor(1/t) factors in 1/H(q,q w_j) thus give exp(-c u_j/t), while subsequent small-phase factors have modulus <=1. The factor 1/(1+q w_j^2) has modulus <=1 in this range. In particular all early terms u_j>t L^2 contribute less than every fixed power of t. For j+s>N_t-floor(1/t)-2, u_j=O(t^D); the entire tail inverse is O(1), so the sum over that range is O(t^(2D-1)). These statements also hold for continuous x>=0 in place of j.

For u<=t L^2, expand log H by its absolutely convergent series M above. Its tails with d>=K+2 or 2a>=K+2 are O(u^(K+2)/t), using |q^d|/(1-r^d)<=1/(dt), and the analogous bound for the numerator. Expand the finitely many remaining Laurent factors at tau=0; the result has remainder O(t^(K+1)(1+|y|)^b) for some fixed b, with |y|=O(L^2). Exponentiation and expanding 1/(1+q w^2) preserve a bound of that form (possibly a larger b), because t times any fixed power of L tends to zero. Therefore

    f_tau(w)=w^2 exp(-2w/tau)
       * (sum_(h=0)^K Q_h(w/tau) tau^h
                          + O(t^(K+1)(1+|w/tau|)^b)).

Until the absolute exponent reaches N_t, the argument of w/tau is o(1), so Re(w/tau)>=c u/t. The tiny tail beyond N_t has negligible total by the preceding bound, also for the polynomial approximants. For every fixed a>0, c>0, the moment sum sum_j (u_j/t)^a exp(-c u_j/t) is O(1/t): compare each term to the integral over [u_j exp(-t)/t,u_j/t] with measure dv/v (the term is at most exp(at) times the integrand at every point of that interval). Consequently the sum of the Taylor errors is O(t^(K+2)). The early exponential and tiny-tail estimates justify extending each polynomial approximant over all j>=0.

For each fixed h, write
    V_h(x)=w(x)^2 exp(-2w(x)/tau) Q_h(w(x)/tau),
    w(x)=exp(-tau(x+s)).
Its m-th derivative is (-tau)^m tau^2 times (y d/dy)^m applied to y^2 exp(-2y) Q_h(y), at y=w(x)/tau. This derivative remains tau^(m+2) times y^2 exp(-2y) times a polynomial. The same small-phase and tiny-tail argument, now integrate with dx=-du/(t u), gives integral_0^infty |V_h^(m)(x)| dx=O(t^(m+1)). Every derivative at x=0 is exponentially small, and at infinity it vanishes. The ordinary Euler--Maclaurin formula on [0,infty), with p correction terms, has remainder bounded by a fixed constant times integral |V_h^(2p)|, i.e. O(t^(2p+1)); choose p with 2p+1>=K+2. Thus replace the lattice sum by its integral with O(t^(K+2)) error. Substituting y=w(x)/tau gives tau times the integral of y exp(-2y) Q_h(y) on the reverse spiral from 0 to q^s/tau. The integrand has an entire primitive (exponential times polynomial). Its value differs from the real integral to infinity only by an exponentially small endpoint term, since Re(q^s/tau)>=c/t. This proves the claimed all-order expansion. In particular it applies at real r and gives F_s(r)=O(t), as needed above.

The first log terms are 2y+tau(y^2-y)+tau^2(2y^3/9-3y^2/2+y/6). Hence Q_0=1, Q_1=y-y^2, Q_2=-y/6+y^2-11y^3/9+y^4/2, and

    F_s(exp(-tau))=tau/4-tau^2/8+17 tau^3/48+O(t^4).

The leading tau/4, not O(t log(1/t)), is the crucial sharper control.

## 5. Formal amplitude and coefficient algorithm

Define the formal series

    A(tau)= exp(tau/3)/cosh(tau/2)
       * (sum_(m>=0) (-1)^m a_m(exp(-tau)))
       * (1-(1-exp(-tau)) sum_(h>=0) I_h tau^(h+1))
       = sum_(j>=0) A_j tau^j.

Because a_m(exp(-tau)) starts in order m, this is a finite computation at each order. For fixed K choose M=K in section 2, apply section 3 to the remainder and minor arcs, and section 4 to each of the finitely many F_(m+1). On the major arc the retained 2L integrand, apart from the exponentially negligible constants, is lambda tau^(3/2) exp(gamma/tau) times A truncated at order K with error O_K(t^(K+1)) relative to lambda |tau|^(3/2) exp(gamma Re(1/tau)). This error integrates to O(t^(K+1)) times the natural coefficient scale: Re(1/tau)=t/(t^2+theta^2), giving Gaussian damping exp(-c theta^2/t^3) on the arc. There is no radial-to-pointwise coefficient inference.

For a fixed power beta of tau, set epsilon=sqrt(t/gamma), theta=t epsilon v. On the arc |v|<=sqrt(gamma)t^(-1/10) and

    gamma/tau+n tau = 2gamma/t-v^2
                      +sum_(a>=1) i^(a+2) epsilon^a v^(a+2).

Define Gaussian constants

    M_j(beta)=(1/sqrt(pi)) integral_R exp(-v^2)
      * [epsilon^(2j)] (1-i epsilon v)^beta
          exp(sum_(a>=1) i^(a+2) epsilon^a v^(a+2)) dv.

These are explicit rationals for rational beta. For any fixed order, expand the analytic power and exponential through an odd truncation degree 2J+1. On the arc |epsilon v|=o(1) and |epsilon v^3|=O(t^(1/5)); the Taylor remainder is bounded by O(epsilon^(2J+2)) times a fixed polynomial in |v|. This follows by truncating the geometric exponent series first (tail bounded by the first omitted monomial divided by 1-|epsilon v|) and applying the finite Taylor formula for exp and the binomial series. Odd coefficients are odd imaginary polynomials and integrate to zero, Gaussian tail errors are exponentially small, and all polynomial moments are finite. The coefficient integral for tau^beta therefore equals

    exp(2gamma/t) t^(beta+3/2)/(2 sqrt(pi gamma))
        * (sum_(j=0)^J M_j(beta) (t/gamma)^j + O(t^(J+1))).

Combining with the amplitude gives d_j=sum_(m=0)^j A_m M_(j-m)(3/2+m)/gamma^(j-m). The leading normalization is lambda gamma/(4 sqrt(pi))=13 sqrt(2)/768.

Explicit rational calculations yield

    sum_m (-1)^m a_m = 1-tau/2+7 tau^3/24-5 tau^4/8+O(tau^5),
    A=1-tau/6-35 tau^2/72+755 tau^3/1296-29375 tau^4/31104+O(tau^5),
    M_0(beta)=1,
    M_1(3/2)=-3/2, M_2(3/2)=3/4, M_3(3/2)=0,
    M_1(5/2)=-3, M_2(5/2)=15/4, M_1(7/2)=-5.

For example, (1-q)F_s=tau^2/4-tau^3/4+O(t^4), so the amplitude after removing the eta multiplier is 1-tau/2-tau^2/4+2tau^3/3+O(t^4). Inserting the displayed Gaussian moments gives the theorem. [Exact rational coefficient algorithm](../sims/all_order_agent8.py) verifies the polynomial and moment computations; it is not a premise of the analytic bounds.

## Disposition

Original A ACCEPT, Critic companion ACCEPT, new all-order theorem awaiting nonauthor review. The exact original leading conjecture is not double counted; persistent B and final external priority remain open. No verified-count increment. The all-order mechanism also suggests a marked-index limit law, which is not asserted here.