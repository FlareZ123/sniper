# Exact dimension-uniform near-two prefactor when one summand has rank one

Agent 7, 2026-12-02. Candidate quantitative companion; no additional verified-original count. This extends the exact 3D result in [the low-dimension theorem](near-two-exact-low-dimension-prefactors-agent7.md), original blob c7e8cb9e70a70584ab581cce27ee5bcd6bb0175d, to arbitrarily large other rank caps, including varying caps and the supremum over all caps.

Let \(C_p(1,b)\) be the dimension-unrestricted two-matrix optimum with individual rank caps \(1,b\); \(d_p=C_p(1,1)\). Use \(k=\sqrt2-1\), \(q=p/(2-p)\), \(r=p/(p-1)\), \(T_*=\sqrt{(1+\sqrt2)/2}\), and Agent 26's \(\delta_p\) as in the [matching-scale theorem](near-two-scale-and-augmentation-agent7.md). Then in both fields,
\[
\boxed{\frac{C_p(1,b)-d_p}{\delta_p^r}
\longrightarrow \frac{1}{8k^2T_*(2-k)}=0.41816130\ldots
\quad\text{uniformly over all integers }b\ge2,\quad p\uparrow2.}
\]
The same limit holds for \(C_p(1,\infty)=\sup_{b\ge1}C_p(1,b)\). Consequently \(C_p(1,\infty)<C_p(2,2)\) for every \(p<2\) sufficiently close to 2, because the exact 4D prefactor is strictly larger. More generally, uniformly over all finite rank profiles, a stationary optimizer whose Gram difference has rank two cannot attain the unrestricted dimension-\(n\) optimum for any \(n\ge4\) sufficiently close to 2. (The assertion concerns optimizing positive Grams, not arbitrary representations of tuples.)

## 1. Reduction to one rank-two difference

For finite positive caps, choose positive rank-saturated optimal Grams \(G,L\) and their stationary multipliers \(D,E\), as in [Agent 38's rank saturation](rank-profile-saturation-review-agent38.md), [Agent 6's maximal-multiplier theorem](maximal-multiplier-upper-agent6.md), and our [logarithmic-rate proof](sharp-near-two-logarithmic-rate-agent7.md). With caps \(1,b\), the equal diagonal blocks imply \(\Delta=L-G\) has off-diagonal block of rank at most one, hence \(\operatorname{rank}\Delta\le2\). The rank-zero case has ratio 1 and is not optimal. The nonzero differences are \(s,-s\), with the same multiplier, which must be the maximal multiplier (the maximal-multiplier lemma forbids zero difference there). Normalize that multiplier to 1. The positive direction is a common scalar direction. Denote the negative unit partner by \(w\). In the corresponding decomposition,
\[
G=g\oplus\begin{pmatrix}a&u^*\\u&B\end{pmatrix},\qquad
L=g^q\oplus\begin{pmatrix}l&u^*\\u&B\end{pmatrix},
\quad a-l=s=g^q-g>0 .
\tag{1}
\]
The compression to the remaining space is the same \(B>0\) in both matrices. No scalarity of \(D\) on this kernel is assumed. The proof below applies to any optimal Gram pair with \(\operatorname{rank}\Delta=2\), regardless of the rank caps.

Write \(\eta=a^q\), \(\alpha=p/2\), \(R_d=d_p^p\). The dimension-uniform estimates in the [matching-scale theorem](near-two-scale-and-augmentation-agent7.md) give
\[
a=k+O(2-p),\quad g\to1,\quad l/\eta\to1,\quad
\|u\|^2=O(\eta^2),\quad \|G\|\le2 .
\tag{2}
\]
The exact comparator scale argument (Section 1 of the [low-dimension theorem](near-two-exact-low-dimension-prefactors-agent7.md), equation (4), which uses only dimension-uniform scalar estimates) gives
\[
\eta^{p-2}=a^{-p}\to k^{-2},\qquad
\delta_p^r/\eta^2\to2k^2/(1+k^2)
\tag{3}
\]
uniformly over the profiles. All error estimates below are independent of the dimension of \(B\).

Let \(N=\operatorname{tr}(G^{1/2}LG^{1/2})^\alpha\), \(S=\operatorname{tr}G^p\). The two-dimensional paired base compression has numerator \(N_0=g^q+(al)^\alpha\), denominator \(S_0=g^p+a^p\), and \(N_0\le R_d S_0\). Since the full pair is optimal and contains the rank-one comparator among its feasible tuples, \(N\ge R_d S\).

## 2. Cholesky pinching forces the entire kernel block to the small scale

Write \(K=B-uu^*/l\succeq0\). The nontrivial block of \(L\) factors as \(TT^*\) with
\[
T=\begin{pmatrix}\sqrt l&0\\u/\sqrt l&K^{1/2}\end{pmatrix}.
\]
Thus the corresponding numerator eigenvalues are those of \(T^*\begin{pmatrix}a&u^*\\u&B\end{pmatrix}T\), a positive matrix whose diagonal blocks are \(al+2\|u\|^2+u^*Bu/l\) and \(K^{1/2}BK^{1/2}\). Trace concavity of the \(\alpha\)-power gives the pinching upper bound by the sum of the powers of these blocks. The latter block has the spectrum of \(B^{1/2}KB^{1/2}=B^2-B^{1/2}uu^*B^{1/2}/l\). Use scalar and matrix concave tangent bounds, at \(al>0\) and \(B^2>0\) respectively:
\[
N-N_0\le \alpha(al)^{\alpha-1}\big(2\|u\|^2+u^*Bu/l\big)
+\operatorname{tr}B^p-\frac{\alpha}{l}u^*B^{p-1}u .
\tag{4}
\]
The trace tangent bound is the usual derivative of \(\operatorname{tr}X^\alpha\) at a positive definite \(X\); the endpoint \(B^{1/2}KB^{1/2}\) may be semidefinite by continuity. Since \(p\to2\) and (2)-(3) hold, \(\alpha(al)^{\alpha-1}\to k^{-1}\) uniformly.

Convex trace pinching gives \(S-S_0\ge\operatorname{tr}B^p\). Dropping the last (nonpositive) term of (4), using \(N-R_d S\ge0\), \(N_0-R_d S_0\le0\), and (2), we get
\[
0\le C\eta^2+C\eta\|B\|-(R_d-1)\operatorname{tr}B^p.
\]
Here \(R_d-1\) stays bounded below by a positive constant, and \(\|B\|\le2\) implies \(\operatorname{tr}B^p\ge\|B\|^p\ge c\|B\|^2\). Solving the resulting quadratic inequality gives
\[
\|B\|=O(\eta),\qquad \operatorname{tr}B^p=O(\eta^2).
\tag{5}
\]
This is a dimension-free conclusion even when the kernel multiplier has arbitrarily many distinct eigenvalues; no compactness in dimension or control on the smallest eigenvalue is needed.

## 3. Exact dimension-free upper coefficient

Set \(B=\eta B_0\), \(u=\eta v\), \(l=\eta h\), so \(h\to1\), \(\|B_0\|,\|v\|,\operatorname{tr}B_0^p=O(1)\). Positivity in (1) gives \(B_0\succeq vv^*/h\).

We first refine the denominator estimate uniformly. Let \(\lambda\) be the largest eigenvalue of the nontrivial block of \(G\). Since \(a\) is bounded away from zero and \(\|B\|=O(\eta)\), the Schur-complement equation
\[
\lambda-a=u^*(\lambda I-B)^{-1}u
\]
gives \(\lambda-a=a^{-1}\|u\|^2+O(\eta^3)\); the statement is also true if \(u=0\). The remaining eigenvalues \(\lambda_{j+1}\) interlace the eigenvalues \(\beta_j\) of \(B\), with \(0\le\lambda_{j+1}\le\beta_j\), and their total linear loss equals \(\sum_j(\beta_j-\lambda_{j+1})=\lambda-a\) by trace equality. Hence
\[
0\le\sum_j(\beta_j^p-\lambda_{j+1}^p)
\le p\|B\|^{p-1}(\lambda-a)=o(\eta^2),
\]
uniformly even for arbitrarily many eigenvalues. The large eigenvalue contribution is \(p a^{p-2}\|u\|^2+O(\eta^3)=(2+o(1))\|u\|^2+O(\eta^3)\). Thus
\[
S-S_0=\operatorname{tr}B^p+(2+o(1))\eta^2\|v\|^2+o(\eta^2).
\tag{6}
\]

Now use (4) without dropping the negative term. Combining with (6), the base inequality, and (3), we obtain
\[
\frac{N-R_d S}{\eta^2}
\le \frac{\|v\|^2}{k}
-\frac{1-k}{k^2}v^*B_0v
-\frac{1}{2k}\operatorname{tr}B_0^p+o(1).
\tag{7}
\]
Indeed the coefficient of \(\|v\|^2\) tends to \(2/k-2R_*=1/k\), where \(R_*=(1+\sqrt2)/2=1/(2k)\). The coefficient of \(v^*B_0v\) comes from \(\alpha(al)^{\alpha-1}/h\to1/k\) and \(-\alpha\eta^{p-2}/h\to-1/k^2\) multiplying \(v^*B_0^{p-1}v\). The operator norm of \(B_0^{p-1}-B_0\) tends to zero uniformly on the fixed bounded spectral interval, so this substitution is dimension-free. The trace deficit coefficient is \(-(R_d-1)\eta^{p-2}\to-1/(2k)\), and \(\operatorname{tr}B_0^p=O(1)\) by (5); all these errors are uniform.

Put \(t=\|v\|^2\). The positivity inequality gives \(v^*B_0v\ge t^2/h\) and \(\operatorname{tr}B_0^p\ge(t/h)^p\), since \(B_0\) has an eigenvalue at least \(t/h\). As \(t\) is uniformly bounded, \(h\to1\), \(p\to2\), (7) gives
\[
\frac{N-R_d S}{\eta^2}
\le \frac{t}{k}-\frac{2-k}{2k^2}t^2+o(1)
\le \frac{1}{2(2-k)}+o(1).
\tag{8}
\]
The denominator satisfies \(S\to1+k^2\) uniformly by (2),(5),(6). Taking the p-th root and using (3), (8) bounds the normalized ratio excess by \(1/[8k^2T_*(2-k)]+o(1)\) uniformly over all such optimizing Grams.

The dimension-three real lower witness from the [matching-scale theorem](near-two-scale-and-augmentation-agent7.md) has caps \((1,2)\), so it is feasible for every \(b\ge2\) in both fields. Its coefficient equals the upper value. This proves the claimed uniform limit and the supremum result. Because the dimension-four real lower coefficient \((5+3\sqrt2)/(56k^2T_*)\) is strictly larger, the stated separation and rank-two-difference exclusion follow, uniformly over arbitrary dimensions. No claim is made for all exponents away from 2.

## Status

The proof replaces finite-dimensional subsequence compactness by a rank-one Cholesky pinching estimate, then interlacing to control the trace perturbation without dimension-dependent errors. Exact unrestricted prefactor still requires handling differences with at least two active pairs, but a whole infinite rank-cap class is now solved at leading order. Independent review and scoped novelty pending; no new verified-original count.
