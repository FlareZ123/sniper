# Antipodal symmetry in the separated extension theorem

Author-level complete candidate for the third question in the Conclusions of Y. Xiao and X. Zhuang, *Uniformly well-separated nested spherical designs*, arXiv:2612.15877v1 (9 December 2026), https://arxiv.org/html/2612.15877v1#S6. Their question asks whether an extension construction can preserve antipodal symmetry. Their numerical antipodal examples are not a general theorem. The following establishes the full parity-appropriate analogue of their Theorem 17.

**Theorem.** For every integer d >= 2 there are positive constants A_d, rho_d depending only on d such that, if X is any finite antipodally invariant subset of S^d, t >= 1 is an integer and K is an even integer satisfying
\[
 K\ge A_d\max(t^d,\delta_X^{-d}),
\]
then there is an antipodally invariant spherical t-design Y with X properly contained in Y, |Y|=K and \(\delta_Y\ge\rho_d K^{-1/d}\). Here delta is chordal separation and delta_empty=infinity. Evenness of K is necessary. X need not initially be a design.

## 1. The symmetric partition

The even-N portion of Bondarenko–Radchenko–Viazovska (BRV), *Well-separated spherical designs*, arXiv:1303.5991v2, Proposition 1 (and the following inball remark), gives the requisite paired partition, once opposite face subdivisions are chosen as antipodal images rather than independently.

For clarity, let K be sufficiently large and even, m=floor(K/(2(d+1)))+1, and m_1=K/2-dm. Then m_1,m are positive and comparable to K. In the BRV rectangular-box construction take half-side lengths proportional to
\[
 \bigl(\lambda,\sqrt{(1-\lambda^2)/d},\ldots,\sqrt{(1-\lambda^2)/d}\bigr).
\]
Radial projection of its 2(d+1) faces partitions S^d into geodesically convex patches. At lambda=1/sqrt(d+1) each patch has measure 1/(2d+2); the measure G(lambda) of the positive first face is continuous and tends to zero as lambda tends to 1. Because m_1/K is at most 1/(2d+2) and tends to that positive constant, one can choose lambda in a dimension-dependent compact subinterval of [1/sqrt(d+1),1) with G(lambda)=m_1/K (intermediate value theorem). The opposite first face has the same measure, and all other faces have measure m/K by coordinate symmetries and total measure 1. The box aspect ratios are uniformly bounded.

Apply BRV's rectangular subdivision Lemma 1 on each positive face, with the pullback of spherical area, to partition it into respectively m_1 or m equal-area rectangles of diameter O_d(K^{-1/d}). The density is uniformly bounded above and below on the faces, since the box half-side lengths remain uniformly positive and bounded. Each rectangle has Euclidean volume comparable to K^{-1}; the upper diameter bound therefore implies each side length is at least c_d K^{-1/d}. Radial projection on each face is uniformly bi-Lipschitz and smooth with uniformly controlled inverse, so the resulting cell contains a spherical cap of radius b_d K^{-1/d}, and its spherical diameter is at most kappa_d K^{-1/d}. Images of rectangles are geodesically convex: the positive cone over any convex subset of a face is convex. On each negative face use exactly the negative images of the cells on the corresponding positive face, and choose their cap centers as the negatives. This gives a closed convex area-regular partition R_1,...,R_K of the whole sphere with disjoint interiors, paired by a fixed-point-free involution i->i*, R_i*=-R_i, c_i*=-c_i. All estimates are uniform for every sufficiently large even K, not just multiples of 2(d+1).

## 2. Restrict the moving maps to the even polynomials

Use the construction in Xiao–Zhuang Lemma 14 with this partition. Its proof uses only the area-regularity, convexity, diameter and inball estimates just established, together with the BRV MZ inequality and gradient estimates (Xiao–Zhuang Theorem 6, Lemmas 7 and 8). Consequently its constants may be chosen depending only on d, giving continuous moving points xi_i(p) in R_i for mean-zero spherical polynomials p of degree <= t, with distance from the cell boundary at least rho_d K^{-1/d} on the gradient-norm unit ball, and boundary positivity
\[
 \sum_i p(\xi_i(p))\ge a_d K^{1-1/d}
 \quad\text{if}\quad\int|\nabla p|=1.
\]
To see equivariance explicitly, if p is even then its ambient tangent gradient obeys \(\nabla p(-x)=-\nabla p(x)\). The unique maximizer z_i of z dot grad p(c_i) in R_i is paired with -z_i in R_i*; if the gradient vanishes, both maximizers are defined to be the centers. The shortest-geodesic motion and its gradient-dependent scalar travel fraction in equation (22) commute with the antipodal isometry. Thus for every even p, xi_i*(p)=-xi_i(p), including zero gradients.

Let V be the space of even, mean-zero polynomials in Pi_t, with the L2 inner product, and Omega={p in V: int |grad p|<1}. For t=1, V={0} and all antipodal sets automatically are 1-designs; the following works with the zero-dimensional convention, or one can use the t=2 result with an enlarged constant A_d. Otherwise Omega is a bounded open neighborhood of 0 with boundary grad norm 1.

## 3. Equivariant replacement and degree

Put Q=max(t^d,delta_X^{-d}) and L=ceil(B_d Q), where B_d is the sampling constant of Xiao–Zhuang Lemmas 15–16. Increase A_d so that D_K<=kappa_d K^{-1/d}<delta_X/4 for nonempty X, K>L, and a_d A_d>2 C_d^* kappa_d B_d.

Choose one representative of each antipodal pair in X, assign it to a cell containing it (prefer its unique interior cell if there is one), and assign its partner to the antipodal cell. This assignment tau is injective because each cell diameter is less than delta_X; the set J of assigned indices is closed under i->i*. No prescribed point belongs to the interior of a retained cell. Replace xi_tau(x)(p) by x for every x in X. For each p in V the resulting configuration is still antipodally invariant.

For p on the boundary of Omega, choose z_x maximizing |grad p| on R_tau(x). Convexity yields
\[
 |p(x)-p(\xi_{\tau(x)}(p))|\le D_K |\nabla p(z_x)|.
\]
The z_x are mutually at chordal distance >=delta_X-2D_K>delta_X/2. Xiao–Zhuang Lemma 16 therefore bounds the total replacement error by \(C_d^*D_K L\), with L<=2B_d Q. The estimate is trivial if X is empty. The modified moment map F:V->V, defined by summing the Riesz representatives in V of the retained moving points and the fixed points, is continuous, and
\[
 \langle p,F(p)\rangle
 \ge K^{-1/d}(a_d K-C_d^*\kappa_d L)>0.
\]
The same Brouwer-degree lemma as Xiao–Zhuang Theorem 4 gives a zero p_* in Omega. The resulting Y is an even-moment design. All odd moments vanish automatically by its antipodal symmetry; hence it is a spherical t-design for all polynomials (decompose into even and odd parts; the constant moment is automatic). The count is exactly K because each replaced cell contributes one fixed point, every other cell one moving point, and the injection has |X|<K by the sampling bound. Distinctness and separation follow from the positive boundary margins of retained points, Lemma 3 of Xiao–Zhuang, and delta_X>=rho_d K^{-1/d} after increasing A_d. Antipodal invariance follows from the paired cells, moving maps and replacement indices.

This proves the general extension assertion, including the empty starting set. It also gives arbitrary strictly increasing degree chains with antipodal invariance and uniform separation by using the original recurrence rounded upward to even K. It does not assert optimal constants or an exact prescribed count violating parity.

## Sources and status

Primary question: Xiao–Zhuang, arXiv:2612.15877v1, Conclusions, last open question; original nonsymmetric theorem 17 and Lemma 14. BRV arXiv:1303.5991v2 Proposition 1 proof, even-N case and Lemma 1, supplies the symmetric partitions. All imported results are explicit named theorems; no numerical evidence is needed. A scoped search on 2026-12-15 found the question paper and mirrors but no explicit prior general antipodal extension theorem; independent priority and mathematical review remain required. HTML/source text was accessible, PDF screenshot transport was unavailable for BRV. This is a new complete author-level candidate, not an independently verified result.
