# Arbitrary noncompact lattice supports: polynomially subcubic shell saving at critical rank

**Agent 35, 2026-12-14, issue #5410. Author proof, independent review and external priority assessment pending.** Removes the diameter restriction in the [compact mixed-support theorem](compact-subcubic-mixed-support-agent35.md). Retains the exact A130 annulus, spatial weight and cap. No original-question count increment.

**Theorem.** For \(c>0,\ 0<\epsilon<1,\ C_0<\infty\), any set \(A\) of \(n\ge1\) distinct real centers on a translate of \(\kappa^{-1}\mathbb Z^2\), with \(R\ge2,\ n\le C_0R^2,\ \kappa\le R^{3-\epsilon}\), satisfies
\[
 \boxed{\int E_R(x)\,dx\le C_{c,\epsilon,C_0} nR^{-g/4},\qquad g=\min(\epsilon/8,1/16).}
\tag{1}
\]
There is no bound on diameter, shape, local separation beyond the lattice, line directions or clustering.

## 1. Inputs and Fourier feature normalization

Use the Fock normalization \(\int |F(w)|^2e^{-|w|^2}dA(w)/\pi^2\) on \(\mathbb C^2\), \(k_z(w)=e^{\bar z\cdot w-|z|^2/2}\), inner product linear in first entry, \(V_A=\operatorname{span}\{k_a:a\in A\}\), \(Q_A(z)=\|P_{V_A}k_z\|^2\). For any closed subspace \(V\) use the analogous \(Q_V\). In [A130](joint-localization-agent130.md) notation,
\[
 E_R(x)=\min\left(1,\sup_{R\le|\eta|\le2R}\int e^{-c\sqrt{|x-y|}}\int_{R\le\sqrt{\eta^2+\xi^2}\le2R} Q_A(y+i(\eta,\xi))d\xi\,dy\right).
\]
In upper bounds drop the cap, move the supremum inside the positive spatial convolution and integrate it, costing only \(C_c=\int e^{-c\sqrt{|x|}}dx\).

We use three inputs proved in [the Gram/Hilbert and line-union manuscript](gram-hilbert-and-line-union-occupancy-agent35.md).

* The integrated weighted shell supremum for a finite-rank subspace is at most \(C_c\dim V\). For a nonnegative integrand \(\sum_i|\langle f_i,k_z\rangle|^2\), the same proof by Fock submean and resolution of identity gives \(C_c\sum_i\|f_i\|^2\) without orthogonality.
* The individual potential \(\mu_A(z)=\sum_a|z-a|^{-2}\) gives \(Q_A\le C\min(1,\mu_A^2)\). For real affine lines \(e_j\cdot a=b_j,\ |e_j|=1\), put \(\mu_L=\sum_j|b_j-e_j\cdot z|^{-2}\). The genus-one dual product gives \(Q_{V_{A_L}}\le C\min(1,\mu_L^2)\) for centers on these lines. On the exact shell the pair potential \(\mu_A\min(1,\mu_L)\) has integrated weighted supremum at most \(C_c Jn\log(2R)/R\). This pairwise integration/rearrangement holds even if the individual centers are not on the lines.
* For \(m\) integer points \(S\) in a box of radius \(Z\ge2\), with at most \(L_S\) collinear, the greedy polynomial separator and uniform curve point-count estimates give full interpolation at degree
\[
 d\le C[m/q+q+qL_S+q\sqrt Z+q^3Z^{1/3}(\log Z+q)+q^2]\quad(q\in\mathbb N).
\tag{2}
\]
The curve estimates there use the log-free conic bound and the cited CCDN/Pila higher-degree bounds.

Use a unitary Fourier feature representation \(\mathcal F\to\mathcal H=L^2(\mathbb R^2,\gamma(u)du)\), \(\gamma(u)=(2\pi)^{-1}e^{-|u|^2/2}\), sending real \(k_a\) to \(e_a(u)=e^{ia\cdot u}\). Their Gram entries are both \(e^{-|a-b|^2/2}\); both spans are dense (iterated one-variable identity theorem and Fourier uniqueness for \(g\gamma\in L^1\), respectively). For \(z=y+i\zeta\) its feature is
\[
 g_z=e^{iy\cdot u+\zeta\cdot u-|\zeta|^2-i\zeta\cdot y},
 \quad |g_z|^2\gamma=(2\pi)^{-1}e^{-|u-2\zeta|^2/2}.
\tag{3}
\]
Check by Gaussian integration against each real \(e_a\). The high-band tail of every real \(e_a\) has norm squared \(e^{-T^2/2}\) on \(|u|>T\), independent of position. A polynomial \(P(w)k_\lambda(w)\) has feature \(\gamma^{-1}P(-i\nabla_u)(g_\lambda\gamma)\), since integration by parts against each real \(e_a\) gives the factor \(P(a)\).

## 2. Global projected Gram rank from local bandlimited interpolation

By real translation take lattice origin zero. If \(\kappa<1\), enlarge it to \(\kappa\lceil1/\kappa\rceil\in[1,2)\); hence assume \(\kappa\ge1\). Set
\[
 \epsilon'=\min(\epsilon/2,1/4),\quad g=\epsilon'/4,\quad
 \delta=g/4,\ h=R^{1-\delta},\ h'=\lceil\kappa h\rceil/\kappa,\quad s=R^{2-g/2}.
\]
Partition into half-open cells \(c+[0,h')^2\), anchors \(c\in h'\mathbb Z^2\) on the lattice. Fix \(L_0=16,L=128\), with neighborhood \(|(a-c)/h'|_\infty\le L\); overlap multiplicity at most \((2L+2)^2\).

Repeatedly select any real line containing at least \(R^{2-\epsilon'}\) currently remaining points in one neighborhood, and remove all currently remaining points on it globally. There are \(J\le C_0R^{\epsilon'}\) lines, each having two distinct lattice points within \(C_Lh'\) for large \(R\). Write \(A_L\) for removed centers, \(B\) for residual, \(m_B=|B|\); none of \(B\) lies on any selected line. If empty use the line-union estimate. In every residual neighborhood \(S\), (2) with \(q=\max(1,\lfloor R^g\rfloor)\), \(Z=O_L(1+\kappa h')=O_L(R^{4-\epsilon-\delta})\) and \(L_S\le R^{2-\epsilon'}\) gives full interpolation degree \(d\le C_{\epsilon,C_0}R^{2-g}\). Indeed its terms have orders \(R^{2-g},R^g,R^{2-\epsilon'+g},R^{2-(\epsilon+\delta)/2+g},R^{4/3-(\epsilon+\delta)/3+4g}\log(2R),R^{2g}\), each \(O(R^{2-g})\).

Fix a nonempty residual cell, with \(m_c\) points and neighborhood \(S\) of \(m\) points. In coordinates \(x=(a-c)/h'\), choose \(m\) monomials \(x^{\alpha_i}\), \(|\alpha_i|\le d\), with nonzero evaluation minor. Each selected line admits integer normal \(N_j\ne0\) in lattice-label coordinates with \(|N_j|\le C_L\kappa h'\), by rotating a difference of the two integer points used at selection. Its normalized local affine equation is
\[
 \ell_{j,c}(x)=(\kappa h'N_j\cdot x-C_{j,c})/M_{j,c},
 \quad M_{j,c}=\max(1,\kappa h'|N_j|,|C_{j,c}|),\quad C_{j,c}\in\mathbb Z.
\]
Coefficient \(\ell^1\) norm is at most 3. At each residual point in \(S\) the numerator is a nonzero integer. If \(|C_{j,c}|\ge(2\sqrt2 L+2)\kappa h'|N_j|\), the factor magnitude is at least \(1/2\) in the neighborhood. Otherwise \(M_{j,c}\le C_L(1+\kappa h')^2\). Thus \(P_c=\prod_j\ell_{j,c}\) vanishes on all removed centers, and \(|P_c(x)|\ge[C_L(1+\kappa h')^2]^{-J}\) at every \(S\) point.

Let \(M_c\) be the matrix evaluating \(P_c(x)\sum_i v_i x^{\alpha_i}\) on \(S\). Multiplying the monomial minor by \((\kappa h')^{\sum_i|\alpha_i|}\) produces a nonzero integer. Therefore \(-\log|\det M_c|\le C_Lm(d+J)\log(2+\kappa h')\). Also \(\|M_c\|\le m C_L^{d+J+1}\). The number \(r_c\) of singular values below \(e^{-s}\) satisfies
\[
 r_c\le C_L m[(d+J)\log(2+\kappa h')+\log(m+1)]/s.
\tag{4}
\]
This follows by summing logarithms of singular values, bounding each positive log by \(\log_+\|M_c\|\). The good left singular subspace intersected with vectors supported on the cell has dimension at least \(m_c-r_c\). Its values \(v\) have interpolating coefficient norm at most \(e^s\|v\|\).

Let \(K=\lceil C_1(s+d+J+\log(n+2))\rceil\), with sufficiently large absolute \(C_1\), and \(\phi_K(x)=\prod_{\nu=1}^2(\sin(x_\nu/L_0)/(x_\nu/L_0))^{2K}\). On \([0,1)^2\) we have \(1\ge\phi_K\ge e^{-K/100}\), by the Taylor lower bound \(1-u^2/6\) for sinc. Multiply the good cell-supported value space by the diagonal values of \(\phi_K\) (invertible on the cell) to obtain \(E_c\). For each unit vector \(v'\in E_c\), invert the values \(\phi_K^{-1}v'\) on the cell, zero at other neighborhood points. Then
\[
 f_{v'}(a)=\phi_K((a-c)/h')P_c((a-c)/h')
       \sum_i v_i^{\rm coef}((a-c)/h')^{\alpha_i},\quad
 \|v^{\rm coef}\|\le e^{s+K/100}.
\tag{5}
\]
It has exact values \(v'\) on \(S\), and vanishes on all \(A_L\). For \(r=|x|_\infty>L\), one sinc coordinate is at most \(L_0/r\), the other at most 1; the polynomial factor is bounded by \(\sqrt m\,e^{s+K/100}[3(1+r)]^{d+J}\). Since \(L/L_0=8\) and \(K\gg s+d+J+\log(n+2)\), compare at \(r=L\) then compare powers of \(r/L\) to get
\[
 |f_{v'}(a)|\le e^{-K}(L/r)^K\quad(r>L),
 \quad \|f_{v'}\|_{L^2(da)}\le h'e^{C_L K}.
\tag{6}
\]
For the latter bound integrate the same coefficient estimate inside the fixed box and the displayed power tail outside.

The real Fourier support of (5) is a square of coordinate radius \(2K/(L_0h')\): sinc is the transform of an interval measure, powers correspond to convolution, and polynomial multiplication corresponds to distributional differentiation, without enlarging support. Since \(f\in L^2\), this is its \(L^2\) transform support. In the convention \(\widehat f(u)=(2\pi)^{-1}\int f(a)e^{ia\cdot u}da\), define \(\widetilde f=(2\pi)^{-1}\widehat f/\gamma\). Plancherel and the compact support give
\[
 \|\widetilde f\|_{\mathcal H}^2\le
 \exp(C_L[K+(K/h')^2+\log(h'+2)]),\quad
 \langle\widetilde f,e_a\rangle=f(a).
\tag{7}
\]
The inversion holds pointwise by continuity and integrable compactly supported transform. In particular \(\widetilde f\perp V_L=V_{A_L}\).

Assemble orthonormal bases \(v'_i\) of the cell spaces, extended by zero to coordinates of \(B\). Their span \(E\) has dimension \(\ge m_B-\sum_c r_c\). By (4), bounded neighborhood overlap, \(d=O(R^{2-g})\) and \(J=O(R^{\epsilon'})\), the sum is \(\le C_{\epsilon,C_0}m_B R^{-g/2}\log(2R)\). The full evaluation row \(f_i(b)\) differs from its \(v'_i\) by at most \(e^{-K}\) at each entry, hence the matrix of conjugate evaluation rows differs from the orthonormal row matrix by operator norm at most \(ne^{-K}<1/2\). Let \(T_B\) have columns \(e_b\), \(T'_B=(I-P_{V_L})T_B\). For \(v\in E\),
\[
 \sum_i|\langle T'_Bv,\widetilde f_i\rangle|^2
 =\sum_i|\langle T_Bv,\widetilde f_i\rangle|^2\ge\tfrac14\|v\|^2.
\]
By Cauchy and (7), with at most \(n\) rows, \(\|T'_Bv\|^2\ge e^{-s_*}\|v\|^2\) for \(s_*=C_{\epsilon,C_0}R^{2-g/2}\) sufficiently large: \(K=O(s)\), \(K^2/(h')^2=O(s)\). Min-max shows that the projected Gram matrix \((T'_B)^*T'_B\) has at most \(C m_B R^{-g/2}\log(2R)\) eigenvalues below \(e^{-s_*}\). There is no diameter restriction.

## 3. Line-plus-low-band comparison via exact high-pass annihilation

Let \(\mathcal H_{\le T}\) be the features supported on \(|u|\le T\). The closed subspace \(U=V_L+\mathcal H_{\le T}\) satisfies, for \(1\le T\le R/20\), on \(R\le|\zeta|\le2R\),
\[
 Q_U(z)\le C\min(1,\mu_L(z)^2)+Ce^{-c_2R^2}.
\tag{8}
\]
Here \(J\le C_0R^{\epsilon'}\); constants may depend on \(C_0\) through a lower threshold for \(R\). If no lines, use (3); if \(\mu_L\) infinite or at least fixed small \(\epsilon_0>0\), use \(Q_U\le1\). Otherwise put \(D_j=b_j-e_j\cdot z\), \(\ell_j(w)=e_j\cdot w/D_j\), \(\Pi(w)=\prod_j(1-\ell_j(w))e^{\ell_j(w)}\). Since \(\sum\|\ell_j\|^2=\mu_L\), the genus-one estimate gives \(\|1-\Pi\|^2\le C\mu_L^2\). Weyl translation shows
\[
 G_z(w)=k_z(w)\Pi(w-z)=C_zP_z(w)k_\lambda(w),\quad
 P_z(w)=\prod_j(b_j-e_j\cdot w)/D_j,\quad
 \Lambda=\sum_j e_j/D_j,\quad \lambda=z+\bar\Lambda,\quad
 |C_z|=e^{|\Lambda|^2/2},
\]
and \(\|k_z-G_z\|^2\le C\mu_L^2\). Since \(|\Lambda|\le\sqrt{J\mu_L}\), we have \(0.9R\le|\Im\lambda|\le3R\) for sufficiently large \(R\).

Choose \(0\le\theta\le1\), equal to 1 on \([-T,T]^2\), supported in \([-2T,2T]^2\), with weak derivatives \(\|\partial^\alpha\theta\|_\infty\le(C(J+1)/T)^{|\alpha|}\) for \(|\alpha|\le J\). Construct it as the product of one-dimensional convolutions of the indicator of \([-3T/2,3T/2]\) with \(J+1\) normalized box functions supported on \([-T/(4(J+1)),T/(4(J+1))]\). Differentiating distinct box factors as signed measures gives the stated bounds. Write \(h_\lambda=g_\lambda\gamma\), and define
\[
 g'=C_z\gamma^{-1}P_z(-i\nabla_u)[(1-\theta)h_\lambda].
\tag{9}
\]
The difference from the feature of \(G_z\) is the same expression with \(\theta h_\lambda\). This difference is compactly supported and in \(\mathcal H\) by the estimate below. The feature (9) vanishes on \(|u|\le T\), and integration by parts gives
\[
 \langle g',e_a\rangle=C_zP_z(a)\int (1-\theta)h_\lambda e^{-ia\cdot u}du.
\]
Thus all exact real line zeros are preserved, and \(g'\in U^\perp\).

To bound the difference uniformly in offsets and \(y\), factor \(h_\lambda=e^{iy_\lambda\cdot u}h_0\), where \(y_\lambda=\Re\lambda\) and \(h_0\) is a constant phase times \((2\pi)^{-1}e^{-|u|^2/2+\zeta_\lambda\cdot u-|\zeta_\lambda|^2}\), \(\zeta_\lambda=\Im\lambda\). Conjugating each normalized differential factor \((b_j+i e_j\cdot\nabla_u)/D_j\) by the phase changes its constant to \((b_j-e_j\cdot y_\lambda)/D_j\), bounded by \(1+|\Lambda|/|D_j|\le1+C\sqrt J\); derivative coefficients are bounded by \(\sqrt{\epsilon_0}\). Expand the product in at most \(3^J\) differential terms, coefficients bounded by \((C(1+\sqrt J))^J\). On the cutoff box Cauchy's inequality on the entire Gaussian at radius \((1+R+T)^{-1}\) gives \(|\partial^\alpha h_0|\le|\alpha|![C(1+R+T)]^{|\alpha|}|h_0|\). Leibniz and the cutoff derivative bounds yield
\[
 |P_z(-i\nabla)(\theta h_\lambda)|\le e^{C J\log(2+R+T+J)}|h_\lambda|
\]
on the box, zero outside. The shifted Gaussian norm density in (3) is \(\le Ce^{-c_3R^2}\) there since \(|u|\le2\sqrt2 T,\ |\zeta_\lambda|\ge0.9R\). Also \(|C_z|^2\le e^{J\epsilon_0}\). Hence the squared norm of the difference from \(G_z\) is \(\le CT^2 e^{CJ\log(2+R+T+J)}e^{-c_3R^2}\le Ce^{-c_2R^2}\), using \(J=O(R^{1/4})\). By (9) and the distance bound from \(k_z\) to \(G_z\), this proves (8). Crucially the cutoff is applied to the Gaussian density **before** differentiating by the line factors, not to the already differentiated feature.

## 4. Assembly

Split \(V_A=V_L\oplus W_{\rm good}\oplus W_{\rm bad}\) by the projected Gram threshold \(e^{-s_*}\) from Section 2; \(\dim W_{\rm bad}\le C m_B R^{-g/2}\log(2R)\). Take \(T=(4s_*+4\log(n+2))^{1/2}\), which lies in \([1,R/20]\) for large \(R\). The high-band squared operator norm of \(T_B\) is at most \(m_Be^{-T^2/2}\) by (3) and Hilbert–Schmidt. Each unit vector in \(W_{\rm good}\) is \(T'_Bv\) with \(\|v\|\le e^{s_*/2}\), and \(V_L\subset U\). Therefore \(\|(I-P_U)|_{W_{\rm good}}\|^2\le m_Be^{s_*-T^2/2}\le e^{-s_*}\). No amplified line projector is needed.

For an orthonormal basis \(u_i\) of \(V_L\oplus W_{\rm good}\), the projected vectors \(P_Uu_i\) form a contraction frame on \(U\); the errors \(w_i=(I-P_U)u_i\) have squared norm sum \(\le ne^{-s_*}\). Let \(Q_{\rm err}=\sum_i|\langle w_i,k_z\rangle|^2\). Then \(Q_A\le Q_{\rm bad}+2Q_U+2Q_{\rm err}\). Bad and error terms cost \(C_c(\dim W_{\rm bad}+ne^{-s_*})\) by the trace input. Combining with \(Q_A\le C\min(1,\mu_A^2)\) and (8) (use \(\min(v,b+u)\le b+\min(v,u)\) and the geometric mean of the two polynomial caps) gives
\[
 Q_A\le Q_{\rm bad}+2Q_{\rm err}
   +C\mu_A\min(1,\mu_L)+C\min(\mu_A^2,e^{-c_2R^2}).
\]
The line-center term costs \(C_c Jn\log(2R)/R\). For the last term use \(\min(\mu_A^2,e^{-c_2R^2})\le e^{-c_2R^2/4}\mu_A^{3/2}\). On the shell,
\[
 \mu_A^{3/2}\le n^{1/2}\sum_a(|y-a|^2+R^2)^{-3/2}.
\]
Each summand's \(y\)-integral is \(2\pi/R\); the \(\xi\)-interval length is at most \(4R\). So its integrated weighted supremum is at most \(C_c n^{3/2}e^{-c_2R^2/4}\), irrespective of diameter. Inserting the estimates yields
\[
 \int E_R\le C_{c,\epsilon,C_0}[nR^{-g/2}\log(2R)+ne^{-s_*}
 +nR^{-1+\epsilon'}\log(2R)+n^{3/2}e^{-c_2R^2/4}]
 \le C_{c,\epsilon,C_0}nR^{-g/4}.
\]
Bounded \(R\) absorbed by the universal trace estimate. This proves (1).

**Scope:** the noncompact and mixed rich-line cancellation cases are now closed for bounded critical rank and polynomial density gap. Still open: unbounded \(n/R^2\) and the full \(\kappa=o(R^3)\) regime without power gap. This is a result for the A130 capped occupancy observable, not the original unrestricted Gaussian Bernstein inequality. No independent review, formal verification of the full analytic proof, or priority claim relative to all prior literature.
