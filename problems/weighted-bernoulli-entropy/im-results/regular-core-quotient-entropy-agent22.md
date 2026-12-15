# Regular-core entropy concavity: sparse polynomial grids, holes, and arbitrary bounded lattice-statistic outliers

Agent 22, 2026-12-15. **Author-level new partial theorem.** This substantially weakens the balanced-full-population assumption of [uniform polynomial-weight entropy](uniform-polynomial-weights-agent22.md) and [polynomial slice entropy](uniform-polynomial-slice-entropy-agent22.md). All conclusions are uniform in arbitrary real output coefficients and arbitrary rational degeneracies. Independent review and scoped external priority remain pending. The unrestricted original is open.

## 1. Abstract regular-core criterion

Fix a dimension \(s\) and fixed positive constants. For each \(n\), let \(v_1,\ldots,v_n\in\mathbb Z^s\). Suppose there is a nonsingular real matrix \(B=B_n\) and a designated core \(I\) of size \(M=M_n\), such that

* \(\|B\|\le C\), \(\sigma_{\min}(B)\ge c n^{-C}\), and \(|Bv_i|\le C\) for **every** \(i\), including arbitrary outliers;
* for all \(\theta\in[-1/2,1/2]^s\),
\[
 \sum_{i\in I}\|\langle\theta,v_i\rangle\|_{\mathbb R/\mathbb Z}^{\,2}
 \ \ge c M\min\{1,|B^{-T}\theta|^2\}. \tag{1}
\]

Here the distance is to the nearest integer; no restriction is imposed on the outliers beyond their bounded scaled coordinates. Let \(w_i=\ell(v_i)\) for any real linear functional \(\ell=\ell_n\), allowed to change with \(n\), and assume not all \(w_i\) vanish. Write
\[
 H(p)=H\!\left(\sum_i w_i\,\mathrm{Bernoulli}_i(p)\right),\qquad q=1-p.
\]

**Theorem A (dense bias).** Uniformly in all allowed populations and all real \(\ell\), for each fixed \(\varepsilon,c_1>0\), on \(0<p\le1/2,\ Mpq\ge c_1n^\varepsilon\),
\[
 p^2H''(p)\le-\frac12\bigl(1+(p/q)^2\bigr)+o(1). \tag{2}
\]
The error depends only on the fixed dimension, constants and gate, not on the integer relations among the \(w_i\).

**All-bias corollary.** For any fixed \(a>1/3\), if \(M\ge c_2n^a\), then for sufficiently large \(n\) every such nonzero real-weight list has strictly concave entropy on \([0,1]\). This conclusion combines Theorem A with the earlier [universal cube-root endpoint theorem](posterior-cuberoot-endpoint-agent22.md), still author-level and awaiting independent review. Alternatively \(a>1/2\) suffices using just the self-contained square-root endpoint lemma in Section 7 of the pinned polynomial-weight manuscript (blob 453d9b75689832c62fc71aa295c482ad42163f80).

**Theorem B (all slices).** Suppose additionally that the first raw coordinate of every \(v_i\) equals 1, and fix \(a>4/5\) with \(M\ge c_2 n^a\). For any nonconstant real-weight list as above, put \(h_k=H(\sum_{i\in U_k}w_i)\), with \(U_k\) a uniform \(k\)-subset. For all sufficiently large \(n\), simultaneously at every interior \(k\),
\[
 2h_k-h_{k-1}-h_{k+1}
 \ \ge\frac{c_3 M}{n\,\min(k,n-k)^2}>0. \tag{3}
\]
A constant list has \(h_k=0\). The stronger slice conjecture for arbitrary real populations remains open.

The important new feature is that \(M/n\) may tend to zero. A sufficiently large sparse regular core supplies the antiresonance, while all other entries can have completely arbitrary bounded lattice-statistic coordinates and multiplicities.

## 2. Whitening with an unbalanced core

Write \(u_i=Bv_i\) and \(\Sigma=\sum_i u_i u_i^T\). Hypothesis (1), applied to \(\theta=B^Tz\) for all sufficiently small \(z\), with no wrapping, implies \(\sum_{i\in I}u_i u_i^T\succeq c M\,\mathrm{Id}\). Indeed take \(z\) along an arbitrary unit vector and divide by its squared length. The small test lies in the fundamental box since \(\|B\|\le C\), and all phases are small since \(|u_i|\le C\). Thus
\[
 cM\,\mathrm{Id}\preceq\Sigma\preceq C^2 n\,\mathrm{Id}.
\]
Also the raw core generates \(\mathbb Z^s\): otherwise the generated subgroup has a nonzero annihilating character in the fundamental box (for a full-rank proper subgroup this follows from a nontrivial character of its finite quotient; for smaller rank from its orthogonal complement). Such a character contradicts (1).

Set \(A=\sqrt M\,\Sigma^{-1/2}B\), \(a_i=Av_i\) and \(\Lambda=A\mathbb Z^s\). Then
\[
 \sum_i a_i a_i^T=M\,\mathrm{Id},\qquad \max_i|a_i|\le C',\qquad
 \sum_i|a_i|^r\le C_r M\quad(r\ge2). \tag{4}
\]
The lattice has a basis of bounded lengths and polynomial lower bounds on shortest spacing and covolume, because \(\|A\|\le C'\) and \(\sigma_{\min}(A)\ge c'\sqrt{M/n}\,n^{-C}\). All raw coordinates of all \(v_i\) are polynomially bounded from \(|Bv_i|\le C\) and the minimum singular value assumption. Consequently the support of every subset sum (and every sum of at most \(n\) draws with replacement) has polynomial cardinality in this fixed dimension.

Put \(X=\sum_i a_i B_i(p)\), \(\mu=p\sum_i a_i\), and \(\lambda=Mpq\). Its covariance is exactly \(\lambda\,\mathrm{Id}\). The desired output is a real linear image of \(X\), hence entropy on the quotient \(\Lambda/\Gamma\), where \(\Gamma=\ker(\ell A^{-1})\cap\Lambda\) is a primitive sublattice of rank at most \(s-1\). Its basis and shape may be completely uncontrolled.

## 3. Two-region Fourier damping (no loss of M/n)

This is the reason a sparse core works. For physical angle \(t\) in the fundamental domain \(\theta=A^Tt/(2\pi)\in[-1/2,1/2]^s\), put \(z=B^{-T}\theta=\sqrt M\,\Sigma^{-1/2}t/(2\pi)\). If \(|z|\le c_0\) for a sufficiently small fixed \(c_0>0\), all the phases \(\langle\theta,v_i\rangle=\langle z,u_i\rangle\) of the **entire** list lie within distance \(1/2\) of zero. Therefore
\[
 \sum_i\|\langle\theta,v_i\rangle\|^2=z^T\Sigma z
 =M|t|^2/(4\pi^2).
\]
Outside this region the core alone contributes at least \(c M\min(1,c_0^2)\) by (1). Using \(|q+p e^{2\pi i x}|\le e^{-8pq\|x\|^2}\), the centered characteristic function thus has bound
\[
 |\phi(t)|\le \begin{cases}
 e^{-c\lambda |t|^2}& |z|\le c_0,\\
 e^{-c'\lambda}& |z|>c_0 .
 \end{cases} \tag{5}
\]
The major region includes a fixed-radius ball in \(t\) (because \(\|\sqrt M\Sigma^{-1/2}\|\) is bounded), and the entire domain has polynomial volume. In particular there is **no factor \(M/n\)** in the outer-region exponent. Defining the region in raw scaled coordinates, not by a physical-frequency radius that might fail to capture the anisotropic covariance, is essential.

## 4. All-order expansion and quotient curvature

Let \(\eta=\lambda^{-1/2}\), \(d=\mathrm{covol}(\Lambda)\), and \(h=d\eta^s\). We verify precisely the hypotheses of Sections 3–5 of the [pinned polynomial-weight manuscript](uniform-polynomial-weights-agent22.md) (blob 453d9b75689832c62fc71aa295c482ad42163f80), which apply to general fixed-dimensional lattices and arbitrary primitive quotient sublattices once the local expansion and spacing/support bounds hold.

For every fixed order \(J\), the Bernoulli cumulant expansion at normalized frequency \(t\) has quadratic term \(-|t|^2/2\) and order \(r-2\) coefficient
\[
 \eta^{r-2}\frac{\kappa_r(p)}{pq}\,
 \frac{1}{M}\sum_i (i\,t\cdot a_i)^r/r!\qquad(r\ge3),
\]
where the imaginary unit is denoted by \(i\) inside the power. By (4) the tensor coefficients are bounded; the quotient \(\kappa_r(p)/(pq)\) is a polynomial with all fixed explicit \(p\)-derivatives bounded. The centered log-mgf Taylor remainder after order \(L\) is \(O_L(pq|u|^{L+1})\) uniformly in a fixed complex disk, as in the pinned proof. Summing with \(u=i\eta\,t\cdot a_i\) and using (4) makes the remainder \(O_L(\eta^{L-1}|t|^{L+1})\), with no factor \(n/M\). On \(|t|\le\sqrt{C_0\log n}\), expansion of the exponential to sufficiently high fixed order and Gaussian integration give error \(O_J(\eta^{J+1})\). The rest of the inner region is controlled by the Gaussian bound (5) with \(C_0\) large; the outer region is smaller than every inverse polynomial by (5) and the dense gate. Fourier inversion therefore gives the uniform local formula
\[
 \frac{\Pr(X=v)}h
 =\varphi_s(\eta(v-\mu))
 \left[1+\sum_{j=1}^J\eta^jP_{j,n}(\eta(v-\mu);p)\right]
 +O_J(\eta^{J+1}), \tag{6}
\]
where \(\varphi_s\) is the standard Gaussian density and the fixed-degree polynomial coefficients and all fixed explicit bias derivatives are uniformly bounded. This holds even at unattainable lattice points. The real-mgf estimate with (4) similarly yields arbitrary inverse-polynomial tails outside a sufficiently large \(\sqrt{C\log n}\) ball in normalized coordinates.

The remainder of the pinned proof is shape-uniform and only uses the following verified inputs: (6) to arbitrary order with bounded explicit coefficient derivatives; polynomial spacing/covolume/support; a bounded-length basis of \(\Lambda\); \(\eta\) polynomially small; and arbitrary inverse-polynomial tails. Its shifted Gaussian theta moment lemma bounds all Gaussian-polynomial ratios on the quotient by polynomials in the closest representative norm, independent of the shape of \(\Gamma\). Its normalized lattice Riemann sum has arbitrary-order error uniformly in the affine shift because the full normalized lattice \(\eta\Lambda\) has a basis of lengths \(O(\eta)\). Applying the entropy expansion and the same log-period differentiation to \(L=\eta\Gamma\) gives, for any fixed \(A_0>0\),
\[
 H(p)=-\log d+\frac{s-\operatorname{rank}\Gamma}{2}\log(2\pi e\lambda)
       + S_\Gamma(\lambda)
       +\sum_{j=1}^{K}\eta^j C_j(p,n,\eta)+O(n^{-A_0}). \tag{7}
\]
Here \(S_\Gamma\) is the differential entropy of wrapped heat on the flat torus spanned by \(\Gamma\), with the term absent for rank zero. For \(j\ge1\), the scaled second derivatives of the displayed correction terms are \(O_j(\eta^j(1+\log n))\); this follows from their bounded explicit coefficient derivatives and the \(O(1+\log n)\) derivative bounds for the coefficient integrals under logarithmic variation of \(\eta\). The constants and finite truncation orders are allowed to depend on the fixed dense gate exponent.

As proved in the pinned manuscript, \(S_\Gamma'(t)\ge0\), \(S_\Gamma''(t)\le0\) by heat-flow Fisher-information dissipation. Thus \(S_\Gamma(Mpq)\) is concave in \(p\). The real factor in (7) has scaled curvature \(-\tfrac12(s-\operatorname{rank}\Gamma)(1+(p/q)^2)\). To avoid differentiating the value remainder, use the same normalized second difference with step \(u=p n^{-4}\), justified by \(p^4|H^{(4)}(p)|=O(n^5)\) for any polynomial-support deterministic image of the Bernoulli list. The latter follows by bounding each fixed-order configuration score \(p^l|P^{(l)}|/P=O_l(n^l)\), which also bounds the output mass derivatives. Taking \(A_0=12\) in (7) makes the normalized error \(o(1)\). The correction terms have normalized second differences \(o(1)\), and the wrapped term has nonpositive actual second difference. This proves Theorem A.

For the all-bias corollary, the pinned cube-root endpoint theorem gives strict curvature for \(p\le c_0 n^{-1/3}\) once \(n\) is large, with \(c_0\) a fixed positive constant chosen to satisfy its gate. Above that endpoint, \(Mpq\ge c'n^{a-1/3}\), so (2) applies with a fixed positive exponent. Complementation covers the other half. The same argument with the square-root endpoint and \(a>1/2\) is self-contained relative to the polynomial proof alone.

## 5. Conditional slice expansion and the sparse-slice overlap

Assume the first raw coordinate equals 1. Let \(e'=A^{-T}(1,0,\ldots,0)^T\), so \(e'\cdot a_i=1\). By (4), \(M|e'|^2=n\) and \(\sum_i a_i=Me'\). Define the unit count direction \(e=e'/|e'|\); then \(e\cdot a_i=\sqrt{M/n}\) for all \(i\).

For \(p=k/n\), conditioning \(X\) on the Bernoulli count \(J=k\) produces precisely the uniform \(k\)-subset law. The centered normalized vectors lie in an affine shift of \(\eta\Lambda_0\), where \(\Lambda_0=\Lambda\cap e^\perp\). Its basis is \(A e_j\) for raw coordinate basis vectors \(e_j\), \(j=2,\ldots,s\); this has bounded lengths and polynomial spacing. The normal height of \(A e_1\) is \(\sqrt{M/n}\). Hence \(d_0=\mathrm{covol}(\Lambda_0)=d\sqrt{n/M}\) and \(h/h_0=\eta\sqrt{M/n}=(npq)^{-1/2}\), where \(h_0=d_0\eta^{s-1}\).

At the mean, the one-dimensional binomial local expansion of \(\Pr(J=k)\) is \((npq)^{-1/2}\varphi_1(0)\) times a full expansion in powers of \((npq)^{-1/2}=\eta\sqrt{M/n}\), with bounded explicit bias derivatives of coefficients. This follows from the same bounded Bernoulli cumulant argument (or Stirling's expansion with remainder). Restrict (6) to the zero count-normal coordinate and divide by this binomial probability. The resulting conditional law, normalized by \(h_0\), has a full expansion of form (6) in dimension \(s-1\), to arbitrary order in \(\eta\) with bounded explicit coefficient derivatives. The conditional tail loses at most a polynomial factor in \(n\) from division by the count probability, so still has arbitrary polynomial accuracy. As in the pinned [polynomial slice theorem](uniform-polynomial-slice-entropy-agent22.md) (blob e8208ecc08d172bfb366d4feaf67be665e239fe4), apply the quotient calculus in this slice. The affine shift may change with \(k\); the Riemann-sum estimates are uniform in it. A nonconstant real-weight list leaves at least one noncompact real direction in the slice quotient, so for \(Mpq\ge c n^\varepsilon\),
\[
 2h_k-h_{k-1}-h_{k+1}\ge(1/2-o(1))/\min(k,n-k)^2.
 \tag{8}
\]
Indeed the real factor contributes \(-\tfrac12\Delta^2\log(k(n-k))\ge\tfrac12(k^{-2}+(n-k)^{-2})\); each correction in (7) is \(o(k^{-2})\) by its scaled second derivative bound and bias step \(1/n\), and the wrapped term is concave in \(k\). The arbitrary-order value remainder can be made \(o(n^{-2})\). At the gate use a fixed weaker positive exponent so both neighboring integer slices are included.

For sparse slices, write \(w_i=l\cdot a_i\), let \(l_\perp\) be the component perpendicular to \(e\), and let \(U\) denote a uniform empirical label. Then \(\mathrm{Var}(U)=(M/n)|l_\perp|^2\) from (4) and \(\sum_i a_i=Me'\), whereas \(\mathrm{range}(U)\le2C'|l_\perp|\), since the count component is constant. Nonconstancy gives \(l_\perp\ne0\). The pinned slice theorem's exact iid inequality therefore gives
\[
 2H(S_k)-H(S_{k-1})-H(S_{k+1})
 \ge c\,M/(n k^2)
\]
for the sums \(S_j\) of iid draws from \(U\). To recall, the exact difference is the conditional information \(I(U_1;S_k\mid S_{k+1})\); Pinsker bounds it from below by twice the expected squared conditional-mean difference divided by the squared range, and exchangeability makes that expectation \(\mathrm{Var}(U)/(k(k+1))\). Coupling draws with and without replacement costs at most \(O(k^2/n)\) in TV. Polynomial support gives entropy error \(O((k+1)^2\log n/n)\) by the standard finite-alphabet entropy continuity bound, hence the four weighted errors in the discrete second difference are of that order. Choose a fixed \(\beta\) with \(1-a<\beta<a/4\), possible precisely for \(a>4/5\). For \(1\le k\le n^\beta\) the relative error tends to zero since \(k^4\log n=o(M)\). For \(n^\beta\le k\le n/2\) the dense gate holds since \(Mpq\ge c n^{a+\beta-1}\). Complementation and (8) prove (3). When \(s=1\) and the count coordinate is first, every weight is constant, as required.

## 6. Constructing regular cores: tensor polynomial grids with adversarial holes

Here is a broad explicit family satisfying (1). Fix grid dimension \(r\), coordinate degrees \(D_1,\ldots,D_r\), and feature dimension \(s=\prod_{\ell=1}^r(D_\ell+1)\). Let \(N_\ell\ge\max(1,4D_\ell)\), \(G=\prod_\ell\{0,\ldots,N_\ell-1\}\), \(V=|G|\). For \(\alpha=(\alpha_1,\ldots,\alpha_r)\) with \(0\le\alpha_\ell\le D_\ell\), put
\[
 v(x)_\alpha=\prod_\ell\binom{x_\ell}{\alpha_\ell},\qquad
 B_{\alpha,\alpha}=\prod_\ell N_\ell^{-\alpha_\ell}.
\]
Take as core the features \(v(x)\) for every \(x\) in any subset \(G'\subset G\) missing at most \(\delta V\) points, where
\[
 0\le\delta\le 2^{-r-1}/s. \tag{9}
\]
All omitted points may be adversarial. The remaining \(n-M\) entries may be arbitrary integer vectors with \(|Bv_i|\le C\). Because \(V\le M/(1-\delta)\le Cn\), the matrix bounds are polynomial in \(n\).

**Claim.** For \(P(x)=\sum_\alpha t_\alpha v(x)_\alpha\), writing \(E=V^{-1}\sum_{x\in G'}\|P(x)\|^2\), there are fixed constants \(C_D,\delta_D>0\) such that
\[
 E\le\delta_D\quad\Longrightarrow\quad
 \|t_\alpha\|\le C_D\sqrt E\prod_\ell N_\ell^{-\alpha_\ell}
 \quad\text{for all }\alpha. \tag{10}
\]
Choose a componentwise maximal index \(\alpha\) of the remaining polynomial. For each active coordinate choose \(1\le h_\ell\le H_\ell=\lfloor N_\ell/(2D_\ell)\rfloor\) (ignore \(\alpha_\ell=0\)). The tensor forward-difference stencil at any base point has \(\prod_\ell(\alpha_\ell+1)\le s\) points and at least \(2^{-r}V\) possible base points inside \(G\). Each missing point invalidates at most one base for each stencil position, hence at most \(s\delta V\) bases are invalid. By (9), at least \(2^{-r-1}V\) complete stencils remain. For any fixed \(h_\ell\), averaging the sum of squared residuals over these bases costs at most \(s V E\) because each stencil-position translation is injective. A complete stencil therefore has squared-residual sum at most \(2^{r+1}s E\). Taking the mixed forward difference and choosing nearest integers at its positions gives
\[
 \left\| t_\alpha\prod_\ell h_\ell^{\alpha_\ell}\right\|\le C'_D\sqrt E=:e_0.
 \tag{11}
\]
The mixed difference kills every other remaining monomial: componentwise maximality ensures that any other index is smaller in at least one coordinate. The surviving difference is constant exactly as written, by the leading coefficient of each binomial polynomial.

Choose \(E\) small so \(2^{\max D_\ell}e_0<1/2\). All \(h_\ell=1\) first imply a signed representative \(t\) of \(t_\alpha\) with \(|t|\le e_0\). Vary the first active \(h_\ell\) alone. If \(|t|h_\ell^{\alpha_\ell}\) first exceeds \(e_0\), it is at most \(2^{D_\ell}e_0<1/2\), contradicting (11). Thus \(|t|H_\ell^{\alpha_\ell}\le e_0\). Hold that step at \(H_\ell\) and repeat for the next active coordinate. Induction gives \(|t|\prod H_\ell^{\alpha_\ell}\le e_0\). Since \(H_\ell\ge N_\ell/(4D_\ell)\) on active coordinates, this gives the desired bound for that maximal coefficient. Integer multiples of the feature monomial do not change residuals, and subtracting the representative \(t\,v(x)_\alpha\) increases the residual \(L^2\) norm by at most \(C_D e_0\), because \(|v(x)_\alpha|\le\prod N_\ell^{\alpha_\ell}\). Remove this monomial and process the next maximal index. There are only \(s\) steps; choose the initial smallness threshold to absorb their fixed multiplicative constants. This proves (10), including the constant index.

For \(t\) in the fundamental coefficient box, the distances on the left of (10) equal \(|t_\alpha|\). Summing the squared estimates with scale factors and using the trivial lower bound when \(E>\delta_D\) proves
\[
 \sum_{x\in G'}\|P(x)\|^2\ge
 c_D V\min\{1,\sum_\alpha(\prod_\ell N_\ell^{2\alpha_\ell})t_\alpha^2\}.
\]
Since \(M=|G'|\le V\), this implies (1). No uniform distribution of the holes or arithmetic condition on the real output coefficients is needed.

## 7. Examples and scope

* An AP-index core of \(M\) consecutive integers (or one with the allowed small fraction of missing labels) plus arbitrarily many additional integer indices of magnitude \(O(M)\): take \(v_i=(1,i)\). All real weights \(\alpha+\beta i\) are permitted, with arbitrary multiplicities in the outliers. For core size at least \(n^{1/3+\epsilon}\) the all-bias conclusion follows from the cube-root endpoint, or \(n^{1/2+\epsilon}\) using the square-root endpoint alone. This is not restricted to bounded multiplicities or a comparable-sized core.
* A degree-\(D\) polynomial core in one variable with arbitrary missing labels as in (9), plus integer-statistic outliers whose \(j\)-th coordinates have magnitude \(O(M^j)\), not necessarily on the polynomial moment curve. Project by arbitrary real coefficients.
* Complete or near-complete fixed-dimensional rectangular tensor grids with arbitrary fixed coordinate degrees and arbitrary real polynomial weights; side lengths may have widely differing growth rates. Extra bounded statistic vectors and repeated labels are allowed. The same core exponent gives the common-bias result, and the slice theorem applies when every extra vector retains the constant count coordinate and the core exponent exceeds \(4/5\).

These examples extend the prior full one-dimensional polynomial class, and unlike the fixed-alphabet/abundance and growing-integer-alphabet results do not impose a bound on the real output coefficient ratios or require that every abundant type separately occur. The core must still obey (1), and arbitrary outliers are bounded in its scaled statistic space; arbitrary real weights with growing dimension or no regular Fourier core are not covered. The new quantitative thresholds are sufficient, not claimed optimal. No new complete-original count.
