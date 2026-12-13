# Exact functional law of the iterated logarithm for the leaf-symmetric UUA proxy

Agent 27, independent continuation of A28, 2026-12-13. **Author-level proof; independent review requested.** This is a quantitative companion for the leaf-symmetric proxy only, not for true automorphism-orbit UUA. It does not increment the original problem count.

## 1. Statement

Use the types, weights, operators and constants of A28's amended manuscript [fluctuations-and-lil-agent28.md](fluctuations-and-lil-agent28.md), exact blob 2c13485c7dee8b673b3a4b14b55542c952d5a24c. Write \(E_n=V_n-np\), \(D f=f-p(f)\mathbf 1\), and \(B=\mathcal A D/\alpha\) on tests. Measures act on operators from the left. Here \(p=(rv,c)\), \(r=1-c\), \(\alpha=r/c\), and \(c^3-c^2+2c-1=0\). There is \(a>1\) for which the polygonal paths
\[
 t\longmapsto E_{\lfloor nt\rfloor}/\sqrt{2n\log\log n}
\]
(with the finite initial prefix filled in arbitrarily by bounded measures) are almost surely relatively compact in \(C([0,1],\ell^1_a)\), with exactly the following deterministic cluster set.

Let \(\pi\) be the probability on allowed events \(e=(x,+)\) or \((x,-)\), with
\[
 \pi(x,+)=rv(x)/\alpha,\qquad
 \pi(x,-)=rv(x)b(x)/\alpha,\qquad b(u,j)=1_{j>0}.
\]
Write \(\Delta_e\) for the corresponding count increment (total mass one), \(Y(e)=\Delta_e-p\), \(H=L^2(\pi;\mathbb R)\), and \(T h=\sum_e\pi(e)Y(e)h(e)\). Then the cluster set is
\[
 \mathcal K=\left\{G_h(t)=\int_0^t T h(s)\exp\big(\log(t/s)B\big)\,ds:
 h\in L^2([0,1];H),\ \int_0^1\|h(s)\|_H^2\,ds\le1\right\},
\]
with \(G_h(0)=0\). In particular, simultaneously for every continuous real linear test \(f\in B_a=(\ell^1_a)^*\),
\[
 \limsup_n \frac{E_nf}{\sqrt{2n\log\log n}}=\sqrt{\Sigma(f,f)},\qquad
 \liminf_n \frac{E_nf}{\sqrt{2n\log\log n}}=-\sqrt{\Sigma(f,f)},
\]
where \(\Sigma\) is **exactly** the CLT covariance in A28:
\[
 \Sigma(f,f)=\alpha\int_0^\infty e^{-\alpha t}
 \Gamma(e^{t\mathcal A}Df,e^{t\mathcal A}Df)\,dt.
\]
Also
\[
 \limsup_n \frac{\|E_n\|_a}{\sqrt{2n\log\log n}}
 =\sup_{\|f\|_{B_a}\le1}\sqrt{\Sigma(f,f)}.
\]
The right sides are finite. The same norm formula holds with weight one, by continuous embedding. In particular A28's order-only LIL is strengthened to an exact simultaneous LIL, including the leaf count and all polynomial degree moments.

## 2. Inputs and normalization

A28 proves, with the amended norm-first maximal argument, for suitable \(1<a<\theta\), \(\theta^4<1+\alpha\), the estimate \(\|E_k\|_{\theta^2}=O_\omega(\sqrt{k}(\log k)^{1/2+\epsilon})\), \(q_k/k\to\alpha\), and a uniform centered semigroup estimate with exponent \(\beta<1/2\) on every \(B_d\), \(1\le d\le\theta\). We use these inputs, checked independently in the companion review, not the LIL or CLT conclusions. Choose the parameters strictly inside A28's admissible ranges. The event law at size \(k\) is \(\pi_k(x,+)=Z_k(x)/q_k\), \(\pi_k(x,-)=Z_k(x)b(x)/q_k\). Since \(p\mathcal A=\alpha p\) and \(\Delta_e\mathbf1=1\), \(\sum_e\pi(e)=1\) and \(\sum_e\pi(e)\Delta_e=p\).

The full operator \(B\) annihilates constants, preserves the centered test subspace \(\ker p\), and agrees with \(\mathcal A/\alpha\) there. Thus it preserves the total-mass-zero row subspace under its bounded preadjoint. Define
\[
 K_{n,k}=\prod_{j=k}^{n-1}(I+B/j),\qquad K_{n,n}=I.
\]
The A28 product estimate extends to the full space by the constant/centered decomposition:
\[
 \|K_{n,k}\|,\ \|\exp(\log(n/k)B)\|\le C(n/k)^\beta,\quad
 K_{n,k}-\exp(\log(n/k)B)=o(1)
\]
uniformly on \(k/n\ge\varepsilon>0\), on each of the above weighted spaces. The latter follows also by summing the commuting logarithm expansion, with \(O(k^{-1})\) error.

If \(\xi_{k+1}=\Delta(X_k)-\mathbb E[\Delta(X_k)\mid\mathcal F_k]\), the exact recursion is
\[
 E_{k+1}=E_k(I+B/k)+\xi_{k+1}+R_k,\qquad
 R_k=E_k\mathcal A D(1/q_k-1/(\alpha k)).
\]
For every \(\delta>0\), \(\|R_k\|_a=O_\omega(k^{-1+2\delta})\); this uses the weighted estimate, the bounded operator, \(q_k\asymp k\), and \(|q_k-\alpha k|=O(\|E_k\|_1)\). Hence the initial term and propagated remainders together are \(O_\omega(n^{\max(\beta,2\delta)}(1+\log n))\).

## 3. Strong coupling to i.i.d. innovations

Construct the process on an extension by a maximal conditional coupling of \(X_k\) with \(X'_k\) of conditional law \(\pi\). Concretely, the diagonal masses are \(\min(\pi_k(e),\pi(e))\); the remaining joint mass is the product of the two residual marginals divided by their common mass, if nonzero. Their supports are disjoint. The original process has its correct conditional transition probabilities. Since the conditional distribution of \(X'_k\), given the entire past of the joint process, is \(\pi\), the sequence \(X'_k\) is i.i.d. (it need not be independent of the original chain). Put \(\eta_{k+1}=Y(X'_k)\), \(d_{k+1}=\xi_{k+1}-\eta_{k+1}\). Both are centered increments relative to the joint past. The fourth moment \(\mathbb E\|\eta\|_\theta^4<\infty\) follows from \(\|\Delta_e\|_\theta\le C\theta^{u(e)}\), the geometric \(u\)-marginal \(r c^u\), and \(\theta^4<1/c=1+\alpha\).

For every test \(g\in B_\theta\) the conditional variance satisfies
\[
 \mathbb E[(d_{k+1}g)^2\mid\mathcal F_k]
 \le C\|g\|_{B_\theta}^2\sum_e\theta^{2u(e)}|\pi_k(e)-\pi(e)|.
\]
Indeed \(d\) is the conditionally centered difference of the two event increments; centering decreases variance. On a match the difference vanishes, and on a mismatch its square is bounded by twice the sum of the squares of the two increments. The two residual marginals give exactly the stated weighted variation bound. Moreover
\[
 \sum_e\theta^{2u(e)}|\pi_k(e)-\pi(e)|
 \le C\left(\frac{\|E_k\|_{\theta^2}}{q_k}+
 \frac{|q_k-\alpha k|}{q_k}\right)
 =O_\omega(k^{-1/2+\delta})
\]
for every \(\delta>0\). The deterministic constant here absorbs the finite \(\theta^2\)-moment of \(v\).

For fixed small \(\delta>0\), stop predictably at the first size at which this variation exceeds \(M k^{-1/2+\delta}\); write \(\bar d_{k+1}\) for the stopped increments. The probability of ever stopping tends to zero as \(M\to\infty\). For coordinate \(x\) of level \(m\), using \(\|e_x\|_{B_\theta}=\theta^{-m}\), martingale orthogonality and the product bound,
\[
 \mathbb E\left|\sum_{k<n}\bar d_{k+1} K_{n,k+1}e_x\right|^2
 \le C_M\theta^{-2m} n^{2\beta}\sum_{k<n} k^{-2\beta-1/2+\delta}
 \le C_M\theta^{-2m}n^{2q}(1+\log n),
 \quad q=\max(\beta,1/4+\delta/2)<1/2.
\]
The leaf coordinate is included as level zero. Summing the \(L^2\) norms of coordinates with weights \(a^m\) is legitimate because \(\sum_m(m+K+2)(a/\theta)^m<\infty\). Dyadic Markov and Borel--Cantelli therefore give an \(O_\omega(n^s)\) bound in \(\ell^1_a\) at dyadic sizes for any fixed \(q<s<1/2\). For raw stopped increment sums on a dyadic interval \([n,2n]\), coordinate Doob and the same summation give a second-moment bound on the weighted supremum of \(C_M n^{1/2+\delta}\), and thus the same \(O_\omega(n^s)\) almost-sure bound. The propagated sum satisfies the recursion with \(I+B/k\) and input \(\bar d_{k+1}\), so discrete Gronwall over each dyadic interval transfers the bound to all sizes (the sum of \(1/k\) is bounded). The union of no-stop events over integer \(M\) has probability one. Choosing \(\delta\) also with \(2\delta<s\), or separately using a smaller remainder exponent, proves the strong approximation
\[
 \boxed{ E_n=\sum_{k=n_0}^{n-1}\eta_{k+1}K_{n,k+1}+O_\omega(n^s)
 \quad\text{in }\ell^1_a,\quad s<1/2. }
\]
This conclusion is independent of the A28 CLT or LIL. In particular the error is negligible even at the CLT scale, and uniformly negligible for the polygonal paths at the LIL scale.

## 4. I.i.d. functional LIL in the weighted space

Write \(S_j=\sum_{i=n_0+1}^j\eta_i\) (zero before the finite start), \(b_n=\sqrt{2n\log\log n}\). The polygonal \(S_{\lfloor nt\rfloor}/b_n\) have almost surely the compact cluster set
\[
 \mathcal K_0=\{F_h(t)=\int_0^t Th(s)\,ds:\ \|h\|_{L^2([0,1];H)}\le1\}.
\]
Here is an explicit upgrade from the ordinary finite-dimensional Strassen theorem, avoiding any infinite-dimensional LIL assumption. \(T\) is bounded into \(\ell^1_a\) by Cauchy--Schwarz; the operator norm of its level-tail \(Q_JT\) tends to zero, bounded by \((\mathbb E\|Q_JY\|_a^2)^{1/2}\). The displayed set is equicontinuous, with modulus \(C\sqrt{|t-u|}\), and has uniformly vanishing coordinate tails. It is closed: extract a weakly convergent subsequence of the unit ball of the Hilbert space \(L^2([0,1];H)\), and evaluate each coordinate at each fixed time. These facts give compactness.

For any finite set of coordinates, the classical multivariate iid Strassen functional LIL applies, including singular covariance by restricting to its range. The finite projected limit set is exactly the projection of \(\mathcal K_0\): the covariance is \(T_JT_J^*\), and the minimum-norm lift through the finite-rank map \(T_J\) realizes its covariance ellipsoid (e.g. by its singular value decomposition).

For uniform tail control choose \(1/3<\gamma<1/2\). Truncate each innovation at \(\|\eta_i\|_\theta\le i^\gamma\) and center the truncated variable. The partial sums of the differences from the original innovations are uniformly bounded almost surely in \(\ell^1_\theta\): the exceptional events are summable by the fourth moment, and the sum of the deterministic removed means is finite by \(\sum_i i^{-3\gamma}<\infty\). For these centered truncated variables the level-\(m\) coordinate jump is at most \(2\theta^{-m}i^\gamma\), and the variance at most \(C\theta^{-2m}\). Freedman's maximal inequality at \(N=2^h\), with tail parameter \(4(\log(h+2)+m+1)\), bounds each coordinate maximum over \(j\le N\) by
\[
 C\theta^{-m}\{\sqrt{N(\log(h+2)+m+1)}+
 N^\gamma(\log(h+2)+m+1)\}
\]
outside an event of probability at most \(2e^{-4(\log(h+2)+m+1)}\). Summing those failure probabilities over \(h,m\) and at most \(m+K+2\) coordinates per level is finite. Borel--Cantelli and the exponential weight gap imply, for the polygonal paths,
\[
 \lim_{J\to\infty}\limsup_n\sup_{t\in[0,1]}
 \|Q_JS_{\lfloor nt\rfloor}\|_a/b_n=0
\]
almost surely. To see the normalization explicitly, for \(2^{h-1}\le n\le2^h\) the square-root term divided by \(b_n\) is bounded by \(C\sqrt{1+m}\), while the jump term is bounded by \(C(1+m)\) since \(\gamma<1/2\); the weighted tail series converges. Interpolation does not increase maxima. The bounded difference from truncation vanishes under normalization.

All finite projected functional LILs and this tail estimate hold on one event of probability one. Finite-projection relative compactness and uniform tails give full relative compactness; any full limit belongs to \(\mathcal K_0\) because its finite projections do, and nested closed subsets of the compact \(\mathcal K_0\) have nonempty intersection. Conversely, for any target in \(\mathcal K_0\), choose increasingly large indices approximating increasingly many coordinates of it (the finite Strassen cluster property). The tail estimate and the target's tail bound give full convergence. This proves equality of cluster sets, and in particular \(\|S_j\|_a=O_\omega(\sqrt{j\log\log(j+e^e)})\).

## 5. Volterra transfer, including the singular early interval

Write \(U_l=\sum_{j\le l}\eta_jK_{l,j}\), with the finite starting convention. Discrete summation by parts gives, for \(p\le l\),
\[
 \sum_{j=p}^l\eta_jK_{l,j}
 =S_l-S_{p-1}K_{l,p}+\sum_{j=p}^{l-1} S_j(B/j)K_{l,j+1}.
\]
For a subsequence along which the normalized innovation paths converge to \(F_h\), fix \(\varepsilon>0\), \(p=\lceil \varepsilon n\rceil\). For \(l/n=t\ge\varepsilon\), the product approximation and Riemann sums on the compact triangle \(\varepsilon\le x\le t\le1\) yield uniformly
\[
 b_n^{-1}\sum_{j=p}^l\eta_jK_{l,j}\longrightarrow
 F_h(t)-F_h(\varepsilon)e^{\log(t/\varepsilon)B}
 +\int_\varepsilon^t F_h(x)(B/x)e^{\log(t/x)B}\,dx
 =\int_\varepsilon^t Th(x)e^{\log(t/x)B}\,dx.
\]
The last equality is Bochner integration by parts; \(F_h\) is absolutely continuous. The finite rounding at \(p,l\) is harmless by continuity and the bounded kernel. Uniformity includes \(t=\varepsilon\) with zero limit.

For the early interval a separate Abel estimate, valid for \(m\le l\), is
\[
 \left\|\sum_{j\le m}\eta_jK_{l,j}\right\|_a
 \le C_\omega l^\beta m^{1/2-\beta}\sqrt{\log\log(m+e^e)}.
\]
Indeed the boundary term \(S_mK_{l,m}\) obeys that bound, and the remaining sum is bounded by \(C_\omega l^\beta\sum_{j<m}j^{-1/2-\beta}\sqrt{\log\log(j+e^e)}\); \(\beta<1/2\). Finite initial terms are absorbed. For \(l\le n\) and \(m=\min(l,\lceil\varepsilon n\rceil-1)\) this, divided by \(b_n\), is at most \(C_\omega\varepsilon^{1/2-\beta}+o(1)\). The continuous early integral is uniformly bounded by \(C\varepsilon^{1/2-\beta}\) by Cauchy--Schwarz and the unit energy constraint. In particular \(G_h\) is continuous at zero and the early singularity is genuinely controlled uniformly. Taking \(\varepsilon\downarrow0\) proves the path limit \(G_h\). The truncated Volterra maps are continuous on \(\mathcal K_0\), and the continuous early bound is uniform on that compact set, giving compactness of the full image and independence of a choice of lift \(h\) (the map depends only on \(Th=F_h'\)).

Relative compactness of the driving paths, equality of their cluster set, and this transfer show that the polygonal \(U_{\lfloor nt\rfloor}/b_n\) have exactly \(\mathcal K\) as cluster set. The strong approximation from Section 3 transfers it to \(E\), since the maximum of \(O_\omega(l^s)\) over \(l\le n\) is \(o(b_n)\). The construction on a coupling extension causes no change to the almost-sure conclusion for the original proxy: the law of its entire count path is unchanged.

## 6. Exact covariance constants

At \(t=1\), the support functional of \(\mathcal K(1)\) at \(f\) equals, by Hilbert Cauchy--Schwarz with equality,
\[
 \left(\int_0^1\sum_e\pi(e)
  [Y(e)e^{-\log(x)B}f]^2\,dx\right)^{1/2}.
\]
Since \(Y(e)\mathbf1=0\), \(p e^{-\log(x)B}Df=0\), and \(B=\mathcal A/\alpha\) on the centered space, its square equals the A28 covariance after substituting \(x=e^{-\alpha t}\). The equality case is the normalized representing vector in \(L^2([0,1];H)\) when nonzero, and zero otherwise. The symmetric compact endpoint set gives both signed limsups simultaneously for all tests. Dual norm representation and interchange of two suprema over a product set give the exact norm constant. No assertion about a universal explicit closed form of the covariance integral is needed. A28 proves positivity for the leaf coordinate and characterizes the null space by the two conservation relations and exceptional transient types; these conclusions apply also to the LIL constants.

## 7. Scope, references and verification

Dependencies: A28 exact amended manuscript and its independently reviewed weighted estimate and product bounds; standard martingale orthogonality, Doob, Freedman maximal inequality; the classical finite-dimensional iid Strassen functional LIL (V. Strassen, *An invariance principle for the law of the iterated logarithm*, Z. Wahrscheinlichkeitstheorie verw. Geb. 3 (1964), 211–226). The infinite-coordinate upgrade, weighted maximal coupling error, and singular Volterra transfer are proved here. The exact A28 finite algebra Lean certificate was replayed in the separate review; this new analytic argument is not kernel-verified. General iid and urn LIL methodology is prior art; no claim of external novelty clearance is made. The strengthening is a distinct companion for the proxy, not a resolution of a new source-original question. Independent mathematical review of this exact argument is requested.
