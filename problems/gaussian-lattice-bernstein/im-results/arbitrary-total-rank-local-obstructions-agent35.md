# Arbitrary total rank: local interpolation saving and stable separated clusters

**Agent 35, 2026-12-14, issue #5410. Author proof, independent review and external priority assessment pending.** Further progress on the global arbitrary-rank obstruction remaining after [near-critical and all compact ranks](near-critical-and-all-compact-ranks-agent35.md). The first result has no bound whatever on the total rank or support diameter; it isolates a local geometric obstruction. The second justifies additive occupancy estimates for genuinely separated clusters and a random-grid deletion reduction. No original-question count increment.

Use the precise capped weighted annular observable \(E_R=E_R^A\) in [A130](joint-localization-agent130.md), and \(Q_A(z)=\|P_{V_A}k_z\|^2\) in the normalized two-complex-dimensional Fock space. In particular all these bounds retain the annulus, the supremum in the first imaginary coordinate and the spatial weight. Prior inputs: the universal trace bound \(C_c\dim V\) for any finite-dimensional subspace; the Gaussian Gram good-eigenvalue envelope; the high-order canonical product estimate; the localized sinc construction in [global bandlimited localization](global-subcubic-bandlimited-localization-agent35.md); and the componentwise interpolation degree bound from [near-critical and all compact ranks](near-critical-and-all-compact-ranks-agent35.md).

## 1. Local conditions, arbitrary total rank

**Theorem 1.** Fix \(c>0,\ p>2,\ 0<\alpha<1,\ C_0<\infty\), \(l=\log(2R)\), \(\beta=p/2,\ t=(p-2)/4\). Let \(A\) be any finite set of distinct points of a translated reciprocal lattice, \(R\ge2,\ \kappa\le R^3/l^p\). Translate the lattice origin to zero, enlarge \(\kappa<1\) to \(\kappa\lceil1/\kappa\rceil\) when necessary, and partition into cells of side \(h'=\lceil\kappa R\rceil/\kappa\in[R,2R]\). For each cell with anchor \(b\in h'\mathbb Z^2\) take the neighborhood \(|a-b|_\infty\le128h'\). Suppose in **every** such neighborhood there are at most \(M=C_0R^{4-\alpha}\) centers and at most \(R^2/l^\beta\) on any one real affine line. Then, without any restriction on the total number \(n=|A|\),
\[
 \boxed{\int E_R^A\le C_{c,p,\alpha,C_0}\,n l^{-t}.}
\tag{1}
\]
The same conclusion holds if these neighborhood conditions are assumed on all translates of the corresponding squares (a grid-independent stronger hypothesis).

**Proof.** The previous componentwise interpolation theorem gives full polynomial interpolation on each local integer box, at degree
\[
 d\le C[L_S+\sqrt Z+(\sqrt{m+1}+Z^{1/3})(\log(2Z))^{a_1}]
 \le C_{p,\alpha,C_0}R^2/l^\beta ,
\]
where \(m\le M,\ L_S\le R^2/l^\beta,\ Z=O(1+\kappa R)=O(R^4/l^p)\). The \(\sqrt m\) and \(Z^{1/3}\) terms have a fixed power gap below \(R^2\), dominating any fixed logarithmic loss. Set \(s=R^2/l^t\) and \(K=\lceil C(s+d+\log(M+2))\rceil=O(s)\) with a large absolute multiplier.

For a nonempty cell with \(m_b\) points and neighborhood of \(m\) points, choose \(m\) monomials of degree at most \(d\) with invertible neighborhood evaluation matrix in scaled coordinates \(x=(a-b)/h'\). Multiplying its determinant by \((\kappa h')^{\sum|\alpha_i|}\) gives a nonzero integer; entries are bounded by \(C^d\), so the number of singular values below \(e^{-s}\) is at most
\[
 r_b\le C m[d\log(2+\kappa R)+\log(m+1)]/s.
\]
Intersect its good left singular value space with cell-supported values, and multiply by the invertible diagonal values of the high-power sinc bump
\[
 \phi_K(x)=\prod_{\nu=1}^2\left(\frac{\sin(x_\nu/16)}{x_\nu/16}\right)^{2K}.
\]
This gives a cell-supported value subspace \(E_b\) of dimension at least \(m_b-r_b\). For every unit vector \(v\in E_b\), the construction in Section 2 of the preceding global manuscript (with no line factors) gives a function \(f_v(a)=\phi_K((a-b)/h')P_v((a-b)/h')\), where \(P_v\) is a polynomial of degree at most \(d\), with exact values \(v\) in the cell and zero at all other neighborhood points. Its coefficient norm is at most \(e^{s+K/100}\). Its real Fourier support is in the ball of radius \(S_*=C K/h'\), and for \(r=|a-b|_\infty/h'>128\) it has the pointwise bound
\[
 |f_v(a)|\le e^{-K}(128/r)^K.
\tag{2}
\]
The same coefficient and sinc estimates give globally
\[
 |f_v(a)|\le e^{C K}(1+|a-b|/h')^{-3}.
\tag{3}
\]
Indeed inside the fixed box use the coefficient estimate, outside use (2), and enlarge the absolute constant. These estimates depend only on the **local** population \(M\), not on \(n\).

Assemble orthonormal bases \(v_i\) of the \(E_b\), extended by zero to the full coordinate space \(\mathbb C^n\). The vectors are orthonormal since distinct cells are disjoint. Their span \(E\) has codimension
\[
 n-\dim E\le \sum_b r_b
 \le C n[d\log(2+\kappa R)+\log(M+2)]/s\le C n l^{-t}
\tag{4}
\]
by bounded neighborhood overlap. Write \(f_i=f_{v_i}\), \(b_i\) its cell anchor. We need two bounds uniform even if \(n\) is astronomically large.

First, the full evaluation matrix of conjugate rows \(f_i(a)^*\) differs from the row matrix \(v_i^*\) in operator norm by \(C M e^{-K}\), not \(ne^{-K}\). Indeed its errors vanish inside each row's neighborhood, and obey (2) elsewhere. At most \(M\) centers and at most \(M\) basis rows belong to each cell. For an anchor \(b\), grouping other cells by integer sup-norm distance \(j=|(b'-b)/h'|_\infty\) gives \(O(j+1)\) cells at distance \(j\); their point distances from \(b\) are at least \((j-1)h'\). The sum of the far error factors \((128/r)^K\) over cells is bounded by an absolute constant for \(K\ge4\): the bounded number of nearby cells contributes a constant and the tail is bounded by \(\sum_{j\ge130}C(j+1)(128/(j-1))^4\). This proves row sums of absolute errors \(\le C M e^{-K}\); the same reasoning, now with at most \(M\) rows per cell, proves the column sums. The Schur test gives the operator norm bound, which is \(<1/2\) for sufficiently large \(R\).

Second, the functions \(f_i\) have a common \(L^2(\mathbb R^2)\) Bessel bound independent of \(n\). By (3) and integrating the product of two translated decays,
\[
 |\langle f_i,f_j\rangle_{L^2}|
 \le C(h')^2 e^{C K}(1+|b_i-b_j|/h')^{-3}.
\tag{5}
\]
For the elementary convolution estimate, at least one of the distances from a point to the two anchors is at least half the anchor distance; bound that decay by the stated anchor-distance factor and integrate the other, whose power 3 is integrable in two dimensions. Summing (5) over cells with at most \(M\) rows each gives Gram row and column sums \(\le C M(h')^2 e^{C K}\) since \(\sum_{k\in\mathbb Z^2}(1+|k|)^{-3}<\infty\). Schur gives the Bessel bound \(B_0=C M(h')^2 e^{C K}\).

Use the unitary Gaussian Fourier feature representation \(\mathcal H=L^2(\gamma\,du)\), \(\gamma=(2\pi)^{-1}e^{-|u|^2/2}\), \(k_a\leftrightarrow e_a(u)=e^{ia\cdot u}\) for real \(a\). As in the preceding manuscript, \(\widetilde f_i=(2\pi)^{-1}\widehat f_i/\gamma\) for Fourier convention \(\widehat f_i(u)=(2\pi)^{-1}\int f_i(a)e^{ia\cdot u}da\); then \(\langle\widetilde f_i,e_a\rangle_\mathcal H=f_i(a)\). These feature vectors have Bessel bound \(\le C e^{S_*^2/2} B_0\): for any \(h\in\mathcal H\), their inner products are \( (2\pi)^{-1}\int_{|u|\le S_*}h(u)\overline{\widehat f_i(u)}du\); apply ordinary \(L^2\) Bessel via Plancherel, then \(\|h\mathbf1_{|u|\le S_*}\|_{L^2(du)}^2\le2\pi e^{S_*^2/2}\|h\|_{\mathcal H}^2\). Thus the bound is at most \(e^{s_*}\) after a harmless constant, where \(s_*=C_{p,\alpha,C_0}s=o(R^2)\), since \(K=O(s),\ K^2/(h')^2=O(s),\ \log(M+2)=O(\log R)\).

Let \(T_A\) have columns \(e_a\). The first Schur bound and the orthonormality of the ideal rows imply for \(v\in E\)
\[
 \tfrac14\|v\|^2\le\sum_i|\langle T_Av,\widetilde f_i\rangle|^2
 \le e^{s_*}\|T_Av\|^2.
\]
Min-max gives all but at most \(C n l^{-t}\) eigenvalues of \(G_A=T_A^*T_A\) at least \(e^{-s_*-\log4}\). Orthogonally split \(V_A\) into the bad and good singular spans. The bad contributes at most \(C_c n l^{-t}\) by universal trace. The good has
\[
 Q_{\rm good}(z)\le 4e^{s_*}\sum_{a\in A}|\langle k_a,k_z\rangle|^2
 =4e^{s_*}\sum_{a\in A}e^{-|z-a|^2}.
\]
On the shell this integrates, after taking the supremum in the first imaginary coordinate and the positive spatial convolution, to \(\le C_c nR e^{s_*-R^2}\), because each real Gaussian has fixed integral and the transverse frequency length is at most \(4R\). This is \(o(n l^{-t})\). Bounded \(R\) covered by the universal trace bound. This proves (1).

The important distinction from the previous global proof is that both evaluation errors and dual function norms are controlled by **operator/Bessel bounds using cell-local decay**, rather than a factor of total rank. There is no global line removal and hence no dependence on the total number of locally populated cells.

**Corollary 2 (necessary local structure of any remaining counterfamily).** For any arbitrary support \(A\) under the density hypothesis of Theorem 1, let \(N_{\rm exc}\) be the minimum number of centers one must delete to leave a set satisfying the two local conditions (the grid is fixed from \(R,\kappa\)). Then
\[
 \int E_R^A\le C_{c,p,\alpha,C_0}\left(n l^{-t}+N_{\rm exc}\right).
\tag{6}
\]
Indeed for such a remainder \(A'\), use the exact orthogonal splitting \(V_A=V_{A'}\oplus(V_A\ominus V_{A'})\); the latter rank is \(\le |A\setminus A'|\). Apply Theorem 1 to \(A'\), trace to the other, and subadditivity of the capped weighted supremum. In particular any family with occupancy at least a fixed positive multiple of \(n\) must require deletion of a positive fraction of its centers to remove locally dense neighborhoods and local lines with \(\gtrsim R^2/l^{p/2}\) centers. This is a geometric necessary condition, not a proof that such mass causes large occupancy. In the polynomial gap \(\kappa\le R^{3-\epsilon}\), one can instead use local population \(M=C_0R^{4-\epsilon/2}\), collinear bound \(L_S\le R^{2-\epsilon/8}\), \(s=R^{2-\epsilon/16}\), obtaining \(\int E_R^A\le C(n R^{-\epsilon/32}+N_{\rm exc})\) by the same proof.

## 2. A stable sum theorem for separated clusters

**Lemma 3.** Suppose a finite real support is partitioned into nonempty sets \(A_i\), each of rank \(m_i=|A_i|\le M\), with
\[
 \operatorname{dist}(A_i,A_j)\ge D\quad(i\ne j),\qquad
 D\ge C\sqrt{M\log(2M)}
\tag{7}
\]
for a sufficiently large absolute constant. No lattice, diameter or cluster-shape restriction is needed. Then
\[
 Q_A(z)\le2\sum_i Q_{A_i}(z),\qquad
 \int E_R^A\le2\sum_i\int E_R^{A_i}.
\tag{8}
\]
The separation scale depends on the maximum cluster rank, not the total number of clusters.

**Proof.** By the [higher-order genus-one product estimate](compact-subcubic-mixed-support-agent35.md), Lemma 1, the subspace generated by \(m_i\) real centers satisfies
\[
 Q_i(y+i\zeta)\le C\exp[-c_1(\operatorname{dist}(y,A_i)^2+|\zeta|^2)/m_i].
\tag{9}
\]
Use that its individual reciprocal-square potential is at most \(m_i/\operatorname{dist}(y+i\zeta,A_i)^2\); the zero-distance case uses \(Q_i\le1\). This is valid without a lattice. Integrating (9) on \(\operatorname{dist}(y,A_i)\ge d/2\) over \(\mathbb C^2\) with normalized Lebesgue measure gives at most \(C M^3 e^{-c_2 d^2/M}\): replace the exponential of minimum distance by the sum of exponentials for the \(m_i\) centers and integrate each complex Gaussian tail, using \(m_i\le M\).

For unit vectors \(u\in V_{A_i},v\in V_{A_j}\), resolution of identity and Cauchy–Schwarz bound \(|\langle u,v\rangle|\) by the sum of square roots of these tail integrals at \(d=\operatorname{dist}(A_i,A_j)\). Indeed every real \(y\) has distance at least \(d/2\) from at least one group; on that region use the corresponding tail for its unit vector and the total squared evaluation integral 1 for the other. Hence
\[
 \|P_iP_j\|\le C M^{3/2}e^{-c_3 d^2/M}.
\tag{10}
\]
For a fixed \(i\), the number of groups with distance from \(A_i\) at most \((k+1)D\) is at most \(C M(k+2)^2\): choose one point of each such group attaining that distance to a point of \(A_i\); points chosen from different groups are \(D\)-separated, and lie in the union of \(m_i\le M\) balls of radius \((k+1)D\). Disk packing proves the claim. Summing (10) in annuli \(kD\le d<(k+1)D,\ k\ge1\) bounds every row and column sum of the off-diagonal block norm matrix by \(C M^{5/2} e^{-c_4 D^2/M}\le1/2\) by (7).

Let \(S:\bigoplus_i V_{A_i}\to\mathcal F\) be the sum map from the Hilbert direct sum. Its Gram operator \(S^*S\) has identity diagonal blocks, and the off-diagonal block norms bounded as above. The Schur test on the scalar norms of block vectors gives \(\|S^*S-I\|\le1/2\). Thus \(S^*S\ge I/2\), and \(P_{V_A}=S(S^*S)^{-1}S^*\le2SS^*=2\sum_iP_i\). This proves the pointwise inequality. The shell supremum, spatial convolution and cap preserve the inequality \(E_R^A\le2\sum_iE_R^{A_i}\), because all integrands are nonnegative and \(\min(1,\sum t_i)\le\sum\min(1,t_i)\). Integrate to prove (8). This is an actual stability argument, not an assumed additive projection inequality.

**Corollary 4 (arbitrary number of sparse clusters, including rich lines).** Under the density hypothesis of Theorem 1, if \(A\) partitions as in (7) with \(M\le C_0R^{3-\alpha}\), then \(\int E_R^A\le C_{c,p,\alpha,C_0}n l^{-t}\), no matter how many clusters and without any local line restriction. This follows from Theorem A of [near-critical and all compact ranks](near-critical-and-all-compact-ranks-agent35.md) on each cluster and (8). For the polynomial gap the same method applies to any separated clusters each of radius \(O(R)\) with the appropriate maximum-rank-dependent separation, by Theorem B there.

**Corollary 5 (grid deletion).** Let \(H>0\) and suppose every axis-parallel square of side \(H\) contains at most \(M\le C_0 R^{3-\alpha}\) centers. If \(D=C\sqrt{M\log(2M)}\le H/2\), then under the density hypothesis
\[
 \int E_R^A\le C_{c,p,\alpha,C_0}\,n\big[l^{-t}+D/H\big].
\tag{11}
\]
To prove it, shift a square grid of side \(H\) uniformly over one cell. Remove all centers within distance \(D/2\) of a grid boundary. Each center is removed with probability at most \(2D/H\) by the two coordinate union bound, so some shift removes at most \(2Dn/H\). The remaining cell clusters have rank at most \(M\) and pairwise separation at least \(D\). Apply Corollary 4 to the retained support and the exact orthogonal remainder trace bound to the removed centers. This proves (11). It covers arbitrary total rank and arbitrary local rich-line geometry whenever the support is sufficiently sparse at the grid scale.

## Remaining scope

The results here do not cover a family with both large local rich-line or dense mass and no sparse stable-cluster decomposition. In particular (6) is a necessary geometric condition for a counterfamily, not a sufficient one. Together with the all-compact-rank result, the remaining obstacle is interaction among many spatially interleaved high-local-mass components, and the full \(\kappa=o(R^3)\) gap. No original Bernstein solution or independent review claim.
