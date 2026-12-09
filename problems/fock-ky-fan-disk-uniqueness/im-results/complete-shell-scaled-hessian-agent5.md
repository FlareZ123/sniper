# Complete-shell scaled Hessian, and exact small-volume optimization under one partial phase symmetry

**Current scope update (1 December 2026):** The previously unresolved unrestricted polynomial inequality and equality cases are now proved for every d,k in [Gram determinant symmetrization and tensor powers](complete-shell-gram-symmetrization-agent5.md); together with the scaled-Hessian transfer this establishes exact unrestricted complete-shell Fock ball optimality for sufficiently small positive volume. The original argument below remains a useful independent component or restricted proof; unrestricted intermediate/large-volume global optimality remains open. Independent reviews of the new theorem are pending.

Agent 5, 2026-12-01. New candidate partial theorem and proof; independent review and literature priority assessment pending. No new solved original problem is counted. This uses the previously established polynomial-limit reduction, and upgrades the partial symmetry result of [block-lexicographic compression](block-lexicographic-veronese-agent5.md). It does not assert unrestricted polynomial rigidity in the unresolved dimensions/degrees.

## Statements

Use normalized phase volume \(\mu_d=\pi^{-d}dV\), normalized Fock monomial vectors \(M_j(z)=(z^\alpha/\sqrt{\alpha!})_{|\alpha|=j}\), and complete shell \(S=\bigoplus_{j<k}V_j\), \(N=\binom{d+k-1}{d}\). Write \(K_N(\Omega)\) for the sum of the largest \(N\) localization eigenvalues, and \(B_s\) for the centered phase-volume-\(s\) ball.

**A. Uniform scaled local coercivity.** For every \(d,k\ge1\), in the scaled projection graph coordinates and translation gauge below, the optimized normalized deficit \(E_\rho(B)\) satisfies
\[
E_\rho(B)\ge E_\rho(0)+c_{d,k}\|B\|_{\rm HS}^2
\]
for all sufficiently small \(\rho\ge0\) and \(\|B\|_{\rm HS}\), with fixed positive constants independent of \(\rho\). At scale zero the exact quadratic form is diagonalized by Fischer harmonic decomposition, and its only kernel before imposing the gauge consists of translations.

**B. Unrestricted transfer theorem.** Suppose for this \(d,k\) the sharp Veronese polynomial inequality
\[
\int_U\|H\|^2\,d\mu_d\ge b(d,k):=\frac d{d+k}\frac{(d!)^{k/d}}{k!},
\qquad \mu_d(U)=1,\quad H=M_k+\text{lower total degree}
\]
holds and equality requires \(H=M_k(\cdot-a)\), \(U\) the corresponding translated ball modulo null sets. Then for all sufficiently small \(s>0\), \(K_N(\Omega)\le K_N(B_s)\) for *all* measurable phase-volume-\(s\) sets, with equality only for translated balls. Thus no additional local stability conjecture is needed once sharp polynomial rigidity is proved. In contrast a strict polynomial counterexample yields strict Fock counterexamples for all sufficiently small \(s\) by the earlier polynomial construction.

**C. Partial symmetry theorem.** Split orthogonally \(\mathbf C^d=\mathbf C^{d-r}\oplus\mathbf C^r\), with coordinates \((w,u)\), \(0\le r\le d\). Suppose the sharp polynomial theorem and equality classification hold in dimension \(r\) for each degree \(1,\ldots,k\) (vacuous for \(r=0\)). Then there is \(s_0(d,k,r)>0\) such that the same exact Fock conclusion holds for \(0<s<s_0\) if \(\Omega\) is invariant modulo null sets under
\[
(w,u)\longmapsto(\zeta w,u)
\]
where \(\zeta\) is a primitive root of unity of **any** order \(q>k\), or under the continuous circle. An arbitrary affine rotation center and any orthonormal splitting are allowed. The threshold is uniform over all these orders, centers and splittings. In particular:
- All dimensions and complete-shell degrees: a single finite phase rotation of a complex hyperplane, fixing a complex line, is enough (\(r=1\)).
- Quadratic degree \(k=2\), rank \(N=d+1\): a single rotation on a codimension-two complex subspace is enough (\(r=2,\ d\ge3\)), by [the exact quadratic theorem in dimension two](quadratic-veronese-lemniscate-agent5.md). For \(d=2\) no symmetry is needed.
- Full scalar circular symmetry, or a full scalar finite rotation of order \(q>k\), is enough for all \(d,k\) (\(r=0\)).
These are exact positive-volume conclusions, not merely leading asymptotic statements.

## 1. One partial phase symmetry in the polynomial model

Let \(H=(G_{\beta,\gamma}/\sqrt{\beta!\gamma!})_{|\beta|+|\gamma|=k}\), where \(G_{\beta,\gamma}=w^\beta u^\gamma+\) lower total degree. Let \(U\) be invariant under the indicated rotation, with volume one. Project each component onto the rotation character \(\zeta^{|\beta|}\). Because all monomials have total degree at most \(k<q\), this retains precisely its terms of total \(w\)-degree \(|\beta|\), and thus the projection is identical for every allowed finite \(q\) and for the circle. Orthogonality in \(L^2(U)\) shows this cannot increase the integral; if the integral is infinite there is nothing to prove. Equality requires the discarded polynomial to vanish identically, since a nonzero polynomial has zero set of real Lebesgue measure zero.

For each fixed \(w\) outside the coordinate hyperplanes and each \(\beta\), the retained vector, indexed by \(|\gamma|=m=k-|\beta|\), divided by \(w^\beta\) and normalized by \(\sqrt{\gamma!}\), is a prescribed-top degree-\(m\) Veronese map in \(u\). Indeed any retained lower monomial has \(u\)-degree strictly less than \(m\). The squared norm is multiplied by \(|w^\beta|^2/\beta!\). Apply the sharp \(r\)-dimensional theorem to the fiber \(U_w\) of volume \(v(w)\); volume scaling gives the bound at every \(v(w)>0\). For \(m=0\) the integrand is constant. Replace the fiber by its centered \(r\)-ball of volume \(v(w)\) and the vector by \(M_m(u)\). Summing over \(\beta\) and integrating \(w\) recovers precisely \(\|M_k(w,u)\|^2=(|w|^2+|u|^2)^k/k!\), by multinomial expansion. Radial strict bathtub on the fiber-compressed set proves the bound \(b(d,k)\). Null fibers are irrelevant. Measurability and volume preservation follow from Fubini, and all integrands are nonnegative.

For equality, the \(\beta=0\) block is independent of \(w\). Its sharp equality theorem fixes one common center \(a\in\mathbf C^r\) for every nonnull fiber, and yields \(M_k(u-a)\). All other blocks of positive degree have the same fiber center by their equality statements. Their polynomial coefficient identities hold at almost every \(w\) in the positive-measure set of nonnull fibers, hence identically. Degree-zero blocks are already fixed. All discarded terms vanish as above. Strict radial bathtub then makes the original domain the ball centered at \((0,a)\), and \(H=M_k(w,u-a)\). The case \(r=0\) simply projects out every lower total degree term; the radial bathtub gives the conclusion directly. The case \(r=d\) is the assumed model theorem. The elementary one-variable polynomial integral inequality including equality was proved in the compression manuscript, using classical Pólya lemniscate area and strict bathtub.

This proof works for arbitrary \(H\), not just block-lex maps, and uses only one common phase on the whole \(w\) block, rather than independent phase symmetries.

## 2. Scaled graph functional and uniform smoothness

Set \(R=(d!)^{1/(2d)}\), so \(\mu_d(B_R)=1\), and \(\rho=s^{1/(2d)}\). Write \(v(u)=\bigoplus_{j<k}M_j(u)\) and \(D_\rho|_{V_j}=\rho^{k-j}I\). A projection sufficiently close to the projection onto \(S\) has range the graph of \(A:S\to S^\perp\). Use \(A=BD_\rho\) and
\[
W_\rho(u)=\bigoplus_{m\ge k}\rho^{m-k}M_m(u),\qquad W_0=M_k.
\]
Conjugate coherent coordinates if necessary, consistently for all domains. The exact graph residual formula in [the polynomial-limit theorem](complete-shell-polynomial-limit-agent5.md) gives normalized deficit
\[
\Phi_{\rho,B}(u)=e^{-\rho^2|u|^2}
\left\langle (I+BD_\rho^2 B^*)^{-1}(W_\rho(u)-Bv(u)),W_\rho(u)-Bv(u)\right\rangle .
\]
For \(\rho>0\) this equals the original coherent projection deficit at \(\rho\bar u\), divided by \(\rho^{2k}\). Let \(E_\rho(B)=\inf_{\mu_d(U)=1}\int_U\Phi_{\rho,B}\,d\mu_d\). The translation gauge is
\[
\Pi_k B|_{V_{k-1}}\perp T,\qquad
T=\{T_a:T_a M_{k-1}(u)=D M_k(u)[a],\ a\in\mathbf C^d\}.
\]
It is the same gauge as in the polynomial-limit theorem, since the block scaling is scalar. All derivatives below are real Fréchet derivatives on the Hilbert space of Hilbert-Schmidt operators with finite-dimensional source \(S\). At \(B=0\), the optimizing set is \(B_R\) for all \(\rho\ge0\): the unscaled complete-shell symbol \(e^{-|z|^2}\sum_{j<k}|z|^{2j}/j!\) is strictly decreasing in radius, and the complete shell is the top \(N\) eigenspace on a ball (the radial gamma integrals decrease strictly with degree).

The function \(\Phi_{\rho,B}\) is smooth jointly near \((0,0)\), in the topology of uniform derivatives on bounded \(u\) regions. The factorially convergent series for \(W_\rho\) and all its derivatives, and smooth inversion of \(I+BD_\rho^2B^*\), justify this directly. There are no remote low-sublevel components: for bounded \(B\), inside any fixed original-coordinate radius \(R_1\) the graph lower bound gives
\[
\Phi_{\rho,B}(u)\ge c\,\|M_k(u)-\Pi_k Bv(u)\|^2,
\]
with uniform \(c>0\) for small \(\rho\). The right hand side tends to infinity uniformly as \(|u|\to\infty\), because the leading norm is \(|u|^k/\sqrt{k!}\) and all lower coefficients are uniformly bounded. Outside the fixed original radius, the projection converges in operator norm to \(P_S\) uniformly as \(\rho\to0\) for bounded \(B\); the unscaled deficit is bounded below away from zero there, hence its normalized value tends uniformly to infinity. At \(\rho=0\) direct polynomial coercivity suffices. The same expression extends smoothly to negative \(\rho\) near zero (or use even scaling of the original radial coordinates).

The base threshold is \(t_0=R^{2k}/k!>0\), with nonzero radial gradient on the sphere. Uniform \(C^1\) closeness on a sufficiently large bounded region and the far-sublevel exclusion show that for \(t\) close to \(t_0\), all small perturbations have sublevel boundary a unique radial graph \(h(\rho,B,t,\theta)\) in a fixed annulus, enclosing the entire inner ball and excluding the entire exterior. The implicit function theorem in \(C(S^{2d-1})\) gives smooth dependence, since the derivative in radial graph height at the base is multiplication by a positive constant. The volume is a smooth function of the radial graph and has positive derivative in \(t\) at the base. Another scalar implicit function theorem fixes volume one. These domains attain the infimum by bathtub; radial integration proves \(E_\rho(B)\) smooth jointly, with second derivative continuous in operator norm. This is the general-dimension/degree version of the argument for the [exact rank-three theorem](unrestricted-rank-three-small-volume-agent5.md).

At \(B=0\), the first variation of optimized integral is the integral of the symbol first variation, because the boundary term equals threshold times zero volume derivative. This integral vanishes for all \(\rho\): the terms pair monomials of degree at least \(k\) against terms of degree less than \(k\) on a radial ball with radial weight, so phase averaging is zero.

## 3. Exact scaled Hessian via Fischer decomposition

At \(\rho=0\), set \(f_0=|u|^{2k}/k!\), \(f_1=-2\operatorname{Re}\langle M_k,Bv\rangle\), \(f_2=\|Bv\|^2\). The sphere mean of \(f_1\) is zero by phase averaging. Differentiating the radial boundary and fixed volume gives the quadratic coefficient
\[
Q(B)=\tfrac12 D^2 E_0(0)[B,B]
=\int_{B_R}f_2\,d\mu_d-\tfrac12\int_{\partial B_R}f_1^2|\nabla f_0|^{-1}\,d\sigma_\mu .
\]
Here \(d\sigma_\mu\) is normalized surface measure induced by \(\mu_d\). Indeed the first boundary displacement is \(-f_1/|\nabla f_0|\); differentiating the first variation gives this exact expression. Write \((a)_n=a(a+1)\cdots(a+n-1)\) with \((a)_0=1\); \(B_j=B|_{V_j}\), \(C_j=\Pi_k B_j\). Monomial orthogonality and the Gaussian/sphere radial moments give
\[
\int_{B_R}f_2=\sum_{j<k}\frac{R^{2j}}{(d+1)_j}\|B_j\|_{\rm HS}^2.
\]
The boundary surface/gradient ratio is \(d(k-1)!/R^{2k}\) relative to probability sphere measure \(d\nu\). Different input degrees \(j\) have distinct nonzero phase frequencies \(j-k\), and real-part squares average to half of squared modulus. Consequently
\[
Q(B)=\sum_{j<k}R^{2j}
\left[\frac{\|B_j\|_{\rm HS}^2}{(d+1)_j}
-d(k-1)!\int_{S^{2d-1}}|\langle M_k(\theta),C_jM_j(\theta)\rangle|^2\,d\nu\right].
\]

For completeness diagonalize the remaining sphere quadratic form. Regard \(F_j(z,\bar z)=\langle M_k(z),C_j M_j(z)\rangle\) as a polynomial of bidegree \((j,k)\), with normalized independent-variable monomials \(z^\beta\bar z^\alpha/\sqrt{\alpha!\beta!}\) orthonormal in Fischer norm. Then \(\|F_j\|_F^2=\|C_j\|_{\rm HS}^2\). Multiplication by \(L=|z|^2\) is adjoint to \(\Delta=\sum_i\partial_{z_i}\partial_{\bar z_i}\). The finite-dimensional orthogonal decomposition is
\[
F_j=\sum_{\ell=0}^j L^\ell h_{j-\ell,k-\ell},\quad \Delta h_{p,q}=0.
\]
It follows from the adjoint pair and iteration; orthogonality of the iterated pieces follows from
\[
\Delta(L^\ell h_{p,q})=\ell(d+p+q+\ell-1)L^{\ell-1}h_{p,q},
\]
obtained by differentiating \(L\) and using the homogeneity of \(h\). Thus \(\|L^\ell h\|_F^2=\ell!(d+p+q)_\ell\|h\|_F^2\). On the sphere, distinct pieces are orthogonal because the \(h\)'s are real harmonic homogeneous polynomials of distinct total degrees, hence eigenfunctions of the spherical Laplacian with distinct eigenvalues (in dimension one complex, the vanishing mixed harmonic spaces cause no problem). For complex standard Gaussian \(Z\), Wick pairings give \(\mathbb E|h_{p,q}(Z)|^2=\|h_{p,q}\|_F^2\): internal contractions within either harmonic factor are zero by \(\Delta h=0\), leaving precisely the cross pairings weighted by multi-index factorials. Dividing by the independent radial moment \(\mathbb E|Z|^{2(p+q)}=(d)_{p+q}\) proves the exact sphere/Fischer ratio on the \(\ell\)-piece:
\[
\lambda_{j,\ell}=\frac1{\ell!(d)_{j+k-\ell}}.
\]
This derivation also handles complex coefficients by sesquilinearity.

The ratios increase with \(\ell\le j\), since the ratio of successive denominators is \((\ell+1)/(d+j+k-\ell-1)<1\) when the successor exists. The worst boundary/interior ratio at fixed \(j\) is therefore
\[
d(k-1)!(d+1)_j\lambda_{j,j}
=\frac{(k-1)!(d+1)_j}{j!(d+1)_{k-1}}
=\prod_{a=j+1}^{k-1}\frac a{d+a}.
\]
For \(j<k-1\) it is at most \((k-1)/(d+k-1)<1\). For \(j=k-1\), equality is possible precisely on the \(\ell=j\) piece \(L^{k-1}h_{0,1}\). This is exactly the translation space \(T\), since
\[
\langle M_k(z),D M_k(z)[a]\rangle
=\frac{|z|^{2(k-1)}}{(k-1)!}\langle z,a\rangle.
\]
The gauge removes that piece by Fischer/Hilbert-Schmidt orthogonality. When \(k\ge2\) the next worst ratio at \(j=k-1\) is \((k-1)/(d+k)\). Every output component outside \(V_k\) has only the positive interior term. Hence for \(k\ge2\)
\[
Q(B)\ge\frac d{d+k-1}\min_{0\le j<k}\frac{R^{2j}}{(d+1)_j}\,\|B\|_{\rm HS}^2
\]
on the gauge. For \(k=1\) the only boundary contribution is the translation block \(V_0\to V_1\), removed by gauge; the same bound holds. The kernel before gauge is precisely \(T\) in the top input-to-degree-\(k\) block. By operator-norm continuity of the second derivative, the uniformly positive bound persists with half its constant in a fixed neighborhood of \((0,0)\) restricted to the closed linear gauge space. Integrate along the segment from \(0\) to \(B\), using the zero first variation. This proves A.

## 4. Transfer of sharp polynomial rigidity to exact Fock optimality

We spell out the global step, since unscaled local stability alone would not justify a small-volume conclusion. Take any sequence \(s_n\to0\) and competitive rank-\(N\) projections/domains, meaning their normalized deficit is at most that for the ball, which tends to \(b(d,k)\). By the polynomial-limit theorem, choose Weyl centers and the translation gauge such that \(A_n\to0\), \(U_n\) are the recentered/rescaled volume-one domains and are tight, and \(C_{n,j}=\Pi_k A_n|_{V_j}/\rho_n^{k-j}\) are bounded. Along a subsequence they converge, giving a polynomial \(H=M_k-\sum_{j<k} C_jM_j\). On bounded regions the exact graph formula gives the lower bound on normalized deficit by \(\int_{U_n}\|H_n\|^2\) restricted to that region, with factor \(1-o(1)\). Extract weak-* limits of the indicators on bounded regions, diagonally; tightness gives a density \(0\le f\le1\) of mass one. The liminf is at least \(\int f\|H\|^2\), by bounded-region uniform convergence and monotone exhaustion.

The polynomial symbol is proper with null level sets (nonconstant real polynomial), so fractional bathtub minimizes the latter integral by a unique volume-one sublevel, even among densities. Under hypothesis B the lower bound is \(b(d,k)\), and equality is forced by competitiveness. Thus \(H\) is a translated \(M_k\), necessarily untranslated in the gauge, and \(f=1_{B_R}\) by strict bathtub. Weak-* convergence to this indicator and equal mass give convergence in symmetric difference. This reasoning applies to every subsequence, so the scaled degree-\(k\) blocks tend to zero and the domains converge to \(B_R\).

It remains to show the *full* scaled \(B_n=A_nD_{\rho_n}^{-1}\to0\) in Hilbert-Schmidt norm, not merely the degree-\(k\) blocks. Fix a ball strictly containing \(B_R\). On its intersection with \(U_n\), the normalized graph deficit is at least \(1-o(1)\) times the squared norm of the entire residual \(W_{\rho_n}-B_nv\), since \(A_n\to0\) and the Gaussian weight tends uniformly to one there. The integral of the degree-\(k\) residual tends to \(b(d,k)\), which exhausts the competitive upper bound. The integral of the squared higher-target residual therefore tends to zero. The higher-target part of \(W_{\rho_n}\) tends uniformly to zero on the fixed ball. The finite Gram matrix \(\int_{U_n\cap B} vv^*\,d\mu_d\) converges to the strictly positive definite Gram matrix on \(B_R\) (nonzero polynomial cannot vanish on an open ball). Its smallest eigenvalue is uniformly positive, so the squared integral norm of \(\Pi_{>k}B_nv\) controls \(\|\Pi_{>k}B_n\|_{\rm HS}^2\). This tends to zero, proving the full convergence. A now applies for large \(n\), proving that the deficit cannot be strictly below that of the ball. If equal, \(B_n=0\) and strict radial bathtub makes the recentered domain the ball. The variational maximum over rank-\(N\) projections exists for a finite-volume measurable set, by compactness of the positive trace-class localization operator. A contradicting sequence with \(s_n\to0\) would therefore contradict A. This proves B, with existence of some positive threshold but not an explicit numerical value.

## 5. Symmetric competitive sequences, including variable finite orders

The same proof works without assuming unrestricted sharp polynomial rigidity. Normalize each symmetric domain by a unitary and translation to the fixed split \((w,u)\) and rotation center zero; Fock covariance preserves eigenvalues. Apply the earlier polynomial compactness theorem to obtain Weyl centers \(a_n\), the gauge, and tight scaled domains. Tightness implies that more than half of the original volume lies within \(C\rho_n\) of \(a_n\), for a fixed \(C\) along the sequence. Every power \(g_n^j\) of the rotation preserves the domain, so a ball of the same radius about \(g_n^ja_n\) also contains more than half its volume. The two balls intersect. Choose a power with \(|1-\zeta_n^j|\ge1\), possible for every \(q_n\ge2\) (for the circle choose the half-turn). Thus \(|a_{n,w}|\le2C\rho_n\). After consistent coordinate conjugation, the scaled affine center \(c_n\) of the \(w\)-rotation in the recentered coordinates is bounded. Pass to \(c_n\to c\). Translate \(U_n\) by \(-(c_n,0)\), calling the resulting set \(V_n\), invariant about the zero \(w\)-axis and still tight.

Let \(\widetilde H_n(z)=H_n(z+(c_n,0))\) be the corresponding polynomial. Along a convergent subsequence it tends to \(\widetilde H\). On every centered bounded ball, the integral of \(\|\widetilde H_n\|^2\) on \(V_n\) equals that of its continuous partial-phase average \(F_n\). Indeed the ball and \(V_n\) are invariant under the finite group, and all Fourier frequencies of this squared polynomial in the \(w\)-phase have absolute value at most \(k<q_n\); the finite average therefore equals the continuous average identically. This is also true if the domain is circular. Thus no convergence assumption on \(q_n\) is needed. The graph lower bound on bounded balls (translated back by bounded \(c_n\)) implies that the normalized liminf is at least \(\int f F\,d\mu_d\), where \(f\) is a mass-one weak-* density from \(V_n\) and \(F\) is the continuous partial-phase average of \(\|\widetilde H\|^2\).

The proper polynomial \(F\) has null level sets and is continuously partial-phase invariant. Its unique volume-one bathtub set \(D\) shares that symmetry. Consequently
\[
\int fF\ge\int_D F=\int_D\|\widetilde H\|^2\ge b(d,k)
\]
by Section 1. All inequalities must be equalities for a competitive sequence. The polynomial equality statement makes \(\widetilde H\) translated homogeneous and \(D\) its corresponding translated ball. The strict bathtub forces \(f=1_D\). Return to the original scaled coordinates: \(H\) is translated homogeneous, hence is \(M_k\) in the gauge, and the limit of \(U_n\) is the centered ball in symmetric difference. As in Section 4, every subsequence has such a further subsequence, then the full scaled graph tends to zero and A proves the exact positive-volume conclusion. This contradiction argument proves a threshold uniform in all \(q>k\), as well as over splittings and affine centers already normalized by covariance.

## Scope and next obstruction

The Hessian calculation removes an independent analytic obstruction for arbitrary complete shells: polynomial rigidity is sufficient for exact positive-volume rigidity, uniformly against changing competitors. The partial-phase theorem solves a strictly larger symmetry class than independent coordinate rotations, including finite rotations. The unrestricted polynomial inequality and equality classification for higher degrees/dimensions are now settled by the subsequent Gram determinant theorem linked above. No unrestricted Fock optimality for all volumes is inferred. The earlier unscaled [multimode local classification](multimode-local-rank-classification-agent5.md) is not a substitute for this uniform scaled graph argument. The new claims should be independently checked before any promotion or priority attribution.
