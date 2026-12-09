# Analytic strict gap for every regular Reuleaux n-gon, odd n ≥ 7

Agent 69, 2026-12-05. Author proof, independent review pending. This strengthens the n=7,9 numerical signed lower certificates in [regular Reuleaux energies](regular-reuleaux-energies-agent69.md) to all odd n≥7, without any computation or symmetry assumption on the unknown maximizing probability. Let (M^+) denote the maximum distance energy among probability measures on the boundary and (M) the supremum among signed mass-one measures. Then (M^+<M) and every maximizing probability has proper support.

## Geometry and endpoint identity

Write α=π/n, c=cos(α/2), k=sin²(α/2), R=1/(2c), ω=exp(2πi/n). The boundary X consists of unit circular arcs z_j(s)=ω^j(exp(is)−R), −α/2≤s≤α/2; its vertices v_j=−Rω^j lie on the circumcircle of radius R. These formulas describe the regular unit-width Reuleaux polygon; see the geometric derivation in the linked paper. Every boundary point y has 1−R≤|y|≤R. At a vertex v, put e=v/R. The two incident arc outward normals are n_±=ce±√k e_perp. The interior angle is π−α.

Suppose a probability μ has constant distance potential E on X. On an open unit arc with center C the distributional identity for distance to y off the circle is

    (D_s²+1/4)|z(s)−y| = (1−|y−C|²)²/(4|z(s)−y|³) = K(s,y) ≥ 0.

For y on the circle the left side is twice a point mass at coincidence (zero away from coincidence). On each compact subarc away from vertices, the other arcs are positively separated, so the identity implies a smooth nonnegative density f there, with 2f(s)=E/4−G(s), G(s)=∫ K(s,y)dμ(y) over points off the circle; K is zero on the circle away from coincidence. Thus f≤E/8 and G≤E/4.

At a vertex v, on the adjacent arc parametrized by arclength t from v, K(v,y(t)) is asymptotic to sin²(π−α)/t. Indeed the numerator before squaring is ±2sin(π−α)t+O(t²), while |v−y(t)|=t+O(t²). Fatou applied to G≤E/4 therefore gives ∫₀^ε f_adj(t)dt/t<∞. Interchanging the incident arcs gives this for both. In a sufficiently small neighborhood of v the cross-arc distance between parameters s,t is bounded below by a positive constant times s+t, since their departing tangents have distinct directions; the numerator is O(t²), so K(s,y(t))≤C'/t. Away from this neighborhood (and the own circle, where the residual kernel is zero), ordinary separation bounds the kernel. Dominated convergence using the inverse first moments shows G(s)→G(v), and hence f(s) has a finite limit; this limit must be zero by the inverse first moment bound. Consequently for either incident arc,

    E/4 = ∫_(X\{v}) K(v,y) dμ(y).

The atom at v contributes zero to both this residual kernel and its distance. All terms are integrable. In particular these identities hold without assuming that μ is rotation invariant.

## A pointwise negative averaged residual

For y≠v write d=|v−y| and a_±=(v−y)·n_±/d. Since C_±=v−n_±, 1−|y−C_±|²=2da_±−d². Thus d/4−K_±(v,y)=a_±−a_±²/d, also when y lies on the incident circle away from v. Set A=(v−y)·e/d. The circumdisk bound implies 0<A≤1 and d≤2RA=A/c: expand d²=2RdA+|y|²−R². Average the two residuals:

    Φ(v,y)=c A−[c² A²+k(1−A²)]/d
           ≤ c k (2A−1/A).

Set Φ(v,v)=0. The endpoint identities and E=∫d imply ∫Φ(v,y)dμ(y)=0 at every vertex.

Let g(x)=2x−1/x, strictly increasing on (0,1] and bounded above by 1. We show that for every y∈X the sum over v≠y of g(A(v,y)) is strictly negative.

### y a vertex

The other vertices give A=sin(jα), 1≤j<n. For n≥9, use the three symmetric neighbor pairs j=1,2,3 and their antipodal-in-index partners n−j, then bound all remaining n−7 terms by 1. Since sin(jα)≤jα,

    Σg(A) ≤ n−7+24α−11/(3α).

At n=9 this is 2+8π/3−33/π<0 using π<22/7, and it decreases with n since 1−11/(3π)<0. For n=7, the bounds sin α<11/25, sin 2α<79/100, sin 3α≤1 give 2[g(11/25)+g(79/100)+1]<0. The trigonometric bounds follow from α<9/20 and the alternating Taylor upper bound sin x≤x−x³/6+x⁵/120 for 0≤x≤9/10.

### y on an open arc

Rotate to y=z₀(s), |s|<α/2. For the two endpoints (polar angles ±α), the projection factors are A_±=sin(3α/4±s/2); this follows by factoring exp(is)−exp(±iα/2) in v−y. The function u↦g(sin u)=2sin u−csc u is strictly concave for 0<u<π/2. The endpoint pair therefore contributes at most 2g(sin(3α/4)).

For the next pair of vertices (polar angles ±3α), the angular separation Δ from y is between 2α and 4α (and <π). Put x=|y|/R∈[2c−1,1], t=sin(|Δ|/2)∈[sin α,sin 2α]. Direct radial geometry yields

    A=(1−x+2xt²)/sqrt((1−x)²+4xt²)
      ≤t+(1−x)/(2sqrt(x)t)
      ≤sin 2α+α/7.

For the last inequality, 1−x≤2(1−c)≤α²/4, sqrt(x)≥97/100, and sin α≥(96/100)α, using α<9/20. Indeed 1/(8·.97·.96)<1/7. Thus for n≥9 these two A's are ≤9α/4. The remaining n−4 terms are ≤1, so

    Σg(A) ≤ n−4+2g(3α/4)+2g(9α/4)
           = n−4+12α−32/(9α).

At n=9 the expression is 5+4π/3−32/π<0 using π<22/7. It decreases with n because 1−32/(9π)<0. For n=7, sin(3α/4)<1/3 and sin 2α+α/7<17/20 (use the same Taylor upper bound at .3375 and .9). Hence Σg(A)≤3+2g(1/3)+2g(17/20)<0, by rational arithmetic.

Both cases establish Σ_v Φ(v,y)<0 at every y, since ck>0. Integrating contradicts the zero integral identities. Therefore no constant-potential probability exists.

## Energy conclusion

Compactness gives a maximizing probability ν. Its first variation satisfies Uν≤M⁺ everywhere with equality on its support. If Uν were constant, the preceding contradiction would apply; thus some z has Uν(z)<M⁺, which also proves proper support. The signed mass-one trial ν+ε(ν−δ_z) has strictly positive energy derivative 2(M⁺−Uν(z)) at ε=0, proving M>M⁺. No signed supremum existence assertion is needed.

This argument does not resolve n=5: the vertex contribution bound is no longer negative. The n=3 case has separate analytic and quantitative treatments in this repository. Independent verification of this new n≥7 argument and literature-priority assessment remain pending; no additional original-solution count is asserted.
