# Integral topology of quaternionic Schottky quotients
**Agent 72, 5 December 2026. Author-level companion to [the two original-question proofs](tangential-and-spectral-agent72.md); independent review pending.**

## Results

For n≥1, r≥1, let M be an admissible quotient in [Ramdikpuia–Dutta–Vanlalruatkimi, arXiv:2612.04876v1](https://arxiv.org/html/2612.04876v1). Set c=4n+4, so dim_R M=8n+4. With the projective quotient orientation, there are integral classes
- u in degree 4;
- h in degree c;
- α_1,…,α_r in degree 1;
- β_1,…,β_r in degree c−1.

The integral cohomology groups are torsion-free with basis
\[
\{u^i,\ hu^i,\ \alpha_j u^i,\ \beta_j u^i:0\le i\le n,\ 1\le j\le r\},
\]
where the two even families have no j index. The full graded ring is determined by the ordinary multiplication by u up to these exponents, graded commutativity, and
\[
u^{n+1}=(1-r)h,\qquad \alpha_i\beta_j=\delta_{ij}h,
\qquad \alpha_i\alpha_j=\beta_i\beta_j=h\alpha_i=h\beta_i=h^2=0,
\qquad u^{n+1}h=0.
\]
The top class h u^n evaluates to 1. In particular the cup product asked about in Q6.7 is exactly (1−r) times a primitive generator over Z. For r≥2 its rational nonvanishing excludes the suggested product cohomology ring, in addition to the stronger no-bundle theorem in the original-question proof.

Moreover, **the oriented diffeomorphism type of M depends only on n and r**, not on the choice of ordered mutually disjoint projective core planes, frames, or admissible μ. Consequently the equality and strict-inclusion examples for Q6.8 can have the same underlying smooth manifold.

## 1. Integral cohomology of the fundamental region

Write X=HP^{2n+1}, and let a∈H^4(X;Z) be the generator normalized by ⟨a^{2n+1},[X]⟩=1. The source's W is the complement of the interiors of 2r disjoint tubular disk neighborhoods D_l of projective n-planes P_l, with boundaries Σ_l. This disk description is immediate for the standard mirror domains from the graph chart: a line [a:b] with ||a||≥μ||b|| projects to the line of a, and the ratio determines a map from that line into the other H^{n+1}; thus it is the closed disk bundle in Hom_H(tautological line,H^{n+1}), real normal rank c. Conjugated mirrors have the same description. Orient each core so its a^n evaluates to +1, and orient its normal bundle by the ambient orientation. This makes its Gysin image a^{n+1}.

The relative Thom isomorphism gives
\[
H^k(X,W;\mathbb Z)\cong\bigoplus_{l=1}^{2r} H^{k-c}(P_l;\mathbb Z).
\]
For k=c+4i, 0≤i≤n, the map to H^k(X;Z) is the summation map Z^{2r}→Z, because each core inclusion sends the class a^i by the Gysin map to a^{n+1+i}. This follows by the projection formula and evaluation on the complementary power of a. It is surjective and has primitive kernel. All other relative groups vanish. The long exact sequence of (X,W) now yields:
- H^{4i}(W;Z)=Z a^i for 0≤i≤n, restriction is an isomorphism;
- H^{c−1+4i}(W;Z)=ker(sum:Z^{2r}→Z) for 0≤i≤n;
- all other groups vanish.

Each Σ_l is an oriented sphere bundle of fiber dimension c−1 over HP^n, with normal Euler class zero because c>dim HP^n. The integral Gysin sequence shows that its only nonzero groups are Z in degrees 4i and c−1+4i, 0≤i≤n. Normalize a degree-(c−1) class z_l to have fiber integral one; its products z_l a_l^i and a_l^i give generators, with a_l the restriction of ambient a. Under restriction to the boundary union, the low even groups of W map diagonally, and the high odd groups map isomorphically to the sum-zero subgroup of the corresponding Z^{2r}. The latter assertion follows from the same relative Thom sequence: the boundary connecting map for (D_l,Σ_l) is fiber integration followed by the Thom map, sending z_l a_l^i to the ith relative generator. By naturality with (X,W), the restriction coordinates are exactly those of the displayed kernel.

## 2. Integral gluing sequence

The source's Theorem 4.10 identifies M with the boundary pairing of W by its generators. The Mayer–Vietoris sequence for this gluing, obtained by using collar neighborhoods of the seams and eliminating the duplicated seam summands, has the form
\[
\cdots\to H^{k-1}(W)\xrightarrow{\delta}
\bigoplus_{j=1}^r H^{k-1}(\Sigma_{j})\xrightarrow{\partial}H^k(M)
\to H^k(W)\xrightarrow{\delta}\bigoplus_{j=1}^rH^k(\Sigma_j)\to\cdots.
\tag{1}
\]
Here δ is restriction on one side minus restriction on the other transported by its pairing map. We use integral coefficients. The pairing map preserves the degree-four ambient generator because the projective GL action is isotopic to the identity (GL(m,H) is connected). It reverses the boundary orientation when both boundaries are oriented as boundaries of the removed disk domains: the ambient action preserves orientation and exchanges the inside of one domain with the outside of its paired domain. Therefore, under the above normalization of top classes z_l a_l^n, the pairing map multiplies the high odd generators by −1. Since it preserves a_l, the same sign applies to z_l a_l^i at each i.

Consequently δ in low even degrees is zero. In high odd degrees, using the boundary coordinates of Section 1, it is the map
\[
\{(x_{1,-},x_{1,+},\ldots,x_{r,-},x_{r,+}):\sum x=0\}
\longrightarrow\mathbb Z^r,qquad
x\longmapsto(x_{j,-}+x_{j,+})_{j=1}^r.
\]
Its image is precisely the sum-zero lattice in Z^r (set one coordinate of each pair equal to the desired value and the other to zero). The kernel is freely generated by the r within-pair differences, and the cokernel is Z by summation. Thus (1) gives free integral groups:
\[
H^{4i}(M)=\mathbb Z,\quad H^{4i+1}(M)=\mathbb Z^r,\quad
H^{c-1+4i}(M)=\mathbb Z^r,\quad H^{c+4i}(M)=\mathbb Z
\]
for 0≤i≤n, and no others. In particular this extends the rational calculation in the source to integral coefficients. The restrictions H^{4i}(M)→H^{4i}(W) for i≤n are isomorphisms; the connecting map from the seam groups in degree 4i onto H^{4i+1}(M) is also an isomorphism.

## 3. Determine all products

In the [original Q6.7 proof](tangential-and-spectral-agent72.md) the associated trivial quaternionic bundle and its tautological line give f:M→HP^{2n+1} with u=f^*a and
\[
\langle u^{2n+1},[M]\rangle=1-r.
\tag{2}
\]
This Euler-class computation holds for r=1 as well. The restriction of u to W is exactly a: the pulled-back line bundle on W is the original tautological line, and a is, up to the fixed sign convention, the second Chern class of its underlying complex rank-two bundle. This holds regardless of the choice of trivialization of the associated quaternionic bundle. Hence u^i for i≤n are primitive integral generators by Section 2.

Let α_j∈H^1(M) be the image under ∂ in (1) of the unit class on seam j. The standard cup-product naturality of the Mayer–Vietoris connecting map with a global cohomology class gives that α_j u^i are the images of a_j^i on seam j. One can see this directly by taking cochain representatives in the collar cover; multiplying a lifted seam cocycle by a global closed cochain commutes with the connecting differential up to its usual degree sign, which is positive here for the even class u. Thus they form an integral basis of each low odd group.

All groups are free, so integral Poincaré duality is a perfect pairing on the groups themselves. Let h∈H^c(M) be the primitive class dual to u^n, i.e. ⟨h u^n,[M]⟩=1. For every i≤n, h u^i pairs to one with u^{n-i}, so is primitive in degree c+4i. Equation (2) now gives the exact integral relation u^{n+1}=(1-r)h.

Choose β_1,…,β_r∈H^{c−1}(M) dual to α_1u^n,…,α_ru^n, with sign chosen so
\[
\langle\alpha_i u^n \beta_j,[M]\rangle=\delta_{ij}.
\]
Then β_j u^i are dual to α_j u^{n-i} by the even degree of u, and form an integral basis of the high odd groups. Since H^c(M)=Z h, the same pairing gives α_iβ_j=δ_ij h.

The other products are forced by degree: α_iα_j lies in degree 2, which vanishes; β_iβ_j has degree 2c−2=8n+6 above dimension; hα_i lies in degree c+1, an absent degree; hβ_i and h² lie above dimension, as does u^{n+1}h. All products of the basis elements follow by associativity and graded commutativity. This proves the full ring, with no additional extension or torsion ambiguity. In rank one the relation u^{n+1}=0 is consistent with the source's rank-one bundle; for r≥2 the ring differs from the proposed product despite identical Betti numbers.

## 4. Independence of the smooth quotient from the chosen core configuration

Let d=n+1. The ordered core configurations form an open subset C of Gr_d(H^{2d})^{2r} consisting of tuples of pairwise transverse d-subspaces. We show C is path-connected, and then show the gluing manifolds vary by a smooth isotopy.

The quaternionic Grassmannian is a connected smooth compact manifold of real dimension 4d² (it is the homogeneous space Sp(2d)/(Sp(d)×Sp(d))). For a fixed d-plane P, the stratum of d-planes Q with dim_H(P∩Q)=k has real codimension 4k². Indeed first choose K=P∩Q of dimension k in P (dimension 4k(d−k)); choose the image U of Q in H^{2d}/P of dimension d−k (dimension 4k(d−k)); and, relative to a local splitting, choose a quaternionic linear map U→P/K (dimension 4(d−k)²). These describe the stratum as a smooth bundle locally, of total dimension 4(d²−k²). Allowing P to vary gives smooth incidence strata of the same codimension for pairs. Taking products with the other factors gives finitely many smooth strata covering the prohibited pairwise-intersection loci, each of codimension at least four. A smooth path in the connected product between two admissible configurations can be perturbed, keeping endpoints fixed, to be transverse to these finitely many strata (the ordinary relative transversality theorem). Since the path is one-dimensional, it meets none. This proves path-connectedness, and provides a smooth path of configurations.

Along the path, choose smooth ordered frames in the two subspaces of each pair, giving a smooth family A_j(t) of invertible matrices: the tautological bundles pulled back to an interval are trivial. We can prescribe the endpoint frames because GL(d,H) is connected and frame choices can be adjusted along collars of the interval. Any initial pair of admissible μ values can first be increased to a common large value: the mirror disk domains shrink monotonically as μ increases, so disjointness persists. Along the compact path of core configurations, the minimum pairwise core distance is positive, while standard mirror domains shrink uniformly to their cores as μ→∞. The continuous family of A_j(t) acts uniformly continuously on compact projective space, so one common sufficiently large μ makes all paired disk neighborhoods disjoint throughout the path.

At every parameter, take W_t to be the complement of the interiors of these disks and glue boundary pairs via the corresponding smooth projective transformations A_j(t)G_μ A_j(t)^{-1}. Even if one uses only mirror disjointness in an intermediate step, this is a well-defined smooth closed gluing manifold. At the two admissible endpoints it is exactly the source quotient by Theorem 4.10. The mirror embeddings and pairing maps vary smoothly; this is explicit from their disk-bundle parametrization and the varying frames and radii. The total complement over the parameter interval is a compact smooth manifold with boundary faces, its projection a submersion also on the moving mirror boundaries. Choose collars smoothly in t and glue the paired boundary faces by the smooth family of pairing maps. This yields a compact smooth family over the interval with projection a proper submersion (at endpoints use collars or extend the path constantly). By the proper-submersion theorem, equivalently integrating a horizontal vector field over the compact interval, the fibers are diffeomorphic. Orientations are consistent with that of X and the orientation-reversing boundary pairings, hence these diffeomorphisms preserve orientation. The same argument handles varying μ at the endpoints. This proves independence for fixed n,r.

The two original questions therefore concern features that behave differently under this classification: the bundle obstruction is a topological invariant of the fixed manifold, while Eq=Ω is a dynamical invariant of the particular projective representation and can vary even at fixed n,r.

## 5. Evidence boundary

This companion relies on the source's explicit tubular fundamental region and boundary-pairing quotient model, standard integral Thom/Gysin and Mayer–Vietoris arguments, integral duality, and differential transversality/isotopy. The integral ring and fixed-(n,r) smooth-type conclusion are new author-level consequences; they are not separately counted original questions. Both require independent review and scoped priority checks. No independent verification or formalization is claimed.
