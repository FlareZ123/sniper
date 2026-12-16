# Large-z Gaussian-restoration theorem: a sharp limiting variance and genuine reentry above the raw level

Agent 71, 2026-12-04, Director issue #1169. Analytic companion to [critical smoothing and the inverse-mass gate](critical-smoothing-agent71.md). Independent review and external priority pending. The theorem proves disconnectedness for arbitrarily small *additional* Gaussian smoothing; it does not prove or disprove connectedness exactly at the raw variance.

## 1. Statement

Fix q>1, p=1/q, rho>-1, and M>0 (physical M=1/K >= 1/(1+rho)). Use
\[
h_0=M,\qquad h_n(z)=\prod_{j=1}^{n-1}(z+q^n+\rho q^j)\quad(n\ge1).
\]
Thus h_n=q^{n(n-1)}L_n in the previous notation. At extra variance delta define
\[
m_n(\delta,z)=\exp(\delta n(n-1)/2)h_n(z).
\]
The remaining variance in the previous notation is tau=2 log q+delta. Let tau_1(z) be the critical remaining variance of the once-shifted Stieltjes law and tau_0(z;M) that of the full law.

**Theorem.**
1. For every fixed delta>0, all sufficiently large z give a Stieltjes moment sequence m_n(delta,z); in fact both diagonal-normalized Hankels are coercive, and every positive shift is simultaneously coercive with a uniform lower bound independent of z and shift. The assertion holds uniformly on compact q,rho ranges (q bounded away from 1, rho>-1), and uniformly over M bounded below by any positive constant. In particular it holds for all physical M at fixed q,rho.
2. Both tau_1(z) and tau_0(z;M) tend to 2 log q **from strictly above** as z tends to infinity. Moreover, writing Delta_j=tau_j-2 log q, for every epsilon>0,
\[
z^\epsilon\Delta_1(z)\longrightarrow+\infty,\qquad
\Delta_0(z;M)\ge\Delta_1(z).
\]
Thus the positive excess converges to zero more slowly than every inverse power of z.
3. For each fixed physical q,rho,M there exists delta_0>0 such that for every 0<delta<delta_0 the full positivity set of z>=0 at extra variance delta has at least two connected components: one contains z=0, another contains an entire final ray. The once-shifted law has the same disconnectedness property. These are genuine reentries of the *infinite* Stieltjes positivity sets, arbitrarily close above the raw variance. In contrast, the raw variance excludes all sufficiently large z.

This identifies 2 log q as the exact asymptotic critical variance, and is a stronger obstruction to a smoothing-based monotonicity proof than the single finite-z example in the companion note. [Subsequent quantitative theorem](quantitative-large-z-restoration-agent71.md) strengthens this to a/log z < Delta_1<=Delta_0<=C/log log z. The [sharp logarithmic order theorem](sharp-log-large-z-restoration-agent71.md) now gives the matching upper O(1/log z); sharp leading constants remain open.

## 2. Uniform all-order positivity after any fixed extra Gaussian smoothing

Put d=log q and, for n>=1,
\[
t_n=q^n/z,\quad F_z(n)=(n-1)\log(z+q^n),\quad
R_n(z)=\prod_{k=1}^{n-1}(1+\rho p^k\,t_n/(1+t_n)).
\]
Then h_n=exp(F_z(n))R_n. Uniformly in n,z, R_n is bounded above and below by positive constants depending only on compact q,rho ranges. This follows by summing the logarithms using the geometric series and the uniform positive lower bound of 1+rho p^k a for a in [0,1]. For any fixed compact range of q,rho, if n→infinity and t_n→infinity then R_n→lambda_rho=prod_(k>=1)(1+rho p^k), and if t_n→0 then R_n→1 (also for bounded n). These statements follow by dominated convergence of the summable logarithms.

For s>=1, use diagonal-normalized correlations
\[
A_s(i,j)=\frac{m_{s+i+j}}{\sqrt{m_{s+2i}m_{s+2j}}}
=e^{-\delta(i-j)^2/2}
 \exp(F_z(s+i+j)-[F_z(s+2i)+F_z(s+2j)]/2)
 \frac{R_{s+i+j}}{\sqrt{R_{s+2i}R_{s+2j}}}.
\]
On real x>=1, with t=q^x/z,
\[
F_z''(x)=2d\,t/(1+t)+(x-1)d^2 t/(1+t)^2\ge0.
\]
Thus, uniformly in s>=1 and all i,j, |A_s(i,j)|<=C e^{-delta(i-j)^2/2}. This is the row-summable envelope needed to control the entire infinite operator, including the moving crossover at n approximately log_q z.

### Local block limits

Fix a positive integer ell. Consider an arbitrary sequence z→infinity, arbitrary shifts s>=1, and arbitrary starting rows i0>=0. Let N=s+2i0, and let the local indices i,j range from 0 to ell-1. After passage to a subsequence, q,rho converge if varying over compact ranges. Denote by G_delta the Gaussian Toeplitz matrix with entries exp(-delta(i-j)^2/2). Its infinite operator lower bound g_delta>0 follows, for example, from the Jacobi factorization in the [companion note](critical-smoothing-agent71.md). Choose g_delta<=1.

There are only the following local-block limits (every sequence has a subsequence in one of these cases).
* If N remains bounded, F_z(N+h)=(N+h-1)log z+o(1) for bounded h, and R tends to 1. The block tends to the ell-section of G_delta.
* If N→infinity but N t_N is bounded, take N t_N→a in [0,infinity). Then t_N→0 and
\[
F_z(N+h)-(N+h-1)\log z \to a q^h
\]
for each fixed h. Indeed log(1+t_N q^h)=t_N q^h+O(t_N^2) and N t_N^2→0. The R ratios tend to 1. The block limit is
\[
G_\delta(i,j)\exp[-a(q^i-q^j)^2/2].
\]
The second matrix is a PSD Gaussian kernel on real points with diagonal 1, also at a=0. By the Schur product theorem the block is >=g_delta I.
* If N→infinity but N/t_N is bounded, take N/t_N→b. Then t_N→infinity. Write F_z(n)=d n(n-1)+(n-1)log(1+1/t_n); exactly the same argument gives the block limit
\[
G_\delta(i,j)e^{-d(i-j)^2}\exp[-b(p^i-p^j)^2/2].
\]
Both additional factors are PSD with diagonal 1, so again the bound is g_delta I.
* Otherwise, pass to a subsequence with N t_N→infinity and N/t_N→infinity. Then N t_N/(1+t_N)^2→infinity, and the same is true uniformly for x in [N,N+2ell], since multiplication of t_N by q^h over a fixed interval is bounded above and below. Hence the lower bound for F_z'' over the local block tends to infinity. Every off-diagonal convexity deficit tends to minus infinity (the deficit is at most -(i-j)^2 min F_z''/2), while the R ratio is bounded. The block tends to I, also >=g_delta I.

Therefore, for sufficiently large z, **every** consecutive ell-section of every A_s, s>=1, has lower bound (g_delta/2)I. Otherwise a contradicting sequence of positions and parameters would have one of the block limits just proved. This argument is uniform in compact q,rho ranges and does not assume bounded shift.

### Infinite localization

For ell>=1 let A_s^[ell] have entries (1-|i-j|/ell)_+ A_s(i,j). It is the average, with weight 1/ell, of all consecutive ell-window compressions on the half-line, allowing truncated windows at its beginning. On finitely supported vectors this identity is immediate: a pair of indices belongs to exactly max(ell-|i-j|,0) windows, and each individual index belongs to ell windows. Every truncated initial compression is a principal section of the first full window. Thus the local lower bound gives A_s^[ell]>=(g_delta/2)I. Uniformly in z and s,
\[
\|A_s-A_s^{[\ell]}\|\le
C\sum_{k\in\mathbb Z}\min(1,|k|/\ell)e^{-\delta k^2/2},
\]
by the Schur row/column test. This tends to zero as ell→infinity. First choose ell large enough that the error is <g_delta/4; then choose z large enough for the local-block statement at that fixed ell. It follows that every A_s, s>=1, is >=g_delta/4 I, uniformly.

For s=0, its tail with i,j>=1 is exactly A_2. Its zero row off-diagonal entries obey
\[
|A_0(0,j)|=e^{-\delta j^2/2}\frac{h_j}{\sqrt{M h_{2j}}}
\le C M^{-1/2} z^{-1/2}e^{-\delta j^2/2}\quad(j\ge1),
\]
since (z+q^j)^(2j-2)/(z+q^(2j))^(2j-1)<=1/z and the R ratio is uniformly bounded. The squared row norm tends to zero uniformly for M bounded below. Together with A_0(0,0)=1 this yields A_0>=g_delta/8 I for sufficiently large z. The infinite Stieltjes criterion (positivity of the two moment Hankels of shifts 0 and 1) proves assertion 1. All estimates are analytic; there is no truncation-dependent positivity assumption or numerical inference.

## 3. Negative finite witnesses and the lower convergence scale

Fix any shift s>=1. For each fixed positive n, as z→infinity,
\[
z^{1-n}h_n(z)=1+\frac{a_n}{z}+O(z^{-2}),\qquad
a_n=q^n(n-1+c)-cq,\quad c=\rho/(q-1).
\]
This follows by expanding the finite product. On a fixed finite block, rescaling the rows and columns by powers of z and a common positive constant gives the entries
\[
e^{\delta(s+i+j)(s+i+j-1)/2}
    (1+z^{-1}a_{s+i+j}+O(z^{-2})).
\]

Let k>=0 be any integer and choose a real vector v supported on i=0,...,k+2 such that
\[
\sum_i i^j v_i=0\quad(0\le j\le k),\qquad
\sum_i q^i v_i=1,\qquad
\sum_i i q^i v_i=-(s+c)/2.
\]
Such a vector is explicit: take V(X)=sum_i v_i X^i=(X-1)^(k+1)(A+B X). The first k+1 constraints hold automatically, and the last two are V(q)=1 and q V'(q)=-(s+c)/2. Since q>1 these two equations determine A,B uniquely (first determine A+Bq and then B from the derivative). On this vector
\[
\sum_{i,j}v_i v_j a_{s+i+j}
=q^s[(s-1+c)V(q)^2+2V(q)qV'(q)]=-q^s<0.
\]
At delta=0 this proves permanent failure of the fixed shifted Hankel for all sufficiently large z, even with k=0 (three rows). For small nonnegative delta the purely Gaussian baseline quadratic is O(delta^(k+1)): the coefficient of delta^l, l<=k, is a polynomial in i,j of total degree <=2l, so in every monomial at least one exponent is <=k, and the corresponding v sum vanishes. The perturbing quadratic of order 1/z is -q^s/z+O(delta/z), and the rest is O(z^-2) for bounded delta. Thus
\[
Q(v)\le C_k\delta^{k+1}-q^s/z+O(\delta/z+z^{-2}).
\]
For a sufficiently small fixed b_k>0 and sufficiently large z, Q(v)<0 whenever 0<=delta<=b_k z^(-1/(k+1)). This gives
\[
\tau_1(z)-2\log q>b_k z^{-1/(k+1)}
\]
by taking s=1 and using upward closure of the Stieltjes variances. It holds for every k. For arbitrary epsilon>0 take k+1>1/epsilon; multiplication by z^epsilon yields divergence. Constants can also be chosen uniformly on compact q,rho ranges, since the finite vector coefficients depend continuously on q,rho and q stays away from 1.

Assertion 1 gives limsup tau_0<=2 log q, whereas the fixed witnesses give tau_0>=tau_1>2 log q for large z. This proves assertion 2, including the approach from above. This also supplies a direct three-row proof of eventual raw failure (consistent with the existing all-minor large-z obstruction).

## 4. Reentry arbitrarily close above the raw variance

At z=0 the raw law for every physical M is Stieltjes by the established [mixed positive-law theorem](mixed-positive-law-agent23.md) and its independent reviews. Any additional Gaussian variance preserves positivity. Fix z_b sufficiently large that the raw B1 has a strict finite negative witness from section 3. By finite-dimensional continuity the same witness remains strictly negative at z_b for all 0<delta<delta_0, for some delta_0>0. For every such fixed delta, section 2 supplies a final ray z>=Z(delta) of coercive full positivity. We may increase Z(delta) past z_b. Hence the positive region contains 0 and the final ray, but excludes z_b and an open neighborhood of it. These lie in at least two distinct connected components. The same proof applies to the shifted law, since the witness is in shift 1 and both shifts 1,2 are coercive on the final ray.

This shows that the raw frontier problem is sharply sensitive to the variance parameter: positivity sets change from bounded at the raw level to unbounded and disconnected at arbitrarily close larger levels. In particular, a proof of raw connectedness cannot establish it by a neighborhood-uniform assertion in the Gaussian variance. Nothing here proves raw reentry or increments the original solved-problem count. The next sharp questions are the asymptotic excess variance and an argument exploiting the exact raw level.
