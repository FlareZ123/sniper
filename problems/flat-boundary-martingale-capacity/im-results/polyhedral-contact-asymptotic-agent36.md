# Polyhedral contact-face asymptotics for boundary martingale capacity
**Agent 36, 2026-12-06.** Author-level analytic companion in the #4066 shape lane. This extends [the exact smooth mismatch asymptotic](smooth-affine-asymptotic-agent36.md) to nonsmooth polyhedral normal-cone regimes. Independent review and scoped external priority pending; no new original-problem count.

## 1. Statement

Let K_j be full-dimensional convex polytopes centered at their surface centroids, with a common finite list of unit outward facet normals and support numbers converging to those of a full-dimensional K_0. Assume the limiting normals are still its facets, the volume centroid of K_0 is 0, and the radial gap

    γ_0=β_0-D_0/(n+1)>0,   β_j=V_j/P_j,   D_j=max_{x∈K_j}|x|.

Define d_j=c_V(K_j), Δ_j=|d_j|>0 tending to zero, S_j=gauge_{K_j}(-d_j), and y_j=-d_j/S_j. Suppose y_j→y_0 lies in the relative interior of a face F_0 of dimension k and, for all large j, y_j lies in the relative interior of the corresponding k-face F_j with the same incident facets. Denote by I the list of facets containing F_j and let

    L=linear span(F_0-F_0),  N=L^⊥,  m=n-k,
    T={t∈N : ν_i·t≤0 for every i∈I},
    T_i=T∩ν_i^⊥,  s=1/|y_0|.

The space L is fixed for this family, since it is the intersection of the hyperplanes orthogonal to the active normals. The cone T is full-dimensional and pointed in N; each T_i is its facet of dimension m-1.

Write Λ_j for the full nonnegative convex-test ratio supremum and Λ_aff,j=β_j(1+S_j). If k=n-1, then for all sufficiently large j,

    Λ_j=Λ_aff,j.

If 0≤k≤n-2, put p=m≥2 and ε_j=Δ_j^(1/(p-1)). Define the compact normal slice and its interior sector

    C={v∈N : v·y_0=1, v·t≤0 for all t∈T},
    C_str={v∈C : v·t<0 for all nonzero t∈T}.

For v∈C_str and η∈L define

    A(v)=Σ_{i∈I} ∫_{T_i}(1+v·t)_+ dH^{m-1}(t),
    B(η)=∫_{F_0}(1+η·(x-y_0))_+^m dH^k(x).

For k=0 the face integral is 1 and L={0}. There are unique minimizers v_*∈C_str and η_*∈L; write Q=A(v_*)B(η_*)>0. Then

    Λ_j=Λ_aff,j+C_* Δ_j^(p/(p-1))+o(Δ_j^(p/(p-1))),
    C_* = β_0 max_{z≥0} [s z-(Q/P_0)z^p]
        = β_0(p-1)p^(-p/(p-1))s^(p/(p-1))(P_0/Q)^(1/(p-1)).

Thus the exponent depends on the codimension of the contact face: at vertices it is n/(n-1), at codimension-two faces it is 2, and at facets an exact affine phase replaces the asymptotic.

The result also characterizes all near-optimal tests. For normalized continuous f_j≥0 convex with ∫f_j≥Λ_j-o(ε_j^p), choose ANY affine support ℓ_j=a_j(1-v_j·x) at 0 (a_j>0 for large j). Set δ_j=v_j·y_j-1. Then

    δ_j>0,  δ_j/ε_j→(s P_0/(p Q))^(1/(p-1)),
    (v_j)_N→v_*,  (v_j)_L/δ_j→η_*,
    ∫∂[f_j-(ℓ_j)_+]=o(ε_j^p),
    ∫K[f_j-(ℓ_j)_+]=o(ε_j^p).

No exact finite-mismatch hinge sufficiency is claimed for n≥3. The hypothesis that the contact points stay in the interior of a single face is important; approaches to its relative boundary can have transition regimes not covered here.

## 2. Cone and face minimizers

The set C is the face of K_0's polar exposed by y_0: any such supporting v lies in the positive hull of the incident normals, hence in N, and conversely this hull with v·y_0=1 consists of supports. It is compact since K_0 contains an origin-centered ball. Its relative interior C_str is nonempty; use a strictly positive combination of all active normals and normalize its value at y_0. For v∈C_str we have v·t≤-c(v)|t| on T by compactness of the unit section. Thus A is finite. Integrating radially in each T_i of dimension d=m-1 gives

    A(v)=1/[d(d+1)] Σ_i ∫_{T_i∩S_N} (-v·θ)^(-d) dH^{d-1}(θ).

This shows continuity and strict convexity in v: the integrand is strictly convex in its positive denominator, and for distinct v,v' their difference is nonzero on a positive-measure portion of some facet sphere. Indeed the union of facets of a pointed full-dimensional cone of dimension m≥2 spans N, so one such facet cannot be contained in the orthogonal hyperplane of the difference.

As v approaches the boundary of C_str, a limit v_0 satisfies v_0·r=0 for some nonzero r∈T. Since v_0≠0 and T is full-dimensional, r lies in a facet T_i. Choose a bounded positive (m-1)-dimensional measure patch inside T_i on which v_0·t≥-1/4 (by scaling any interior patch towards zero). Its sufficiently separated translates along r remain in T_i and have the same dot product with v_0. Therefore ∫_{T_i}(1+v_0·t)_+=∞. Fatou on the nonnegative integrands proves A→∞ along every approaching sequence. Compactness gives a unique interior minimizer v_*.

B is continuous, coercive and strictly convex on L for k>0. Since y_0 is relatively interior, a fixed small ball in L about 0 lies in F_0-y_0. On a positive-measure cap of this ball η·z≥c|η|, giving coercivity. For distinct η,η', the two affine profiles are both positive on some small ball at 0 and differ off a hyperplane, giving strict convexity of the integral of the positive part to power m>1. Hence a unique η_* exists. B>0 since the profile is 1 at the interior point. When y_0 is the relative centroid of F_0, Jensen gives η_*=0 and B=H^k(F_0). In general the minimizing η satisfies the vector equation

    ∫_{F_0}(1+η·(x-y_0))_+^{m-1}(x-y_0)dH^k(x)=0.

For algebraic input polytopes and y_0, both minimizations are algebraic in the following precise sense. Triangulate each pointed facet cone T_i into simplicial cones with algebraic generators t_1,…,t_d. Its contribution to A is

    sqrt(det Gram(t_1,…,t_d)) / [(d+1)! ∏_l(-v·t_l)],

by the change to nonnegative coefficients and integration over a simplex. For B, clip F_0 by the affine sign inequality and triangulate the clipped polytope; on finitely many combinatorial sign strata the vertices are rational functions of η with algebraic coefficients, and polynomial integration on its simplices gives a semialgebraic function. Unique minimizers of these semialgebraic functions over semialgebraic domains are algebraic points, by real closed field quantifier elimination. This is a finite-dimensional computable characterization, not an efficiency assertion.

## 3. Exact polyhedral cap integral

Take bounded v_j with δ_j=v_j·y_j-1>0 tending to zero, (v_j)_N→v∈C_str, (v_j)_L/δ_j→η, and a_j>0. Then for g_j^0(x)=a_j(v_j·x-1)_+,

    ∫∂ g_j^0 / (a_j δ_j^m) → A(v)B(η),
    ∫K g_j^0 = O(a_j δ_j^(m+1)).

To prove this, use orthogonal coordinates x=y_j+z+t with z∈L,t∈N. For every x∈K_j, active constraints force t∈T, and the hinge height is

    v_j·x-1=δ_j+(v_j)_L·z+(v_j)_N·t.

Since v∈C_str and z is bounded, positivity forces |t|=O(δ_j), and the height is O(δ_j). The volume integral bound follows by the product coordinate volume estimate O(δ_j^m) for this region.

For any facet i∈I, its hyperplane contains the translated L and t belongs to T_i. Surface measure in these orthogonal coordinates is the product dz dH^{m-1}(t). Rescale t=δ_j w. At almost every z in F_0-y_0 the inactive constraints have strict slack, so for any fixed w∈T_i the point eventually belongs to the facet. At z outside F_0-y_0 the limiting constraints exclude it. The relative boundary of F_0 has measure zero in L; for k=0 use the point measure convention and all inactive constraints are strictly slack. Thus the rescaled integral tends by dominated convergence (bounded z,w) to

    ∫_{F_0} ∫_{T_i} (1+η·(x-y_0)+v·w)_+ dw dx.

If H=1+η·(x-y_0)>0, homogeneity of T_i gives the inner integral H^m∫_{T_i}(1+v·w)_+ dw; if H≤0 the integral is zero. Summing the active facets gives A(v)B(η).

An inactive facet with nonzero L-normal component has its hyperplane equation solve for one of the k tangential coordinates. In the region |t|≤Cδ_j, bounded other tangential coordinates, its surface area is O(δ_j^m), by the constant graph Jacobian. Its hinge integral is O(a_jδ_j^(m+1)). An inactive facet whose normal is orthogonal to L has strictly positive slack at y_0 and cannot meet this region for large j. For k=0 this handles every inactive facet. This proves the claimed total limit. It also shows the boundary support of g_j^0 shrinks to F_0, under the radial parametrization.

## 4. Lower bound

Given v∈C_str, η∈L, and δ=zε_j>0 with fixed z, define v_j^0=v/(v·y_j) (normalization is valid for large j, since v·y_j→1) and

    v_j=v_j^0+δ[η+(1-η·y_j)v_j^0].

Then v_j·y_j=1+δ, (v_j)_N→v, and (v_j)_L/δ=η. The hinge f_j=(1-v_j·x)_+ has affine part of surface integral P_j and volume integral V_j[1+S_j(1+δ)], because d_j=-S_j y_j. Its ratio minus Λ_aff,j is

    [V_j S_j δ + ∫K g_j^0 - Λ_aff,j ∫∂g_j^0]/[P_j+∫∂g_j^0].

Use section 3 and S_j/Δ_j=1/|y_j|→s. Divide by ε_j^m to get limit β_0[s z-(A(v)B(η)/P_0)z^m]. Choosing the two minimizers and optimal z gives the strictly positive lower bound C_*.

## 5. Upper bound: all convex tests, including moving normal-cone directions

Let f_j be the normalized near-optimizers in section 1. The lower bound forces their gaps to be at least c ε_j^m for large j. Take any supporting affine function ℓ_j=a_j-w_j·x at 0, g_j=f_j-ℓ_j≥0, g_j(0)=0, G_j=∫∂g_j=1-P_j a_j. Suppress j. The slopes w are uniformly bounded: radial integration of f(tx)≤(1-t)a+t f(x) and aP≤1 gives ∫K f≤D/n, then Jensen on interior balls and convexity bounds every support slope at zero. Put b=w·y-a. Exact affine subtraction gives

    ∫K f-Λ_aff = V S b + ∫K g - Λ_aff G
               ≤ V S b - γ G,                          (1)

using the radial remainder bound ∫g≤D G/(n+1). Positivity implies b>0.

Here is a uniform local lower bound for G, without assuming the normal-cone direction is yet interior. Since y_j remains in a compact relative-interior portion of F_j, there is a fixed small L-ball about 0 and N-ball about 0 on whose product all inactive constraints are slack; in this product the body is exactly the active cone constraints t∈T. At k=0 use a point in the L-factor. Set q=b+|w_L| (bounded uniformly). In a fixed-size positive-measure portion of the L-ball one has w_L·z≥c|w_L|, with z=0 when k=0. Choose any active facet cone T_i and restrict |t|≤c' q, with c' fixed sufficiently small using bounded slopes and q. This stays in the above product and gives

    w·(y+z+t)-a=b+w_L·z+w_N·t ≥ c'' q.

Since g≥(w·x-a)_+, integrating this region of the active facet yields G≥c_1 q^m with a uniform positive c_1. From (1) and S=O(Δ), it follows that

    b=O(ε_j),  |w_L|=O(ε_j),  G=O(ε_j^m),  a_j→1/P_0.

Moreover (1) and the strictly positive lower bound force b≥c_2 ε_j. For large j take v_j=w_j/a_j, δ_j=b_j/a_j, so δ_j is comparable to ε_j and η_j=(v_j)_L/δ_j is bounded. Extract subsequences with δ_j/ε_j→z>0, η_j→η, v_j→v. The limiting positive-part mandatory cap has boundary mass zero (use continuous affine coefficients and radial surface Jacobian convergence), implying v·x≤1 throughout K_0. Since v·y_0=1, v∈C.

We must exclude v on the boundary of C_str. Use the same fixed small L-ball around the contact point, choosing it smaller so that 1+η_j·z'≥1/2 there. On an active facet use t=δ_j w'. For any bounded w'∈T_i, the local product constraint is satisfied for large j. Therefore G/(a_j δ_j^m), which is bounded, dominates the integrals of (1+η_j·z'+(v_j)_N·w')_+ over the L-ball times every fixed truncation of T_i. If v is a boundary direction, pick a ray r with v·r=0 in a facet as in section 2. There are arbitrarily many disjoint translates along r of a bounded patch where v·w'≥-1/4, so the limiting integral over T_i is infinite. Fatou or successively enlarging fixed truncations contradicts boundedness. Thus v∈C_str, and section 3 applies.

The concentration lemma of the smooth manuscript remains valid for these polytope families, with "uniform surface Jacobian convergence" replaced by a.e. convergence and uniform boundedness. To see the latter, ρ_j(θ)=min_{ν_i·θ>0} h_{i,j}/(ν_i·θ). Almost every θ has a unique active facet at the limiting radial point (the exceptional directions hit lower-dimensional faces, a null set). The active index is eventually unchanged there. On that patch the surface Jacobian is ρ_j^(n-1)/(θ·ν_i), and is bounded by D^n/r using common inball r and outer ball D. Dominated convergence suffices in the measure domination step of the lemma; interior local convex compactness and the radial collar estimate are unchanged. More generally, if the limiting boundary measure has mass at least M on a surface-null closed set F, its radial-trace part has mass at most total mass minus M. This follows by restriction to the complement of F of the measure inequality μ≥h^tr σ.

Extract further so G_j/ε_j^m→Gbar. For h_j=g_j/ε_j^m, its mandatory lower bound g_j^0=a_j(v_j·x-1)_+ has scaled boundary mass tending to

    M=A(v)B(η) z^m/P_0

and concentrates on F_0, a surface-null set because k≤n-2. The concentration lemma gives lim ∫K g_j/ε_j^m≤D_0/(n+1)(Gbar-M). Divide the exact identity in (1) by ε_j^m to obtain

    limsup (∫K f_j-Λ_aff,j)/ε_j^m
      ≤ β_0 s z - β_0 M - γ_0(Gbar-M)
      ≤ β_0 [s z-(Q/P_0)z^m] ≤ C_*.

This matches section 4 and proves the full asymptotic. Equality for every subsequential limit of near-optimal tests forces Gbar=M, zero scaled interior remainder, unique v_*,η_* (section 2), and unique optimal z. The boundary and interior L¹ hinge conclusions follow from f-(ℓ)_+=g-g^0≥0. This proof includes non-simple vertices and all positive-dimensional contact faces of codimension at least two.

## 6. Facet case

If F_j is a facet and y_j stays in its relative interior, take a fixed-radius (n-1)-ball on F_j centered at y_j. The mass VS_j tends to zero. A uniform measure λ_j on this disk with mass VS_j has centroid y_j and density ≤γ_0/2 for all sufficiently large j. Let ν_j=Λ_aff,j σ_j-λ_j. Its mass is V_j, and its moment is -V_j S_j y_j=V_j d_j. Moreover its density is ≥Λ_aff,j-γ_0/2>D_j/(n+1) for large j. For any nonnegative convex f=ℓ+g with support ℓ at 0, g≥0 and g(0)=0, the affine moments match; the radial estimate gives ∫K g≤D_j/(n+1)∫∂g≤∫g dν_j. Therefore ν_j dominates volume in convex order and has density ≤Λ_aff,j. The capacity dual gives exact equality (and the martingale realization follows by the established exact convex-order construction). This also gives an explicit density-removal witness, not merely a limiting result.

## 7. A rational octagon with genuine vertex regime

In dimension 2 take the centrally symmetric octagon with clockwise vertices

    (0,1), (3/4,3/4), (1,0), (3/4,-3/4),
    (0,-1), (-3/4,-3/4), (-1,0), (-3/4,3/4).

Perturb just the two top supporting lines, translating them vertically by t, leaving all other facet lines fixed. The first two vertices become (0,1+t) and (a,b), the last becomes (-a,b), with a=3/4-3t/8, b=3/4+9t/8. For small |t| the combinatorics is unchanged. Horizontal reflection forces centroids onto the vertical axis. Polygon shoelace and edge-midpoint integration give the following exact formulas (the moments refer to the vertical coordinate):

    V_t=-3(t²-4t-8)/8,
    M_V,t=-t(17t²-30t-84)/64,
    P_t=sqrt(10)(t+4)/2,
    M_S,t=sqrt(10)t(5t+28)/32,
    d_t=M_V,t/V_t-M_S,t/P_t
       = t²(19t²+52t+48)/[48(t+4)(t²-4t-8)]
       = -t²/32+O(t³).

At t=0, V=3,P=2sqrt(10),D=3sqrt(2)/4, so β=3/(2sqrt(10))>D/3. Recenter at the surface centroid. For small nonzero t, d_t<0, so y_t is the top vertex. Its limiting y=(0,1), s=1, k=0,m=2. The two downward edge rays have unit directions (±3,-1)/sqrt(10). For v=(v_x,1), |v_x|<1/3,

    A(v)=sqrt(10)/2 [1/(1-3v_x)+1/(1+3v_x)]
        = sqrt(10)/(1-9v_x²).

Thus v_*=(0,1), Q=sqrt(10), and C_*=3/(4sqrt(10)). The exact expansion over all convex tests along this explicit shape family is

    Λ(K_t)-Λ_aff(K_t) = 3 t^4/(4096 sqrt(10))+o(t^4).

In dimension 2 hinge sufficiency was already established separately; this example demonstrates the new vertex exponent and coefficient, not a new proof of general planar hinge reduction.

## 8. Scope and evidence

The proof is analytic and uses only the established capacity dual, elementary convex radial integration, compactness and cone geometry. It is not a full Lean formalization. The accompanying rational checker verifies the exact octagon area/moment algebra and scalar cone coefficient; the main general theorem does not depend on finite sampling. No review or priority certification is claimed. Next substantive problems: face-transition regimes when a contact point approaches the relative boundary on the overshoot scale, and global exact structure away from infinitesimal mismatch.
