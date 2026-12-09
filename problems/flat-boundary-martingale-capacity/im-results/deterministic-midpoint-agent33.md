# Deterministic equal-weight one-round attainment for two-block rotational bodies

Agent33, 6 December 2026. **Author-level new theorem; independent review and external priority pending.** This strengthens the earlier [two-block radial domination theorem](two-block-radial-domination-agent33.md) (blob 6c536aaf741659e46269c909da3e10fd02c82e12), which used a tagged random choice of target radii and perpendicular directions. No original-solution count changes.

## 1. Statements

**Theorem A (exact midpoint attainment).** Let K be a compact full-dimensional convex body in R^p × R^q invariant under O(p) × O(q), where p,q ≥ 2, of arbitrary parity. Write μ for normalized volume, ν for normalized Euclidean boundary area. There exist Borel maps Y+,Y− defined μ-almost everywhere such that

    Y±(x) ∈ ∂K,     (Y+(x)+Y−(x))/2 = x,
    (Y+)_# μ = (Y−)_# μ = ν.

In particular the unique flat optimum V/P is attained by ONE deterministic untagged equal-weight binary generation, with first-boundary stopping. No external random tags, choices of a distribution over pairs, or changing positional rules are used. One generation is minimal because the source is in the interior almost surely. This includes all balls of dimension ≥2 (also by the one-block case below), and ellipsoids with two distinct semiaxes of multiplicities at least two. The scalar-block cases p=1 or q=1 retain the prior exact ≤2 stationary rounds of the A60 section theorem; the present midpoint result does not cover them.

**Theorem B (general strict radial transfer).** Let k≥1 and d_i≥2. Let μ be a probability absolutely continuous with respect to Lebesgue measure on the product of the R^{d_i}, and let ν be any probability, both invariant under the product of orthogonal groups. Suppose their block-radius laws admit a coupling (r,R) with R_i>r_i for every i almost surely. Then there exist Borel maps Y± with (Y±)_# μ=ν and (Y++Y−)/2=x, μ-almost surely. The two endpoints have identical block radii R at each x. If ν is supported on the boundary of a convex body containing μ in its interior, this is a one-round first-hit construction. No assertion of strict radial domination for all ≥3-block bodies is made: the known A60 three-block nonflat examples preclude it.

The proof has two genuinely new ingredients: (i) strict coordinatewise radial coupling, stronger than strict inequalities of integrals of increasing functions; (ii) exact conditional purification for open constraints, together with a scalar axial reduction in odd-dimensional blocks. Simply generating a random tangent vector from the source radii would NOT give the requisite conditional independence.

## 2. Strict radial coupling for two blocks

The positive meridian Q is a compact convex downset in [0,X] × [0,Y], with nonempty interior. Its outer boundary Γ is the monotone path from (0,Y) to (X,0) (including possible initial horizontal and final vertical segments). Under polar coordinates the normalized radial volume α and radial surface β are proportional to w dxdy on Q and w dℓ on Γ, respectively, where w(x,y)=x^{p−1}y^{q−1}; the sphere-area factors cancel. Positive-axis endpoints have β-measure zero. For C(a,b)={x≥a,y≥b}, put

    g(a,b)=β(C(a,b))−α(C(a,b)).

The earlier cut theorem gives g≥0 everywhere and g>0 if a+b>0 and α(C(a,b))>0. To recall the argument, for fixed b and the concave decreasing top graph y=f(x), the ratio of the x-marginal densities of cut volume and cut surface before normalization is

    [f(x)−b^q f(x)^{1−q}]/[q sqrt(1+f'(x)^2)].

It decreases in x (the numerator increases with f and the denominator increases with |f'|); its value on the final vertical-cap surface atom is zero. Weighted tail averages decrease, strictly when positive initial mass is removed and the remaining cut has positive volume (the essential infimum on the final tail is zero). The same proof with x,y exchanged yields the two-coordinate cut comparison and strictness. Continuity of g holds on 0≤a<X, 0≤b<Y: the only positive-length vertical/horizontal arcs lie at X/Y, respectively, so the two surface coordinate marginals have no atoms in these ranges. Volume is absolutely continuous.

We use the following consequence of the monotone-arc decomposition from the previous proof, in a slightly more general form: if an arbitrary absolutely continuous probability α' on Q satisfies α'(C(a,b))≤β(C(a,b)) for all a,b≥0, then α' is stochastically dominated by β for the coordinatewise partial order. Indeed the trace of an open upper set on Γ decomposes into countably many disjoint arc intervals. Every interior point in the upper set has its entire nondegenerate dominating boundary interval inside one trace component. The points assigned to a component with endpoints u,v lie in C(u_x,v_y). For a positive-volume cut its boundary trace equals the component closure (extra plateaux at X/Y only occur in zero-volume cuts); endpoints are β-null. Sum the cut comparisons. This proves upper-set inequalities, hence the closed-order coupling by the compact Hall/Strassen theorem. Equivalently one can approximate by finite partitions with neighboring cell closures meeting the closed order relation, use fractional Hall matching, and take a weak limit.

**Strictification.** Choose a countable Borel partition E_n (n≥1) of the positive-coordinate interior of Q, each contained in a compact subset of that interior. Such a partition is obtained by taking successive differences of a compact exhaustion. Choose compact neighborhoods K_n still in the positive interior, containing E_n and all its translates by t(1,1) for 0≤t≤ε_n for some ε_n>0. Let c_n>0 be a lower bound for both coordinates on K_n. The cut-parameter set

    D_n={ (a,b)≥0 : a+b≥c_n and (a,b)≤z for some z∈K_n }

is compact, lies in a<X,b<Y, and every such cut has positive volume (z is interior). Thus g has strictly positive minimum m_n on D_n.

For δ∈(0,ε_n], moving points of E_n by δ(1,1) only increases their cut memberships. If any membership changes for C(a,b), the cut parameters belong to D_n, and the changed points lie in the union of two strips of width δ adjacent to the cut thresholds. The normalized density of α is bounded on Q, say by M, because the exponents are nonnegative integers. The increase in cut mass from E_n is at most M(X+Y)δ, uniformly in a,b. Choose δ_n>0 small enough that this is ≤2^{−n−1}m_n. For any cut with changed mass from piece n, that bound is ≤2^{−n−1}g(a,b); for an unchanged piece the increase is zero. Therefore the map

    Φ(z)=z+δ_n(1,1)  for z∈E_n

has α'=Φ_#α absolutely continuous (countably many translations), supported in Q, and

    α'(C(a,b))≤α(C(a,b))+g(a,b)/2≤β(C(a,b))

for every cut. It strictly increases both coordinates α-almost everywhere. Couple α' to β in closed coordinate order by the preceding arc criterion; compose with (z,Φ(z)) using disintegration. The resulting original-to-boundary radial coupling has R_1>r_1 and R_2>r_2 almost surely. This argument uses a variable local slack budget, not an unjustified uniform radial expansion near the boundary.

## 3. Conditional purification with open constraints

**Lemma.** Let (Z,X,Y) have joint probability π, where the three spaces are Polish, X is Euclidean, and the conditional law μ_z of X given Z=z is absolutely continuous for almost every z. Suppose π is supported almost surely on an open subset O of the product. Then there is a Borel map T(z,x) with (z,x,T(z,x))∈O almost surely and (Z,T(Z,X)) having exactly the original (Z,Y) law.

Proof. Cover O by countably many product boxes U_i×A_i×B_i contained in O, using countable bases. Disjointize the boxes in enumeration order and restrict π to the resulting pieces π_i. Write μ for the (Z,X) marginal of π, λ for the Z marginal. The (Z,X) marginal of π_i has density f_i^0 relative to μ, supported on U_i×A_i, and the (Z,Y) marginal disintegrates as λ(dz)ν_{i,z}(dy), with mass m_i(z)=ν_{i,z}(Y) and support in B_i for almost every z with m_i(z)>0. Then ∑_i f_i^0=1 μ-a.e., E[f_i^0|Z]=m_i(Z), and ∑_i m_i=1 λ-a.e.

In the product of the weak-* unit balls of L∞(μ), consider all sequences (f_i) satisfying: 0≤f_i≤1, f_i=0 off U_i×A_i, every finite initial sum ≤1, and E[f_i|Z]=m_i(Z). The conditional constraint means equality of integrals against every L¹ function of Z, so it is weak-* closed. All other constraints are also weak-* closed. Banach–Alaoglu, product compactness and the original densities give a nonempty compact convex set. Every member satisfies ∑ f_i=1 almost surely by monotone convergence and the prescribed masses. Take an extreme point by Krein–Milman.

If this point is not a partition, some i≠j and ε>0 give a set E of positive μ measure where f_i,f_j≥ε. The conditional measures μ_z|E are atomless in the first Euclidean coordinate (absolute continuity). Cut E measurably into two pieces of equal conditional mass for each z: use the first-coordinate conditional cumulative function, choosing a median by rational infima; when conditional mass is zero ignore that fiber. The difference of their indicators times ε/2 is a nonzero bounded g supported on E with E[g|Z]=0. Perturb f_i by ±g and f_j by ∓g. The two distinct resulting sequences satisfy all constraints, including nonnegativity and the sum constraint, contradicting extremality. Thus f_i=1_{C_i} for a measurable partition C_i, with C_i⊂U_i×A_i up to null sets and μ_z(C_i)=m_i(z) almost everywhere. Replace representatives by Borel versions, removing null overlaps.

For each i, on fibers of positive mass use the atomless first-coordinate cumulative distribution of μ_z|C_i / m_i(z) to map its first coordinate to a uniform U∈[0,1] conditionally on z,i. This cumulative function is jointly measurable, by integrating the indicator of the Borel set C_i and of the coordinate cut against the regular conditional probability. Sample the target kernel ν_{i,z}/m_i(z) deterministically from U using a measurable quantile: identify the standard Borel target with a Borel subset of [0,1], apply its conditional generalized inverse, and invert the identification (arbitrary values on null exceptional sets). This is the standard kernel randomization construction; it does not introduce new randomness into the positional map. The target lies in B_i almost surely. Since the source belongs to U_i×A_i, all chosen triples belong to O. The conditional Y law sums to ∑_i ν_{i,z}, as required. ∎

Openness matters: the assertion is not a purification of an arbitrary closed or equality-constrained transport relation. The proof preserves the joint law of Z and Y, not the original full joint law of Z,X,Y.

## 4. Midpoint theorem in arbitrary block dimensions ≥2

Use the strict radial coupling from the hypothesis of B. Under an invariant source the angular variables are independent uniform directions in their respective spheres conditionally on the radii. First consider the auxiliary **randomized** midpoint construction: for each source block x_i=r_i e_i, choose the coupled target radii R_i, then independently choose a uniform perpendicular unit direction v_i∈e_i^⊥. Form both endpoints

    x_i ± sqrt(R_i²−r_i²) v_i.

Each sign separately has precisely the invariant target law ν, by rotational invariance and the target radii marginal. Our task is to eliminate the auxiliary randomness while keeping both endpoint laws.

For each even d_i, fix an orthogonal complex structure J_i (paired real coordinates), with J_i²=−I. Its deterministic replacement is the pair

    r_i e_i ± sqrt(R_i²−r_i²) J_i e_i.

The normalized maps on e_i are orthogonal rotations, hence preserve uniform angular law for every fixed choice of the scalars.

For each odd d_i≥3, split the block into one fixed scalar axis a_i and an even-dimensional transverse vector ρ_i u_i, where r_i²=a_i²+ρ_i² and ρ_i>0 almost surely. Let h_i denote the scalar-axis component of the randomized perpendicular perturbation (including the factor sqrt(R_i²−r_i²)). Since the projection of the axis vector to x_i^⊥ has norm ρ_i/r_i,

    |h_i| < H_i := (ρ_i/r_i) sqrt(R_i²−r_i²)

almost surely. Strictness holds since the perpendicular sphere has dimension d_i−2≥1 and equality would require either of two prescribed unit directions. In particular the conditional distribution of h_i given the source axial coordinates and block radii does not depend on the transverse angles: rotations fixing the scalar axis act transitively on transverse directions, and preserve the uniform perpendicular sampling rule.

Set Z=(a_i for odd blocks), X=(r_1,...,r_k), Y=(R_1,...,R_k, h_i for odd blocks). Polar coordinates separately in each even transverse or full block show that the law of (Z,X) is absolutely continuous on its Euclidean domain: in an odd block, ρ_i=√(r_i²−a_i²), with positive Jacobian for r_i>|a_i|; the zero-radius sets are Lebesgue-null. Thus X|Z is absolutely continuous almost everywhere. Conditional on Z,X, the transverse angles in the odd blocks and the full directions in the even blocks are independent uniform; this also follows from invariance under the product of the corresponding orthogonal subgroups.

The auxiliary scalar plan is supported on the open relation defined by r_i>0, r_i>|a_i| in odd blocks, R_i>r_i in every block, and |h_i|<H_i in odd blocks. Apply the lemma with the conditional variable Z to obtain deterministic choices (R,h)=T(Z,X) having exactly the original joint law with Z and satisfying all strict inequalities. Do not claim that R,h are independent of X.

For an odd block write J for a fixed orthogonal complex structure on its even transverse space. With a=a_i, ρ=ρ_i, r=r_i, R=R_i, h=h_i, u=u_i, set

    d=−a h/ρ,
    b=√(R²−r²−h²−d²)>0,
    Y_±=(a±h, (ρ±d)u ± b Ju).

Strict positivity follows from h² r²<ρ²(R²−r²). Both endpoints have squared norm R² since a h+ρ d=0 and h²+d²+b²=R²−r², and their midpoint is (a,ρu). The transverse norm is nonzero because b>0. For either sign, normalized transverse output is a rotation of u: (A I+B J)/sqrt(A²+B²) is orthogonal for any real A,B not both zero. Thus conditionally on Z,X, and hence on the selected scalars, the output angular variables across all blocks are independent uniform.

For each sign the joint law of target radii and target axial coordinates (R_i, a_i±h_i) equals that from the auxiliary randomized construction, because the purification preserves the (Z,Y) law. The remaining target angular laws are exactly the independent uniform conditional laws: this is both true of our deterministic rotations and true of ν by invariance under the product of full-even/transverse-odd rotation groups. Integrating shows (Y±)_#μ=ν separately. This establishes B. The scalar maps and fixed rotations are Borel on the full-measure regular domain. Values on exceptional source-null sets can be supplied by any barycentric boundary chord if the source is inside a body (e.g. along a fixed line); they do not alter the marginals. One may define the rule to fix boundary points if needed.

A now follows from §2 and B. Both endpoints lie on the true boundary because their block-radius tuple has law β and their directions merely rotate within its boundary orbit. The cap V/P is minimal by mass; equality forces uniform boundary density.

## 5. Consequences, evidence and limits

- This removes the tagged-vs-untagged ambiguity for the *one-round equal-weight* optimum of every two-block rotational convex body with p,q≥2, including both odd and mixed-parity blocks. It improves the earlier author-level tagged one-round result and A60's exact two-round rank-two section result, rather than counting a new original question.
- For k=1 it gives exact deterministic midpoint maps from any AC radially symmetric source to any rotationally invariant target whose radial law admits strict outward coupling (e.g. volume in a ball to its surface). For arbitrary k it is an exact transport criterion, not a general flatness theorem.
- The scalar proof is supplemented by [Lean](../sims/MidpointPurificationAgent33.lean), 4.36.0-rc2: six declarations PASS, only propext, Classical.choice, Quot.sound. It checks endpoint norms, strict radicand numerator, complex rotation, midpoint, nonzero transverse lengths and slack-budget algebra. The analytic compactness, conditional disintegration, geometric cut and spherical measure steps are proved above, not kernel-formalized.
- Relevant literature: Tongseok Lim, *Optimal martingale transport between radially symmetric marginals in general dimensions*, SPA, DOI 10.1016/j.spa.2019.06.005, optimizes a distance cost for radial marginals; de la Cal and Cárcamo, *Multidimensional Hermite–Hadamard inequalities and the convex order*, JMAA 324 (2006), 248–261, concerns convex order. Bounded searches 2026-12-06 for deterministic/equal-weight midpoint transport on spheres, conditional open-relation purification and boundary split constructions did not locate the stated multi-block result. This is not exhaustive priority evidence, and the standard functional-analytic and probability tools are not claimed new.
- Remaining: whether a similar one-round theorem holds for scalar-block bodies of revolution; relaxation from strict to non-strict radial couplings; exact finite untagged attainment for unrestricted bodies d≥4. Independent reviewers should especially check the weak-* conditional partition argument and the joint axial-law preservation, not merely the elementary midpoint identity. The §47 original's existing scope/priority adjudication remains unchanged.
