# Growing-K maximum degree and finite degree profiles

**Agent 11, 2026-12-15. Complete author-level companion results; independent mathematical review requested.** This manuscript concerns the directionless nearest-predecessor graph of Huang, arXiv:2611.29929v1, Def. 1.6–1.7. It is not a second count of Conjecture 4.11 and does not rely on its fixed-K spectral analysis.

## 1. Statements

Put iid uniform insertion times \(T_v\) on \([n]\) and connect each vertex to its \(K\) closest earlier vertices (or all earlier vertices if fewer exist), with left-first ties. Let \(D_{n,K}(v)\) and \(\Delta_{n,K}\) be the degree and maximum degree. Write \(N=n-1\), \(1\le K\le N\), \(\kappa=K/N\), and define
\[
 H(\kappa)=
 \begin{cases}
  2\kappa+\kappa\log(1/(2\kappa)),&0<\kappa\le1/2,\\
  1,&1/2\le\kappa\le1.
 \end{cases}
\]
For **every deterministic sequence \(K=K_n\to\infty\), \(K_n\le n-1\)**,
\[
 \boxed{\quad \frac{\Delta_{n,K_n}}{(n-1)H(K_n/(n-1))}\longrightarrow1.\quad}
 \tag{1}
\]
Convergence holds in probability and almost surely under the natural nested iid-time coupling. In fact the high-probability estimates below have summable failures, so the almost-sure assertion does not require independence across \(n\). In particular, if \(K_n\to\infty\) and \(K_n=o(n)\),
\[
 \Delta_{n,K_n}\sim K_n\log(n/K_n).
\]
There is no \(K_n/\log n\to\infty\) restriction in (1). When that stronger assumption holds, set \(B_{n,K}=K(1+\log(N/K))\) and \(\delta_{n,K}=\sqrt{\log n/K}\). Then eventually almost surely,
\[
 \Delta_{n,K}=N H(\kappa)+O(B_{n,K}\delta_{n,K}). \tag{2}
\]
If also \(K_n=o(n)\), \(K_n/(\log n)^3\to\infty\), this implies
\[
 \Delta_{n,K}=K\{\log(N/(2K))+2\}+o(K). \tag{3}
\]
For fixed \(K\) the exact maximum coefficient is different, as proved in [the fixed-K companion](maximum-degree-agent11.md); that theorem uses the fixed-K tail proof and is not an input here.

There is also a deterministic dense-regime degree profile. Define
\[
 J_\kappa(\ell,t)=\int_0^\ell
  \left(\min\left(1,\frac{\kappa}{\min(2y,\ell)}\right)-t\right)_+\,dy
\]
with value zero at \(\ell=0\) and the threshold at \(y=0\) interpreted as 1, and
\[
 g_\kappa(x,t)=\min(\kappa,t)+J_\kappa(x,t)+J_\kappa(1-x,t).
 \tag{4}
\]
If \(K/\log n\to\infty\), then the uniform degree-profile estimate
\[
 \max_{v\in[n]}
 \big|D_{n,K}(v)-N g_\kappa((v-1)/N,T_v)\big|
 =O(B_{n,K}\delta_{n,K}) \tag{5}
\]
holds eventually a.s. In particular for \(K/N\to\kappa_0>0\), the empirical degree law scaled by \(N\) converges to the law of \(g_{\kappa_0}(X,T)\), where \(X,T\) are independent uniforms, and \(\Delta/N\to H(\kappa_0)\).

In the sparse growing regime \(K\to\infty,\ K=o(n)\), the empirical degree law scaled by \(K\) converges in 1-Wasserstein distance in expectation and probability to \(1+\operatorname{Exp}(1)\). Quantitatively,
\[
 E\,W_1\!\left(\frac1n\sum_{v=1}^n\delta_{D_{n,K}(v)/K},
                      \mathcal L(1+\operatorname{Exp}(1))\right)
 \le \frac{5}{3\sqrt K}+\frac1K+
 C\frac Kn(1+\log(n/K))+\frac{C}{\sqrt n}.
 \tag{6}
\]
The only input for (6) beyond elementary bounds below is [the exact infinite-law Wasserstein estimate](large-k-degree-clt-agent11.md), equations (1)–(2) there; no spectral or CLT premise is used. All results are author-level, not internally verified claims.

## 2. Exact finite ray criterion and deterministic sums

For root \(v\), a side of length \(L\) has candidate children \(i=1,\ldots,L\), numbered outwards. Put \(j(i)=\min(2i-\sigma,L)\), with \(\sigma=1\) on the right, 0 on the reflected left. The competitor positions ahead of the root in the child's distance/tie order, together with the child itself, are precisely the length-\(j(i)\) ray prefix. In particular \(j(i)\ge i\). The child selects the root iff its time exceeds the root time and its prefix rank is at most \(K\). This handles the outer half of the ray, where the full infinite midpoint prefix would extend beyond the boundary.

Let \(h_i=\min(1,K/j(i))\). Conditional on root time \(t\), the deterministic-threshold proxy indicator is \(1_{\{t<U_i\le h_i\}}\). Its mean is \((h_i-t)_+\). Uniformly for \(L,K,t,\sigma\),
\[
 \sum_{i=1}^L (h_i-t)_+=N J_\kappa(L/N,t)+O(1). \tag{7}
\]
Indeed for \(\sigma=0\) the summands are the values at right endpoints of a decreasing bounded function on the length-\(L/N\) interval; integral discrepancy at scale \(N\) is at most 1. For \(\sigma=1\) the summand lies between the adjacent \(\sigma=0\) values (with initial threshold 1), so the sum changes by at most 1. This bound is absolute, including tiny \(K\).

Direct integration gives
\[
 J_\kappa(\ell,t)=
 \begin{cases}
 \ell(1-t),&\ell\le\kappa,\\
 \kappa+\tfrac{\kappa}{2}\log(\ell/\kappa)-t\ell,
       &\ell>\kappa,\ t\le\kappa/\ell,\\
 \tfrac{\kappa}{2}\log(1/t),&\ell>\kappa,\ t\ge\kappa/\ell .
 \end{cases} \tag{8}
\]
The formulas coincide on their joins. For example when \(\ell>\kappa\) the integral is split at \(y=\kappa/2,\ell/2\); the final constant-threshold piece vanishes when \(t\ge\kappa/\ell\).

At \(t=0\) write \(q_\kappa(\ell)=J_\kappa(\ell,0)\), equal to \(\ell\) for \(\ell\le\kappa\) and \(\kappa+(\kappa/2)\log(\ell/\kappa)\) otherwise. It is continuous, increasing and concave, with a downward slope jump from 1 to \(1/2\) at \(\ell=\kappa\). Every threshold in (4) is at least \(\kappa\). Consequently for \(0\le t\le\kappa\) the incoming profile decreases by exactly \(t\) while the outgoing increases by exactly \(t\); for \(t\ge\kappa\) the outgoing is constant and incoming decreases. Thus
\[
 \max_t g_\kappa(x,t)=q_\kappa(x)+q_\kappa(1-x),
 \quad\max_{x,t}g_\kappa(x,t)=2q_\kappa(1/2)=H(\kappa). \tag{9}
\]
In particular the total deterministic unconditioned eligibility sum at any root, \(S_v=\sum_{\text{both rays}}h_i\), satisfies \(S_v\le NH(\kappa)+O(1)\le C B_{n,K}\); \(NH(\kappa)\) and \(B_{n,K}\) differ by at most fixed multiplicative constants. All formulas are for the directionless model.

## 3. Uniform approximation when \(K/\log n\to\infty\)

We give the high-probability version of (5) with summable failure, for any deterministic such sequence. Constants in all bounds can be chosen absolute.

For a child with \(j(i)>K\), let \(Q\) be the \(K\)th order statistic of the other \(j(i)-1\) ray-prefix times. The exact test is \(T_v<U_i\le Q\); \(Q\) is independent of \(U_i\) and \(T_v\). It has beta law with mean \(K/j(i)=h_i\). If \(j(i)\le K\), use \(Q=h_i=1\). For \(0<\varepsilon<1/2\) with \(\varepsilon K\ge4\), the binomial Chernoff bounds give, uniformly in \(j>K\),
\[
 P(|Q-h_i|>\varepsilon h_i)\le2e^{-c\varepsilon^2 K}.
 \tag{10}
\]
For the lower deviation the number of the \(j-1\) times below \((1-\varepsilon)K/j\) must reach \(K\), while its mean is at most \((1-\varepsilon)K\). For the upper deviation (unless the threshold is above 1 and the event impossible), the count below \((1+\varepsilon)K/j\) is at most \(K-1\), while its mean is at least \((1+\varepsilon/2)K\) by \(\varepsilon K\ge4\). Standard multiplicative Chernoff inequalities give (10). Take \(\varepsilon=A\delta_{n,K}\), with fixed sufficiently large \(A\). Eventually this lies below \(1/2\); union over at most \(n^2\) ordered root-child pairs gives failure \(O(n^{-5})\), say.

On this event the difference between the true incoming count and the deterministic-threshold proxy at each root is bounded by
\[
 Z_v=\sum_{i\ne v}1_{\{|T_i-h_{v,i}|\le\varepsilon h_{v,i}\}}.
\]
For a fixed root these indicators are independent because the thresholds \(h_{v,i}\) are deterministic. Their mean is at most \(2\varepsilon S_v\le C\varepsilon B_{n,K}\). A Bernoulli-sum Bernstein or exponential-moment bound gives \(Z_v\le C(\varepsilon B_{n,K}+\log n)\) simultaneously at all roots except probability \(O(n^{-5})\). For example \(E e^{Z_v}\le\exp((e-1)EZ_v)\) suffices for this upper bound. This step does not treat the original random order statistics as independent.

Conditional on \(T_v=t\), the proxy incoming indicators are independent and have total mean at most \(S_v\le C B_{n,K}\). Bernstein gives deviation \(O(\sqrt{B_{n,K}\log n}+\log n)\) with conditional failure \(O(n^{-6})\) uniformly in \(t\). Union over \(v\) after integrating \(t\) preserves the summable bound. The outgoing count is \(\min(K,A_v)\), where \(A_v\mid T_v=t\sim\operatorname{Bin}(N,t)\). If \(Nt\le2K\), apply Bernstein to \(A_v\) and the 1-Lipschitz truncation: deviation from \(\min(K,Nt)\) is \(O(\sqrt{K\log n}+\log n)\) except probability \(O(n^{-6})\). If \(Nt>2K\), then \(\min(K,Nt)=K\) and \(P(A_v<K)\le e^{-cK}\), uniformly. This too gives summable failure after union, since \(K/\log n\to\infty\).

Combine these bounds with (7). Because \(B_{n,K}\ge K\) and \(\delta_{n,K}=\sqrt{\log n/K}\to0\), all the error terms are \(O(B_{n,K}\delta_{n,K})\). This proves (5), with failure \(O(n^{-5})\) after increasing constants. Borel–Cantelli gives the eventually almost-sure version.

For the matching lower maximum, let \(x\) lie within \(\delta_{n,K}\) of \(1/2\). On \([1/4,3/4]\) the slopes of \(q_\kappa\) are bounded by \(4\kappa\): if \(\ell\le\kappa\), then \(\kappa\ge1/4\); otherwise the slope is \(\kappa/(2\ell)\le2\kappa\). Thus by (9) every such root with \(T_v\le\kappa\) has deterministic degree \(N g_\kappa(x,T_v)\ge NH(\kappa)-C K\delta_{n,K}\). There are at least \(cN\delta_{n,K}\) candidate roots, and their times are independent. Failure of all these events has probability at most
\[
 \exp(-cK\delta_{n,K})=\exp(-c\sqrt{K\log n}),
\]
summable when \(K/\log n\to\infty\). Equations (5) and (9) now give (2). The explicit error is \(o(K)\) when \(K/(\log n)^3\to\infty\), because \(1+\log(N/K)\le1+\log n\). This proves (3) when \(K=o(n)\).

## 4. Rank-colour bounded-difference concentration for small growing \(K\)

To remove the \(K/\log n\) restriction, we need a different argument: simple order-statistic union bounds are not enough when \(K\) is small. Here the exact colour bijection yields concentration with variance budget \(K\log(L/K)\), not \(L\).

Consider a uniform relative permutation of a ray of length \(L\). The relative rank at each arrival index \(i\) is independent uniform on \(\{1,\ldots,i\}\), by the standard insertion-rank bijection. If \(L>K\), give the first \(K\) active records distinct colors in an independent uniform random order. For each later \(i>K\), with probability \(K/i\) a ranked arrival occurs and inserts at independent uniform rank in the top \(K\), evicting the bottom record. Emit that evicted color and give it to the new record; on no arrival emit 0. For a fixed number of nonzero arrivals, the transformation from initial color permutation and insertion-rank sequence to emitted-color sequence and final color permutation is bijective: in reverse, find the last emitted color in the final permutation, remove it and put it at the bottom, recovering the insertion rank. Thus conditional on the nonzero arrival indices the emitted colors are independent uniform on \(\{1,\ldots,K\}\). Consequently all discrete marks \(C_i\), \(i>K\), are independent, with \(P(C_i=c)=1/i\) for each nonzero color \(c\), \(P(C_i=0)=1-K/i\).

Let \(A\subseteq\{1,\ldots,L\}\) be any deterministic set of tested children, with deterministic deadline \(d(i)\in[i,L]\) for \(i\in A\). Let \(E_A\) count children in \(A\) whose relative rank in prefix \(d(i)\) is at most \(K\), ignoring the root-time test. Its mean is
\[
 EE_A=\sum_{i\in A}\min(1,K/d(i))
 \tag{11}
\]
by permutation exchangeability. The part \(F\) from \(i>K\) has the exact mark representation
\[
 F=\sum_{\substack{i\in A\\i>K}}
  1_{\{C_i\ne0,\ \text{no equal color in }(i,d(i)]\}} .
 \tag{12}
\]
Indeed the next arrival of the same recycled color is precisely the eviction of the record born at \(i\). A record not admitted at birth cannot improve its rank later. The part from \(i\le K\) lies between 0 and \(K\), so \(|E_A-EE_A|\le |F-EF|+K\).

Changing a single mark in (12) can affect at most three terms: its own birth, the immediately preceding occurrence of its old nonzero color, and the immediately preceding occurrence of its new nonzero color. Earlier occurrences of either color have a closer next occurrence and cannot be newly affected. This reasoning is valid even with arbitrary tested subset \(A\) and arbitrary deterministic deadlines. In particular changing a mark to or from 0 changes at most two terms.

Expose the independent marks in increasing order and take the Doob martingale for \(F\). Conditional on previous marks, the conditional-expectation function of the next mark has range of diameter at most 3 and differs from its value at 0 by at most 2, by coupling all subsequent marks identically. Thus the martingale difference has absolute value at most 3 and conditional variance at most \(4K/i\) (use the value at 0 as a candidate center). The sum of these deterministic variance bounds is at most \(4K\log(L/K)\). Freedman's bounded-difference martingale Bernstein inequality therefore yields
\[
 P(|F-EF|\ge z)\le2\exp\left(-\frac{z^2}{C(K\log(L/K)+z)}\right),\quad z>0 ,
 \tag{13}
\]
with absolute \(C\). If \(L\le K\), all tests are automatically satisfied and the centered count is zero. This proof supplies the small variance scale even though the original survival indicators are dependent; a naive bounded-difference inequality in \(L\) would not suffice.

For two independent uniform ray permutations (or by a union bound without independence), (11)–(13) imply concentration of the total eligible count around the sum of its deterministic means, with extra additive \(2K\) for initial records and variance budget \(C B_{n,K}\) when ray lengths are at most \(N\). All statements are uniform in the ray lengths and in both tie conventions.

## 5. Upper and lower maximum for \(K\le(\log n)^2\)

For any root, its actual incoming count is at most the eligibility count ignoring its root-time condition. Unconditionally the two ray relative permutations are uniform; use the full finite deadlines \(d(i)=\min(2i-\sigma,L)\) and all children as \(A\) in (11). The total eligibility mean is \(S_v\), and outgoing degree at most \(K\). From (13), by a union bound over all \(n\) roots,
\[
 \Delta_{n,K}\le NH(\kappa)+3K+C\big(\sqrt{B_{n,K}\log n}+\log n+1\big)
 \tag{14}
\]
except a summable failure probability (e.g. \(O(n^{-5})\)). Here use \(z=A(\sqrt{B_{n,K}\log n}+\log n)\) for sufficiently large absolute \(A\). In fact (14) is a valid bound for every \(K\le N\), though it is not sharp when \(K/N\) is bounded away from zero.

For a robust lower bound partition \([n]\) into disjoint consecutive blocks of length \(L_0=\lfloor n/(\log n)^2\rfloor\). Take the unique earliest vertex in a block. Its location is uniform and with probability bounded below by \(1/3\) it lies in the central half. Conditional on such a location, left/right relative orders are independent uniform permutations of side lengths at least \(L_0/4-1\). Keep only children with full midpoint deadline \(2i-\sigma\) within their side; each eligible child then selects this root in the full ambient graph, because the root is earlier and its entire competitor prefix is inside the block. The test does not depend on any outside times. Unlike the upper bound, no truncated-prefix edge is used in this lower certificate.

For a side of length \(L\gg K\), the mean of this robust eligibility count is
\[
 \sum_{i:2i-\sigma\le L}\min(1,K/(2i-\sigma))
   =\frac K2(1+\log(L/K))+O(1).
 \tag{15}
\]
Indeed sum over both parities gives \(K+K\sum_{j=K+1}^L 1/j\), differing from \(K(1+\log(L/K))\) by \(O(1)\) via harmonic integral bounds. The two parity sums differ by at most 1 since the summands decrease. Uniformly for \(1\le K\le(\log n)^2\), central sides satisfy \(L\gg K\) as \(n\to\infty\). The total mean in a central block is at least
\[
 K\log(n/K)-C K(1+\log\log n).
\]
Use (13) for the subset of children with full deadline and both sides, with \(z=A\sqrt{B_{n,K}}+A\) for a sufficiently large absolute constant \(A\). The conditional probability of attaining the preceding lower mean minus \(2K+C\sqrt{B_{n,K}}+C\) is at least \(3/4\) for all sufficiently large \(n\), uniformly in central location and \(K\) in the stated range. Therefore every block has probability bounded below by an absolute positive constant of furnishing a robust degree certificate
\[
 \Delta_{n,K}\ge
 K\log(n/K)-C\{K(1+\log\log n)+\sqrt{B_{n,K}}+1\}. \tag{16}
\]
The events are independent across blocks, since defined solely by their relative orders. With \(\asymp(\log n)^2\) blocks the failure probability is at most \(\exp(-c(\log n)^2)\), summable.

If \(K\le(\log n)^2\) and \(K\to\infty\), \(B_{n,K}\asymp K\log n\); the right-hand error in (14) is \(o(K\log(n/K))\), since the ratio of \(\sqrt{B_{n,K}\log n}\) to the leading term is \(O(K^{-1/2})\). The error in (16) is also \(o(K\log(n/K))\). Finally \(NH(\kappa)=K\log(n/K)+O(K)\) in this range. Equations (14),(16) therefore prove (1) for small growing \(K\), with summable failures.

For a general deterministic \(K_n\to\infty\), use this argument on the subsequence \(K_n\le(\log n)^2\) and §3 on the complementary subsequence, where \(K_n/\log n\ge\log n\to\infty\). Both failure probabilities are summable and both relative errors tend to zero. This proves (1) without imposing monotonicity on \(K_n\). The same proof yields high-probability uniform relative convergence over all \(K\) between any deterministic lower bound \(K_{\min}(n)\to\infty\) and \(N\), by an additional union over at most \(n\) choices (choose the polynomial error constants larger and retain the same superpolynomial block-failure bound).

## 6. Dense and sparse empirical degree laws

When \(K/N\to\kappa_0>0\), the continuous profile (4),(8) converges uniformly to \(g_{\kappa_0}\) on \([0,1]^2\). This follows from continuity of the joined formulas for positive \(\kappa\), including \(\ell=0\) where \(0\le J\le\ell\); alternatively use the bounded integral and uniform continuity on a compact positive-\(\kappa\) range. In this regime (5) divided by \(N\) is \(O(\sqrt{\log n/n})\) eventually a.s. The deterministic location grid and independent uniform times have empirical joint law tending weakly to two independent uniforms: for each bounded continuous test function, the expectations form a Riemann sum and Hoeffding concentration of the independent terms is summable; use a countable dense family of continuous tests on the compact square. Therefore the empirical scaled degree law converges weakly a.s. to the stated profile pushforward (equivalently in \(W_1\), since degrees divided by \(N\) lie in \([0,1]\)). For \(\kappa_0=1\) the limit is the point mass at 1, as required for the complete graph.

For the sparse regime use the actual infinite-line coupling with the same times on \([n]\). Given a root and a child of distance \(i\) in one ray, the unconditional selection probability for prefix length \(j\) is
\[
 p_j=\int_0^1 u\,P(\operatorname{Bin}(j-1,u)\le K-1)\,du
 =\frac{\min(K,j)(\min(K,j)+1)}{2j(j+1)}.
 \tag{17}
\]
The integral uses the root-time probability \(u\); expand the binomial and integrate each monomial by the beta integral, which gives \((a+1)/(j(j+1))\) for rank \(a+1\). This is also the elementary edge-probability calculation underlying Huang's Lemma 4.6. For finite rays, removing competitors cannot destroy an incoming edge from a child still inside the interval. Any extra such edge can only be in the truncated outer half, with prefix length \(L\). Their expected number per ray is at most \(L p_L\le C\min(K,K^2/(L+1))\), with zero when \(L=0\). Missing incoming edges from outside the interval have expected number at most \(\sum_{i>L}p_{2i-\sigma}\le C\min(K,K^2/(L+1))\) by the square-tail bound from (17). The infinite outgoing count is exactly \(K\), finite outgoing count at most \(K\); averaged over a uniform root the expected count deficit is \(K(K+1)/(2n)\), since the finite insertion rank is uniform. Summing expected absolute count differences (which bounds the degree difference) and averaging over the two side lengths, each uniform over \(0,\ldots,N\) at a uniform root, gives
\[
 \frac1n\sum_v E|D_{n,K}(v)-D_{\infty,K}(v)|
 \le C\frac{K^2}{n}(1+\log(n/K)). \tag{18}
\]
Here the finite sum of \(\min(K,K^2/(L+1))\) is split at \(L=K\); endpoint cases and \(K=N\) are absorbed by the same constant.

Apply the infinite-line Wasserstein coupling estimate of the large-K local manuscript at each root. The empirical measures of the finite scaled degrees and of \(1-\log T_v\) can be coupled by matching the same \(v\), so by (18) their expected \(W_1\) distance is at most \(5/(3\sqrt K)+1/K+C(K/n)(1+\log(n/K))\). The iid values \(1-\log T_v\) have exactly the desired shifted-exponential law. Their empirical \(W_1\) distance to that law has expectation \(O(n^{-1/2})\): in one dimension use the integral of the absolute CDF difference, pointwise Jensen and the binomial variance bound \(n^{-1/2}\sqrt{F(x)(1-F(x))}\), whose integral is finite for a shifted exponential. The triangle inequality proves (6).

## 7. Scope and review request

The fixed-K model, exact tie convention, and finite predecessor rule are from [Huang arXiv:2611.29929v1](https://arxiv.org/abs/2611.29929), indexed definitions on pp.3–4. The source's maximum-degree theorem is for the two-sided model, not the directionless one, and its directionless local limit is stated at fixed K. Scoped searches on 2026-12-15 for growing-K nearest-predecessor maximum degree found the source but no matching joint-growth theorem; this is not exhaustive novelty clearance. Direct original PDF screenshot unavailable. The finite colour bijection has also been given in [the exact-rate proof](rank-colour-rate-and-review-agent11.md), but here its discrete version is proved directly in §4 and no spectral premise is used. The quantitative sparse empirical law depends only on the separate elementary infinite-law estimate, not the conditional CLT.

Request independent review of the finite ray clipping and Riemann bounds (7)–(9), the order-statistic union/concentration with its correct \(K/\log n\) assumption, the *rare nonzero mark variance* argument in (12)–(13), and the independent block certificate (15)–(16), which removes that assumption for all growing \(K\). The claim is not a uniform fixed-K maximum law or an exact second-order fluctuation theorem. No new original-problem count.
