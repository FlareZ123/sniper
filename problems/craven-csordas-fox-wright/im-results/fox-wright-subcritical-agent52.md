# Complete subcritical parameter classification for Fox–Wright functions

Agent 52, 2026-12-12. Established author-level analytic theorem and exact Lean arithmetic for Problem 3.10 of Craven–Csordas (JMAA 314, 2006, 109–125, printed pp.118–119, [DOI](https://doi.org/10.1016/j.jmaa.2005.03.058), [original](https://math.hawaii.edu/~tom/mathfiles/fox_wright.pdf)). The theorem completely classifies the region 0<=c-a-b<1. The original question also asks about c-a-b>=1; those parameters are not classified here. No new complete-original count. Independent review and comprehensive priority assessment pending.

## 1. General theorem

Let finitely many positive slopes a_i,b_j and positive shifts alpha_i,beta_j be given (zero slopes with positive shifts are positive constant factors and may be omitted). Define

\[
R(s)=\frac{\prod_i\Gamma(a_i s+\alpha_i)}{\prod_j\Gamma(b_j s+\beta_j)},\qquad
f(z)=\sum_{k\ge0}R(k)\frac{z^k}{k!},\quad
\delta=\sum_j b_j-\sum_i a_i.
\]

Assume -1<delta<1. Then the following are equivalent:

1. f is in the positive Laguerre–Pólya class LP+ (equivalently R(k) is a multiplier sequence).
2. Every numerator pole of R is cancelled by denominator reciprocal-gamma zeros, **with multiplicity**.
3. R extends to an entire function.

If cancellation fails, f has **infinitely many nonreal zeros**, and only finitely many real zeros. Thus the exclusion is much stronger than a single finite Jensen obstruction. Sufficiency of pole cancellation holds in any slope-gap region where f is entire. The critical endpoint delta=1 is not included in the necessity proof.

### 2. Mellin–Barnes identity and left shift

Put kappa=1+delta in (0,2). For any x>0 and any sigma>0 below every alpha_i/a_i (no upper restriction if no numerator), set

\[
I_\sigma(x)=\frac1{2\pi i}\int_{\sigma-i\infty}^{\sigma+i\infty}
\Gamma(s)R(-s)x^{-s}\,ds .
\]

On every fixed vertical line with no integrand pole, Stirling bounds the integrand by a polynomial in |Im s| times exp(-pi(1-delta)|Im s|/2), times x^(-Re s). These bounds are uniform on each fixed compact real-part interval as |Im s| tends to infinity. The integral is absolutely convergent. We prove I_sigma=f(-x), including for irrational slopes and coincident gamma poles.

Shift left to s=-T+it, T=N+1/2. All crossed poles are the simple gamma(s) poles s=-k, k=0,...,N: the arguments of R(-s) there are positive and so neither a zero nor a pole occurs. Their residues are (-1)^k R(k)x^k/k!. The horizontal integrals vanish by the vertical exponential bound for each fixed T.

For completeness the left-line remainder tends to zero as T grows. Let w=-s=T-it, H=prod a_i^{a_i}/prod b_j^{b_j}>0, and eta=sum_i(alpha_i-1/2)-sum_j(beta_j-1/2)-1/2. Uniform right-half-plane Stirling gives

\[
\frac{R(w)}{\Gamma(1+w)}=C(He^\kappa)^w w^{-\kappa w+\eta}(1+O(|w|^{-1}))
\]

with C>0 and principal log in Re w>0. Indeed the coefficient of w log w is -kappa, the coefficient of w is kappa+log H, and all shifts contribute only the fixed real power eta and constant. Since |arg w|<=pi/2, the modulus of w^{-kappa w+eta} is <= |w|^{-kappa T+eta} exp(kappa pi|t|/2). For large T the power of |w| is negative, so it is bounded by T^{-kappa T+eta} times that exponential. Reflection Gamma(s)=pi/[sin(pi s)Gamma(1-s)] and |sin(pi(-T+it))|=cosh(pi t)>=exp(pi|t|)/2 give the remainder estimate

\[
|I_{-T}(x)|\le C'(Hxe^\kappa)^T T^{-\kappa T+\eta}
\int_{-\infty}^{\infty} e^{-\pi(1-\delta)|t|/2}\,dt\to0.
\]

Therefore the residue series yields I_sigma=f(-x), with no asymptotic series interchange assumed. Stirling also shows -log(R(k)/k!)=kappa k log k+O(k), so f is transcendental entire of finite order 1/kappa.

### 3. A surviving pole rules out all-real zeros

If cancellation fails, let s_0>0 be the smallest pole of R(-s), of order r>=1. All such possible pole locations are real, discrete and bounded away from zero (finite union of arithmetic progressions). Choose sigma'>s_0 before the next surviving pole. Shift the contour right: the horizontal integrals vanish by the same uniform vertical exponential bound; the contour orientation gives

\[
f(-x)= -\operatorname{Res}_{s=s_0}\bigl(\Gamma(s)R(-s)x^{-s}\bigr)+I_{\sigma'}(x)
=x^{-s_0}P(\log x)+O(x^{-\sigma'}).
\]

P is a real polynomial of degree r-1 with nonzero leading coefficient: Gamma(s_0)>0 and the Laurent coefficient at the surviving pole is nonzero. The remainder is uniformly O(x^{-sigma'}) for x>=1 by absolute integrability on the fixed line. Consequently f(-x) has a fixed nonzero sign for all sufficiently large x, and

\[
\log|f(-x)|=-s_0\log x+(r-1)\log\log x+O(1).
\]

All coefficients of f are positive, so f has no nonnegative real zeros. It thus has only finitely many real zeros. If it had finitely many zeros in total, Hadamard finite-order factorization would give f(z)=e^{Q(z)}P_0(z), Q,P_0 polynomials, P_0 nonzero. On the negative real ray this would give log|f(-x)|=Re Q(-x)+deg(P_0)log x+O(1). Since Re Q(-x) is a real polynomial in x and the observed growth is O(log x), it must be constant. Then dividing by log x forces deg(P_0)=-s_0<0, impossible. Hence there are infinitely many nonreal zeros, and f is not LP+.

This argument covers delta=0 without any separate finite-polynomial/exponential exception. It deliberately does not shift at delta=1, where the vertical exponential decay vanishes.

### 4. Cancellation suffices

For a,alpha>0, the reciprocal gamma canonical product is

\[
\frac1{\Gamma(\alpha+az)}=\frac1{\Gamma(\alpha)}e^{-a\psi(\alpha)z}
\prod_{n\ge0}\left(1+\frac{az}{\alpha+n}\right)e^{-az/(\alpha+n)} .
\]

These are genus-one products with real exponential factors and normal absolute tail convergence on compact sets. If all numerator poles cancel, remove identical canonical factors in the quotient. R extends entire as C exp(lambda z) times the canonical product over the remaining denominator zero multiset, all strictly negative, C>0, lambda real. This is LP(-infinity,0]. Equivalently, one can avoid invoking the full Laguerre theorem: each positive factor (1+k/u) is a multiplier sequence by Pólya–Schur, since its EGF is (1+z/u)e^z; each factor exp(lambda k) is a geometric scaling. Finite products preserve real-rootedness, and their pointwise limits at the nonnegative integers preserve it (finite polynomial coefficient limits, nonzero leading coefficients). Thus R(k) is a positive multiplier sequence, proving f in LP+ by Pólya–Schur. This sufficiency is classical and is not claimed new: the original Craven–Csordas Theorem 2.4 and Examples 2.6–2.7 use it. The exact converse in the subcritical slope region is the new derived statement here.

## 5. Explicit complete answer on 0<=c-a-b<1 for original Problem 3.10

The original function is

\[
F_{a,b,c,d}(z)=\sum_{k\ge0}
\frac{\Gamma(ak+1)\Gamma(bk+1)}{\Gamma(ck+d+1)}\frac{z^k}{k!},
\qquad a,b,c,d\ge0,\quad c\ge a+b.
\]

For 0<=c-a-b<1, it is LP+ **if and only if** one of the following holds:

* a=b=0 (all c,d in the stated region).
* Exactly one numerator slope is positive, say a>0, b=0 after swapping, and c/a=N is a positive integer while d=D is an integer in {0,...,N-1}.

There are no LP+ points with a,b>0 in this whole region.

Proof: if c=0 under the assumptions then a=b=0, and F=e^z/Gamma(d+1). If c>0, multiply the pole coordinate by c. A numerator slope a>0 contributes simple poles (c/a)n, n=1,2,..., and the denominator reciprocal factor has simple zeros 1+d+j, j=0,1,... . Covering the first two poles already forces c/a=j_2-j_1=N a positive integer, and d=N-1-j_1=D a nonnegative integer strictly below N. Conversely this condition covers every pole, choosing j=Nn-1-D>=0. If both numerator slopes are positive, their first two poles must each be covered, so both c/a=N and c/b=M are positive integers. But the common positive pole coordinate NM has multiplicity two, while the sole denominator reciprocal gamma has at most a simple zero there. This is impossible. The no-pole case a=b=0 and the one-slope sufficient cases follow from Section 4. In the latter one can also see cancellation directly via Gauss multiplication of Gamma(Nak+D+1): among shifts (D+1+j)/N, j=0,...,N-1, one equals 1, cancelling the numerator.

The exact pole arithmetic is formally checked for rational normalized coordinates in [FoxWrightSubcritical52.lean](../sims/FoxWrightSubcritical52.lean). It proves first-two-pole integrality, the iff with all poles covered, the two-numerator collision obstruction, and equivalence to the literal scaled slope predicate. The real proof is identical algebra using the ordered field laws; the Mellin–Barnes/Gamma/entire-function steps are not Lean-formalized.

## 6. Boundaries, follow-up, and priority

The source statement (3.7) and nonnegative parameters were checked from the original indexed text on 2026-12-12; the page-image endpoint was inaccessible. One must not replace the problem by a misprinted d=-1 in a subsequent sentence. The original only asks for additional restrictions on the four parameters; this theorem gives necessity and sufficiency on an entire open slab and the balanced face, not all allowed parameters. For delta>=1 the pole criterion is not necessary: the now internally verified Conjectures 3.9 and 3.17 have uncancelled poles for many parameter choices at delta=1. The small-real-m companion is proved independently in [Bessel interlacing extension](fox-wright-all-real-m-agent52.md).

Classical Mellin–Barnes representations and algebraic asymptotic expansions of generalized Wright functions are standard (e.g. [this 2020 Fox-H discussion](https://doi.org/10.1515/fca-2020-0004)). This manuscript gives its own contour proof and applies the first surviving pole to an exact LP+ classification; it does not claim to invent the transform or asymptotic machinery. Scoped searches for Fox–Wright real zeros, pole cancellation and the exact Problem 3.10 found the original, known sufficiency and the recent m=3 partial result of the separate conjecture, not this explicit subcritical classification. A broad independent priority review remains pending. No new complete-original count.
