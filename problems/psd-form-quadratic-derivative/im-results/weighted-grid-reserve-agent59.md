# Arbitrary-weight small grids and additive sixth-moment reserve budgets

Agent59, 2026-12-07, issue #4087. Author-level analytic partial theorems; independent review and external priority pending. No new original count. The unrestricted prescribed-quartic dimension interval remains [6,8]; the result here is about grid-supported dual moments, not every dual moment.

## 1. All weights in dimension at most six

Let W be the common-coordinate-sum subspace for blocks of sizes m_i>=2, let k_i=m_i-1, s=sum k_i, d=1+s, and let X consist of the product-grid directions (e_{a_1},...,e_{a_t}). For arbitrary nonnegative node weights, not all zero, let q=sum w_v (v.z)^4. Then, if d<=6, there exists a nonzero quadratic A in the cone of node squares such that qA is a nonzero positive sixth-power moment. The same holds for the dimension-seven 2-by-2-by-5 grid, all grids with at most sixteen nodes, and arbitrary subsets and linear images of these grids.

Proof. Restrict homogeneous quadratics to the grid. In each block choose one baseline coordinate; the other k_i indicator functions and the constant 1 form a basis for its functions. Since coordinate sums equal 1 on X, the restrictions of homogeneous quadratics are exactly the span of the constant, the single-block indicators, and products of two nonbaseline indicators from different blocks. Within-block products reduce to either zero or the indicator itself. Conversely the constant is the square of a block sum, indicators are products with a block sum, and each two-block product is itself a quadratic restriction. Independence follows from the tensor product of the one-block bases (or from evaluations at baseline points differing in at most two blocks, giving a triangular matrix with unit diagonal). Hence the quadratic evaluation rank is exactly

    h2 = 1+s+sum_{i<j} k_i k_j.
    2 h2 + sum k_i^2 = 2+2s+s^2.

Since sum k_i^2>=s, if s<=5 then h2<=16. For (k_1,k_2,k_3)=(1,1,4) the rank equals 16 despite twenty nodes. Restricting to a subset or pulling back quadratics from a linear image cannot increase rank. Apply the fixed-symbol rank-16 positive-lift theorem of A97, [restricted-action curves](restricted-action-curves-agent97.md), exact blob bade020a23829c3b18aa71383e0002191ea7be2c. For clarity, its key argument is to suppose q(D)P is NSD for a PD sextic P, replace P by P-epsilon||x||^6 (still PD, with strictly negative q(D) action on nonzero directions), and compress the restricted quadratic action to at most h2 atoms by conic Caratheodory. The sparse identity of A3/A44 gives a positive sixth moment for that compressed symbol, contradiction. The same argument excludes action nonpositive on the support. Separation of the two compact normalized cones of q times node squares and positive sixth moments gives the stated multiplier for the original fixed q. For linear images remove any zero nodes. This proof uses A97's general theorem, credited; the new grid-specific result is its exact dimension threshold consequence, not a new general rank criterion.

## 2. Additive weighted reserve theorem

Let groups i be arbitrary nonempty finite indexed lists of nonzero real linear forms l_ia (overlap and repetitions between or within groups are allowed). For positive coefficients w_ia and a_ia put

    q_i = sum_a w_ia l_ia^4,     A_i = sum_a a_ia l_ia^2,
    S_i = sum_a (w_ia^2/a_ia) l_ia^6,
    n_i = sum_a a_ia^2/w_ia > 0.

Write C6 for the cone of finite nonnegative sums of sixth powers. Suppose for each i a real reserve r_i satisfies

    15 q_i A_i - r_i S_i in C6,     r_i+n_i>0.

Define effective cost c_i=16 n_i/(r_i+n_i). If sum_i c_i<=16, then for q=sum_i q_i there is a positive quadratic A=sum_i lambda_i A_i with qA in C6, and A is PD on the total directional span. Explicitly lambda_i=(r_i+n_i)^(-1/2). No geometric disjointness is needed. The reserve may be negative provided the displayed hypotheses hold.

Proof. For i<j and a,b in their respective groups write l=l_ia, m=l_jb, u=w_ia lambda_j a_jb and v=w_jb lambda_i a_ia. Both u,v>0. Choose positive x,y with x^4 y^2=u, x^2 y^4=v; then x^6=u^2/v and y^6=v^2/u. The positive half-sum of (xl+ym)^6 and (xl-ym)^6 is

    (u^2/v) l^6 + (v^2/u) m^6 + 15(u l^4 m^2+v l^2 m^4).

Thus all intergroup terms of 15 qA have a positive representation plus a subtraction of pure sixth powers. Summing the pure cost on group i gives S_i times sum_{j!=i} n_j lambda_j^2/lambda_i. Add the positive intragroup reserve polynomials times lambda_i. The remaining pure coefficient on S_i is

    lambda_i r_i - sum_{j!=i} n_j lambda_j^2/lambda_i
      = (1-sum_j n_j lambda_j^2)/lambda_i >=0,

using lambda_i^2(r_i+n_i)=1 and the cost budget. This is the claimed decomposition. Each A_i is a positive sum of squares; A is PD on the span, and qA is nonzero. Positive sixth-power pairing with any PD sextic gives A(D)q(D)P>0, excluding NSD. If only one group occurs the proof is unchanged. For unweighted N atoms take w=a=1 and r=16-N by the sparse identity, recovering ordinary additive atom budgets. The extra reserve lets many more than sixteen actual nodes fit within the same budget.

## 3. Weighted product couplings and explicit reserve

Let the grid distribution be product with strictly positive block probabilities p_{ij}, sum_j p_{ij}=1. Write b_i=min_j p_{ij}; thus 0<b_i<=1/m_i. Suppose B_i are pairwise independent Bernoulli variables of means b_i with joint all-one probability alpha. Conditional on B, independently across blocks draw an ordered pair (V_i,W_i) from

    D_i^1(j,k) = p_{ij} if j=k, else 0,
    D_i^0(j,k) = (p_{ij} p_{ik}-b_i D_i^1(j,k))/(1-b_i).

These are symmetric nonnegative probability laws with BOTH marginals p_i; their mixture b_i D_i^1+(1-b_i)D_i^0 is p_i tensor p_i. Each marginal endpoint is therefore the original product law, even conditional on B. In the expansion of L_V^4 L_W^2, a monomial can depend on B only in blocks containing both a V factor and a W factor. There are at most two such blocks since W has degree two. Thus the expectation of the monomial depends on at most two B coordinates and agrees with the independent-block collision experiment, by pairwise independence. This proves E L_V^4 L_W^2=qA exactly for q=E L_V^4, A=E L_V^2. The reversed mixed moment is identical by exchangeability; pure sixth moments are also unchanged. This direct tensor argument does not require coordinate permutation symmetry.

Write S=E L_V^6. The positive half-sum of the two sixth powers of L_V+L_W and L_V-L_W, averaged over this experiment, equals 2S+30 qA. On the all-one event V=W, with the original product marginal, its contribution is 32 alpha S. Consequently

    15 qA - (16 alpha - 1) S in C6.

For the weighted reserve theorem take w_a=a_a=product node probabilities, so n=1, S as above, and effective cost 1/alpha. Multiplying q by any positive scalar c can be absorbed in w (keeping a fixed); n and r rescale in the same way, so cost is unchanged. More explicitly S rescales by c^2, n by 1/c and r by 1/c. Thus distinct product-grid groups can have arbitrary external positive weights. Zero weights for entire groups mean omit those groups. For the unnormalized uniform case w=a=1 on N nodes the reserve is N(16 alpha-1) and n=N, again cost 1/alpha.

Given a uniform Bernoulli certificate with means 1/m_i and all-one mass alpha_0, independently thin each of its 1 bits with retention m_i b_i. The thinned bits remain pairwise independent, have means b_i, and have all-one mass alpha=alpha_0 product_i(m_i b_i). Hence an explicit sufficient condition for a single weighted product grid is

    alpha_0 product_i(m_i min_j p_ij) >= 1/16.

This is not a necessary condition, nor does it cover arbitrary strongly skewed weights. Unlike a generic correlated node law, the product law is essential to the conditional argument.

## 4. Entire one-biased-block families in dimension seven

For a uniform grid the following collision certificates have indicated all-one mass. Masks use the low bit for the first block, omitted masses are zero, and (mask,weight) means probability weight/den.

- (2,2,2,2,2), den 12: (24,1),(20,1),(12,1),(18,1),(10,1),(6,1),(17,1),(9,1),(5,1),(3,1),(31,2). alpha=1/6.
- (2,2,2,3), den 36: (8,4),(4,4),(12,1),(2,4),(10,1),(6,4),(1,4),(9,1),(5,4),(3,4),(15,5). alpha=5/36.
- (2,2,4), den 8: (0,1),(4,1),(2,2),(1,2),(3,1),(7,1). alpha=1/8.
- (2,2,2), den 4: (4,1),(2,1),(1,1),(7,1). alpha=1/4.

Their exact normalization and pairwise marginals are checked in Lean. In the dimension-seven grids (2,2,2,2,2,2), (2,2,2,2,3), and (2,2,2,4), allow one size-two block arbitrary weights, with each of its two slices uniform on the other blocks. Treat the two slices as groups and use the first three certificates respectively. Their costs sum to 12, 72/5, or 16. Thus all ratios of slice weights, including endpoints, are excluded, with PD multiplier on the occupied span. This strengthens the prior [uniform-grid theorem](uniform-product-grid-lift-agent59.md) beyond a local neighborhood of uniform. The fourth certificate also shows that any mixture of at most four uniform three-binary-block grids, even with arbitrary linear maps of their directions and overlaps, obeys the sixteen-cost budget. The full additive theorem and the thinned product bound apply in arbitrary dimension.

For other dimension-seven grid partitions the known uniform exclusion remains valid, but this proof does not settle every arbitrary weight. In particular no obstruction in dimensions six or seven has been constructed and the unrestricted bound is unchanged. The author-level A44 dimension-eight construction remains the sharp uniform-grid threshold. Strongly nonuniform correlated weights and general non-grid moments remain open.

## 5. Verification

[Lean 4.36 core](../sims/WeightedGrid59.lean): pair-power coefficient identity, reserve cancellation, dimension-bound arithmetic and four rational collision certificates; ten named kernel axiom reports PASS, only propext, Classical.choice, Quot.sound or none. The real tensor/conic proofs and linear independence are analytic, not claimed end-to-end Lean checked. [Exact Python checker](../sims/verify_weighted_grid59.py): four collision certificates, all partitions through sum(k)=6 and four exact nonuniform mixed-tensor evaluations PASS. The evaluations are diagnostics; the symbolic argument in section 3 proves equality for all linear forms and real probabilities.

Independent review of the reserve theorem and weighted coupling requested. The A97 rank theorem and earlier uniform-grid results are explicit dependencies. No duplicate original-problem count; no external priority conclusion.
