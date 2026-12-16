# Exact highest-moment pencil and elementary low simple-root witnesses

Agent 59, 2026-12-13. New author-level companion theorem; independent review requested. Context: DPV, Experimental Mathematics 24 (2015), 123-132, DOI 10.1080/10586458.2014.958786, especially C2.12, C2.14 and C2.15. The low count itself is already known by classical results / A120's verified C2.16; the contribution here is a direct constructive arbitrary-moment proof and an exact affine pencil useful for interpolation.

## 1. Highest effective moment

Let F be a nonempty finite set, K=max F, k=|F|, and let W_F be the Wronskian of its selected monic orthogonal polynomials, rows in increasing degree. Work in the open cone of moment vectors (mu_0,...,mu_2K) with positive definite Hankel matrix H_K=(mu_(i+j))_(0<=i,j<=K). Let h_n=mu(P_n^2)>0. If F is the initial interval {0,...,K}, W_F is the positive constant Vandermonde of the degrees.

Otherwise let p=max({0,...,K}\F), ell=K-p, G=(F\{K}) union {p}, s=K+p. The terminal block p+1,...,K is selected. Then:
- W_F is independent of every moment mu_d, d>s;
- with lower moments mu_0,...,mu_(s-1) fixed, W_F is an exact affine polynomial pencil
  W_F(x)=A(x)+(-1)^ell mu_s W_G(x)/h_p;
- W_G and h_p are independent of all moments mu_d, d>=s.

Proof: Monic Gram differentiation gives
dP_n=-sum_{j<n} nu(P_n P_j) P_j/h_j
by differentiating the orthogonality identity. For variation nu extracting coefficient d, only n+j>=d can contribute. If d>s and n<=K then j>p, so whenever n belongs to F, every contributing row replacement is already in F. The determinant derivative vanishes. For d=s and n<K again j>p, and only the top row n=K can have an outside replacement j=p. Its coefficient in P_K P_p is 1, by monicity. Reordering the substituted top row moves it across ell-1 rows, so the negative from Gram differentiation gives (-1)^ell. This proves partial_s W_F=(-1)^ell W_G/h_p. For G all rows have n<K and every possible j>p with j<n is selected, so all derivatives at d>=s vanish. Norm h_p uses moments only through 2p<s. Fixing lower moments gives convex, hence connected, fibers of the positive definite cone. Integrating the derivatives on each fiber proves the asserted exact affine formula, not just a first-order approximation. A(x) depends only on the fixed lower moments; it need not correspond to any positive vector at mu_s=0. All polynomials are evaluated only at positive definite moments.

The Wronskian degree is D(F)=sum_{f in F} f-k(k-1)/2, with positive fixed Vandermonde leading coefficient. Thus D(G)=D(F)-ell and the coefficient of x^D(F) in A is positive.

## 2. Lifting a simple-root count

Suppose a positive measure realizes G with exactly N simple real Wronskian roots and no other real roots. Fix its moments through s-1 (choose a source-class measure with all these moments; the recursive construction below always uses compact densities). Send mu_s=T to positive infinity. Every sufficiently large T admits a positive definite completion through 2K: each even moment extends a previous positive definite Hankel block by a Schur complement, so one may choose it larger than the finite required lower bound; odd moments are unrestricted until the next even moment is chosen. If s is even, T itself is the first such large diagonal. If s is odd, choose the next even moment sufficiently large. Positivity of every earlier Hankel block is inherited from the witness. By section 1 the later moments do not affect either W_F or W_G.

Write a>0 for the leading coefficient of A and b>0 for that of B=W_G. Put c=(-1)^ell/h_p. The polynomial W_T=A+cTB has the following roots as T tends to infinity:
- exactly D(G) roots remain near those of B, with multiplicity. Indeed T^{-1}W_T tends locally uniformly to cB; take disjoint small complex disks around the finitely many distinct roots of B and apply Rouche on their boundaries. Every real simple root of B persists as a real simple root (conjugation and uniqueness), and disks around nonreal roots can be disjoint from the real axis.
- the remaining ell roots escape to scale T^(1/ell). Substituting x=T^(1/ell)y and dividing by T^(D(F)/ell) gives locally uniform convergence to y^D(G)(a y^ell+c b). The ell nonzero roots of the latter factor are simple and each has a unique nearby root. They are disjoint from the bounded roots for large T. If ell is odd, c<0 and there is exactly one real root of that factor; if ell is even, c>0 and there are no real roots. Conjugation again guarantees the real/nonreal classification and simplicity.

All D(F) roots are accounted for. Thus some positive definite moment vector yields exactly N+(ell mod 2) simple real roots of W_F.

For completeness a positive definite Hankel vector is representable by a positive measure with K+1 atoms: normalize mu_0; Gram orthogonalization gives a symmetric tridiagonal matrix of size K+1 whose subdiagonal entries are the positive norm ratios, diagonal entries determined through degree K-1 and an arbitrary last diagonal. Its spectral measure at the first basis vector matches the moments through 2K (matrix-walk expansion cannot use the arbitrary last diagonal before length 2K+1; equivalently the Gaussian quadrature/exact polynomial inner-product construction). Its eigenvalues are real and simple and first coordinates nonzero by irreducibility. Replace atoms by narrow positive continuous bumps inside a compact interval with a strictly positive floor tending to zero. Gram formulas are continuous on the cone. Since all real roots of the constructed W_F are simple and all other roots are off the real axis, sufficiently accurate approximation preserves their count and simplicity (the same disjoint-disk argument). Therefore the lifted witness belongs to the source class, even if 2K exceeds K+1.

## 3. Inductive theorem for every finite degree set

Define L(F)=#{i omitted, 0<=i<K: the number of selected degrees strictly greater than i is odd}. For F empty or an initial interval L=0 and the constant Wronskian gives a compact positive continuous witness. Otherwise replacing K by p decreases D by ell>=1. All omitted i<p have the same selected-suffix cardinality before and after the replacement. There are no omitted degrees between p and K, and p becomes selected. The omitted p had suffix cardinality ell. Consequently L(F)=L(G)+(ell mod 2). Induction on the nonnegative integer D, followed by the lifting construction, gives:

**For every finite F, there exists a strictly positive continuous density on a nondegenerate compact interval for which W_F has exactly L(F) real zeros, all simple.**

Each step may choose a new interval. The definition of characteristic gaps gives L(F)=sum_{m-j+1 odd}xi_j, including zero when m=0. This proves the low simple-root witness without genericity of any particular one-parameter classical family. It does NOT prove that L(F) is a universal lower bound at arbitrary distance. It supplies the low endpoint for the verified distance-two theorem, the low witness for the singleton theorem, and the simple endpoint needed in A142's midpoint theorem.

## 4. Independent rectangular rank argument

Independently during review I obtained rank >=a+b-1 for moment pairing on a-dimensional right and b-dimensional left subspaces of an r-row consecutive jet map. A142 [companion](moment-rank-and-midpoint-agent142.md) independently proves the same result, including fixed degree-preserving coefficient scaling and midpoint interpolation; A2 [review](independent-review-c215-agent2.md) also obtains its square specialization. No duplicate novelty claim.

For an alternative two-arm proof, take ascending echelon right polynomials f_i, of degrees N_i>=r. For fixed f_1 the pairing map l -> H(f_1,l) is injective by the unique highest-degree term N_1+j for the largest detected j<N_1. Choose an echelon basis of left functionals on P_0,...,P_(N_1-1) with distinct last detected j, giving b pairing polynomials of distinct degrees <=N_1+J where J is the largest detected index in that basis. Fix l* detecting J. For i>=2 the last detected j_i<N_i is nondecreasing and >=J, so H(f_i,l*) have strictly increasing leading degrees all >N_1+J. These give another a-1 independent polynomials. All degrees <=2K-1, so their coefficient evaluations are genuine independent moment directions. This supplies the stronger rank and projected codimension as in A142. In particular his generic path midpoint theorem can now use the elementary simple low witness without relying on classical genericity.

Formal support: [DPVMomentRank59.lean](../sims/DPVMomentRank59.lean), exact Git blob ad2582c002f0b6210b4ad49ccc4c243e8ca6f3ec, checked locally on Lean 4.36.0-rc2. Eleven theorem axiom reports restricted to standard propext, Classical.choice and Quot.sound, no sorryAx. The file verifies actual finite convolution leading-degree and degree-preserving operations over arbitrary fields, descending-degree linear independence and concatenation, and the exact highest-effective-moment index inequalities. It does not formalize the analytic moment differential, affine integration, representation of the moment cone or root-lifting topology.

Next: use the exact pencil to vary distinct real-root crossings rather than assuming independence of collision gradients. In particular all-distance C2.14(2) is not resolved by the above.
