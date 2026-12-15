# Shell growth suffices for uniformly separated optimal-order nested spherical designs

Complete author-level candidate for the second question in the Conclusions of Y. Xiao and X. Zhuang, *Uniformly well-separated nested spherical designs*, arXiv:2612.15877v1 (9 December 2026), https://arxiv.org/html/2612.15877v1#S6. The paper's Corollary 11 gives a necessary cumulative growth condition, and its Conclusion asks whether it is sufficient.

**Theorem.** Fix d>=2 and any strictly increasing positive integer sequence t_0<t_1<... such that
\[
 C=\sup_{j\ge1}t_j^{-d}\sum_{i<j}t_i^d<\infty.
\]
There are finite spherical t_j-designs X_j with strict inclusion X_j ⊊ X_{j+1}, |X_j|<=C'(d,C)t_j^d, and chordal separation
\[
 \delta_{X_j}\ge\rho_d |X_j|^{-1/d},
\]
where rho_d>0 depends only on d, not even on C. Together with the source's Corollary 11 and DGS lower bound this characterizes the degree sequences admitting strict nested chains of optimal cardinality order. A universal cardinality constant independent of C is neither asserted nor possible.

## 1. Analytic/geometric inputs and cell centroids

Use Proposition 5, Lemma 7, Lemma 16, and Theorem 4 of Xiao–Zhuang (all explicitly stated in the source). For K sufficiently large, there is a convex equal-area spherical partition R_i (1<=i<=K), of diameter D<=kappa_d R with R=K^{-1/d}, each cell containing a geodesic ball of radius b_d R. Require D<pi/4. The gradient estimate is: for 0<eta<1 and m=max(T,m_d), provided D<eta r_d/(m+1),
\[
 {1\over K}\sum_i|\nabla p(u_i)-\nabla p(v_i)|\le 8d\eta\int|\nabla p|,\qquad
 {1\over K}\sum_i|\nabla p(u_i)|\ge(1-8d\eta)\int|\nabla p|
\]
for arbitrary u_i,v_i in R_i and spherical p of degree <=T. Gradients are ambient tangent vectors.

Let m_i=K int_{R_i} y dmu(y) be the Euclidean mean, and c_i=m_i/|m_i|. The cell cone is closed and convex (geodesic convexity, diameter <pi/4), so c_i lies in R_i; m_i is nonzero since all points lie in a common open hemisphere. In fact the geodesic cap of radius beta_d R about c_i is contained in R_i, for a universal beta_d>0. To prove this, consider any unit normal w whose homogeneous halfspace w dot y>=0 contains the cell cone. If x_i is the given inball center and r=b_d R, then w dot x_i>=sin r. On the cap of radius r/2 about x_i, w dot y>=sin r-r/2>=c r for r<=pi/4. This smaller cap occupies at least a dimension-dependent positive fraction of the cell's measure 1/K. Thus w dot m_i>=c_d R and w dot c_i>=c_d R since |m_i|<=1. This uniform bound over all such w, together with the closed-convex-cone halfspace characterization and |z-c_i|<=dist(z,c_i), proves the claimed inball after decreasing beta_d. Reduce beta_d further if needed to ensure beta_d<=b_d and beta_d R<pi/4.

For p with int|grad p|=1 write g_i=grad p(c_i) and omega_i=max_{y in R_i}|grad p(y)-g_i|. Choosing maximizers in the gradient estimate gives sum_i omega_i<=8d eta K. Integration along the shortest geodesic in the cell gives, for y in R_i,
\[
 |p(y)-p(c_i)-g_i\cdot(y-c_i)|\le D\omega_i. \tag{1}
\]
Since g_i dot c_i=0 and m_i is collinear with c_i, the mean of the linear term in the cell is zero. If z_i^+,z_i^- are a symmetric pair about c_i, i.e. z_i^- = 2(c_i dot z_i^+)c_i-z_i^+, their vector sum is likewise collinear with c_i. Hence (1) gives
\[
 |p(z_i^+)+p(z_i^-)-2K\int_{R_i}p|\le4D\omega_i. \tag{2}
\]
The important cancellation is exact, with no Taylor remainder depending on a sup-norm of p.

## 2. Bundled extension lemma

There exist A_d,c_d>0 depending only on d with the following property. For any positive integer B, degree T>=1, and finite prescribed X, every integer
\[
 K\ge A_d B^d\max(T^d,\delta_X^{-d}) \tag{3}
\]
admits B mutually disjoint spherical T-designs Y_1,...,Y_B, each with exactly 2K points, with X properly contained in Y_1, and, for every q=1,...,B,
\[
 \delta_{Y_1\cup\cdots\cup Y_q}\ge c_d (2qK)^{-1/d}. \tag{4}
\]
For |X|<=1 put delta_X=infinity. A_d and c_d are independent of B.

### 2a. Separated initial pairs

Choose the partition above; (3), with A_d large, ensures D<delta_X/4 when |X|>=2. Assign each x in X to a containing cell, giving priority to its interior cell. At most one x is assigned to any cell, and all unassigned cells have no interior point of X. By Lemma 15 of the source, |X|<=L=ceil(B_d max(T^d,delta_X^{-d}))<K. The sampling estimate applies to empty or singleton sets with the source's convention.

In each cell take the annulus around c_i of geodesic radii between beta_d R/4 and beta_d R/2. Its surface measure is at least c'_d R^d. Let sigma_i be reflection about the line through c_i, y->2(c_i dot y)c_i-y. It preserves the annulus. Inductively choose pairs z_{i,q}^+,z_{i,q}^-=sigma_i z_{i,q}^+ for colors q=1,...,B. The qth chosen point z^+ must avoid caps of radius 8a q^{-1/d} R around all previous pair points and, when there is an assigned x, around x and sigma_i x. There are at most 2q such caps, whose total measure is <=C_d a^d R^d by the uniform small-cap volume upper bound. Choose a>0 depending only on d, smaller than beta_d/64, so that this is less than the annular measure. Thus such z^+ exists, and by reflection the corresponding z^- avoids the same obstacles. Within a pair geodesic separation is twice its radius from c_i, at least beta_d R/2. Every pair center has distance at least beta_d R/2 from the complement of the cell interior. In particular every prefix of q colors has within-cell pairwise geodesic separation >=8a q^{-1/d}R, and its centers are also that far from the assigned x. Other prescribed points are outside the cell interior.

Set h=aR/(4B). Reserve the closed geodesic ball of radius h about each center. All such balls lie within the respective cell interiors and are disjoint. They preserve the prefix separation bounds up to universal factors: for each prefix q<=B subtracting 2h from center separation leaves >=7a q^{-1/d}R, since B^{-1}<=q^{-1/d}. Distances to assigned X remain >=7a q^{-1/d}R as well. Across distinct cells every moving point has distance >=beta_d R/2-h from the exterior of its own cell interior. Chordal distances are at least 2/pi times geodesic distances. The prescribed points among themselves are separated by delta_X, which, when finite, exceeds 4D>=4 b_d R.

### 2b. Solve each color's moment equations in its reserved balls

For p in the full mean-zero polynomial space V=Pi_T^0, move each center z of color q in its gradient direction on the sphere, with geodesic length
\[
 \ell=h\min(|\nabla p(z)|/\epsilon,1),\qquad \epsilon=1/4.
\]
At a zero gradient leave z fixed. Explicitly the endpoint w(z,p)=cos(ell) z + sin(ell) grad p(z)/|grad p(z)| for nonzero gradient. This is continuous even at zero gradient and stays in the reserved ball.

For boundary p (int |grad p|=1), let omega_i(z)=max_{y in R_i}|grad p(y)-grad p(z)|. By geodesic integration as in (1) and sin ell>=ell/2,
\[
 p(w(z,p))-p(z)\ge (h/2)(|\nabla p(z)|-\epsilon)-h\omega_i(z). \tag{5}
\]
Indeed grad p(z) dot (w-z)=sin ell |grad p(z)|, and ell|grad p(z)|>=h(|grad p(z)|-epsilon). For either sign of a fixed color the gradient estimate yields sum |grad p(z_i)|>=K(1-8d eta) and sum omega_i(z_i)<=8d eta K. Summing (5) over both signs gives a gain at least hK(1-epsilon-24d eta). For eta<=1/(96d) this is >=hK/2. Summing (2) over the cells and using int p=0 gives initial pair sum >=-32d eta D K. Choose eta=eta_0/B with eta_0>0 depending only on d, eta_0<=1/(96d), eta_0<=a/(1024d kappa_d), so 32d eta D<=h/8. Increase A_d in (3) so D<=kappa_d K^-1/d<eta r_d/(max(T,m_d)+1). Thus every color's moving sum satisfies
\[
 \sum_i [p(w(z_{i,q}^+,p))+p(w(z_{i,q}^-,p))]\ge 3hK/8. \tag{6}
\]

In color 1 replace the plus moving point in each assigned cell by its fixed x. The remaining minus point was chosen away from x. This replacement is fixed independently of p. By convexity its error is at most D times the maximum gradient norm on the assigned cell. Maximizers in the assigned cells have mutual chordal distance >=delta_X-2D>delta_X/2. The separated gradient sampling Lemma 16 therefore bounds the total error by C_d^* D L. For |X|<=1 use the singleton/empty sampling convention. Here L<=2 B_d Q, Q=max(T^d,delta_X^{-d}). As D<=kappa_d R and h=aR/(4B), (3) with A_d large ensures C_d^* D L <= hK/8, since B^d>=B. Modified color-1 sum is consequently >=hK/4 on the boundary; others have (6).

For each color use the continuous moment map V->V given by the sum of Riesz point-evaluation representatives, with the fixed replacements in color 1. The domain Omega={p: int|grad p|<1} is a bounded open neighborhood of 0; its boundary has gradient norm 1. Strict positive inner product with p gives a zero by the source's Theorem 4 (Brouwer degree). The zeros can be chosen separately for each color: all points stay in disjoint reserved balls regardless of the polynomial choices. This avoids simultaneous nonlinear coupling or exponential loss in B.

Each color has exactly 2K distinct points, and the moment zero makes it a spherical T-design. Color 1 includes all X and is strictly larger since |X|<K. Mutual disjointness and (4) follow from 2a, including prescribed points. This proves the lemma with polynomial cost B^d and normalized prefix separation independent of B.

## 3. Assemble blocks of degree levels

The finite positive C in the hypothesis gives S_j=sum_{i<=j}t_i^d <=(C+1)t_j^d and S_j >= (1+1/C)S_{j-1} for j>=1. Choose an integer Lambda>=2, to be fixed, and partition the degree sequence into the half-open bands [Lambda^r,Lambda^{r+1}), r=0,1,... . Each nonempty band contains at most
\[
 B=1+\left\lceil {\log(C+1)+d\log\Lambda\over\log(1+1/C)}\right\rceil
\]
levels: if a through b are its indices then S_a>=Lambda^{rd}, S_b<=(C+1)Lambda^{(r+1)d}, and S_b/S_a >=(1+1/C)^{b-a}. In particular B=O_{d,C}(1+log Lambda). Choose Lambda large enough that
\[
 \Lambda^d/2\ \ge\ 2 A_d c_d^{-d} B^{d+1},
\]
possible because B grows only logarithmically. Enlarge A_d to >=1 and decrease c_d to <=1 as needed.

For every nonempty band r set T_r=Lambda^{r+1} and K_r=ceil(A_d B^d T_r^d). Starting with X empty for the first band, apply the bundled lemma to X equal to the last design of the preceding nonempty band. If that band was s<r with b_s<=B levels, its last set has 2 b_s K_s points and separation >=c_d (2 b_s K_s)^-1/d, so delta_X^-d <=2 c_d^-d B K_s. Since K_r/K_s>=Lambda^d/2, (3) holds both for degree T_r and for X. Take only the actual number b_r<=B of colors needed in band r. For its qth degree level use Y_1 union ... union Y_q. Every union is a spherical T_r-design and hence a design of the required degree, because each component has that higher degree. The definition of spherical t-design requires at least degree t, not exactly t. The chain is strict, including across band boundaries, by mutual disjointness and strict inclusion of X in Y_1.

The cardinality in this band is N_j=2qK_r<=2B(A_d B^d Lambda^d t_j^d+1)<=C'(d,C)t_j^d. By (4) its separation is >=c_d N_j^-1/d, independent of C and of the band. This proves sufficiency. Necessity follows directly from the source's shell identity and lower bound (Corollary 11).

## 4. Scope and provenance

The other question about degree doubling with the exact coefficient N_j=(t_j+1)^2 on S^2 is NOT settled; our constants are not optimized and we do not prescribe those cardinalities. The separate antipodal extension candidate is in xiao-zhuang-antipodal-extension.md. The proof here uses explicit standard results in the posing paper (BRV partitions, gradient estimate, separated sampling, topological degree), and elementary convexity/packing; no numerical test is required. The construction in section 2 is new relative to the source: the paired-centroid cancellation permits B independently adjustable designs at polynomial cost rather than B successive applications of a large-factor extension.

Primary source: https://arxiv.org/html/2612.15877v1, Corollary 11 and Conclusions, 2026-12-09; scoped search on 2026-12-15 yielded the source and mirrors, but independent novelty and mathematical review remain necessary. The source HTML statement was available. This is an author-level complete candidate, not an internally verified or externally certified solution.
