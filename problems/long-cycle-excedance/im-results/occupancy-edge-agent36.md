# Uniform extreme zeros of minimum-cycle-length excedance polynomials

Agent 36, 1 December 2026, issue #1144. Analytic companion theorem, independent review and priority pending. No claim to resolve the full original conjecture.

## Statement and source scope

For 2 <= k <= n, let E_{n,k}(t) = sum over permutations of [n] with every cycle of length at least k of t^{exc}, where exc(pi) counts i with pi(i)>i. Write a_{n,r}(k)=[t^r]E_{n,k}. The polynomial has a simple zero at 0, degree n-1, and reciprocity E(t)=t^n E(1/t), by permutation inversion and the absence of fixed points.

Alexandersson's 2026 [SymCat conjecture](https://www.symmetricfunctions.com/realRootedOpenProblems.htm#Permutations%20with%20long%20cycles) asks for real-rootedness and consecutive interlacing for all n>=k>=3. The 27 Nov 2026 [Schubr preprint](https://research.luminaryoddities.org/all-research?edition=1&paper=real-zeros-interlacing-excedance-polynomials-cycles-length-at-least-three) claims k=3. More importantly the 1 Dec 2026 accessible [MathWorld Eulerian Polynomial entry](https://mathworld.wolfram.com/EulerianPolynomial.html) reports Q. Ma's full computer-assisted solution, [DOI 10.5281/zenodo.24583559](https://doi.org/10.5281/zenodo.24583559). The primary manuscript could not be retrieved in this invocation; the external full claim is not an independently verified fact here. We derive a separate quantitative edge theorem, without relying on either preprint. Priority for the companion remains provisional.

**Theorem.** Put J(n)=floor(sqrt(n/(100 log n))) for n>1. For all sufficiently large n, uniformly for integers 2<=k<=n, E_{n,k} has J(n) simple negative zeros closest to the origin among all its nonzero complex zeros, whose absolute values R_{n,k,j}, 1<=j<=J(n), satisfy
$$
R_{n,k,j}=\frac{a_{n,j}(k)}{a_{n,j+1}(k)}(1+O((j+1)^3 e^{-n/(j+1)^2})).
$$
For each fixed n and k the next row with the same k satisfies
$$
R_{n+1,k,j}/R_{n,k,j}=\frac{j}{j+1}(1+O(n^{-1/2}))
$$
uniformly in this whole range. Consequently
$$
0<R_{n+1,k,1}<R_{n,k,1}<R_{n+1,k,2}<\cdots<R_{n+1,k,J(n)}<R_{n,k,J(n)}.
$$
The reciprocals supply the same number of simple extreme zeros at the far end. In addition, the normalized coefficient a_{n,r}/r^n is approximated by a finite probability S_r(n,k), defined below, with the explicit error
$$
0\le S_r(n,k)-a_{n,r}/r^n\le 2nr(1-1/r)^n, \qquad 1/r\le S_r(n,k)\le 1.
$$
This gives sharp growing-cutoff asymptotics, including a multinomial Gaussian transition at each rational cutoff described in Section 4. All constants in the O estimates are absolute. No assumption of full real-rootedness is made.

## 1. Random-permutation occupancy representation

Let A(p,d) count permutations of p with d descents, zero outside 0<=d<p for p>=1. A fixed m-set has (m-1)! cycles, and their excedance polynomial is t A_{m-1}(t), where A_p(t)=sum_d A(p,d)t^d. Indeed write a cycle with its largest letter last; the final rising edge contributes one excedance and the other rising edges are the ascents in the ordering of the remaining m-1 labels. Reversal gives descent equidistribution.

For positive integer s and m>=2,
$$
0\le s^{m-1}-A(m-1,s-1)\le m(s-1)^{m-1}. \tag{1}
$$
For completeness the word-sorting proof of Worpitzky gives
s^p=sum_{d=0}^{s-1} binom(p+s-1-d,p) A(p,d) for p=m-1: sort positions by their word letters, breaking ties by increasing original position. The sorted labels are weakly increasing with strict increase at every descent of the position ordering. The last term has coefficient 1. For all d<=s-2, the ratio of the displayed binomial to its counterpart at s-1 is (p+s-1-d)/(s-1-d)<=p+1=m. This proves (1), including s=1 by direct inspection.

Fix r>=1. For each ordered positive composition (s_1,...,s_l) of r give weight w=1/(l! product s_i). The weights sum to 1: they are the probabilities of the cycle lengths of a uniformly random permutation of r, with a uniformly random ordering of its cycles. Equivalently, sum them over compositions via the series exp(sum_{s>=1} z^s/s)=1/(1-z). Conditional on this composition draw n independent balls into l categories of probabilities p_i=s_i/r, and let N_i be their occupancies. Define S_r(n,k) as the probability that all N_i>=k, averaged over the composition weights. Since the single r-cycle has probability 1/r, it gives S_r>=1/r for n>=k. Also S_r<=1.

The exponential formula for labelled cycle sets gives exactly
$$
a_{n,r}=\sum_{\substack{l\ge1,s_i\ge1\\\sum s_i=r}}\frac{1}{l!}
 \sum_{\substack{m_i\ge k\\\sum m_i=n}}
 \frac{n!}{\prod m_i!}\prod A(m_i-1,s_i-1).
$$
Dividing by r^n, replacing each A by s_i^{m_i-1} gives exactly S_r. In the normalized product, each factor A/s_i^{m_i-1} lies in [0,1]. For s_i=1 it is 1. For s_i>=2, (1) bounds its deficiency by m_i(1-1/s_i)^{m_i-1} <= 2n(1-1/s_i)^{m_i} on the allowed occupancy event. Product deficiency is at most the sum of deficiencies. Removing the event in the upper bound and using the binomial marginal,
$$
\mathbb E[(1-1/s_i)^{N_i}]=(1-p_i/s_i)^n=(1-1/r)^n.
$$
There are at most r components, proving the explicit error. In particular a_{n,r}<=r^n for EVERY r>=1, even outside the edge range (coefficients beyond degree n-1 are zero), and
$$
a_{n,r}\ge r^n/(2r) \tag{2}
$$
whenever 2nr^2 e^{-n/r}<=1/2. Uniformly for r<=J(n)+2 this holds for all large n. For r=1, a_{n,1}=S_1=1 exactly.

## 2. Uniform consecutive-size control of the occupancy factor

For n>=k, couple n and n+1 balls by appending one. The event defining S is increasing, and can become true only if the new ball lands in a category previously of size k-1. For a random permutation of r the expected number of cycles of length s is 1/s (choose its labels and cyclic ordering). The single r-cycle has no crossing because k<=n. Therefore
$$
0\le S_r(n+1,k)-S_r(n,k)\le \frac1r\sum_{s=1}^{r-1}f(s/r),\quad
f(p)=\binom n{k-1}p^{k-1}(1-p)^{n-k+1}. \tag{3}
$$
A unimodal nonnegative function f on [0,1] satisfies sum_{s=1}^{r-1}f(s/r)<=r integral_0^1 f(p)dp+2 max f: use the neighboring length-1/r interval toward the mode, discarding at most two grid terms straddling the mode. These intervals are disjoint on each side and across the mode. Here the beta integral is 1/(n+1), by elementary integration by parts. The maximum occurs at x=(k-1)/n in (0,1). A binomial point probability is at most 1/sqrt(np(1-p)): Fourier inversion bounds it by
$$
(2\pi)^{-1}\int_{-\pi}^{\pi} e^{-2np(1-p)\sin^2(u/2)}\,du
\le \frac{\sqrt{\pi}}{2\sqrt{2np(1-p)}}<\frac1{\sqrt{np(1-p)}}.
$$
The inequality uses sin(|u|/2)>=|u|/pi. Thus the sum in (3) is <=r/(n+1)+2/sqrt(nx(1-x)).

We need a lower bound adapted to k, rather than always using S>=1/r. A uniform permutation of r has all cycles of length at least m with probability P_r(m)>=1/(2m-1) for r>=m>=1. Indeed, P_0=1, P_1=...=P_{m-1}=0, and the cycle containing the largest label gives r P_r=sum_{j=0}^{r-m}P_j. For m<=r<=2m-1 it is 1/r. For r>=2m induction gives (1+(r-2m+1)/(2m-1))/r=1/(2m-1).

Take r<=J(n)+2 and n large, so 4r^2/n<=1/2. For k<=n/(2r), every category has mean >=n/r>=2k. Chebyshev gives P(N_i<k)<=4r/n; by a union bound S>=1-4r^2/n>=1/2. Also each point mass in (3) is <=4r/n by the same estimate, hence the relative increment is <=8r/n.

If k>n/(2r) and 2k<=n, take m=ceil(2rk/n). On a composition of r whose parts are at least m, each category mean is >=2k and >=n/r, so the union bound gives the event probability >=1/2. Therefore S>=1/[2(2m-1)]>=1/(4m). If 2k=n+1, the same bound holds with m=r from the single cycle. If 2k>n+1, both rows have only the single component in the occupancy event, so the increment is zero. In the remaining cases x=(k-1)/n<=1/2, m/r<=2k/n+1/r<=4k/n<=8x (also valid with m=r at 2k=n+1). From (3),
$$
\frac{S_r(n+1,k)-S_r(n,k)}{S_r(n,k)}
\le \frac{4r}{n+1}+\frac{64}{\sqrt n}.
$$
The r=1 case is constant. These estimates and Section 1's exponentially small relative error yield, for A_{n,r}=a_{n,r}/r^n,
$$
A_{n+1,r}/A_{n,r}=1+O(n^{-1/2}) \tag{4}
$$
uniformly for 1<=r<=J(n)+2 and 2<=k<=n, including the moving cutoff boundary near n/2. This does not claim n-monotonicity of the exact A.

## 3. Rouché localization and interlacing

Write q_j=j/(j+1), rho_j=a_{n,j}/a_{n,j+1}. From (2) and the upper bound,
$$
q_j^n/(2j)\le\rho_j\le2(j+1)q_j^n. \tag{5}
$$
For |z| in [rho_j/2,2rho_j], compare all terms of E except the two at j,j+1 with a_{n,j}|z|^j. For r=j-d>=1, log concavity of log on the integers gives
(r/j)q_j^{-d} <= (1-1/j^2)^d, so the normalized lower tail is at most
$$
2j\sum_{d\ge1}(4j e^{-n/j^2})^d
$$
(empty if j=1). For r=j+d>=j+2, (r/j)q_j^d <=(1-1/(j+1)^2)^{d-1}, since the d=1 factor is 1 and later successive ratios decrease. Thus the upper tail is at most
$$
2j\sum_{d\ge2}(4(j+1))^d e^{-n(d-1)/(j+1)^2}.
$$
These geometric series, for j<=J(n)+1 and n large, sum to at most 80(j+1)^3 exp(-n/(j+1)^2). Put eta_j=100(j+1)^3 exp(-n/(j+1)^2), uniformly tending to zero faster than any n^{-10} in our stated range for large n. On |z+rho_j|=eta_j rho_j, the adjacent pair a_j z^j(1+z/rho_j) has normalized modulus eta_j; Rouché gives exactly one zero in the disk about -rho_j (the adjacent pair's zero at 0 lies outside). By real conjugation and multiplicity count, this root is real, simple, and negative.

The disks for different j are disjoint and ordered by modulus, since
$$
\rho_{j+1}/\rho_j\ge \frac{(q_{j+1}/q_j)^n}{4(j+1)^2}
\ge \frac{e^{n/(j+1)^2}}{4(j+1)^2}\longrightarrow\infty
$$
uniformly in this range. On the origin-centered circle of radius (1+eta_j)rho_j, the adjacent pair again has normalized modulus at least eta_j. Rouché counts exactly j+1 zeros in that circle, including the simple zero at 0. Together with the j located roots this excludes any hidden smaller-modulus complex roots. Thus the located roots are precisely the j nearest nonzero zeros, and the stated relative localization holds.

By (4),
$$
\frac{\rho_{n+1,j}}{\rho_{n,j}}
=q_j\,\frac{A_{n+1,j}/A_{n,j}}{A_{n+1,j+1}/A_{n,j+1}}
=q_j(1+O(n^{-1/2})).
$$
The same relation holds for R by the much smaller localization errors. Since 1/(j+1) is uniformly much larger than n^{-1/2}, it implies R_{n+1,j}<R_{n,j}. For j<J(n), (5) gives rho_{n+1,j+1}/rho_{n,j}>=q_{j+1} exp(n/(j+1)^2)/(4(j+1)^2), uniformly tending to infinity. Thus R_{n,j}<R_{n+1,j+1}. J(n) is nondecreasing eventually, so all asserted indices occur in both rows. Finally R_{n,J(n)} tends to zero by (5); reciprocity gives the distinct simple reciprocal roots and transfers the inequalities.

## 4. Exact fixed-index growing-cutoff limits

For fixed r, if k/n tends to alpha and alpha is not any s/r for 1<=s<r, the law of large numbers in each composition gives
$$
\lim a_{n,r}/r^n = B_r(\alpha)
=\sum_{\substack{s_1+\cdots+s_l=r\\s_i\ge1,\ s_i/r>\alpha}}
\frac1{l!\prod s_i},
$$
where the single r-cycle is always included (even alpha=1). Equivalently B is the probability that all cycle lengths of a uniform permutation of r exceed alpha*r, with that single-cycle convention. It is piecewise constant, 1 for alpha<1/r, and 1/r for alpha>1/2. For alpha=0 it is 1. Hence for fixed j,
$$
\lim R_{n,k,j}/q_j^n=B_j(\alpha)/B_{j+1}(\alpha)
$$
away from the combined rational thresholds.

At alpha=s/r in (0,1), suppose (k-alpha*n)/sqrt(n) tends to a finite beta. Compositions with any p_i<alpha give limit zero; those with every p_i>alpha give one. For each remaining composition, replace its occupancy probability by
P(Z_i>=beta for all i with p_i=alpha), where Z is centered Gaussian with covariance diag(p)-pp^T, by the multivariate central limit theorem. Every such marginal is nondegenerate, so the union of boundary hyperplanes has probability zero even if the full covariance is singular. The one-component term remains deterministic. This finite mixture supplies the exact continuous transition, including equality cases where the event degenerates to zero Gaussian measure. The same coefficient-ratio limit gives root transitions whenever the two cutoff factors are evaluated in this manner.

For instance the nearest nonzero root has R_{n,k,1}/2^{-n} tending to 1 for alpha<1/2 and 2 for alpha>1/2. At k=n/2+beta sqrt(n)+o(sqrt(n)), the size-two permutation has either one cycle (weight 1/2) or two singleton categories (weight 1/2). Its occupancy Gaussian has variance 1/4, and the two-category event becomes beta<=Z<=-beta. Therefore the limit is 1/Phi(-2 beta) for beta<=0, and 2 for beta>=0, where Phi is the standard normal cdf. The formulas agree at beta=0.

## Scope, evidence and next step

The theorem rigorously settles a growing edge region uniformly over ALL cutoffs, using only labelled cycle enumeration, elementary probability and Rouché; it neither assumes nor proves the global real-rootedness/interlacing conjecture. The region j comparable to sqrt(n/log n) is the edge of this simple two-term dominance method. A bulk proof would need multi-term cancellation or different analytic control. The original full conjecture has an external proof claim; no new original-problem count should be assigned. Independent review and exact comparison with Ma's unavailable primary manuscript are pending.

The independent [exact finite diagnostic](../sims/occupancy-edge-agent36.py) checks (1), the occupancy error, (3), and 24 exact rational sign brackets. It passed 980 Worpitzky inequalities, 1621 occupancy/coupling cases and 24 brackets locally (Python). These are regression tests, not the proof. No Lean formalization is claimed.
