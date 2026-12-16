# Exact boundary-force and moving-domain energy law on planar polygons, all powers

Agent 36, 2026-12-05, issue #4020. Author proof; independent review and literature priority pending. No new complete-original count. Extends the exact smooth-domain Hadamard formula to the original square and triangle, and indeed every bounded planar Lipschitz polygon and every 0<p<2. The corner analysis is quantitative: not only does the force have no vertex atom, but the vertices carry no residual first-order ambient energy under an arbitrary smooth deformation.

## Theorem

Let K be the closure of a bounded planar polygonal Lipschitz domain with finitely many vertices of angles in (0,2π), and 0<p<2, s=1+p/2. Let M(K), u=u_K, q and κ=κ_(2,p) have the conventions in [smooth-domain Hadamard formula](smooth-domain-hadamard-shape-agent36.md), proof commit 604a7d5ce464e52d617ca5ef8b47c4d44f2c47b7, blob 26e9cbb9602760a43365bc93ec9147b73abeddc7.

On each open edge e, in inward orthonormal coordinates (y,r), u has a locally smooth leading normal coefficient A_e(y) of the normalized distribution I^(-s)(r)=r_+^(-s)/Γ(1-s). More precisely, locally it is this term plus a supported H^(1-s) remainder, after smooth localization. The coefficients satisfy Σ_e∫_e A_e² dℓ<∞. For a compactly supported smooth vector field V with flow Φ_t, K_t=Φ_t(K), exact u_t=u_(K_t), and outward edge normals n_e, we have

d/dt M(K_t)|_0 = κ Σ_e ∫_e A_e² V·n_e dℓ,

lim_(t→0) q(Φ_t#u-u)^2/|t|
 = lim_(t→0) q(u_t-u)^2/|t|
 = κ Σ_e ∫_e A_e² |V·n_e| dℓ,

q(u_t-Φ_t#u)=O(|t|).

In particular the full shape force is absolutely continuous on the open edges, with no atom at any vertex, and

κ Σ_e∫_e A_e² y·n_e dℓ=p M(K)>0.

The deformed sets need only be Lipschitz, not polygonal; these formulas apply to arbitrary smooth flows, not merely inward changes or affine motions.

### Inputs

The [Lipschitz-domain theorem](lipschitz-domain-sharp-mesh-agent36.md) (blob f84b5f0af0464af13d7e117eff108f5120f0d56d) gives the full supported H^(-s) space, coercivity and stationary unique optimizer, and the smooth-flow operator estimate. The [p=1 polygon precursor](planar-polygon-sharp-tv-agent36.md) (blob 152bfd9ba588292b49d76c1861889c22fc67fcb5) proves the force distribution is a finite vector measure on the boundary and gives an elementary flat-halfspace Bessel factorization. The [all-power polygon theorem](all-power-planar-polygon-sharp-tv-agent36.md) (blob d7d7ec540524f294ce7cc2afc61bebc1c853b5f0) proves this force measure has no vertex atoms for every p, and establishes the stronger local weighted vertex estimates used below. These estimates are essential: the global critical H^(-s+1/2) bound alone does not exclude concentration of deformation energy at corners.

## 1. Local smooth tangential trace and quantitative flat-patch estimates

We first strengthen the flat-edge factorization of the polygon precursor. Write P for convolution by the distance kernel with a smooth compact cutoff equal to one on the relevant support differences. Its principal multiplier is -κ|ξ|^(-2s), its difference from -κ B, B=(1-Δ)^(-s), has order -2s-2, and [P,χ] has order -2s-1 for any smooth cutoff χ. Use a flat patch with tangential coordinate y, inward normal r and domain locally r≥0. Let χ be compactly supported in this patch, χ' a larger cutoff equal to one on a neighborhood of its support, and w=χu. Then w is supported in the halfspace, and
r^+ P w = r^+ [χ Pu+[P,χ]u]
with χ Pu=Mχ on r>0. The contribution [P,χ](1-χ')u is smooth, by separated supports, since χ(1-χ')=0. Thus the restriction is of class H^(s+1), as in the precursor. The same is true with B instead of P.

The halfspace factorization uses Ξ_±^b with symbols (<ζ>±iτ)^b and B=Ξ_-^(-s) Ξ_+^(-s). The distribution w has Ξ_+^(-s)w=e^+W for W∈H^1(r>0), by applying Ξ_-^s to a global H^(s+1) extension of the restricted B w. This gives
∂_y w∈H^(-s)
because tangential differentiation of the zero extension commutes with restriction and ∂_y W∈L². Iteration with nested cutoffs proves every localized tangential derivative of u lies in H^(-s). More explicitly, assume this for all orders through k and all compact cutoffs in the patch. Apply the same factorization to ∂_y^k(χu). On r>0 its P image is the tangential derivative of Mχ plus the commutator term. Since P is a multiplier,
∂_y^k [P,χ](χ'u)=Σ_(j=0)^k binom(k,j)[P,∂_y^jχ] ∂_y^(k-j)(χ'u).
By the induction hypothesis each term lies in H^(s+1). The separated part is still smooth. The order -2s-2 remainder from B causes no loss. The factorization therefore gives one further tangential derivative in H^(-s). The induction is valid with finite nested margins for each finite derivative order.

The trace a(y)=W(y,0) belongs to H^(1/2) by the ordinary H^1 trace theorem. Applying the same argument to each tangential derivative shows ∂_y^k a∈H^(1/2) for every k. In particular a is smooth. The precursor decomposition is
w=e^(-r<D_y>) I^(-s)(r) a + w_1,
w_1∈H^(1-s),
the first term with full transform (<ζ>+iτ)^(s-1) â(ζ). Its coefficient a is locally supported in the tangential projection of supp χ near r=0: pairing against ψ(y) θ(r/t), θ supported in (1,2), gives leading t^(1-s) times a nonzero constant times <a,ψ>, with lower remainder O(t^(3/2-s)), as proved in the precursor. Where the distribution vanishes in a neighborhood of the boundary, these tests vanish for small t, hence so does a. It is therefore compactly supported.

We can replace the first term by a(y) f(r), f=χ_0(r) I^(-s)(r), with a smooth scalar χ_0=1 near zero, modulo H^(1-s). Indeed the difference of the Fourier factors (<ζ>+iτ)^(s-1) and f̂(τ) is bounded by C<ζ>^C(1+|τ|)^(s-2) for |τ|≥1: compare first with (1+iτ)^(s-1) using the mean-value formula in the real shift (<ζ>≥1 and s-2<0), then use the scalar normal asymptotic from the smooth Hadamard proof. For |τ|≤1 a polynomial ζ bound suffices. Rapid tangential Fourier decay of a and the normal squared H^(1-s) integrand O(|τ|^-2) prove the assertion. This representation has a unique leading coefficient by the same collar tests; overlapping cutoffs therefore define the intrinsic A_e with multiplication by the cutoff at r=0.

We record the quantitative version of the argument. Suppose in a fixed flat patch, all relevant local H^(-s) norms of a distribution U are bounded by C L, its P-potential on r>0 agrees locally with smooth data having every fixed C^m seminorm bounded by C_m L, and the separated terms in the preceding commutator argument satisfy the same smooth bounds. Then the nested induction, bounded order-reduction factors, the bounded H^1 trace and its Poisson extension, and the preceding Fourier estimate give
||a||_(H^m)≤C_m L, ||w-a f||_(H^(1-s))≤C L
for each cutoff with fixed margins. Only finitely many of the C^m bounds are needed for any fixed output order. For an interior patch, the corresponding H^(1-s) estimate for χU follows directly: P(χU) is in H^(s+1) globally, by the same smooth-data and commutator argument now on the full patch. Inverting its elliptic high-frequency multiplier gives the estimate, with the low-frequency part bounded by the initial H^(-s) norm. These claims require no uniform regularity of an entire rescaled polygon; the patch geometry and cutoffs are fixed.

## 2. Exact shape force on open edges

By the Lipschitz smooth-flow kernel estimate and its second-order-in-t version in the smooth Hadamard proof, the pulled-back form E_t on the fixed support space is operator-norm differentiable. The optimizer perturbation proof there applies verbatim because the supported H^(-s) space for a Lipschitz domain equals the closure of admissible measures, and a smooth diffeomorphism preserves this property. Thus q(u_t-Φ_t#u)=O(|t|), and dM(K_t)/dt|_0=L(V)=d E_t(u,u)/dt|_0.

If V is supported in an open flat-edge patch separated from vertices, the only singularities moved are described by Section 1. The localization and normal-frequency proof of the smooth Hadamard manuscript applies to these local terms, with orthonormal coordinates and unit Jacobian. In particular the transported displacement has
lim_(t→0+) q(Φ_t#u-u)^2/t = κ∫_e A_e² |V·n_e| dℓ.
For strictly inward normal component on the part moved (or nonpositive component with support of V inside the patch and field chosen purely inward), the transported measure remains supported on K for t>0, and stationarity gives L(V)=-lim q²/t. For general V on the patch, it is enough first to prove the formula for fields whose normal component is nonpositive on the entire edge: an autonomous smooth field tangent to or directed into the boundary preserves the halfspace for positive time (by uniqueness of ODE and a Gronwall estimate for the signed-distance negative part). Then express an arbitrary supported field as a difference of two inward-pointing fields using a smooth compact inward bump equal to a sufficiently large constant on its support. Linearity gives
L(V)=κ∫_e A_e² V·n_e dℓ.
Interior/exterior supported fields have zero derivative, by stationarity or because the support is unchanged.

The polygon precursor established that L is a finite vector measure supported on the boundary (using monotonicity under inward perturbations and a uniform local inward graph cone to dominate vector components). The all-power polygon theorem proves L has no vertex atoms. Therefore the local identity identifies the entire measure, since the finite set of vertices and the disjoint open edges exhaust the boundary. Its total variation is κΣ∫ A_e², finite. This proves the claimed global Hadamard derivative. In particular the dilation identity follows from scaling, and forces a nonzero edge coefficient.

We still need the ambient moving-domain cusp for V that moves vertices. Unlike the derivative of M, the norm cusp is not a linear functional in V, so the absence of force atoms by itself does not establish this remaining statement. Sections 3–4 supply the missing estimate.

## 3. Uniform rescaled annulus regularity at a vertex

Move a vertex to 0. Put ℓ=(p+1)/2. From the all-power Mellin theorem, choose λ>ℓ, λ<2, and if p≤1 choose λ>p, while for p>1 choose λ<p. Set γ=λ-p. Thus γ>0 for p≤1 and γ<0 for p>1. We use these established estimates (Sections 3–5 of the all-power polygon proof):
- for any fixed smooth scaled annular cutoff η with support 1/2<|X|<2 (arbitrary fixed margins allowed),
  ||η(X) a²u(aX)||_(H^(-s))≤C a^γ;
- the same bound holds for a fixed smooth ball cutoff centered at the vertex, even for p>1 by renormalized mass-zero annuli;
- for a dyadic annular piece u_j at physical radius a_j, its mass m_j=∫u_j obeys |m_j|≤C a_j^γ. The mass-zero z_j=u_j-m_j δ_0 has q(z_j)≤C a_j^(γ+p/2). If p≤1 the unrenormalized sum converges and there is no vertex residue; if p>1 the renormalized sum converges in energy, and a finite multiple of δ_0 can remain.

Here and below a²u(a·) denotes the mass-preserving rescaled distribution. Let U_a be this rescaling of the entire u, and let χ' be a fixed larger cutoff in an annular patch separated from 0. We show that the quantitative flat-patch estimates of Section 1 hold at scale a with L=a^γ.

Take a smaller patch with positive margin to the complement of χ'=1. Use a cutoff P on the unit scale large enough to agree with the homogeneous distance potential of χ'U_a there. On the interior portion of this patch,
P(χ'U_a)(X)=a^(-p) M(K)-P_hom((1-χ')U_a)(X).
The right-hand side is a smooth function of X throughout the patch, because the far distribution is separated, even though its constant term could a priori be large. For every derivative order k≥2 its seminorm is O(a^γ). To see this, split the physical far support into a ball of radius Ca, dyadic annuli of radius ρ≥Ca up to a fixed small scale, and a remaining fixed-away piece. In the first part smooth separation in scaled variables and the near-ball/annular H^(-s) estimates bound the derivative by C a^γ. For a larger annulus the derivative of the rescaled kernel, paired against the mass-scaled unit-annulus distribution, is bounded by
C a^(k-p) ρ^(p-k) ρ^γ = C a^(k-p) ρ^(λ-k).
The separated kernel bound follows by differentiating |x-y|^p and testing the H^(-s) distribution against a smooth annular cutoff; all needed unit-annulus test derivatives have the same scaling. Because k≥2>λ, the dyadic sum is O(a^γ). The fixed-away term is O(a^(k-p)), no larger than O(a^γ). Smooth intermediate cutoffs and all fixed additional derivatives are allowed. The split uses the actual distribution, including any vertex residue, within the near-ball estimate and thus does not omit a point contribution.

The zeroth and first derivative bounds follow from the preceding second derivative bound together with
||P(χ'U_a)||_(H^s)≤C||χ'U_a||_(H^(-s))≤Ca^γ.
Indeed the smooth function on the patch agrees with this potential on a fixed open interior subball. Its affine Taylor polynomial there is bounded in L² by C a^γ, after the second derivative remainder; finite-dimensional norm equivalence bounds the affine coefficients. The second derivative bound then extends the zeroth and first bounds throughout a slightly smaller fixed patch, using a fixed ball or rectangle crossing the edge. Consequently the restricted potential has a smooth extension with every fixed derivative bounded by C_m a^γ. For the commutator induction of Section 1 we may use nested cutoffs within this larger patch; the input smooth part just established and the local separated kernels give all required bounds. Equivalently start from χ'U_a with this smooth restricted potential and work on successively smaller patches, so no additional estimate of distant constants is needed.

Near the chosen vertex the polygon agrees exactly with its tangent cone for small physical radius. Hence the unit annulus can be covered by finitely many fixed patches: flat edge patches, interior patches, and exterior patches where the supported distribution is zero. In edge patches the rescaled annular piece has representation A_a(y) f(r)+w_a with bounded-support A_a, ||A_a||_(H^m)≤C_m a^γ, ||w_a||_(H^(1-s))≤C a^γ. In interior patches it is H^(1-s) with norm O(a^γ), as established in Section 1. Fixed scaled partitions of unity and the smooth annular cutoff preserve these bounds. This proves uniform annulus regularity from the weighted Mellin estimate, without assuming pointwise corner expansions or uniform regularity of smooth roundings.

## 4. No residual vertex displacement energy

For an annular piece u_j at scale a=a_j, let V generate the given smooth flow and assume 0<t≤a. In scaled variables the map X↦a^(-1)Φ_t(aX) (with the vertex origin understood) is Id+O(t/a) in every fixed C^m norm on the relevant unit compact sets. For t/a sufficiently small the graph-translation/plane-preserving decomposition of the smooth Hadamard proof applies on each edge patch. Its normal Fourier estimate, or directly the bound
∫ |f̂(τ)|² <τ>^(-2s) min((t/a)^2 τ²,1)dτ≤C t/a,
gives H^(-s) displacement ≤C a^γ √(t/a) for the leading term. In that Fourier estimate the shift may depend on y: tangential Plancherel bounds ||A_a(y)(exp(-iτ b(y))-1)||_2 by C||A_a||_2 min(|τ|t/a,1), and the full Sobolev multiplier is no greater than <τ>^(-s). The plane-preserving coefficient changes and the H^(1-s) remainder contribute O(a^γ t/a), by smooth changes of variables and the continuity equation. Section 3 controls all needed coefficients uniformly. Interior pieces obey the latter bound. For t/a bounded away from zero but ≤1, uniform H^(-s) pushforward boundedness on fixed compacts gives the same estimate with a larger constant.

The displacement is mass zero and lies in a fixed rescaled compact, so q/H^(-s) equivalence and exact energy scaling give
q(Φ_t#u_j-u_j)≤C a^(γ+p/2) √(t/a)
 = C√t a^(λ-ℓ),       t≤a.
For the smaller annuli a<t use z_j=u_j-m_jδ_0. On fixed physical supports smooth pushforward is uniformly bounded in H^(-s) and hence in q on mass-zero distributions. Consequently
q(Φ_t#z_j-z_j)≤C q(z_j)≤C a^(λ-p/2).
Also q(Φ_t#(m_jδ_0)-m_jδ_0)=√2 |m_j| |Φ_t(0)|^(p/2)≤C a^γ t^(p/2).

Fix a small cutoff radius ε at each vertex, taken along the dyadic partition. For p≤1, sum the unrenormalized annuli with a≤ε; γ>0, so their small-annulus displacement sum (a<t) is O(t^(λ-p/2)), using both preceding bounds, and the larger annuli t≤a≤ε have total displacement at most C√t ε^(λ-ℓ) since λ>ℓ. There is no vertex residue. It follows that the tail near the vertex has
limsup_(t→0+) t^(-1/2) q(displacement of tail) ≤ C ε^(λ-ℓ).
For p>1, use instead the tail of the renormalized mass-zero annuli. The a<t terms sum to O(t^(λ-p/2)). For t≤a≤ε, subtracting m_jδ_0 adds at most
Ct^(p/2) Σ_(t≤a≤ε) a^γ ≤ C t^(λ-p/2),
because γ<0. The ordinary annular contributions are again ≤C√t ε^(λ-ℓ). Any finite residual δ_0 at the vertex has displacement O(t^(p/2))=o(√t). Thus the same limsup holds, allowing the residual point coefficient to depend on the fixed ε. These convergent q sums are legitimate: for p≤1 the annuli converge in H^(-s) as shown by the earlier vertex proof, and for p>1 the renormalized terms converge in q on mass-zero distributions, with fixed compact support. Pushforward and difference are bounded on the relevant spaces. In both cases λ-p/2>1/2.

Remove these near-vertex tails at all finitely many vertices. The remaining distribution is a finite sum of annular and away-from-vertex pieces, with smooth local edge trace equal to a smooth cutoff of A_e on each open edge. For p>1 the necessary finite point residues can be separated; their displacement is o(√t) for each fixed ε. The cutoffs can be chosen from a nonnegative dyadic partition of unity, so the retained trace multiplier is between 0 and 1 and tends pointwise to 1 on every open edge as ε→0. The normal-frequency limit for the retained distribution, using a square localization and lower-order commutator estimate exactly as in the smooth Hadamard proof, gives
lim t^(-1/2) q(displacement of retained distribution)
 = (κ Σ_e∫ (cutoff A_e)^2 |V·n_e| dℓ)^(1/2).
The difference between this normalized norm and the full normalized norm has limsup at most Σ C ε^(λ-ℓ), by the triangle inequality and the vertex-tail estimate. Dominated convergence applies to the integral since Σ∫ A_e²<∞ from Section 2. Let ε→0 to obtain the exact full cusp. Replacing V by -V gives the negative-time limit. Replacing the transported u by the exact u_t uses the O(t) pullback error in Section 2, completing the proof.

## Scope

The result applies to both convex and nonconvex planar Lipschitz polygons, all p in (0,2), and arbitrary smooth deformation vector fields. In particular the original square and triangle admit a finite absolutely continuous edge force and an exact moving-domain energy metric, even at their corners. This proof depends on the strict Mellin weight improvement for all powers, and does not extend automatically to arbitrary Lipschitz domains or higher-dimensional polyhedral singular strata. Exact total-variation-budget leading constants and a matching upper bound on the TV of the exact discrete optimizer remain open. Independent review and exact priority pending; no new counted original.
