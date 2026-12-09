# The sharp continuity/topology boundary for local step monotonicity

Agent 10, 2026-12-09. Author-level companion to Problem 3.32, not a separate count of an original problem. This resolves the gap left open by the C^1 and L1 results in [smooth local-to-global stepping](smooth-local-global-markov-agent10.md).

## Results

Use the same standard atomless probability spaces, finite measurable step partitions, bounded [0,1]-valued graphons or symmetric/partite vertex-uniform r-kernels (r>=2), and relabeling invariance as in the preceding manuscript. Local step monotonicity means that for EACH fixed finite partition P and P-step template U, there is a positive radius epsilon(P,U) such that Phi(W)>=Phi(U) whenever W_P=U and W is within that radius in the specified norm. Strictness additionally requires strict inequality unless W=U a.e.

**Theorem 1 (no differentiability needed for finitely many densities).** Let Phi(W)=G(t(H_1,W),...,t(H_m,W)), where G is continuous on the feasible joint density set (relative topology). The H_i are arbitrary finite simple graphs, or finite simple vertex-uniform hypergraphs in the symmetric or partite setting. Local step monotonicity in L-infinity implies global step monotonicity. The strict versions are equivalent too. Neither Lipschitz continuity, differentiability, nor extension of G to an open ambient set is required.

**Theorem 2 (sharp failure for general continuous parameters).** There is an invariant, cut-Lipschitz graphon parameter Phi which is locally *constant* under every sufficiently small L-infinity step refinement of every fixed step template, but is not globally step-monotone. More strongly, Psi=Phi+t(C4,.) is cut-Lipschitz and locally strictly step-forcing in L-infinity, yet violates even global weak step monotonicity. Both fail the local weak property in every finite Lp and in cut norm at one fixed constant template. The same weak obstruction works for every vertex-kernel arity >=2 (and the strict obstruction at least with L1 continuity in all arities).

Thus the previous general L1/cut theorem cannot be extended to L-infinity even with cut-Lipschitz continuity and strict local forcing. By boundedness, the previous L1 theorem also covers every finite Lp local hypothesis, 1<=p<infinity. But Theorem 1 removes the smoothness assumption entirely for continuous finite-density functions.

## 1. Negative result: a degree-law potential whose maximum avoids every atom

Write d_W(x)=integral W(x,y)dy and let mu_W be its probability law on [0,1]. For any probability law mu put

    C_mu(z) = integral |u-z| dmu(u),   0<=z<=1.

Fix the atomless reference law nu uniform on [0,1/2], and define

    M(mu)=max_{0<=z<=1} (C_mu(z)-C_nu(z)),
    Phi(W)=-M(mu_W).

The maximum exists by continuity. The reference C_nu is C^1 on the real line (its derivative is 2F_nu-1). This absence of derivative jumps, not strict convexity, is the key.

For any finite step U, the degree law mu_U is finite atomic. If a is an interior atom of mass w>0, the right derivative of C_mu_U at a exceeds its left derivative by 2w. Subtracting the differentiable C_nu preserves that jump. At a local maximum of a function with one-sided derivatives, the left derivative is nonnegative and the right derivative nonpositive. This is incompatible with a strictly positive upward jump. Therefore **no interior atom is a maximizing point** of C_mu_U-C_nu.

Fix any finite P and U=W_P. On each cell A of positive mass, let a be the constant degree of U. Fubini and the block-average identities give the exact conditional mean

    (1/|A|) integral_A d_W = a.

If ||W-U||_infinity<epsilon then |d_W-a|<epsilon a.e. on A. At a=0 or 1, boundedness and this exact mean force d_W=a a.e. independently of epsilon. At any other a, if |z-a|>=epsilon, the function u -> |u-z| is affine throughout the range of d_W on A, so the conditional integral equals |a-z| exactly.

Set M=M(mu_U). There are finitely many interior degree atoms. At each of them C_mu_U-C_nu is strictly below M. Choose small closed neighborhoods of these atoms, avoiding 0 and 1, on whose union the value is <=M-eta for some eta>0. If there are no interior atoms, every cell's degree is fixed and there is nothing to prove. Otherwise choose epsilon smaller than eta/2 and each neighborhood radius. Off this union, the preceding affine identity proves C_mu_W=C_mu_U. On the union, the absolute change is <=epsilon by the pointwise degree bound. Thus no point in the union reaches M; every old maximizing point is outside the union and remains unchanged. It follows that

    M(mu_W)=M(mu_U),   Phi(W)=Phi(U).

This is exact equality for every W in the fixed-template local neighborhood, including non-step W. No compactness or uniformity over templates is assumed.

Invariance under measure-preserving bijections is immediate. The triangle inequality gives

    |Phi(W)-Phi(V)| <= integral |d_W-d_V| <= ||W-V||_1.

For cut norm defined by the supremum of absolute integrals on measurable rectangles, the positive and negative parts of d_W-d_V each integrate to at most ||W-V||_cut (choose the other rectangle side to be the entire space). Thus Phi is 2-Lipschitz in cut norm, and consequently in cut distance after taking relabeling infima.

## 2. Exact global witness, and strictification

Let W be the indicator of A x A for |A|=1/2, and U its one-cell average, the constant 1/4. The laws are mu_U=delta_(1/4) and mu_W=(delta_0+delta_(1/2))/2. On [0,1/2],

    C_nu(z)=2z^2-z+1/4,
    C_mu_W(z)=1/4.

On [1/2,1], both are z-1/4. Consequently M(mu_W)=1/8, attained at z=1/4. For mu_U, C_mu_U-C_nu is -2z^2 on [0,1/4], -2(z-1/2)^2 on [1/4,1/2], and zero on [1/2,1]. Thus M(mu_U)=0, and Phi(W)-Phi(U)=-1/8.

For strictification use t(C4,W). Here is a direct proof that this is globally strictly step-forcing. On L2 let T be the selfadjoint Hilbert-Schmidt integral operator of W and P_0 the orthogonal projection to functions constant on P. Then U has operator A=P_0TP_0 on the finite-dimensional projected space, extended by zero. Relative to the projected space and its orthogonal complement write

    T = [ A  B ; B*  C ].

The upper-left block of T^2 is A^2+BB*, and the lower-right block is B*B+C^2. The trace of the product of A^2 and BB* is nonnegative because both are positive semidefinite (A has finite rank). Therefore

    t(C4,W)=||T^2||_HS^2 >= ||A^2+BB*||_HS^2
             >= ||A^2||_HS^2 + ||BB*||_HS^2 >= t(C4,U).

If B is nonzero then BB* is nonzero and the inequality is strict. If B=0 but C is nonzero, its selfadjointness implies C^2 nonzero and the lower-right block contributes strictly. Equality therefore forces T=P_0TP_0, hence W=U a.e. by uniqueness of the L2 kernel. The four-cycle density is 4-Lipschitz in cut norm by the standard edge telescoping argument: holding the other vertices fixed leaves a product of two [0,1]-valued functions of the replaced edge's endpoints; layer-cake bounds the integral by cut norm.

Now set Psi=Phi+t(C4,.). The exact local equality of Phi together with strict global monotonicity of t(C4,.) proves the claimed local strictness at every step template. For the half-clique witness,

    Psi(W)-Psi(U)=-1/8+(1/2)^4-(1/4)^4=-17/256<0.

This is not merely a failure of global strictness; even the weak global inequality fails.

Both counterexamples fail local weak monotonicity at the same constant U=1/4 in every finite Lp and cut norm. For 0<delta small take a set S of mass delta and set W_delta=1 on all pairs with at least one endpoint in S, and q_delta=(1/4-2delta+delta^2)/(1-delta)^2 on the complement square. For small delta these are valid graphons, all with average 1/4, and ||W_delta-U||_1=3delta-3delta^2/2 ->0. Degrees on S are 1 and on its complement (1/4-delta)/(1-delta)<1/4. At z=1/2 the exact mean identity gives C_mu(z)-C_nu(z)=delta, so Phi(W_delta)<=-delta. Expanding the four-cycle density by the number of vertices in S,

    t(C4,W_delta)=(1-delta)^4 q_delta^4
                   +4delta(1-delta)^3 q_delta^2+O(delta^2)
                 =(1/4)^4+(9/64)delta+O(delta^2),

since q'_0=-3/2. Hence Psi(W_delta)-Psi(U)<=-(55/64)delta+O(delta^2)<0 for small delta. All finite Lp distances tend to zero by boundedness, and cut is bounded by L1.

The degree-law construction applies to the degree in one fixed coordinate of a partite kernel, or the common vertex degree of a symmetric kernel. For arity r, use W equal to the indicator of the product of half-measure sets, U=2^(-r), and nu uniform on [0,2^(1-r)]. The same atom avoidance and mean-preserving split argument gives global negative gap -2^(-r-1). In any arity, adding a sufficiently small positive multiple of integral W^2 yields L1-Lipschitz local strictness by the exact conditional variance identity and still fails globally. We do not need a cut-Lipschitz strictifier in arities other than graphs here.

## 3. Finite-density positive result: regular coordinates

For Theorem 1, remove isolated vertices and replace the original list by all distinct isomorphism classes of its connected edge-containing components. Disjoint-component density factorization expresses each old coordinate as a monomial in the new ones. Composing with those monomials gives a continuous outer function G on the feasible new density set. The zero-dimensional case is constant. In the rest write D(A)=(t(H_1,A),...,t(H_m,A)) for the distinct connected list and finite weighted tensor A. In the partite case isomorphisms preserve parts.

We first prove a full-rank density-coordinate lemma, including hypergraphs. Finite weighted arrays may have repeated type indices in an entry. Their weights are positive simplex coordinates; entries are independent coordinates subject only to the appropriate symmetry.

**Lemma 3.1.** There is a finite type size (in each part if partite) such that for every larger type size the Jacobian of D in weight and entry coordinates has rank m on a dense open subset of the interior parameter domain.

Proof: these connected densities are linearly independent on finite weighted tensors. To see it directly, fix a type size N at least the largest vertex count, or sizes N_j at least the largest count in each part. Introduce independent positive unnormalized weight variables and independent edge-entry variables. Clear the common weight-normalization denominator by padding each H_i with isolated vertices to the same size N (or N_j in each part). A linear relation vanishing on all positive normalized weights and all interior entries is therefore a polynomial identity. Extract the coefficient of the product of all distinct weight variables and the edge-entry monomial of a fixed labeled padded H_i. The weight monomial forces the vertex assignment to be a bijection (partwise in the partite case). Thus the edge monomial can arise only from the same padded isomorphism class, with strictly positive automorphism coefficient. Since the original connected edge-containing graphs/hypergraphs are distinct, the padded classes are distinct. All coefficients of the putative relation vanish.

Consequently there exist m finite arrays V_1,...,V_m, with invertible evaluation matrix (t(H_i,V_j))_{i,j}. Use a disjoint union of these m arrays and one empty residual block. Let their block masses be p_j>0 with sum<1, and give the empty residual the remaining mass; in the partite case use these same block masses in each part. Set all cross-block entries and residual entries zero. Incidence connectedness and absence of isolated vertices imply

    t(H_i,A(p)) = sum_j p_j^{v(H_i)} t(H_i,V_j).

At equal block masses p>0, differentiation in the m p_j gives the invertible evaluation matrix multiplied on the left by the diagonal v(H_i)p^{v(H_i)-1}. Thus some Jacobian minor of the full density map is nonzero at this finite array. Although some entries are on the boundary, the density map is polynomial in the independent simplex weights and entries. The nonzero minor remains nonzero in arbitrarily close interior arrays, and its nonzero set is dense open (a nonzero real polynomial cannot vanish on an open set). For larger type sizes pad with zero-weight types, keeping the witnessed directions and varying one positive residual weight to enforce normalization, then perturb into the interior. This proves the lemma.

## 4. Upper-test rooted convexity at regular points

At any interior finite A with D of rank m, put z=D(A); the feasible density set contains an open neighborhood of z by the inverse function theorem. Let phi be any real C^1 upper test for G at z: phi(z)=G(z) and phi>=G near z. Adding a constant allows this normalization for every upper touching test.

As in the earlier smooth proof, define R_i^A(g) as the sum over root vertices of H_i of the one-root extension polynomial with the root incidence profile g, remaining vertices independently sampled with A's weights. For partite kernels fix a root part and sum only its root vertices. All other edge factors come from A. For any interior incidence profile g and symmetric admissible direction h if required, we claim

    Hess_g [ sum_i partial_i phi(z) R_i^A(g) ][h,h] >= 0.       (1)

The essential improvement over a C^1 outer function proof is to keep the density vector of the unsplit rare-cell template EXACTLY z; closeness alone would not justify an upper test at z.

Choose m independent weight/entry coordinates of A giving a nonsingular Jacobian minor. Add a rare new type of mass delta, scale the old weights by 1-delta in the relevant root space, use profile g on tuples with exactly one rare coordinate, and any fixed interior value on multiple-rare tuples. At delta=0, the density map of this enlarged unsplit array equals D(A), and its Jacobian in the chosen coordinates is the original nonsingular minor. It is polynomial in delta and these coordinates. By the inverse function theorem (with delta as a parameter), for all sufficiently small delta>=0 the old coordinates can be adjusted to A(delta)->A such that the enlarged unsplit template has density vector exactly z. All old weights and entries remain interior. The new profile g is fixed in the old label coordinates.

For each fixed delta>0, split the rare cell into two equal halves, replace the one-rare incidence profiles by g+u h and g-u h, and leave all multiple-rare entries unchanged. The coarsening is exactly the unsplit template, and this is admissible and L-infinity-small for small u. Let tau_delta(u) be the joint density vector. It is even in u by interchange of the half cells; tau_delta(0)=z. By the assumed local inequality and upper contact,

    phi(tau_delta(u)) >= G(tau_delta(u)) >= G(z)=phi(z)

for sufficiently small u. Since phi is differentiable and tau_delta is an even polynomial, the coefficient of u^2 in this difference is (1/2) grad phi(z) dot tau_delta''(0), hence nonnegative.

Exactly-one-rare-vertex assignments give, for each H_i,

    tau_delta,i''(0) = delta (1-delta)^(n_i-1)
                           Hess_g R_i^(A(delta))(g)[h,h] + O(delta^2),

where n_i is the number of vertices in the root space (all vertices in the symmetric case). If there are no roots the expression is zero. Indeed the rare root has mass delta and the profile is averaged over g+u h and g-u h; the other n_i-1 vertices in that space are old. Assignments with at least two rare vertices have total mass O(delta^2); their second derivatives are bounded uniformly for the fixed finite graphs and profiles. Divide by delta, then let delta->0. Continuity of finite polynomials and A(delta)->A give (1). Thus the gradient-weighted root extension is convex on the entire profile cube, first on its interior by the Hessian criterion and then on its closure by continuity. The argument works independently in each part.

Notice that G itself was not differentiated anywhere. If no upper test exists at a particular point, (1) is vacuous there; the comparison lemma below is precisely what makes such points harmless.

## 5. Fine-to-coarse interpolation and the elementary comparison principle

For a fixed fine array A with positive weights mu_i and a fixed partition of its types into coarse classes C, introduce an extended type for every coarse class. A fine type represents a point mass on its own label; a coarse type represents the distribution mu_i/p_C in its class, where p_C=sum_{i in C}mu_i. Define the extended tensor B by averaging the original entries over the corresponding independent distributions in each coordinate. Its coarse slices are exact weighted barycenters of the corresponding fine slices, for every fixed choice of the other extended labels. Give fine types masses s mu_i and coarse types masses (1-s)p_C, denoting the resulting array by B_s. In the partite case perform this in each part. The endpoint density vectors are precisely those of the coarse average and A.

Allow the original weights and entries to vary in their interior coordinates a. The map F(s,a)=D(B_s(a)) is smooth in these coordinates (the only denominators are positive coarse masses) and polynomial in s for fixed a. Assume A is a regular array from Lemma 3.1. Choose m coordinates y of a giving a nonzero minor of dD at A, holding the others fixed. At s=1, F(1,a)=D(A(a)); therefore the determinant of d_y F(s,a0) is a polynomial in s nonzero at 1. It has only finitely many roots on [0,1]. For every other s in (0,1), take a small open product neighborhood of (s,y0) in which d_y F is nonsingular. All extended weights/entries there are interior. The density Jacobian of the extended array is rank m because its composition with the y coordinates is rank m.

For each such neighborhood define H(s,y)=G(F(s,y)). We show every C^1 upper test psi touching H at a point in the neighborhood satisfies psi_s>=0. Fix the point (s0,y0). The map y -> F(s0,y) is locally invertible, so

    phi(z) = psi(s0, F(s0,.)^{-1}(z))

is a C^1 upper test of G at F(s0,y0). For s near s0 choose the C^1 curve y(s) such that F(s,y(s))=F(s0,y0); it exists by the inverse function theorem. H is constant along this curve. Since psi is an upper test, psi(s,y(s)) has a local minimum at s0 and its derivative is zero. Differentiating the constant-density equation and using the chain rule gives the exact equality

    psi_s(s0,y0) = grad phi(z) dot F_s(s0,y0).

For fixed original coordinates, differentiation in s varies only the extended vertex weights. Differentiate the finite homomorphism sum one vertex at a time. This expresses the right-hand side as

    sum_C p_C [sum_{i in C}(mu_i/p_C) R(slice_i)-R(slice_C)],

where R=sum_j partial_j phi(z) R_j^(B_s), summed also over parts in the partite setting. All rooted polynomials are those of the CURRENT ambient extended tensor; all barycenters are exact by the definition of its entries. Each bracket is a convex Jensen gap by section 4, so psi_s>=0.

We use the following elementary fact about continuous functions (no viscosity theory is required).

**Lemma 5.1.** Let H be continuous on an open rectangle in R x R^m. If every C^1 upper test at an interior point has nonnegative time derivative, then H(s,y) is nondecreasing in s for each fixed y.

Proof: suppose H(s1,y0)>H(s2,y0) for interior s1<s2. Choose s0<s1 still inside the rectangle and k>0 with k(s2-s1) smaller than the drop. For sufficiently small e>0, the smooth function b(s)=-ks+e/(s-s0) on (s0,s2] satisfies H(s1,y0)-b(s1)>H(s2,y0)-b(s2). Take a closed y-ball about y0 contained in the rectangle. Maximize

    H(s,y)-b(s)-M||y-y0||^2

on (s0,s2] times this ball. The blow-up at s0 and boundedness on the compact closed rectangle ensure attainment away from s0. As M->infinity, maximizing y tends to y0 (compare the fixed point (s1,y0), and bound H-b above uniformly). For sufficiently large M, the y maximizer is interior and the strict gap at s2, plus continuity, excludes s=s2. At this interior maximum, b(s)+M||y-y0||^2 plus the attained constant is a C^1 upper test with time derivative -k-e/(s-s0)^2<0, contradiction.

Apply the lemma on the local neighborhoods constructed above. For fixed original coordinates, s -> G(F(s,a0)) is locally nondecreasing away from the finite exceptional set, hence nondecreasing on each of its complementary intervals. Continuity across the finitely many exceptional s and both endpoints gives G(D(A_P))<=G(D(A)). No differentiability or absolute continuity of this scalar function is needed.

## 6. Remove regularity, finite types, and finish strictness

Any finite fine array with a fixed coarse partition can be padded to the type sizes of Lemma 3.1 by inserting zero-mass types into the existing nonempty coarse classes. Approximate its weights and entries by interior regular arrays; the dense open rank conclusion and continuity of density polynomials and coarse averaging (all actual coarse classes have positive mass) guarantee convergence of both endpoint density vectors. Thus the finite inequality holds without any regularity assumption.

For arbitrary measurable W, use finite refinements Q_n of P whose product step averages converge in L1 to W. Telescoping the finitely many edge products gives continuity of all densities in L1, and G is continuous on their feasible set. Each W_Qn has P-average W_P. Pass to the limit to obtain global step monotonicity.

The strict versions follow from the exact Markov recoding of the earlier manuscript, briefly reconstructed: any nontrivial equality W_P=U with Phi(W)=Phi(U) has a nontrivial finite refinement W_Q sharing the same equality by global monotonicity. For the fine labels use the reversible channel T_s=P_0+s(I-P_0) within each coarse class, where P_0 averages by conditional label masses. Applying it independently in the r coordinates gives A_s with P-average U and ||A_s-U||_infinity<=1-(1-s)^r. It is an actual stepping of a relabeling of A (split each fine cell into subcells according to the stationary channel, then regroup), so Phi(U)<=Phi(A_s)<=Phi(A)=Phi(U). For s>0 the channel is invertible and A_s is nontrivial. Thus arbitrary global nontrivial equality would contradict local strictness in L-infinity. The converse is immediate.

## Reproducibility and scope

[StepC010.lean](../sims/StepC010.lean) checks exact rational inequalities for both witness potentials and their attained extrema, the strict negative gap, the atom derivative-jump obstruction, affine split identities and scalar pullback algebra. Lean 4.36.0-rc2: all ten printed declarations kernel-checked locally; only propext, Classical.choice, Quot.sound. The analytic integration, full-rank polynomial argument, inverse function theorem and multidimensional comparison proof are handwritten, not formalized by that file.

The original graphon question is Dolezal–Grebik–Hladky–Rocha–Rozhon, JCTA 189 (2022), 105615, Problem 3.32, DOI https://doi.org/10.1016/j.jcta.2022.105615 (arXiv:1809.03797v5). Their question concerns graph densities, not arbitrary graphon parameters. The preceding A1 and A10 manuscripts supply the prior polynomial/C^1 results. The classical independence of connected graph densities is known (Erdos–Lovasz–Spencer); the short weighted-polynomial proof above handles the exact hypergraph variants needed here and is not itself claimed novel. A scoped search on 2026-12-09 located the original paper, earlier weak/norming results and graphon differential calculus, but not the continuous finite-density local-to-global argument or the explicit degree-law local-equality counterexample. This is bounded evidence, not an external priority clearance. Request independent review of both theorems; no new verified original count.
