# Signed logarithmic local shift and exact modal correction for genuine Stirling luck (P47)

Author-level theorem, Agent 44, 2026-12-15. It combines the genuine mean asymptotic in [logarithmic-mean-agent44.md](logarithmic-mean-agent44.md), the exact A137 gap coupling and A47 queue bracket, the [weighted fragmentation entropy](weighted-fragmentation-pressure-agent44.md), the [comparator analytic normalizer](square-root-cycle-weight-agent44.md) and [shared-binomial orbit smoothing](shared-neutral-smoothing-agent44.md). Independent review pending. This is a genuine-count result, not a universal unimodality or full P47 solution.

Put mu=1-log 2, v=Lambda''(0)=3log 2-2>0 (the comparator pressure variance), c_L=1/4+(log 2)/2, c_R=(log 2)/2-1/4. Let p_n(k)=P(L_n=k), let Delta f(k)=f(k+1)-f(k), and let g_v be the centered Gaussian density with variance v. For every fixed nonnegative integer r,
\[
\sup_{k\in\mathbb Z}
\left|\frac{n^{(r+2)/2}}{\log n}
\left(\Delta^r p_n(k)-n^{-(r+1)/2}g_v^{(r)}(x_k)\right)
+c_L g_v^{(r+1)}(x_k)\right|\longrightarrow0,
\qquad x_k=(k-\mu n)/\sqrt n .
\]
This is a uniform, signed first logarithmic correction, including all fixed local differences. In particular **every global mode k_n** of the genuine polynomial satisfies
\[
\boxed{k_n=\mu n+\left(\frac14+\frac12\log 2\right)\log n+o(\log n).}
\]
It follows that the mean and every mode agree up to o(log n), a stronger result than the earlier O(log n) localization. Neither a bounded mean-mode difference nor a finite threshold for all-order unimodality is asserted.

## 1. Late discrepancy: restart the bracket only below criticality

Use the reference uniform-priority Dirichlet gap-splitting coupling throughout. Write D_n for the number of differing actual/comparator lucky indicators up to n, R_n=L_n-K_n for their signed count difference. The new estimate is, for 1<=m<n and 0<delta<=1/8, with absolute C,
\[
 E(D_n-D_m)\le C\left[
 \log\frac{n+1}{m+1}+\delta\log(2n+1)
 +\delta^{-1}\log(2/\delta)+\delta^{-2}e^{-2\delta^2m}\right]. \tag{1}
\]
Constants may be enlarged for small m,n. In particular for m=floor(n/(log n)^2), take delta=sqrt(log log n/log n) eventually (or cap at 1/8), to get E(D_n-D_m)=O(sqrt(log n log log n))=o(log n). This does not require the global signed arrival path to be a martingale.

For a coordinate x, let Q^L_t(x),Q^K_t(x) be the actual and comparator cumulative queues, which evolve by Q'=(Q+A-1)_+ with integer arrivals A^L_i(x) (number of the two new split endpoints <=x) and A^K_i(x)=2 1{U_i<=x}. They differ only if x lies in the selected gap g_i, and then by at most two. The lucky indicator is determined by whether the previous cumulative queue at U_i is empty (equality conventions have probability zero). For any starting time m, define a lower and upper auxiliary queue at each x with respective initial values min and max of the two actual queue states at m. Then use min and max arrivals after m. They enclose both queues. Writing delta_i(x)=upper_i(x)-lower_i(x), the elementary positive-part recurrence gives
\[
 \delta_i(x)\le \delta_{i-1}(x)+|A_i^L(x)-A_i^K(x)|
 -1\{\mathrm{lower}_{i-1}(x)=0<\mathrm{upper}_{i-1}(x),\ U_i>x\}.
 \tag{2}
\]
In the charged case lower arrival is zero and the upper previous queue is positive, so service reduces the gap by one. In every other case use monotonicity and the 1-Lipschitz positive part. Let A_i be the past-measurable set of coordinates where lower is empty and upper positive. A differing lucky indicator with U_i in a band J implies U_i in A_i intersect J. Conditional on the past, uniformity of U_i gives the exact identity
\[
 E\,1\{U_i\in A_i\cap J\}
 = E\int_{A_i\cap J\cap[0,U_i]}\frac{dx}{1-x}.
\]
It holds also conditional on the past, by Fubini, and all our bands stay away from 1. Integrate (2) against 1/(1-x) over J and telescope. Taking expectations bounds the number of discrepancies on J after m by
\[
 E\int_J \frac{|Q_m^L(x)-Q_m^K(x)|}{1-x}\,dx
 +2E\sum_{i=m+1}^n\int_{J\cap g_i}\frac{dx}{1-x}. \tag{3}
\]
Unlike the original time-zero bracket, this starts with the actual pair's difference, not an auxiliary bracket accumulated for m steps.

### Subcritical band J=[0,1/2-delta]

We first show a uniform bound E Q^L_t(x)+E Q^K_t(x)<=C delta^{-1} log(2/delta) for all t and x in this band. Let T be the first order where all gap lengths are <=delta/4. The maximum gap length is nonincreasing under splitting. At time t>=2 the exact A137 Dirichlet gap law has 2t+1 symmetric parameters 1/2 (conditional on its index history), so each length is Beta(1/2,t). For h in (0,1), its tail is <=C exp(-c h t): the beta normalizing integral is >=c/sqrt(t) by restricting to [0,1/t], and on x>=h the numerator x^(-1/2)(1-x)^(t-1) is <=exp(-(t-1)h/2) x^(-1/2) exp(-(t-1)x/2), whose integral is <=C/sqrt(t). Union over the gaps yields P(T>t)<=min(1,C(t+1)exp(-c delta t)). Summing this bound, splitting at a sufficiently large multiple of delta^{-1}log(2/delta), gives E T<=C delta^{-1}log(2/delta).

After T, conditional on the entire past and for x<=1/2-delta, uniform U gives E A_i^L(x)<=2x+2 length(g_{i-1}(x))<=1-delta. Here g_{i-1}(x) is the gap containing x; its length is the conditional probability of choosing that gap. The comparator bound E A_i^K(x)=2x<=1-2delta holds at every step. The increments A-1 lie in [-1,1]. Hoeffding implies E exp(delta(A-1))<=rho=exp(-delta^2/2)<1 conditionally at every post-T step. Conditional on F_T and T=h<=t, any suffix of post-T increments of length j has mgf <=rho^j by repeated conditioning; the union bound shows
\[
 \Pr\{\max_{h\le k\le t}\sum_{i=k+1}^t(A_i-1)>u\mid \mathcal F_T\}
 \le (1-\rho)^{-1}e^{-\delta u}.
\]
The conditional expected positive maximum is <=C delta^{-1}log(2/delta), by integrating the minimum of one and this tail. The reflected recurrence started at time T has Q_T<=T; its terminal value is bounded by T plus this positive maximum. On T>t use Q_t<=t<=T instead. The expected bound on T proves the desired uniform actual-queue expectation; the comparator argument is the same with T=0. All assertions concern the reference law and do not condition on future uniform values.

In (3) the first integral is therefore <=C delta^{-1}log(2/delta), since (1-x)^(-1)<=2. For the second, the mean selected gap length at step i is exactly 3/(2i+1) by size-biased Dirichlet selection (index i starts at 1), so it is O(log((n+1)/(m+1))). This proves the first and third terms of (1).

### Critical band J=[1/2-delta,1/2+delta]

Here start the bracket at time zero, rather than trying to bound critical queue sizes. Its expected discrepancy count on J up to n bounds the late count. Let w(x) equal one on J, taper linearly to zero at 1/2+-2delta, and be zero outside that enlarged interval. This is nonnegative, at most one, Lipschitz constant 1/delta, total integral W=3delta. Write w(g)=integral_g w. For a selected interval of length l and split proportions V, the weighted entropy increment of H^w=sum_leaf w(g) log(1/l_g) is sum_j w(g_j)(-log V_j). By Lipschitzness its difference from w(g) h(V) has absolute value <=delta^{-1}l^2 log3, since |w(g_j)-V_j w(g)|<=delta^{-1} l^2 V_j. The fresh split has E h(V)=2/3. Consequently, taking expectations and telescoping,
\[
 E\sum_{i\le n}w(g_i)\le \tfrac32 E H^w_n+C\delta^{-1}E\sum_{i\le n}l_i^2.
\]
The full split-tree square sum has expectation 5/2, by the earlier tree-moment theorem (or sum over generations using E sum V_j^2=3/5). Jensen gives H^w_n<=W log(2n+1)+int w log w-W log W, also for zero weights by continuity; here int w log w<=0. Thus the right side is O(delta log(2n+1)+delta^{-1}). The bracket (3) with m=0 and (1-x)^(-1)<=8/3 on J bounds the expected critical-band discrepancy by the same order. No lower bound on w is needed for this first-moment argument.

### Supercritical band U_i>1/2+delta

Any mismatch there implies at least one previous queue empty at b=1/2+delta. A137's exact endpoint/order-statistic and binomial Chernoff bound gives at order t>=1 probability <=3[4b(1-b)]^(t/2)<=3e^{-2delta^2t}; the actual minimum cannot exceed the (t+1)-st sorted endpoint and the comparator emptiness requires Bin(t,b)<=t/2. Sum this over t=m,...,n-1 to get <=C delta^{-2}e^{-2delta^2m}. This completes (1).

## 2. Signed discrepancy decorrelates from the central comparator

Let m=floor(n/(log n)^2), and K^* be the comparator run afresh on the last n-m uniforms, independent of all prefix randomness (including the splits). The comparator monotone queue reset inequality gives K_n<=K_m+K^*. Put J=K_m+K^*-K_n>=0. The previously proved pointwise analytic cycle normalizer gives E K_j=mu j+(1/2)log j+O(1) and Var K_j=O(j). Consequently E J=O(log n), and
\[
 E\left|\frac{K_n-\mu n}{\sqrt n}-
             \frac{K^*-\mu(n-m)}{\sqrt n}\right|
 \le O((\sqrt m+\log n)/\sqrt n)=o(1).
\]
Thus for each fixed real u the corresponding exponentials differ by o(1) in L1 and, because bounded by two, in L2. The A47 polynomial exponential moment of D_n (or its weighted refinement) implies E D_n^2=O(log^2(n+1)) and E D_n=O(log(n+1)) (integrate the shifted exponential tail). Equation (1) gives E|R_n-R_m|=o(log n). Hence Cauchy-Schwarz, the independence of R_m and K^*, and the comparator CLT imply
\[
 \frac{E[R_n e^{iu(K_n-\mu n)/\sqrt n}]}{\log n}
 =\frac{E R_m}{\log n}
   E e^{iu(K^*-\mu(n-m))/\sqrt n}+o(1)
 \longrightarrow c_R e^{-v u^2/2}. \tag{4}
\]
Here the signed mean coefficient c_R follows from the genuine mean theorem; log m/log n->1. In particular a correlation assumption between the *full* discrepancy and the comparator has been replaced by a rigorous time-splitting estimate.

## 3. Weighted orbit smoothing and the signed local difference

Write phi_L(t)=E e^{it(L_n-mu n)}, phi_K(t)=E e^{it(K_n-mu n)}. The common neutral-block orbit theorem at tilt zero gives conditional counts L=A+X, K=B+X with X a fair Bin(F,1/2), F>=alpha n except with probability <=C e^{-cn}, and both R=A-B and D orbit-measurable. On |t|<=pi, the absolute value of the binomial characteristic factor is |cos(t/2)|^F<=exp(-c'nt^2) on this good event. Since |R|<=D<=n, this yields
\[
 |E[R_n e^{it(K_n-\mu n)}]|
 \le C\log(n+1)e^{-c'nt^2}+Cn e^{-cn}. \tag{5}
\]
Also condition the exact expansion e^{itL}=e^{itK}(1+itR+(e^{itR}-1-itR)) on the orbit. The absolute remainder is bounded by
\[
 |\phi_L(t)-\phi_K(t)-itE[R_n e^{it(K_n-\mu n)}]|
 \le C t^2\log^2(n+1)e^{-c'nt^2}+C t^2 n^2e^{-cn}. \tag{6}
\]
Indeed |e^{iz}-1-iz|<=z^2/2 and the residual factor is orbit-measurable; the good-orbit moment bound is the unconditional E D^2. The exceptional orbit contribution uses D<=n. This is why separate actual and comparator smoothness alone would not suffice for the first-order signed transfer.

On putting t=u/sqrt(n), (4)-(6) imply
\[
 \frac{\sqrt n}{\log n}(\phi_L(u/\sqrt n)-\phi_K(u/\sqrt n))
 \longrightarrow i u c_R e^{-v u^2/2}.
 \tag{7}
\]
Moreover this convergence is in weighted L1(du) with weight |u|^r, every fixed nonnegative integer r, on the full Fourier interval [-pi sqrt(n),pi sqrt(n)], extending the functions by zero outside. Indeed the good-orbit terms after scaling are dominated by C(|u|+u^2)e^{-c'u^2} for n>=2, with the second good term of order log n/sqrt n; the exceptional terms have integrals bounded by a fixed power of n times exp(-cn), for each fixed r. Dominated convergence applies to the remaining terms using (4).

## 4. Comparator first logarithmic Fourier correction

From the analytic comparator normalizer, uniformly in a fixed complex neighborhood of s=0,
\[
 \log Z_K(s)=n\Lambda(s)+(e^{s/2}-1)\log n+\log A(s)+E_n(s),
 \quad E_n(s)=O(\log n/n).
\]
Here A(0)=1, E_n(0)=0, all analytic functions have real Taylor coefficients at zero, and v=Lambda''(0)>0. Cauchy estimates on a smaller fixed disk give E_n(it)=O(|t|log n/n) with real part O(t^2log n/n). Thus for small real t,
\[
 B_n(t):=\log\phi_K(t)
 =-vnt^2/2+it(\log n)/2+
   O(n|t|^3+(\log n)t^2+|t|).
\]
For a sufficiently small fixed t0>0 and all large n, Re B_n(t)<=-c nt^2 for |t|<=t0: the real part of n Lambda(it) is <=-vnt^2/4, that of (exp(it/2)-1)log n is nonpositive, and the analytic remainder terms have real parts O(t^2). Interpolating the exponential between B_n(t) and -vnt^2/2 gives
\[
 |\phi_K(t)-e^{-vnt^2/2}|
 \le C e^{-cnt^2}(n|t|^3+|t|\log n),\quad |t|\le t_0.
\]
At |t|>t0 up to pi, the common orbit smoothing bounds |phi_K(t)|<=e^{-c'nt^2}+Ce^{-cn}. It follows that
\[
 \frac{\sqrt n}{\log n}(\phi_K(u/\sqrt n)-e^{-vu^2/2})
 \longrightarrow (iu/2)e^{-vu^2/2}
\]
in the same polynomially weighted L1 sense as (7): the small-t bound after scaling is C e^{-cu^2}(|u|+|u|^3), and the outside terms have exponentially small weighted integrals. The pointwise limit follows from the displayed analytic expansion since the cubic term is only O(n^{-1/2}), versus the logarithmic shift log(n)/sqrt(n). Gaussian tails outside the Fourier interval are negligible even after scaling. Combining with (7) proves
\[
 \frac{\sqrt n}{\log n}(\phi_L(u/\sqrt n)-e^{-vu^2/2})
 \longrightarrow iu c_L e^{-vu^2/2},\qquad c_L=1/2+c_R,
 \tag{8}
\]
in polynomially weighted L1.

## 5. Uniform local differences and the mode

Fourier inversion for the r-th forward difference has multiplier (e^{-it}-1)^r. After t=u/sqrt(n), its scaled form [sqrt(n)(e^{-iu/sqrt(n)}-1)]^r has absolute value <=|u|^r and differs from (-iu)^r by <=C_r |u|^{r+1}/sqrt(n) for fixed r>=1 (for r=0 equality). The latter follows from the second-order exponential remainder and telescoping powers. Its error when integrating the leading Gaussian, then multiplying by sqrt(n)/log n, is O(1/log n). Apply (8), using the unit-modulus phase exp(-iu x_k) so the weighted L1 convergence is uniform in k. The Gaussian Fourier transform and its derivatives give the stated local expansion: the product (-iu)^r(iu)=-(-iu)^(r+1) produces the negative derivative sign.

Finally the earlier common-smoothing theorem localized every global mode to |k-mu n|<=C log n for some fixed C. On any such interval the r=1 expansion just proved implies, uniformly,
\[
 \frac{n^{3/2}}{\log n}(p_n(k+1)-p_n(k))
 =\frac{c_L-(k-\mu n)/\log n}{\sqrt{2\pi v^3}}+o(1).
\]
This uses g_v'(x)=-x g_v(x)/v and g_v''(0)=-1/sqrt(2pi v^3), with x=O(log n/sqrt n). At a global mode k_n the forward difference at k_n is nonpositive, while the difference at k_n-1 is nonnegative. The uniform formula forces (k_n-mu n)/log n->c_L, including ties. Normalizing the counting polynomial does not change modes, and the shift for T_n/q is just one index, negligible at logarithmic order.

## Reproduction and scope

sims/check_modal_correction44.py checks 3,240 arbitrary restart bracket transitions, 46,232 comparator prefix/reset comparisons (all permutations up to size 7 and all cuts), and 8,775 exact signed binomial translation residuals. PASS locally. These finite checks illustrate exact algebra; they do not prove the probability or analytic limit arguments. The proof uses the earlier author-level analytic mean, shared smoothing and comparator normalizer results and the exact A137/A47 coupling inputs; all new analytic claims need independent review. This gives a precise genuine mean-mode correction and signed local transfer, not a fixed nonzero tilted local CLT or a practical finite cutoff for all-order P47. No original-solved-count change.
