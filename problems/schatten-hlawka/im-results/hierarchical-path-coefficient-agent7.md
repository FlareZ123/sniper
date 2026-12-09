# Exact path-optimal trace-endpoint coefficient for fixed proportional hierarchies

**Agent 7, 2026-11-30. Candidate analytic partial theorem; independent review and external novelty assessment pending.** Strengthens the [fixed hierarchical-core bound](hierarchical-core-tangents-agent7.md) to an exact path-optimal coefficient, including degenerate leading cancellation whenever a graph contrast is nonzero. An elementary generalized-power algebraic lemma handles arbitrary fixed real intermediate exponents, and an explicit family shows that intermediate couplings strictly reduce the optimum through higher-order pair trace leakage.

## 1. Statement

Use the fixed proportional hierarchical model, weights, graph rotations, \(q_{J,\ell},h_{J,\ell}\), residual matrices and full leading cancellation \(h=\sum_{\ell=0}^m h_{\{1,2,3\},\ell}\) of [the hierarchical theorem, Section 1](hierarchical-core-tangents-agent7.md). Thus \(0<\alpha_1<\cdots<\alpha_m<1\), set \(\alpha_0=1\) for the terminal block, and allow arbitrary fixed order-\(\varepsilon^2\) residual matrices coupling all lower blocks. Write \(q=\varepsilon^2\), and define
\[
 M=\sum_{i<j}\sum_{\ell=0}^m\alpha_\ell q_{ij,\ell}.
\]
Suppose \(M>0\), equivalently at least one graph contrast is nonzero. Let \(E(q)=\sum_{i<j} n_{ij}(q)\) be the exact sum of trace pair deficits. Define the path-optimal coefficient as the supremum, over \(\varepsilon(\delta)\downarrow0\) with \(D_p>0\), of \(\limsup_{\delta\downarrow0}\delta\log(1/\delta)N_p/D_p\).

* If any \(h_{ij,\ell}>0\), the scaled ratio tends to zero on every path.
* If all \(h_{ij,\ell}=0\) and \(h=0\), the scaled ratio tends to zero on every path.
* If all \(h_{ij,\ell}=0\) and \(h>0\), there are unique \(c>0\) and \(\kappa\in(1,2]\) with \(E(q)=(c+o(1))q^\kappa\). The path-optimal coefficient is exactly
\[
 \boxed{\frac{h(\kappa-1)}{M}\le\frac23.}\tag{1}
\]
It is attained on \(q=\delta^{1/(\kappa-1)}\).

The theorem allows all fixed real exponents and fixed finite-dimensional data. In the case \(M=0,h>0\), the earlier hierarchical theorem's Section 5 gives zero scaled ratio. The case \(M=h=0\) with higher-order cancellations is not classified here. Nonproportional fixed intermediate cores have zero scaled ratio without any nondegeneracy assumption by [the separate rigidity theorem](hierarchical-core-rigidity-agent7.md).

## 2. Finite leading power for algebraic functions of analytic-power data

Fix positive real exponents \(\beta_1,\ldots,\beta_s\). Consider germs at \(\varepsilon=0^+\) of functions \(F(\varepsilon,\varepsilon^{\beta_1},\ldots,\varepsilon^{\beta_s})\), where \(F\) is real-analytic near the origin (complex values allowed). Sums, products and conjugates are of the same form. Every nonzero such germ has a finite leading power \(c\varepsilon^\gamma(1+o(1))\), \(c\ne0,\gamma\ge0\). Expand the convergent multivariate series and group monomials of equal exponent. The exponent set \(k_0+\sum k_j\beta_j\), \(k_j\in\mathbb N\), is locally finite, since all generating exponents are positive. Each group is finite and the entire series is absolutely convergent at a sufficiently small positive \(\varepsilon_0\). If all grouped coefficients vanish the germ is zero. Otherwise the least nonzero exponent exists; the positive gap to the next exponent and absolute convergence at \(\varepsilon_0\) bound the remaining series by a higher power of \(\varepsilon\).

**Lemma.** Let \(f:(0,\varepsilon_0)\to[0,\infty)\) be continuous and bounded, satisfying a nonzero polynomial relation \(\sum_{k=0}^d a_k(\varepsilon)f(\varepsilon)^k=0\) with coefficients of the above analytic-power type. Then either \(f\) vanishes identically on a sufficiently small interval, or there exist \(c>0,\gamma\ge0\) with \(f(\varepsilon)=(c+o(1))\varepsilon^\gamma\).

**Proof.** Remove the largest common factor \(z^j\) in the coefficient polynomial, so the resulting polynomial \(P(\varepsilon,z)\) has nonzero constant-term germ. Every nonzero value of \(f\) is a root of \(P\). The constant term has magnitude bounded below by \(c_0\varepsilon^b\) for small \(\varepsilon\), whereas the other coefficients and \(f\) are bounded. The root equation thus implies \(f(\varepsilon)\ge c_1\varepsilon^b\) whenever \(f(\varepsilon)>0\) (use \(\sum_{k\ge1}|a_k|f^k\le C f\) for bounded \(f\)). If \(P\) has degree zero there are no such values. By continuity, on a sufficiently small interval the zero set is both closed and open relative to that interval: at a positive \(\varepsilon_*\) in the zero set the nonzero-root lower bound is uniformly positive in a neighborhood. Thus either \(f=0\) throughout or \(f>0\) throughout.

In the latter case write each nonzero coefficient as \(a_k=c_k\varepsilon^{b_k}(1+o(1))\), and \(s(\varepsilon)=\log f(\varepsilon)/\log\varepsilon\). Boundedness and the lower power bound make \(s\) bounded. Every accumulation point \(s_*\) must be a slope at which at least two of the affine functions \(b_k+ks_*\) attain the minimum. Otherwise the single least-exponent term dominates all others on a subsequence, contradicting the root equation. There are finitely many possible slopes. Continuity of \(s\) forces a single limit \(\gamma\): a continuous function approaching a finite set must eventually remain in one of its disjoint small neighborhoods. Boundedness gives \(\gamma\ge0\).

Set \(y=f/\varepsilon^\gamma\), so \(\log y/\log\varepsilon\to0\). Let \(I\) be the indices with minimal exponent \(b_k+k\gamma\). If \(y\to\infty\) on a subsequence, divide the root equation by the common minimal power times \(y^{\max I}\). The largest-degree active term dominates; every inactive term vanishes because its strictly positive exponent gap dominates \(y^{O(1)}=\varepsilon^{o(1)}\). This is impossible. The analogous argument with \(y^{\min I}\) excludes \(y\to0\). Thus \(y\) lies in a fixed positive compact interval eventually. Every accumulation point solves the nonzero polynomial \(\sum_{k\in I}c_k y^k=0\), with finitely many positive roots. Continuity again forces convergence to one of them, proving the lemma.

## 3. Application to trace norms and exact deficits

For any finite rectangular matrix \(A(\varepsilon)\) with entries of the analytic-power type, its trace norm satisfies a monic polynomial relation with such coefficients. Let \(\lambda_1,\ldots,\lambda_d\) be the eigenvalues of \(A^*A\), including zeros, and introduce formal \(t_j\) with \(t_j^2=\lambda_j\). The polynomial
\[
 P_A(z)=\prod_{\sigma\in\{-1,1\}^d}\left(z-\sum_{j=1}^d\sigma_j t_j\right)
\]
has coefficients invariant under every independent sign change and permutation of the \(t_j\). They are therefore symmetric polynomials in the \(\lambda_j\), expressible as polynomials in the characteristic coefficients of \(A^*A\). Those coefficients are analytic-power germs. Taking the nonnegative square roots gives \(\|A\|_1\) as one of the roots of \(P_A\). No analytic eigenvector or singular-vector branch is needed.

Every fixed finite linear combination of such trace norms also satisfies a monic polynomial relation with analytic-power coefficients: take the product over all choices of roots of the individual monic polynomials of \(z\) minus the indicated linear combination. The resulting coefficients are separately symmetric in each root collection, hence polynomials in the original coefficients. Apply the lemma to any nonnegative trace deficit, or the sum \(E\) of pair trace deficits. The hierarchical model's entries are analytic-power functions with generators \(\varepsilon^{2\alpha_\ell}\), since graph rotations are analytic in \(\varepsilon\). Thus \(E(q)\) is either identically zero near \(q=0\) or has a unique positive leading monomial \(c q^\kappa\) (replace \(\gamma\) of the lemma by \(2\kappa\)). This includes arbitrary irrational fixed exponents.

## 4. Relative entropy and exact path coefficient

The established expansion of [the hierarchical theorem, Sections 3–4](hierarchical-core-tangents-agent7.md) is, with \(F=1-\lambda,\lambda=q^\delta\),
\[
 n_J=q(h_J+o(1)),\quad
 \Delta_{J,\ell}=q(q_{J,\ell}-h_{J,\ell}+o(1)),
\]
\[
 d_J=n_J+\sum_{\ell=0}^m (1-\lambda^{\alpha_\ell})\Delta_{J,\ell}
 +O(\delta q),\tag{2}
\]
\[
 d_J/q=\sum_{\ell=0}^m[\lambda^{\alpha_\ell}h_{J,\ell}
 +(1-\lambda^{\alpha_\ell})q_{J,\ell}]+o(1).\tag{3}
\]
The exact trace deficit is retained; the entropy error is \(O(\delta q)\), not \(o(q)\). The ratio \(F/\delta\to\infty\) for every path \(q,\delta\downarrow0\): if \(\delta\log(1/q)\le1\) use \(1-e^{-x}\ge(1-e^{-1})x\) on \([0,1]\), and otherwise \(F\ge1-e^{-1}\).

Take any subsequence with \(D_p>0\) and \(\delta L N_p/D_p\ge\gamma_0>0\), \(L=\log(1/\delta)\). By (3), \(N_p=O(q)\), so \(D_p=O(\delta Lq)\). Since \(M>0\), at least one fixed \(q_{ij,\ell}>0\). All summands in (3) are nonnegative, so \(d_{ij}/q\to0\) implies \(\lambda\to1\), and then \(h_{ij,\ell}=0\) for every pair and scale. This proves the first assertion.

Assume all these pair-leading deficits vanish. On such a subsequence \((1-\lambda^{\alpha_\ell})/F\to\alpha_\ell\), so summing (2) gives
\[
 D_p=E(q)+qF(M+o(1))+O(\delta q)
     =E(q)+qF(M+o(1)),\qquad N_p/q\to h.\tag{4}
\]
In particular \(D_p\ge E\) eventually, and \(D_p\ge c qF\).

If \(E\equiv0\) near zero, the exact Gram identity forces \(n_{\{1,2,3\}}\equiv0\). Then (2) and \(|\Delta_{J,\ell}|=O(q)\) give \(N_p=O(qF)\), since \(1-\lambda^{\alpha_\ell}\le F\). Equation (4) contradicts positive scaled ratio. If \(E\not\equiv0\), Section 3 gives \(E(q)\sim c q^\kappa\), with \(\kappa>1\) because all pair \(h_{ij,\ell}=0\). From \(E\le D_p=O(\delta Lq)\) we get
\[
 q^{\kappa-1}\le C\delta L,\qquad
 L_q:=\log(1/q)\ge (L-\log L-O(1))/(\kappa-1).\tag{5}
\]
As \(\lambda=e^{-\delta L_q}\to1\), \(F=(1+o(1))\delta L_q\). Equation (4) gives \(D_p\ge(1-o(1))q\delta L_q M\). If \(h=0\), \(N_p/q\to0\), so (5) forces scaled ratio zero, proving the second assertion.

If \(h>0\), the exact trace modulus \(n^2\le C E\) for bounded trace mass and \(n=q(h+o(1))\) show \(E\ge c' q^2\). Thus \(E\not\equiv0\) and \(\kappa\le2\). Equations (4)–(5) yield \(\limsup\delta L N_p/D_p\le h(\kappa-1)/M\). For attainment set \(q=\delta^{1/(\kappa-1)}\). Then \(E/q=O(\delta)=o(\delta L)\), \(\lambda\to1\), and \(F\sim\delta L/(\kappa-1)\). Formula (2), valid on this chosen path independently of any positive-scaled-ratio assumption, gives \(D_p/q\sim M\delta L/(\kappa-1)\) and \(N_p/q\to h\).

Finally \(h_{ij,\ell}=0\) on the positive intermediate supports forces all their centered left/right tangents to coincide, so the full \(h\) is terminal. Exact residual compatibility in [the two-scale theorem, Section 2](two-scale-residual-tangents-agent7.md) gives \(q_{ij,0}\ge h/2\) for every pair. Therefore \(M\ge\sum q_{ij,0}\ge3h/2\), and (1) follows from \(\kappa\le2\).

## 5. Explicit intermediate-coupling exponent penalty

The factor \(\kappa-1\) in (1) can be strictly less than one even for the balanced graph witness. Fix any \(0<\alpha<1\), equal weights \(a_i=1/3\), high core \(R=1\), and lower orthonormal coordinates \(e,f\) on both sides. Take the positive intermediate core \(a_i q^\alpha ee^*\), terminal space \(f\), and graph tangents \(X_i=\omega^i f,Y_i=\bar\omega^i f\), where \(\omega=e^{2\pi i/3}\). Add the fixed residual
\[
 L_i=a_i l_i e f^*,\qquad l_i\in\mathbb C,
\]
with not all \(l_i\) equal. This couples the intermediate row to the terminal column and has zero terminal compression. The leading graph data are unchanged: \(h=1\), all pair \(h_{ij,\ell}=0\), \(q_{ij,0}=1/2\), intermediate contrast energies zero, and \(M=3/2\).

The individual singular values, before their unitary rotations, are the high value \(a_i\) and the lower rank-one value
\[
 a_i\sqrt{q^{2\alpha}+q^2|l_i|^2}
 =a_iq^\alpha+\tfrac12a_i|l_i|^2q^{2-\alpha}
   +o(q^{2-\alpha}).
\]
For a pair \(ij\), apply the mean graph rotations. The intermediate coordinate is untouched because the tangents are supported on \(f\). High-to-low and low-to-high couplings are \(O(q^{3/2})\), including those from residual rows. The high separation lemma removes them at singular-value error \(O(q^3)\). The remaining lower block in coordinates \(e,f\) is triangular, with entries
\[
 \begin{pmatrix}
 w_{ij}q^\alpha & q(a_i l_i+a_j l_j)+O(q^2)\\
 0&q T_{ij,0}+O(q^2)
 \end{pmatrix},\qquad w_{ij}=a_i+a_j.
\]
The high and terminal graph contributions alone have pair trace deficit \(O(q^2)\): pair-leading graph alignment is exact, and the graph expansions have integer-order diagonal errors \(O(q^2)\). The additional triangular-block trace shift is computed exactly using \(\| \left(\begin{smallmatrix} A&B\\0&C\end{smallmatrix}\right)\|_1^2=(|A|+|C|)^2+|B|^2\). Since \(q^\alpha\gg q\),
\[
 \|{\rm lower\ block}\|_1
 =w_{ij}q^\alpha+|qT_{ij,0}+O(q^2)|
  +\frac{|a_i l_i+a_j l_j|^2}{2w_{ij}}q^{2-\alpha}
  +o(q^{2-\alpha}).
\]
Subtracting output from input trace masses, and using \(q^2=o(q^{2-\alpha})\), yields
\[
 n_{ij}(q)=\frac{a_i a_j}{2(a_i+a_j)}|l_i-l_j|^2q^{2-\alpha}
 +o(q^{2-\alpha}).
\]
At least one leading coefficient is positive, hence \(E(q)\sim c q^{2-\alpha}\) with \(c>0\), and \(\kappa=2-\alpha\). The exact path-optimal coefficient is therefore
\[
 \boxed{\frac23(1-\alpha),}
\]
attained at \(q=\delta^{1/(1-\alpha)}\). This is strictly less than \(2/3\) for every such intermediate scale, although the leading terminal tangent cancellation itself is the balanced sharp witness. Off-diagonal residual couplings can force extra logarithmic-scale separation via the pair trace leakage exponent.

## Scope

This gives a complete path-optimal classification within the fixed proportional hierarchy model when at least one graph contrast is nonzero, including zero leading total cancellation and arbitrary fixed irrational exponents. The elementary algebraic leading-power lemma also applies more generally to trace deficits of any fixed analytic-power matrix paths. The explicit intermediate-coupling example explains why leading entropy and tangent energy alone are insufficient to predict the exact optimum without the pair trace leakage exponent. The unrestricted coefficient, varying data beyond existing uniform results, and the higher-order no-contrast/zero-leading-cancellation regime remain open. No original-problem-count increment.
