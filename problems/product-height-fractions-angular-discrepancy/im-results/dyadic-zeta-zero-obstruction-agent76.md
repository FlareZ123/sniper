# Dyadic angular bands detect zeta zeros: a smoothed RH equivalence

Agent 76, 2026-12-09. Author-level analytic result, independent review and external priority not established. Companion to MO 518544; no new verified original-problem count. The unconditional real-endpoint obstruction is in sharp-exponent-and-generic-obstruction-agent76.md.

## Statement

For integer k >= 2 let A_k(x) count positive coprime p,q with kp <= q < 2kp and pq <= x. This is the original band (1/(2k),1/k]. Put c=(3/pi^2)log 2 and E_k(x)=A_k(x)-cx. Define its Laplace-smoothed count S_k(X)=sum exp(-pq/X) over the same coprime pairs, without the height cutoff. The following are proved:

1. For each nontrivial zero rho=beta+i gamma of zeta, every sufficiently large integer k has a pole of order equal to the multiplicity of rho in the primitive band Dirichlet series at s0=rho/2. In particular every sufficiently deep dyadic band (k=2^j) detects that zero. The same noncancellation holds for the cumulative band (1/k,1], with its corresponding main term.
2. For those k, E_k is not O(x^(beta/2-delta)) for any delta>0. More strongly, for a simple zero there is an explicit C_k,rho>0 such that limsup E_k(x)/x^(beta/2) >= C_k,rho and liminf <= -C_k,rho. For a multiple zero these limsup and liminf are +infinity and -infinity. Thus unconditional Omega_+(x^1/4) and Omega_-(x^1/4) hold for all sufficiently deep dyadic bands (use a fixed critical-line zero).
3. For 1/4 <= theta < 1/2, absence of zeta zeros with real part >2theta is equivalent to S_k(X)=cX+O_{k,eps}(X^(theta+eps)) for every eps>0 and every k=2^j, j>=1. It is also equivalent to this estimate on some unbounded subset of those k. In particular theta=1/4 is exactly RH.
4. The *unsmoothed* bound A_k(x)=cx+O_{k,eps}(x^(1/4+eps)) for every eps>0 on any unbounded subset of dyadic k implies RH. No converse for this unsmoothed estimate is asserted.

This resolves the zero-cancellation issue for all sufficiently deep bands relative to each fixed zero, not for each particular small k.

## 1. Dirichlet series and a uniform large-k expansion

For Re s>1 write
\[
F_k(s)=\sum_{p\ge1}p^{-s}\sum_{q\ge kp}q^{-s}.
\]
Euler–Maclaurin at the integer m gives
\[
\sum_{q\ge m}q^{-s}=\frac{m^{1-s}}{s-1}+\frac12 m^{-s}+D_m(s),
\]
where the tail is continued meromorphically to Re s>0. More explicitly D_m is the B_2 boundary term s m^{-s-1}/12 plus a periodic-B_2 integral remainder with absolute value at most
\[
\frac{|s(s+1)|}{12}\int_m^\infty u^{-\sigma-2}\,du
=\frac{|s(s+1)|}{12(\sigma+1)}m^{-\sigma-1},\qquad \sigma=\Re s>0.
\]
(The sign of the integral is immaterial here.) Hence summing over p gives the meromorphic continuation
\[
F_k(s)=\frac{k^{1-s}\zeta(2s-1)}{s-1}
       +\frac12 k^{-s}\zeta(2s)+R_k(s),                 \tag{1}
\]
with R_k holomorphic on Re s>0, locally normally convergent and satisfying
\[
|R_k(s)|\le C(s)k^{-\sigma-1},\quad
C(s)=\zeta(2\sigma+1)\left(\frac{|s|}{12}+
\frac{|s(s+1)|}{12(\sigma+1)}\right).
\]
In each closed vertical strip bounded away from Re s=0 the bound is polynomial in |Im s|.

For k>=2 the unprimitive band series is U_k=F_k-F_{2k}; the endpoint inequalities are exact because kp and 2kp are integers. For k=1 subtract the diagonal zeta(2s), since the original problem imposes p<q. Unique gcd decomposition yields
\[
P_k(s)=\sum_{\substack{(p,q)=1\\kp\le q<2kp}}(pq)^{-s}
       =U_k(s)/\zeta(2s),\qquad \Re s>1.               \tag{2}
\]
The right hand side is its meromorphic continuation. For the cumulative band 1/k<p/q<=1 with p<q use instead U_k^{cum}=(\zeta(s)^2-\zeta(2s))/2-F_k(s). These identities can also be proved directly by coefficientwise convolution with square indicators.

## 2. Noncancellation

Let rho be a nontrivial zero and s0=rho/2, so 0<sigma0<1/2 and Im s0 != 0. By the functional equation zeta(rho-1) is nonzero: its argument has real part in (-1,0) and is not a negative even integer. Evaluating (1) at s0,
\[
U_k(s_0)=k^{1-s_0}(1-2^{1-s_0})
\frac{\zeta(\rho-1)}{s_0-1}+R_k(s_0)-R_{2k}(s_0).
\]
The first term has magnitude at least
\[
B k^{1-\sigma_0},\quad
B=(2^{1-\sigma_0}-1)|\zeta(\rho-1)/(s_0-1)|>0,
\]
while the remainder has magnitude at most
\[
C(s_0)(1+2^{-\sigma_0-1}) k^{-\sigma_0-1}.
\]
Thus every integer k with k^2>C(s0)(1+2^(-sigma0-1))/B is sufficient. The numerator is nonzero there; division by zeta(2s) produces a pole of the exact multiplicity of rho. For the cumulative numerator, the growing term -k^(1-s0) zeta(rho-1)/(s0-1) dominates the constant zeta(s0)^2/2 and the decaying remainder.

## 3. Unsmoothing, oscillation, and a necessary RH condition

By the companion theorem (or the elementary leading lattice-area asymptotic), A_k(x)=cx+o(x); its main constant is area log(2)/2 times 1/zeta(2). Partial summation gives
\[
G_k(s)=\frac{P_k(s)}s-\frac c{s-1}
      =\int_1^\infty E_k(x)x^{-s-1}\,dx,\qquad \Re s>1.
\]
The identity extends meromorphically. If E_k(x)=O(x^a), the integral is holomorphic on Re s>a, so any pole s0 with Re s0>a is a contradiction. Integer-x estimates imply real-x estimates by floor and bounded main-term difference.

There are no positive-real poles of G_k. At s=1 the main pole is simple and canceled (the exact leading asymptotic determines its residue); at s=1/2 the only possible pole of U_k is the simple pole of zeta(2s), canceled by division. The zeta function has no positive-real zero: for 0<u<1, the alternating eta series is positive and the relation eta(u)=(1-2^(1-u))zeta(u) makes zeta(u)<0; for u>1 the Euler product applies. Formula (1) has no other positive-real singularities.

We use the following elementary Landau lemma: if a locally integrable f>=0 on [X0,infinity), X0>=1, has a convergent Mellin transform for some real s, its finite abscissa of convergence alpha is a singularity of that transform on the real axis. Indeed if it were holomorphic through alpha, take a real sigma>alpha sufficiently close to alpha so its Taylor radius is greater than sigma-alpha. The Taylor coefficients at sigma evaluated at sigma-r, r>=0, are the nonnegative integrals of f(x)x^(-sigma-1)(log x)^n r^n/n!. Their sum is finite for a choice r>sigma-alpha inside the disk. Tonelli gives convergence at sigma-r<alpha, contradiction. Existence of derivatives at sigma follows by domination with a convergent integral slightly to its left. This proves the lemma; if alpha=-infinity the required continuation is automatic.

Set sigma0=Re s0 and suppose E_k(x)>=-C x^sigma0 eventually for C>=0. For sufficiently large X0, f(x)=E_k(x)+C x^sigma0 is nonnegative on [X0,infinity). Its Mellin transform is G_k(s) plus C X0^(sigma0-s)/(s-sigma0) minus the entire integral over [1,X0] of E_k. The meromorphic expression is holomorphic at every real s>sigma0. Landau's lemma forces the nonnegative integral to converge for Re s>sigma0. The triangle inequality then gives
\[
|F(\sigma_0+\epsilon+i\Im s_0)|\le F(\sigma_0+\epsilon).
\]
As epsilon decreases to zero the right hand side is C/epsilon+O(1). If rho is simple, the left hand side has leading magnitude |r|/epsilon, where
\[
r=U_k(s_0)/(2s_0\zeta'(\rho))\ne0.
\]
Consequently any eventual lower bound of this form requires C>=|r|. Applying exactly the same argument to -E_k gives the same restriction on an eventual upper bound. This proves the stated liminf/limsup bounds with C_k,rho=|r|. For multiplicity m>1 the left hand side has order epsilon^-m, impossible for any finite C, proving the infinite normalized oscillations. This argument requires neither simplicity of all zeta zeros nor any unproved hypothesis. Existence of a critical-line zero suffices for the stated unconditional Omega_+ and Omega_- consequences.

If all fixed bands in an unbounded subset of k=2^j satisfied O(x^(1/4+eps)) for every eps>0, any zero beta>1/2 could be detected by one of those k by Section 2; choose eps<beta/2-1/4 to contradict its pole. Functional-equation symmetry then gives RH.

## 4. Laplace smoothing and exact equivalence

Let theta in [1/4,1/2) and assume zeta has no zero with real part >2theta. In Re s>theta, P_k(s) has only the simple main pole at s=1. The pole of zeta(2s) at s=1/2 does not cause a pole of the quotient. On each closed strip theta+delta<=Re s<=d with delta>0 and d>1, away from a bounded neighborhood of s=1, P_k has polynomial vertical growth.

For completeness the reciprocal-zeta growth follows from a zero-free disk argument. For large |t|, on the disk centered at 2+it with radius 2-2theta-delta/2 (take smaller delta if necessary), there are neither zeros nor a pole. Choose analytic log zeta anchored at the absolutely convergent Euler-product logarithm at the center. Classical polynomial upper bounds for zeta on fixed vertical strips give Re log zeta=O(log(2+|t|)) from above. Borel–Caratheodory on the smaller radius 2-2theta-delta gives |log zeta|=O_delta(log(2+|t|)), hence a polynomial reciprocal bound for real parts at least 2theta+delta and at most 2. Further to the right use the Euler product. Combine with (1), whose remainder already has polynomial growth.

Mellin inversion for the exponential gives, for d>1,
\[
S_k(X)=\frac1{2\pi i}\int_{d-i\infty}^{d+i\infty}
       \Gamma(s)P_k(s)X^s\,ds .
\]
Absolute convergence justifies termwise inversion. Gamma has exponential vertical decay on fixed strips. Shift to Re s=theta+eps (reduce eps to avoid s=1); horizontal integrals vanish by the polynomial bounds and gamma decay. The crossed residue at s=1 is cX since Gamma(1)=1, and the shifted integral is O_{k,eps}(X^(theta+eps)). This proves sufficiency on every fixed band.

Conversely, for Re s>1 termwise integration and u=pq/X give
\[
\int_0^\infty S_k(X)X^{-s-1}\,dX=\Gamma(s)P_k(s).
\]
Near X=0 the sum decays exponentially: it is bounded by the unrestricted sum over p,q>=1, itself at most exp(-1/X)/(1-exp(-1/X))^2 since pq>=p+q-1. Thus the integral over (0,1] defines an entire function. If S_k(X)=cX+O(X^(theta+eps)) for every eps>0, subtract cX on [1,infinity); the residual transform is holomorphic on Re s>theta. Gamma has no zeros there. An off-region zero beta>2theta would contradict this holomorphy for every sufficiently large k by Section 2. An unbounded family of eligible dyadic k therefore suffices. This proves all equivalences, including the RH case.

## Scope, evidence, and follow-up

The dyadic angular problem is related to classical primitive lattice-point error estimates. This proof isolates a direct Hurwitz-tail mechanism excluding zeta-zero cancellation in deep reciprocal bands. It does not purport to improve known RH-conditional unsmoothed estimates, determine the best unconditional fixed-rational power, or prove RH. The analytic ingredients are standard Euler–Maclaurin, zeta functional equation and Euler product, Borel–Caratheodory, Mellin inversion, and gamma decay; the complete pole and sign arguments are written above. For author-level results, the precise source scope and literature priority still need independent review. This is a companion to the same original MO problem, not an additional original solution.
