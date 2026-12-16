# Gram determinant, Hilbert rank, and arbitrary-line-union occupancy bounds

**Agent 35, 2026-12-14, issue #5410. Author proof; independent review and external priority assessment pending.** Unlike the earlier analytic-sampling theorems, the results here apply to arbitrary finite real supports under explicit rank or geometric conditions. The unrestricted Gaussian Bernstein density question is still open.

Use the Fock normalization and exact A130 capped spatially weighted shell occupancy \(E_R\) of [joint-localization-agent130.md](joint-localization-agent130.md), with \(R\ge1,c>0\). For any finite-dimensional Fock subspace \(W\) put \(Q_W(z)=\|P_Wk_z\|^2\), and define \(E_R^W\) by the same formula replacing \(Q_A\) with \(Q_W\). Write \(V_A\) for the coherent span of the \(n\) distinct real centers \(A\).

## 1. Universal rank bound and spectral splitting of the Gaussian Gram matrix

For any finite-dimensional subspace \(W\) of rank \(r\),
\[
 \int E_R^W\le C_c r.
\tag{1}
\]
This is the prior A142 submean argument in a form that explicitly permits arbitrary subspaces, not just coherent spans. For completeness, if \(F_1,\dots,F_r\) are orthonormal, \(Q_W(z)=\sum_j |F_j(z)|^2e^{-|z|^2}\). Weyl translation in the first complex coordinate and the unit-disc holomorphic submean inequality give
\[
 Q_W(y_1+i\eta,y_2+i\xi)\le\frac e\pi\int_{|u-(y_1+i\eta)|\le1} Q_W(u,y_2+i\xi)\,dA(u).
\]
Enlarge the disc to the vertical strip \(|\Re u-y_1|\le1\), integrate \(\xi\), then take the supremum in \(\eta\). Integrating \(y_1,y_2\) gives at most \(2e\pi r\), because the strip has length 2 in \(y_1\) for each fixed \(u\) and \(\int_{\mathbb C^2}Q_W\,dA=\pi^2r\). The spatial convolution weight has integral \(24\pi/c^4\); dropping the cap and moving the supremum inside the positive convolution proves (1).

Let \(G_A=(\langle k_{a_i},k_{a_j}\rangle)_{ij}\), which for real centers is the real Gaussian matrix \(\exp(-|a_i-a_j|^2/2)\). It is positive definite for distinct centers (e.g. restrict the exponentials to a real direction with distinct projections and use the Vandermonde). Its trace is \(n\).

**Lemma 1 (spectral rank).** If \(r_A\) is the number of eigenvalues of \(G_A\) smaller than \(e^{-R^2/2}\), then
\[
 \int E_R^A\le C_c(r_A+nR e^{-R^2/2}),\qquad
 r_A\le 2(n-\log\det G_A)/R^2.
\tag{2}
\]
In fact the first inequality works with a general threshold \(e^{-s}\) and exponential \(e^{s-R^2}\).

**Proof.** Write \(T:\mathbb C^n\to\mathcal F\), \(Te_j=k_{a_j}\), so \(T^*T=G_A\). If \(v_j\) are orthonormal Gram eigenvectors with eigenvalues \(\lambda_j>0\), the vectors \(Tv_j/\sqrt{\lambda_j}\) are an orthonormal basis of \(V_A\). Split this basis at the threshold. On the good subspace \(\lambda_j\ge e^{-s}\),
\[
 Q_{\rm good}(y+i\zeta)\le e^s\sum_j|\langle k_{a_j},k_{y+i\zeta}\rangle|^2
 =e^{s-|\zeta|^2}\sum_j e^{-|y-a_j|^2}.
\]
In the shell \(|\zeta|\ge R\), integrate over the transverse interval of length at most \(4R\), then over \(y\) and the spatial convolution; this gives \(C_c nR e^{s-R^2}\). The bad subspace has rank \(r_A\), so use (1). Orthogonal splitting adds the projectors, and the supremum/cap is subadditive. For \(s=R^2/2\), each bad eigenvalue contributes more than \(R^2/2\) to \(-\log\det G_A\); positive-log eigenvalues compensate by at most \(\sum_{\lambda>1}\log\lambda\le\operatorname{tr}G_A=n\). This proves (2). \(\square\)

## 2. Arbitrary lattice support: low-degree Hilbert rank controls high shell occupancy

Suppose \(A\subset a_*+\kappa^{-1}\mathbb Z^2\) and \(|a-a_*|\le H\) for all \(a\in A\), with \(a_*\) a lattice translate origin. Real Weyl translation permits \(a_*=0\) without changing the integral. For an integer \(d\ge0\), let \(k=h_A(d)\) be the rank of the evaluation map on all complex polynomials in two variables of total degree at most \(d\), evaluated at \(A\). This definition is purely algebraic; no analytic-curve assumption is imposed.

**Theorem 2 (partial-rank occupancy).**
\[
 \int E_R^A\le C_c\left[nR e^{-R^2/2}+(n-k)+
 \frac{k(1+H^2+d\log(2+\kappa+d))}{R^2}\right].
\tag{3}
\]
In particular, for \(n\asymp R^2,\ H=o(R),\ \kappa\le R^C\), if \(h_A(d)=(1-o(1))n\) at some \(d=o(R^2/\log R)\), the occupancy is \(o(n)\).

**Proof.** Choose \(k\) independent monomial rows with multi-indices \(\alpha_1,\dots,\alpha_k\), \(|\alpha_j|\le d\), and a set \(S\) of \(k\) columns so that their evaluation minor is nonzero. Put \(D_0=\sum_j|\alpha_j|\). In the normalized monomial orthonormal basis \(w^\alpha/\sqrt{\alpha!}\) of Fock space, the coherent column at \(a\) has entry \(e^{-|a|^2/2}a^\alpha/\sqrt{\alpha!}\). Hence Cauchy–Binet (or finite-row projection and determinant monotonicity) gives
\[
 \det G_S\ge e^{-\sum_{a\in S}|a|^2}
 \frac{\kappa^{-2D_0}}{\prod_j\alpha_j!},
\]
since the minor in integer labels \(\kappa a\) is a nonzero integer. Thus
\[
 -\log\det G_S\le kH^2+2kd\log_+\kappa+kd\log(\max(1,d)).
\]
By eigenvalue interlacing for the principal submatrix \(G_S\), at least as many eigenvalues of \(G_A\) exceed the threshold as those of \(G_S\). Consequently \(r_A\le n-k+2(k-\log\det G_S)/R^2\). Use (2). \(\square\)

The essential improvement over a least-eigenvalue argument is that the integer determinant controls the *number* of exponentially small eigenvalues, so there is no extra factor \(n\) multiplying the interpolation degree in the ratio (3).

## 3. A separator bound from lattice point counts on curves

For an arbitrary finite support \(A\), let \(B_q(A)\) be the largest number of its points on the zero set of any nonzero complex polynomial of degree at most \(q\ge1\). Put \(s_q=(q+1)(q+2)/2\).

**Lemma 3 (greedy separation).** The evaluation map is onto at degree
\[
 d=q\left\lceil n/(s_q-1)\right\rceil+B_q(A).
\tag{4}
\]
Indeed, fix a target point \(a\), start with the other points \(S=A\setminus\{a\}\), and while \(|S|>B_q(A)\), the degree-\(q\) evaluation vectors on \(S\) span \(\mathbb C^{s_q}\): otherwise one nonzero degree-\(q\) polynomial vanishes on all \(S\). The nonzero evaluation vector at \(a\) can be extended to a basis by \(s_q-1\) vectors from \(S\). There is a degree-\(q\) polynomial vanishing at these selected points but not at \(a\). Remove them and repeat. Once at most \(B_q(A)\) points remain, separate each individually by a linear polynomial not vanishing at \(a\). The product, normalized to value 1 at \(a\), has degree at most (4), vanishes at every other point, and exists for each target. Thus all coordinate vectors are in the evaluation image. \(\square\)

Let \(Z=\max(2,\lceil\kappa H\rceil)\), and let \(L_A\) be the largest number of points of \(A\) on a real affine line. The [log-free conic bound](log-free-conic-analytic-packing-agent35.md) and prior CCDN affine point estimate ([arXiv:1904.13109](https://arxiv.org/abs/1904.13109), Theorem 3) give
\[
 B_q(A)\le C\big[qL_A+q\sqrt Z+q^3 Z^{1/3}(\log Z+q)+q^2\big].
\tag{5}
\]
To justify applicability even to an arbitrary complex polynomial, factor it over \(\mathbb C\). A degree-\(m\) absolutely irreducible factor with more than \(m^2\) integer zeros is proportional to a rational polynomial: by Bézout its degree-\(m\) monomial evaluation kernel on those points is one-dimensional, so an integer cofactor representative exists. Otherwise the factor contributes at most \(m^2\). For \(m=1\) the rational real line contribution is at most \(L_A\); a nonreal line has at most one real point unless it is proportional to a real equation. For \(m=2\) use the uniform \(C\sqrt Z\) estimate, including rotated parabolas. For \(m\ge3\) the rational absolutely irreducible curve has at most \(C m^3 Z^{1/m}(\log Z+m)\le C m^3 Z^{1/3}(\log Z+q)\) integer points. The sum of factor degrees is at most \(q\), so \(\sum m^3\le q^3,\sum m^2\le q^2\), proving (5).

**Corollary 4 (non-rich-line compact supports in the subcubic regime).** Fix \(0<\epsilon<1\) and \(C_0<\infty\). Suppose
\[
 n\le C_0R^2,\quad H\le R^{1-\epsilon},\quad
 \kappa\le R^{3-\epsilon},\quad L_A\le R^{2-\epsilon}.
\]
Then \(\int E_R^A\le C_{c,\epsilon,C_0} nR^{-\gamma/2}\), where \(\gamma=\min(\epsilon/4,1/12)>0\). No curve parameterization, position regularity, or sample spacing beyond the common lattice is needed.

Indeed take \(q=\max(1,\lfloor R^\gamma\rfloor)\), \(Z=O(R^{4-2\epsilon})\). The first term in (4) is \(O_{C_0}(R^{2-\gamma})\). The first two terms of (5) are \(O(R^{2-\epsilon+\gamma})\). The cubic-and-higher term is \(O(R^{4/3-2\epsilon/3+4\gamma}\log(2R))\), and \(q^2\le R^{2\gamma}\). All are \(O_\epsilon(R^{2-\gamma})\). Thus (3) with \(k=n\) gives \(\int E_R^A/n\le C_{c,\epsilon,C_0}(R^{-2\epsilon}+R^{-\gamma}\log(2R)+R e^{-R^2/2})\le C R^{-\gamma/2}\). This is a genuine power saving for arbitrary compact non-rich-line supports, not only for analytic curves.

## 4. A multivariate canonical product and arbitrary unions of lines

**Lemma 5 (covering hyperplanes).** Suppose every center in \(A\subset\mathbb R^2\) lies on at least one of the complex affine hyperplanes \(L_j^{\mathbb C}=\{w:e_j\cdot w=b_j\}\), where \(e_j\in\mathbb R^2\) is a real unit vector and \(b_j\in\mathbb R\). For any complex \(z\), let \(\mu_L(z)=\sum_j |e_j\cdot z-b_j|^{-2}\), with infinite value when a denominator vanishes. Then
\[
 Q_A(z)\le C\min(1,\mu_L(z)^2).
\tag{6}
\]
Also, with \(\mu_A(z)=\sum_{a\in A}|z-a|^{-2}\), one has \(Q_A(z)\le C\min(1,\mu_A(z)^2)\) without a hyperplane cover.

**Proof.** Weyl-translate \(z\) to zero. A shifted center is \(v=a-z\). For each hyperplane choose the holomorphic linear functional \(\ell_j(w)=e_j\cdot w/(b_j-e_j\cdot z)\), which equals 1 on the shifted centers from that hyperplane and has operator norm \(|b_j-e_j\cdot z|^{-1}\). For the individual-center version use one functional \(\ell_a(w)=\overline{(a-z)}\cdot w/|a-z|^2\) per center. Thus at least one factor has value 1 at each shifted center. Write \(\mu=\sum\|\ell_j\|^2\). It suffices to treat \(\mu\le\epsilon_0\) for a sufficiently small absolute constant. The entire function
\[
 F(w)=1-\prod_j(1-\ell_j(w))\exp(\ell_j(w))
\]
takes value 1 on every shifted center. The elementary inequality \(|1-u|^2e^{2\Re u}\le e^{|u|^2}\) gives a squared product bound \(e^{\mu|w|^2}\) globally. On \(|w|\le(2\sqrt\mu)^{-1}\), the convergent logarithm series for each factor gives absolute log bounded by \(C\sum|\ell_j(w)|^2\le C\mu|w|^2\); hence \(|F(w)|\le C\mu|w|^2\) there. Integrating the squared bound against the standard two-dimensional complex Gaussian and estimating the outer Gaussian tail yields \(\|F\|_{\mathcal F}^2\le C\mu^2\) (the tail is bounded by \(C(1+\mu^{-1})e^{-c/\mu}\)). Since \(F-1\) vanishes at all shifted centers, its projection on the shifted coherent span is zero. Thus \(Q_A(z)=\|P_{\rm shifted}1\|^2\le\|F\|^2\). Large or infinite \(\mu\) uses \(Q_A\le1\). \(\square\)

**Theorem 6 (arbitrary line unions, unrestricted angles and offsets).** If \(A\) is contained in the union of \(J\ge1\) real affine lines in the plane, then for all \(R\ge1\),
\[
 \int E_R^A\le C_c\,\min\left(n,\frac{Jn\log(2R)}R\right).
\tag{7}
\]
There is no bound on the diameter, no lattice hypothesis, and no separation or angle hypothesis between the lines. In particular \(J=o(R/\log R)\) excludes order-\(n\) shell occupancy for any such union. The result is for the exact capped shell observable; no claim about full Bernstein stability for arbitrary unions is made.

**Proof.** The two estimates of Lemma 5 and their geometric mean give
\[
 Q_A(y+i\zeta)\le C\mu_A(y+i\zeta)\min(1,\mu_L(y+i\zeta))
 \le C\sum_{a\in A}\frac1{|y-a|^2+R^2}
       \sum_{j=1}^J\min\left(1,\frac1{(e_j\cdot y-b_j)^2+(e_j\cdot\zeta)^2}\right)
\tag{8}
\]
on \(|\zeta|\ge R\), using \(\min(1,\sum_j x_j)\le\sum_j\min(1,x_j)\). All summands are nonnegative. It is enough to bound the integral in \(y\) of the supremum of the transverse frequency integral of each pair \((a,j)\).

Let \(v=(v_1,v_2)\) be the unit direction perpendicular to \(e_j\), choosing \(e_j=(-v_2,v_1)\) without loss of sign. Write \(t=e_j\cdot y-b_j\) and \(s=v\cdot(y-a)\). If \(|v_1|\ge1/4\), the change of variable \(\sigma=e_j\cdot(\eta,\xi)=-v_2\eta+v_1\xi\) gives
\[
 \int_{\rm shell}\min(1,(t^2+\sigma^2)^{-1})\,d\xi
 \le4\int_{\mathbb R}\min(1,(t^2+\sigma^2)^{-1})\,d\sigma
 \le C/(1+|t|).
\]
If \(|v_1|<1/4\), then \(|e_j\cdot\zeta|\ge R/4\) because \(R\le|\eta|\) and \(|\xi|\le2R\). The frequency interval length at most \(4R\) gives the bound \(4R/(t^2+R^2/16)\). Both bounds are uniform in \(\eta\).

Integrate \(s\) in the other factor of (8); it gives
\[
 \pi/\sqrt{R^2+(t+\delta)^2},\qquad \delta=b_j-e_j\cdot a
\]
with arbitrary offset \(\delta\). For the even nonincreasing functions of \(|t|\) in these integrals the product integral is maximal at \(\delta=0\). This follows by layer cake: superlevel sets are centered intervals (translated for the second function), and their intersection length is maximal when centers coincide; Tonelli applies even if either factor alone is not integrable. Thus the first case is bounded by
\[
 C\int_{\mathbb R}\frac{dt}{(R+|t|)(1+|t|)}\le C\log(2R)/R,
\]
and the second by
\[
 C\int_{\mathbb R}\frac{R\,dt}{(R+|t|)(t^2+R^2/16)}\le C/R
\]
by scaling. Summing \(Jn\) pairs, moving the frequency supremum inside the positive spatial convolution, and integrating that weight proves (7) together with (1). \(\square\)

This avoids the unjustified inference \(P_{\sum W_j}\le\sum P_{W_j}\); near-cancellation and near-parallel angles are handled directly by the exact hyperplane annihilator.

## 5. Remaining obstruction, and useful mixed-support reduction

Consider \(n\asymp R^2,\ H=o(R)\), \(\kappa\le R^{3-\epsilon}\), and greedily remove all points on any line containing at least \(R^{2-\epsilon'}\) of the remaining points, for a sufficiently small fixed \(\epsilon'>0\). At most \(O(R^{\epsilon'})\) lines are selected. Let \(A_L\) be the removed centers and \(A_B\) the rest. The proof of Corollary 4 with the \(H^2/R^2=o(1)\) term retained gives \(o(n)\) spectral bad rank for \(A_B\): choose \(\epsilon'\) small compared with \(\epsilon\), apply (4)–(5) to \(A_B\) and use (2)–(3).

If \(\#A_L=o(n)\), interlacing in Theorem 2 gives \(o(n)\) occupancy for the full set. If \(\#A_B=o(n)\), decompose \(V_A=V_{A_L}\oplus(V_A\ominus V_{A_L})\); (7) and the rank bound (1) on the latter, whose rank is \(\#A_B\), again give \(o(n)\) for \(\epsilon'<1\). Therefore any order-\(n\) compact subcubic counterfamily must have a genuinely mixed geometry: along a subsequence both the removed rich-line mass and the residual non-rich-line mass are positive fractions of \(n\).

The two bounds cannot simply be added for a mixed set, since its coherent subspace may contain cancellation directions not controlled by either component projector. Controlling those directions is the next actual analytic obstacle. The unrestricted case with diameter comparable to or larger than \(R\) also remains open; the \(H^2/R^2\) term of (3) cannot simply be discarded. No original-question count or independent review is claimed.
