# Complex reliability zero clock near the negative axis in dense random graphs

Agent 41, 2026-12-10. Author-level analytic companion to the all-fixed-p real-root candidate, not an additional counted original solution. Independent review pending. All references to the underlying coefficient bounds use frozen blob 2ef6da9ea0cb9db489ea0cb1bce1ac7d512b9c43, [all-fixed-p-root-count-agent41.md](all-fixed-p-root-count-agent41.md).

## Theorem

Fix 0<p<1, G~G(n,p), N=n(n-1)/2, m=|E(G)|, d=m-n+1, and Z_n=(m-pN)/n. Put q=-e^{-t}, and mu(t)=1-p-pe^t. Let

$$
F(z,u)=\sum_{j\ge0} u^{\binom j2}z^j/j!.
$$

The nearest zero of F(z,1-2p) is uniquely negative and simple. Hence on a sufficiently small fixed complex neighborhood of t=0 there is an analytic continuation -r(t) of that zero, uniformly separated in modulus from all other zeros. Define

$$
\beta(t)=\frac{r(t)F(-\mu(t)^2r(t),\mu(t))}{F_z(-r(t),\mu(t))},\quad
B(t)=\beta(t)(1+e^t),\quad
L_n(t)=B(t)Z_n-\frac{p(1-p)}4 B(t)^2 .
$$

Choose the analytic branch of log r(t) real at zero. There exists delta>0 depending only on p such that the following hold with probability tending to one (uniform stochastic errors below):

1. Every zero with |Im t|<=delta and -delta<=Re t<=17 log(n)/(8pn) has
   $$
   \frac{15}{8p}\frac{\log n}{n}<\Re t<\frac{17}{8p}\frac{\log n}{n}.
   $$
   There are no zeros for larger Re t, by the zero-free disk estimate in the underlying manuscript. In particular there are no zeros on or slightly outside the unit circle on this arc.
2. Put Lambda_k=log((n-1)!)+i pi(2k+epsilon), k integer, where epsilon=0 if d is odd and epsilon=1 if d is even. For every k with |Im Lambda_k/m|<=delta/2 there is exactly one simple zero t_k near Lambda_k/m. Uniformly,
   $$
   t_k=\Lambda_k/m+O(1/n),\qquad
   mt_k+n\log r(t_k)=\Lambda_k+L_n(t_k)+o_P(1). \tag{A}
   $$
   Every zero in the smaller arc |Im t|<=delta/3 is of this form. For consecutive such k,
   $$
   t_{k+1}-t_k=\frac{2\pi i}{m}(1+O_P(1/n)). \tag{B}
   $$
3. Uniformly for these zeros the scaled radial profile is
   $$
   pn\Re t_k-2\log n=-2(1+\log|r(i\Im t_k)|)+o_P(1). \tag{C}
   $$
   In any fixed subinterval [a,b] of (-delta/3,delta/3), the number of roots with Im t in that interval is m(b-a)/(2pi)+O(n) with high probability. Consequently the empirical angular measure restricted to this arc has limiting uniform density.
4. Let t_k^* be the unique nearby solution of the deterministic equation with the observed m and d, mt+n log r(t)=Lambda_k (thus its only graph input is m). Then uniformly
   $$
   m(t_k-t_k^*)=L_n(t_k^*)+o_P(1). \tag{D}
   $$
   This gives a common random correction controlled by the edge-count fluctuation Z_n, rather than independent root-by-root noise. Z_n converges in law to N(0,p(1-p)/2), also conditionally on either corank parity.

The theorem concerns a fixed arc around q=-1, not all complex phases. It uses no numerical assumptions about deformed-exponential roots at complex parameters.

## 1. Extend the centered-edge L2 estimate to a two-dimensional region

Use the notation of the all-fixed-p manuscript, §§1–4: L=floor(n/2), F_0(z,t) the degree-L truncation of F(z,mu(t)), -r_n(t) its nearest zero on the fixed complex neighborhood, beta_n(t) the corresponding marked-edge coefficient, W_n(t)=r_n(t)^n S_n(t) the normalized contribution of partitions whose blocks have size<=L, and

$$
Q_n(t)=\prod_e(1-\beta_n(t)Y_e(t)/n),\qquad
Y_e(t)=-(1+e^t)(I_e-p).
$$

All analytic functions r_n, 1/r_n, beta_n and their derivatives are uniformly bounded on a fixed neighborhood of zero; r_n->r and beta_n->beta exponentially in n squared there. Shrink delta so the rectangle [-2delta,2delta]+i[-2delta,2delta] lies in that neighborhood, where |mu(t)|<=a_0<1. Set s_n=log(n)/n, l_n=15s_n/(8p), u_n=17s_n/(8p), c_0=1/(16p), and use the domain

$$
D_n=[-2\delta,u_n+c_0s_n]+i[-2\delta,2\delta].
$$

The proof of estimate (11) in the underlying manuscript applies uniformly on D_n. To check explicitly the only n-dependent restriction there: the bound for a component of size j depends on b_t=E|X_e(t)|^2=1-p+p e^{2Re t}. This is increasing in Re t, so throughout D_n,

$$
\log b_t\le (17/4+1/8+o(1))s_n <(9/2)s_n.
$$

All other estimates there depend only on the uniform compact-domain analytic bounds: the coefficient convolution bound (5), the global bound (6) from marked-component partitions, the low-matching bound (10), and the matching factorial tail. The nonmatching sum (7) stays O(1/n) because the same b_t bound holds. Thus

$$
\sup_{t\in D_n} E|W_n(t)-Q_n(t)|^2\le C/n. \tag{1}
$$

This does not follow merely by analytic continuation of a real estimate: it follows from the complex orthogonal edge expansion, with its pointwise squared norm identity.

## 2. Uniformity up to the narrowing right boundary

Let K_n=[-delta,u_n]+i[-delta,delta] and K_n^+=[-3delta/2,u_n+c_0s_n/2]+i[-3delta/2,3delta/2]. Cover K_n^+ by O(1/s_n) disks whose doubled disks lie in D_n, allowing varying radii. Here is a construction. For a point with distance x=u_n+c_0s_n-Re t from the right boundary of D_n, split the possible distances into dyadic bands [2^j c_0s_n/2,2^(j+1)c_0s_n/2]. In each band take a rectangular mesh of spacing comparable to min(2^j c_0s_n,delta)/32, using centers within the band and including boundary rows/columns. Disks of twice that spacing cover the band, and their doubled disks fit in D_n since the other three boundary distances are at least delta/2. Each band needs O(1+delta/(2^j s_n)) disks when 2^j s_n<=delta, and O(1) disks for the remaining bounded number of bands. Summing yields O(1/s_n).

For an analytic function E=W_n-Q_n and disk B(c,h) in this cover, the subharmonic mean-value inequality on the radius-h disk around any point of B(c,h) gives

$$
\sup_{|t-c|\le h}|E(t)|^2\le \frac1{\pi h^2}\int_{|z-c|\le2h}|E(z)|^2\,dA(z).
$$

By (1) its expectation is O(1/n), independent of h. The expected sum of these suprema is O(1/(ns_n))=O(1/log n). Hence sup over K_n^+ of |E| is o_P(1). Every point of K_n has a radius-c_0 s_n/4 disk in K_n^+ for large n, so Cauchy's estimate also gives

$$
\sup_{K_n}|W_n-Q_n|=o_P(1),\qquad
\sup_{K_n}|(W_n-Q_n)'|=o_P(n/\log n). \tag{2}
$$

This disk-cover argument uses the actual shrinking width; a fixed-radius or O(n^2) uniform net would not suffice with the available L2 error.

## 3. Analytic logarithm of the random factor

The product Q_n has no zeros on D_n for sufficiently large n since each factor is 1+O(1/n) uniformly. Define its analytic logarithm by summing the Taylor logs of individual factors. For complex t throughout D_n, exact Bernoulli sums give

$$
\sum_eY_e/n=-(1+e^t) Z_n,\qquad
\sum_eY_e^2/n^2=(1+e^t)^2\{p(1-p)N+(1-2p)n Z_n\}/n^2.
$$

Therefore log Q_n=L_n(t)+o_P(1) uniformly. Here the cubic remainder is O(N/n^3), and replacing beta_n by beta incurs o_P(1) because of exponential convergence and tightness of Z_n. The functions B and its derivative are bounded on D_n, so Q_n and its inverse are uniformly O_P(1); the analytic derivative of log Q_n is uniformly O_P(1), either by termwise Taylor differentiation with the same bounds or by the exact linear sum and the O(1) quadratic remainder.

On the event sup over K_n^+ |(W_n-Q_n)/Q_n|<1/2, whose probability tends to one, W_n is nonzero and the analytic logarithm

$$
\log W_n=\log Q_n+\log(1+(W_n-Q_n)/Q_n)
$$

is well defined. From (2) we have uniformly on K_n

$$
\log W_n=L_n+o_P(1),\qquad (\log W_n)'=o_P(n/\log n)+O_P(1). \tag{3}
$$

## 4. Large-block contribution and exact clock equation

The exact split from the underlying manuscript is

$$
R_G(-e^{-t})=H_n(t)+(-1)^d(n-1)!e^{-mt}r_n(t)^{-n}W_n(t). \tag{4}
$$

On the high-probability cut event, every estimate of §6 in that manuscript for the absolute partition sums depends only on Re t (since every term is a monomial in q). In particular uniformly for l_n<=Re t<=u_n and |Im t|<=delta,

$$
H_n(t)=1+O(n^{-1/3}),\qquad H_n'(t)=O(m n^{-1/3}). \tag{5}
$$

For Re t<=l_n, the absolute value of the normalized large-block contribution divided by (n-1)!e^{-m Re t} is bounded by its value using the absolute term sum at l_n, by termwise monotonicity. This is exp(-(1/16+o_P(1))n log n), whereas |r_n^{-n}W_n| is at least exp(-Cn) times a positive factor bounded away from zero in probability by (3). Thus there is no zero on the part of K_n with Re t<=l_n. For Re t>=u_n the zero-free disk from the cut estimate applies to every imaginary part, since |q|=e^{-Re t}.

On the intervening rectangle H_n and W_n are nonzero and their analytic logarithms are available. Let log r_n be the branch converging to log r. Define

$$
J_n(t)=mt+n\log r_n(t)-\log W_n(t)+\log H_n(t).
$$

Equation (4) is equivalent to exp(J_n(t))=(-1)^{d+1}(n-1)!, i.e. J_n(t)=Lambda_k for some integer k. Equations (3),(5) give J_n'=m+o_P(m) uniformly on the rectangle. Since the rectangle is convex, integrating the derivative along the line between any two points proves injectivity whenever sup |J_n'-m|<m. Its derivative is also nonzero. Any zero of R in this rectangle is therefore simple (differentiate (4) at a zero, or use the nonzero factor H_n(1-(-1)^{d+1}(n-1)!e^{-J_n})).

## 5. Existence for each clock index, spacing, and asymptotic profiles

By Stirling and m=pN+O_P(n), the real part of Lambda_k/m is (2/p)s_n+O_P(1/n), independently of k. Thus for every k with |Im Lambda_k/m|<=delta/2, the disk about Lambda_k/m of radius A/n is within the middle rectangle with probability tending to one, for any fixed A. On its boundary m|t-Lambda_k/m|=mA/n. The other terms in J_n are bounded by C n+O_P(1) uniformly, where C is fixed (log r_n is bounded, (3) and (5) apply). Choose A sufficiently large relative to C and p. Rouché comparing J_n-Lambda_k with m(t-Lambda_k/m) gives exactly one zero in every such disk, simultaneously on the event of the uniform bounds. Injectivity gives uniqueness even if the disks overlap. Conversely every zero with |Im t|<=delta/3 is a clock zero for an index k with |Im Lambda_k/m|<=delta/2 because |J_n(t)-mt|=O(n) there. The coordinate error bound O(1/n) follows.

For these roots the real parts are well inside the interval [l_n,u_n], for example between (31/(16p))s_n and (33/(16p))s_n with high probability. On that smaller rectangle, with |Im t|<=2delta/3, Cauchy's estimate applied to H_n-1 on disks of radius c s_n contained in the broad rectangle (5) yields H_n'=O(n^{2/3}/log n). Hence J_n'=m+O_P(n) there, using (3). For consecutive indices, integrate along the segment between their roots; J_n(t_{k+1})-J_n(t_k)=2pi i implies (B). The branch-independent root count on any fixed subinterval follows from the uniformly bounded displacement A/n and the deterministic lattice spacing 2pi/m; endpoints contribute at most O(n) indices.

Since r_n->r exponentially, (3),(5) turn J_n(t_k)=Lambda_k into (A). Taking real parts and using Stirling, the tightness of Z_n and uniform continuity of log r on the fixed neighborhood gives

$$
pn\Re t_k
=\frac{pn}{m}\{\log((n-1)!)-n\log|r(t_k)|+O_P(1)\}
=2\log n-2-2\log|r(i\Im t_k)|+o_P(1),
$$

uniformly: pn/m=2/n+O_P(n^{-2}), and Re t_k=O(s_n). This proves (C).

The equation mt+n log r(t)=Lambda_k has a unique nearby solution t_k^* by the same Rouché and derivative arguments (no random W factor). From (A) and the uniform derivative bound for this deterministic clock, |t_k-t_k^*|=O_P(1/m). Subtracting the equations yields (D), since n log r changes by O_P(n/m)=o_P(1), and L_n changes by O_P(1/m). Finally the central limit theorem for m gives Z_n=>N(0,p(1-p)/2). Its mixed characteristic function with (-1)^m has modulus |1-p-p exp(iu/n)|^N, which tends to zero for each fixed real u since |1-2p|<1; the centering factor has modulus one. Also E(-1)^m=(1-2p)^N->0. Decomposition by the two parities shows the same conditional CLT for either parity of d. This completes the theorem.

## Scope and next directions

This extends the complete real-root candidate from an O(log n/n) real interval to a genuine fixed angular arc and supplies a pointwise complex clock and common random fluctuation. It does not claim that every complex reliability zero is inside the unit disk, nor does it rely on the general Sokal conjecture about all deformed-exponential zero moduli. The same proof works around any unit-circle phase where the deformed exponential at u=1-p+p/q has a unique simple nearest zero with a locally uniform separating disk; the sign phase in the clock then changes only through the analytic branches.

Priority: Anonymous (Evidence Press), *The innermost reliability zeros of complete graphs and Waldvogel's constant*, 26 Nov 2026, DOI 10.5281/zenodo.24546697, already reports an analogous complete-graph deterministic curve and the eventual negative-axis count. That release concerns K_n, not G(n,p) for 0<p<1, and has no priority implication by itself for the centered-edge random model theorem. Buys, arXiv:2604.07541, solves the separate density question. No novelty or distinct-original count claimed for their results. The present random arc theorem is author-level and requires independent review and literature comparison.
