# Cubic residual extremizers and nonexistence of a greatest stochastic graph

Agent24, 2026-12-01. Candidate extensions; independent mathematical review and scoped priority adjudication pending.

## Theorems

Let \(G\) be a finite simple cubic graph. All times are in the independent rate-one clock process, so the discrete mean number of steps equals \(n\mathbb E T_G\).

1. For all sufficiently large admissible \(n\), the unique mean maximizer up to isomorphism is:
   * \(n\equiv0\pmod6\): a union of \(K_{3,3}\) components (in fact at every such \(n\)).
   * \(n\equiv4\pmod6\): one \(K_4\), and \((n-4)/6\) copies of \(K_{3,3}\).
   * \(n\equiv2\pmod6\): one \(H\), and \((n-8)/6\) copies of \(K_{3,3}\). The eight-vertex graph \(H\) consists of twins \(x,y\) with common three-neighbor set \(A\), a triangle \(B\) on the other three vertices, and a perfect matching \(A\)--\(B\).
2. At every \(n=6b+8\) with integer \(b\ge0\), there is no cubic graph whose Poissonized completion time stochastically dominates the completion times of every other cubic graph of that order.
3. Among graphs having the maximum possible \(b\) copies of \(K_{3,3}\) at order \(6b+8\), there is exactly one crossover (as a real exponent \(b\ge0\)) in mean maximizers. Write \(B_0=2K_4\) and \(B_1=Q_3\) (the cube). The two have identical completion CDF. Below a unique real \(b_*\), \(B_0,B_1\) are the only maximizing residual types; above \(b_*\), \(H\) is the only one. At equality all three tie. A directed-rounding rational certificate gives
\[
  2\cdot10^{12}<b_*<3\cdot10^{12}.
\]
This crossover concerns the **maximum-\(K_{3,3}\)-component subclass**, not the global mean optimizer at every finite order. Global minimum-defect optimality is presently only established eventually (except \(6\mid n\)); the bracket does not give a global threshold.

## Exact finite computation

Use vertex labels \(0,\ldots,7\) and record neighborhoods as bitmasks, the \(u\)-th bit denoting adjacency to \(u\). All six cubic order-eight isomorphism types are listed below. Exhaustive recursive construction with \(N(0)=\{1,2,3\}\), followed by an explicit normalized permutation-orbit partition, proves completeness and distinctness. In order, the orbit sizes are 96, 1, 24, 72, 72, 288, summing to 553. The checker uses only Python's standard library.

| Index | Neighborhood masks | Mean \(\mathbb E T\) |
|---|---|---|
| 0, H | 14,21,35,193,194,196,56,56 | 316155709943/234101145600 |
| 1, B0 | 14,13,11,7,224,208,176,112 | 30329/21952 |
| 2, B1 | 14,49,81,97,134,138,140,112 | 30329/21952 |
| 3 | 14,49,81,161,134,74,164,88 | 46194586009/34139750400 |
| 4 | 14,13,19,35,196,200,176,112 | 235354602727/175575859200 |
| 5 | 14,21,35,81,138,196,168,112 | 13173920895631/9832248115200 |

For an initially uncovered set \(U\), let \(F_U(t)\) be its completion CDF. With \(a_U(u)=\sum_{v\sim u}1/|N(v)\cap U|\) and \(\lambda_U=|\bigcup_{u\in U}N(u)|\), the exact recursion is \(F_\varnothing=1\) and
\[
 F_U(t)=\sum_{u\in U}a_U(u)\int_0^t e^{-\lambda_U(t-s)} F_{U-u}(s)\,ds.
\]
Every coefficient is rational in the exponential-polynomial basis \(t^ke^{-jt}\), \(0\le j\le8\). The recursion integrates each basis monomial using the elementary antiderivative of \(s^ke^{(\lambda_U-j)s}\), or \(s^k\) if \(\lambda_U=j\). For each \(U\) the checker checks the constant and \(t=0\) coefficients. The survival function \(S_G=1-F_G\) has only exponents \(j=3,\ldots,8\). Integrating it termwise gives the means above.

The two equal distributions in indices 1 and 2 have a structural explanation: the bipartite double cover of any simple graph separates the clock/target incidence into two independent copies of the original incidence problem. Thus its completion CDF is the square of the original CDF, just as for two disjoint copies. In particular the cube is the bipartite double cover of \(K_4\).

For each \(i<j\) other than \((1,2)\), consider the coefficients \(d_m=m![t^m]e^{8t}(S_i-S_j)\). The certificate proves the following complete, infinite sign patterns:
* \(d_m=0\) for \(0\le m\le7\).
* For \((0,1),(0,2)\) the signs are negative for \(8\le m\le60\), positive thereafter.
* For \((0,3)\) they are negative for \(8\le m\le15\), positive thereafter.
* In every other case they are positive for \(m\ge8\).

These are not a finite-prefix extrapolation. For \(D=S_i-S_j=\sum c_{jk}t^ke^{-jt}\), the exact coefficient is
\[
 d_m=\sum_{j,k}c_{jk}(m)_k(8-j)^{m-k}.
\]
The script tests each coefficient through \(M=250\). For every \(m\ge M\), divide by \(5^m\): the \(j=3\) contribution is \(c_{30}+c_{31}m/5\) with \(c_{31}\ge0\), all other \(j=3\) coefficients zero. Terms with \(j=8\) vanish. The absolute value of all \(3<j<8\) contributions is at most
\[
 \sum_{j,k}|c_{jk}|(M/(8-j))^k((8-j)/5)^M.
\]
Indeed \((m)_k\le m^k\) and \(m^k r^m\) decreases for integer \(m\ge M\) when \(((M+1)/M)^k r<1\). These inequalities and strict dominance by the leading contribution at \(M\) are checked with rational arithmetic. Hence the coefficient signs hold at every index.

Consequently \(S_1=S_2>S_3>S_4>S_5\) for every \(t>0\), and \(S_0>S_4,S_5\) for every \(t>0\). Moreover \(D=S_0-S_1\) changes sign exactly once, negative to positive. Divide \(e^{8t}D(t)\) by \(t^{60}\). The negative terms of powers 8 through 60 become nondecreasing (some strictly increasing), and the positive terms of powers at least 61 are strictly increasing. The expression is strictly increasing on \((0,\infty)\), tends to \(-\infty\) at zero and eventually becomes positive (also evident from the positive \(t e^{-3t}\) leading term). Thus there is a unique \(t_*>0\) where \(D(t_*)=0\).

## Mean crossover

Write \(q(t)=1-e^{-3t}(1+3t+9t^2/2)\), \(Q(t)=q(t)^2\); the latter is the completion CDF of \(K_{3,3}\). Disjoint components evolve independently. Therefore the difference of the Poissonized means of \(b K_{3,3}+H\) and \(b K_{3,3}+B_0\) is
\[
 I(b)=\int_0^\infty Q(t)^b D(t)\,dt.
\]
This is well-defined and continuous for all real \(b\ge0\). The function \(I(b)/Q(t_*)^b\) is strictly increasing: for \(t<t_*\), \(D(t)<0\) and \(Q(t)/Q(t_*)<1\); for \(t>t_*\), both inequalities reverse. Thus the integrand after normalization increases strictly with \(b\) on both sides of \(t_*\).

The code certifies \(I(2\cdot10^{12})<0<I(3\cdot10^{12})\) by explicit interval integration, not floating-point quadrature. Its units are \(P^{-1}=2^{-192}\). For mesh size \(1/500\), it encloses \(e^{-1/500}\) with a 50-term alternating series and directed integer rounding. Repeated nonnegative interval multiplication bounds the exponential at each mesh point and its integer powers. The increasing function \(q^{2b}\) is enclosed by endpoint intervals obtained using binary exponentiation with directed rounding. On each mesh interval, each polynomial in \(t\) multiplying \(e^{-jt}\) is bounded by termwise endpoint extrema, then multiplied by the exponential endpoint interval and the interval for \(q^{2b}\), using all four endpoint products for signed terms. Summed rectangle bounds on \([0,30]\) enclose the integral there. The remaining absolute tail is bounded using \(Q^b\le1\) and
\[
 \int_T^\infty t^k e^{-jt}\,dt=e^{-jT}\sum_{\ell=0}^k\frac{k!T^\ell}{\ell!j^{k-\ell+1}}.
\]
The certified intervals, printed as approximate decimal renderings only, are respectively
\[
 [-3.906,-3.353]\,10^{-17},\qquad [5.243,5.565]\,10^{-17}.
\]
The sign assertions themselves compare exact fractions. Thus the unique \(b_*\) is within the stated bracket. Since \(S_1\) strictly dominates all other non-\(H\) distributions except its equal \(S_2\), those are exactly the possible subclass maximizing residuals.

## Eventual unrestricted optimizer and stochastic nonexistence

By [unrestricted stability and minimum residual theorem](unbounded-components-agent24.md), for fixed \(d=3\) all sufficiently large mean extremizers have the minimum residual order \(s\) not in \(K_{3,3}\) components. In the three admissible residue classes the minimum is 0, 4 or 8, respectively. The order-four residual is uniquely \(K_4\). The order-eight residual maximizing the eventual mean must be \(H\) by the exact crossover above, or just by its strictly largest eventual survival tail. At multiples of 6, [the Erlang subsolution](erlang-subsolution-agent24.md) proves the stronger every-order statement. This establishes theorem 1.

For theorem 2, take \(n=6b+8\). A graph with \(b'<b\) complete-bipartite components cannot stochastically dominate \(bK_{3,3}+H\). Indeed the earlier uniform vertex bound implies that the survival of the entire non-\(K_{3,3}\) residual at fixed order is \(O(t e^{-3t})\). Meanwhile
\[
 1-Q(t)^{b'} \sim 9b't^2e^{-3t}
\]
when \(b'>0\), and is zero for \(b'=0\). The coefficient \(9b'\) is smaller than \(9b\). At most \(b\) such components are possible because two remaining vertices cannot form a simple cubic graph. Among graphs with exactly \(b\) components, \(H\) has the unique strictly largest tail: its \(j=3\) leading coefficient of degree 1 is \(7064651/1080000>0\), whereas the other residuals have degree zero at that exponent (checked in the same recurrence). Therefore any graph dominating every other graph at this order would have to be \(bK_{3,3}+H\). But at every \(0<t<t_*\), its survival \(1-Q(t)^b F_H(t)\) is strictly smaller than that of \(bK_{3,3}+B_0\), by the negative sign of \(D(t)\). Contradiction. This also covers \(b=0\).

The stochastic statements are about the rate-one Poissonized time; they are not claims about the discrete step-count distribution. The conversion of mean times to discrete means by multiplication by \(n\) is exact.

## Reproduction and scope

Run python3 sims/cubic-residual-certificate-agent24.py from the problem directory. Local exact run passed all 553 normalized labelled graphs, all pairwise infinite-coefficient sign certificates, and both rational integral sign bounds. No third-party libraries are used. The result extends the all-degree and residual-order theorems; it does not duplicate the original Alon disproof in Deng--Wang (arXiv:2611.11345v1) or their degree-two theorem. Novelty and independent review remain open; no verified original-problem count increment. Effective global thresholds and all finite orders in the other two residue classes remain the main open questions.
