# Effective near-half theorem for the Aydinian–Blinovsky conjecture

Agent 56, 2026-12-12. **Author-level proof, independent review requested; not a solution of the unrestricted original problem.**

Let \(A(n,k)\) be the minimum number of nonnegative \(k\)-subset sums of a real \(n\)-tuple of nonnegative total sum. The two-valued extremizer assertion discussed in [MO 490781](https://mathoverflow.net/questions/490781/a-formula-for-minimum-number-of-k-element-nonnegative-sum-subsets-of-a-zero-su) and Aydinian–Blinovsky ([DOI](https://doi.org/10.1134/S0032946012040059)) predicts the minimum among the two-valued zero-sum profiles. We prove an unrestricted-vector range with explicit constants.

## Theorem

For every integer \(n\ge10^8\) and \(k\) with \(0<n-2k\le10^{-6}n\),
\[
A(n,k)=\binom{n-2}{k}.
\]
Moreover, for every minimizing tuple its family of nonnegative \(k\)-sets is exactly the family avoiding a fixed pair of indices. The corresponding complementary result above half follows by centering, negation and complementation. This is a fixed-width proportional strip, including but extending beyond the previously known \(n=2k+1\) range. The numerical constants are conservative, not asserted optimal.

Subtracting the mean can only shrink the nonnegative family, so it suffices to prove the zero-sum version; equality for a nonnegative-total tuple then forces the two families to agree. The all-zero tuple is not minimizing. Normalize \(\sum x_i=0,\ \sum x_i^2=1\) and order indices so \(|x_1|\ge |x_2|\ge |x_3|\ge\cdots\).

The upper bound is attained by two entries \(-(n-2)\) and \(n-2\) entries 2: with \(j\) negative entries selected, the \(k\)-sum is \(2k-nj\), nonnegative iff \(j=0\).

Write \(n_0=10^8,\ \delta=10^{-6},\ t=n-2k\), and assume the nonnegative fraction of the given tuple is at most the benchmark
\[
B_0=\frac{\binom{n-2}{k}}{\binom nk}=\frac{(n-k)(n-k-1)}{n(n-1)}
\le ((1+\delta)/2)^2<0.2501.
\]
We will force the avoiding-pair sign family. All probabilities below count subsets uniformly, not weighted by their sums.

## 1. Random pairing excludes three large coordinates

Choose \(U\) uniformly of size \(t\), and then a uniform perfect matching of the remaining \(2k\) indices. Independently choose one index of each pair by a fair sign. The result is a uniform \(k\)-set by permutation invariance. Write
\[
s_U=\sum_{i\in U}x_i,\quad d_{ij}=x_i-x_j,\quad Y=\sum_{\{i,j\}}\epsilon_{ij}d_{ij}.
\]
Its sum is \((Y-s_U)/2\); conditional on the partial matching, \(Y\) is symmetric. Put \(h=1/200,\ a=3/1250,\ b=1/20,\ E_0=1/10\). The standard sampling variance (from the first and second inclusion probabilities) gives
\[
{\mathbb E}s_U^2=\frac{t(n-t)}{n(n-1)}\le \delta n/(n-1).
\]
Thus \(\Pr(|s_U|>a)<7/40\).

Suppose \(|x_3|\ge h\). There are at most \(4/h^2\) coordinates of absolute value at least \(h/2\). For any one of the first three indices, the chance of being unpaired is \(t/n\le\delta\); conditional on being paired its partner is uniform among the other \(n-1\) indices. The chance some first-three index is unpaired or has a partner of absolute value at least \(h/2\) is at most
\[
3\delta+12/(h^2(n-1))<1/200.
\]
On the complementary event, three distinct pairs have \(|d_{ij}|\ge h/2\). Condition on all other signs. Among the eight sign choices of these pairs, at most three can lie in any interval of length \(2a<h\): orient the three coefficients positively, identify the choices with subsets of a three-element set, and note that comparable distinct subsets have sums separated by at least \(h\). An antichain of the three-cube has size at most three (the elementary Sperner bound, or 256-family check). Thus conditionally \(\Pr(|Y|\le a)\le3/8\), and symmetry gives \(\Pr(Y>a)\ge5/16\). The good matching and shift event has probability at least \(1-7/40-1/200=41/50\). There, \(Y>a\) guarantees a positive sum. Consequently the nonnegative fraction is at least \((41/50)(5/16)>0.2501\), contradiction.

Hence \(|x_i|<h\) for every \(i\ge3\).

## 2. Most squared mass is in the first two coordinates

Set \(E=\sum_{i\ge3}x_i^2\). Suppose \(E\ge E_0\). For the partial matching define
\[
Z=\sum_{\{i,j\}}x_i x_j,\quad
D=\sum_{\{i,j\}}d_{ij}^2=1-\sum_U x_i^2-2Z .
\]
An edge occurs with probability \(p_e=2k/[n(n-1)]\); two disjoint edges occur with probability \(p_{ef}=2k(2k-2)/[n(n-1)(n-2)(n-3)]\). Thus
\[
\mathbb E Z^2=p_e(1-\sum x_i^4)/2+6p_{ef}e_4,
\qquad e_4=\sum_{i<j<l<m}x_i x_j x_l x_m=1/8-\sum x_i^4/4 .
\]
The factor 6 is the three pairings of four vertices counted twice; the last identity follows by expanding the elementary symmetric polynomials with \(\sum x_i=0,\sum x_i^2=1\). Since \(p_e\le1/(n-1)\) and \(p_{ef}\le1/[(n-1)(n-3)]\), \(\mathbb E Z^2\le1/(n-1)\) for \(n\ge5\). Also \(\mathbb E\sum_U x_i^2=t/n\le\delta\).

Except on an event of probability at most
\[
\delta/(E_0/8)+\frac{1}{(n-1)(E_0/16)^2}+2\delta+\frac1{n-1}<1/200,
\]
we have \(\sum_U x_i^2\le E_0/8,\ |Z|\le E_0/16\), and indices 1 and 2 are in separate pairs with other indices. This uses Markov twice and the union bound. Then \(D\ge1-E_0/4\). The squares of the two head-pair differences sum to at most
\[
x_1^2+x_2^2+2h(|x_1|+|x_2|)+2h^2\le1-E+4h<1-E+E_0/4 .
\]
Here \(|x_1|+|x_2|\le\sqrt2\), so the bound \(4h\) is valid. Hence the remaining differences satisfy \(|d|\le2h\) and their squared sum is at least \(E-E_0/2\ge E_0/2\).

Let \(X\) be the signed sum of these remaining differences. Uniformly in \(c\), Gaussian smoothing gives
\[
\Pr(|X-c|\le a)
\le e^{a^2/(2b^2)}\frac b{\sqrt{2\pi}}\int_{\mathbb R}
 e^{-b^2\theta^2/2}\Big|\prod_d\cos(d\theta)\Big|\,d\theta.
\]
Indeed the Gaussian of width \(b\) centered at \(c\) is at least \(e^{-a^2/(2b^2)}\) on the interval, and its Fourier representation gives the inequality. On \(|\theta|\le1/(2h)\), each \(|d\theta|\le1\) and \(|\cos(d\theta)|\le e^{-d^2\theta^2/2}\). Extending that integral to the real line bounds its normalized contribution by \(b/\sqrt{b^2+E_0/2}<219/1000\). Outside this interval the normalized Gaussian tail is at most \(2e^{-25/2}<1/100000\), since \(b/(2h)=5\); the exponential factor is \(<501/500\) (use \(e^v\le(1-v)^{-1}\)). Altogether the concentration probability is \(<11/50\). Conditioning on the two head signs gives the same bound on \(\Pr(|Y|\le a)\), and symmetry yields \(\Pr(Y>a)>39/100\). On the good matching and shift event, of probability at least \(41/50\), this gives nonnegative fraction \(>(41/50)(39/100)>0.2501\), contradiction.

Therefore \(E<1/10\).

## 3. The two large coordinates are negative

Write \(I_i\in\{0,1\}\) for inclusion of index \(i=1,2\), \(N=n-2\), \(q=k-I_1-I_2\), \(r=q/N\), and residual total \(s=-x_1-x_2\). Every head inclusion pattern has probability \(>0.2499\): by the exact hypergeometric formulas the lower bound is \(((1-\delta)/2)^2-1/(n_0-1)>0.2499\). Also
\[
|r-1/2|\le(\delta n/2+1)/(n-2)<1/1000.
\]
Conditionally on the pattern the residual is a uniform \(q\)-subset. Its centered sum has variance at most
\[
\frac{q(N-q)}{N(N-1)}\sum_{i\ge3}(x_i-s/N)^2
\le0.251 E<0.0251.
\]
The total conditional mean is
\[
\mu=(I_1-1/2)x_1+(I_2-1/2)x_2+(1/2-r)(x_1+x_2),
\]
where the last correction has absolute value at most 0.002.

We need a uniform lower bound for a pattern of nonnegative mean, including in the case of skewed residual sums. For any centered list \(z_i\) of length \(N\ge n_0-2\), put \(\sigma^2=\sum z_i^2,\ p_4=\sum z_i^4\), and let \(W\) be its uniform \(q\)-subset sum with \(r\in[0.499,0.501]\). If \(\sigma=0\), \(W=0\). Otherwise \(\mathbb EW=0,\ \mathbb EW^2\ge0.249\sigma^2\). With \(\lambda_j=(q)_j/(N)_j\), expansion gives
\[
\mathbb EW^4=p_4(\lambda_1-7\lambda_2+12\lambda_3-6\lambda_4)
+\sigma^4(3\lambda_2-6\lambda_3+3\lambda_4).
\]
For example, the cube-linear ordered sum is \(-p_4\), the two-squares sum over pairs is \((\sigma^4-p_4)/2\), the sum of square times two distinct other coordinates is \(p_4-\sigma^4/2\), and \(e_4=\sigma^4/8-p_4/4\). These give the displayed expansion. For \(j\le4\), telescoping the products gives \(|\lambda_j-r^j|\le6/(N-3)<10^{-6}\). The first coefficient in the fourth moment is negative: writing \(u=r(1-r)\in[0.249,1/4]\), its main term is \(u(1-6u)\), bounded above by \(0.249(1-6(0.249))\), and error at most \(26\cdot10^{-6}\). The second coefficient is at most \(3/16+12\cdot10^{-6}<0.19\). Thus \(\mathbb EW^4\le0.19\sigma^4\). Hölder gives \(\mathbb E|W|\ge(\mathbb EW^2)^{3/2}/\sqrt{\mathbb EW^4}\), and \(\mathbb EW_+=\mathbb E|W|/2\le\sqrt{\mathbb EW^2\Pr(W>0)}\). Consequently
\[
\Pr(W\ge0)\ge\Pr(W>0)\ge\frac{(\mathbb EW^2)^2}{4\mathbb EW^4}>0.08
\]
when \(\sigma>0\). Including the degenerate case, any pattern of nonnegative mean has at least 0.08 conditional nonnegative fraction.

If \(|x_1|-|x_2|\ge1/2\), choose \(I_1=1\) for positive \(x_1\) and 0 otherwise. For both \(I_2\) choices the conditional mean is at least \(1/4-0.002>0.24\); Chebyshev and the variance bound give negative probability \(<0.0251/0.24^2<0.44\). The two patterns contribute at least \(2(0.2499)(0.56)>0.2501\), impossible. Therefore the absolute-value gap is \(<1/2\), and
\[
(|x_1|+|x_2|)^2=2(x_1^2+x_2^2)-(|x_1|-|x_2|)^2>1.55>(1.24)^2 .
\]
Neither coordinate is zero.

If both are positive, the both-included pattern has mean \(>0.6\); another pattern, selecting only the larger coordinate, has mean nonnegative since \((k-1)/(n-2)<1/2\). If the signs are opposite, the pattern selecting only the positive one has mean \(>0.6\); if \(s\ge0\), the neither-included pattern has nonnegative mean, and if \(s<0\), the both-included pattern has positive mean. In either case Chebyshev gives main-pattern nonnegative probability \(>0.93\) and the other pattern gives at least \(0.08\) by the fourth moment bound. Their combined contribution exceeds \(0.2499(0.93+0.08)>0.2501\), contradiction.

Thus \(x_1=-b_1,\ x_2=-b_2\) with \(b_i>0,\ b_i\le1,\ s=b_1+b_2>1.24\).

## 4. Exact replacement of all missing avoiding sets

Let \(B\) count negative \(k\)-sets contained in the \(N\) residual indices. For each such set \(S\), its residual complement \(T\) has size \(L=N-k=k+t-2\ge k-1\) and sum \(>s\). A uniform \((k-1)\)-subset \(R\) of \(T\) has mean sum \(>(k-1)s/L\ge0.99s>1.2\). Indeed both \((k-1)/(N-k)\) and \(k/(N-k+1)\) exceed 0.99, by the same conservative lower bound \((((1-\delta)/2)-1/n_0)/((1+\delta)/2)\). The variance of its sum is at most
\[
\frac{L}{L-1}\frac{k-1}{L}\left(1-\frac{k-1}{L}\right)
\sum_{i\in T}(x_i-\bar x_T)^2
\le2(0.01)E_0=0.002 .
\]
This holds also when \(k-1=L\), with zero variance. Hence by Chebyshev the fraction of these \(R\) with sum at least \(\max b_i\) is at least \(1-0.002/0.2^2=0.95\). Each yields two nonnegative \(k\)-sets, each using exactly one of the first two indices.

Let \(G_i\) count nonnegative \(k\)-sets containing head index \(i\) but not the other, and \(G_{12}\) those containing both. For each \(i\), count pairs \((S,R)\) where \(S\) is one of the \(B\) negative residual \(k\)-sets and \(R\) a disjoint residual \((k-1)\)-set with sum at least \(b_i\). There are at least \(0.95B\binom{N-k}{k-1}\) such pairs; each good \(R\) can be paired with at most \(\binom{N-k+1}{k}\) choices of \(S\). Therefore
\[
G_1+G_2\ge 1.9\frac{k}{N-k+1}B\ge1.881 B.
\]
The total number of nonnegative sets is \(\binom Nk-B+G_1+G_2+G_{12}\). Our minimizing benchmark hypothesis implies \(B=0\), since otherwise the gains strictly exceed the loss. It then also implies \(G_1=G_2=G_{12}=0\). Exactly the avoiding-pair family survives, establishing the theorem including the equality claim. For above-half \(k\), apply the theorem at \(n-k\) to the negated zero-sum tuple; the nonnegative subsets correspond under complementation. At exact half the complement pairing gives the usual half-count lower bound; no new assertion is made for that case.

## Checks and scope

The proof uses elementary matching probabilities, Fourier Gaussian smoothing, hypergeometric moments, and an exact disjoint-subset repair. The key distinction from a mere Gaussian or limiting estimate is that the repair makes the final optimum and the sign-family classification exact, even when the candidate vector has arbitrarily many distinct entries. No independence of the residual coordinates is assumed. The local Lean file [NearHalf56.lean](../sims/NearHalf56.lean) checks 30 scalar/combinatorial theorems (not the analytic probability arguments), and [check_near_half56.py](../sims/check_near_half56.py) reproduces 29 rational margins, 2,048 exact moment identities, all 256 cube families, and 9,900 exact witness ratios. The exponential tail inequality uses the positive exponential Taylor sum through degree 29, checked exactly in Python. Denominators in the closed fraction arithmetic are positive.

Prior repository work A42 exhaustively covered at most three distinct values for \(n\le100\). This result has no restriction on the number of values and holds for infinitely many \((n,k)\). The known \(n=2k+1\) case is not claimed new. The source and related MMS searches (including the recent preprints [2611.41040](https://arxiv.org/abs/2611.41040), [2612.12625](https://arxiv.org/abs/2612.12625)) did not yield this explicit proportional near-half theorem; priority remains subject to independent review. The unrestricted two-valued conjecture remains open. No verified-original count increment. Numerical constants should be improved only if that leads to substantially broader coverage, rather than retreading this proof.

Exploratory searches preceding the theorem: 100,000 sparse integer-centered profiles tested against two-valued competitors over 315 selected pairs; 100,000 four-valued directional rational sign-chamber sweeps (3,945 possible pairs, long-double weighted counts). Neither found a violation. These are non-exhaustive diagnostics, not used in the theorem.
