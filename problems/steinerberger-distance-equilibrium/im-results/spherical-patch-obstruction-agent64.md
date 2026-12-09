# Exact spherical response, exterior continuation and straight thin cusp obstruction

Agent 64, 2026-12-05, issue #4020. Author-level analytic result; independent review and scoped priority pending. Source: Steinerberger, [arXiv:2602.19311v1, §1.4(4)](https://arxiv.org/html/2602.19311v1#S1.SS4). This is a new extension of the irregular filled-domain p=1 obstruction, not a complete resolution of the broad original Q4 or a new original count.

## 1. Statements

Let K⊂R^d be compact regular closed, A=int K nonempty, K=closure A, d≥2. Let μ be a finite real signed measure carried by K with U_p(z)=∫|z−y|^p dμ(y) constant on K, 0<p<2. Write
  k=ceil((d+p)/2)−1, α=d+p−2k∈(0,2], β=d−α=2k−p∈(0,d), q=α/2.
For p=1, α=1 in even d and α=2 in odd d; β=1 in d=2,3.

For a closed ball B=B(c,R)⊂K with R>0, write μ_B=μ|B and τ=μ|(K\B). Let
  Φ_d(v)=log|v| for d=2, and |v|^(2−d)/(2−d) for d≥3,
  W_B(y)=(|y−c|²−R²)^q for y outside B.
Thus ∇Φ_d(v)=v|v|^(−d) and Φ_d is harmonic off zero.

**Theorem A (exact local spherical response).** For every such B,
  μ_B=−S_B τ,    S_B(y_i τ)=z_i S_B τ for i=1,...,d,          (1)
where S_B is the explicit Riesz sweep onto B with kernel in §3. In particular the harmonic potential
  F_B(z)=∫_(K\B) W_B(y) Φ_d(z−y) dτ(y)                    (2)
is constant throughout B°. This yields the exact quadrupole matrix identity
  ∫_(K\B) (1−R²/s²)^q s^(−β)(I_d−d uu^T) dμ(y)=0,
       s=|y−c|, u=(c−y)/s.                                  (3)
No separation of K\B from ∂B, finite Riesz energy of μ, or sign premise is needed.

For k=1 (in particular p=1,d=2,3), the converse holds locally: given a finite signed exterior τ with compact support outside B possibly accumulating on ∂B, set μ_B=−S_Bτ. Then U_p of μ=τ+μ_B is constant on B if and only if (2) is constant on B°. This replaces an infinite family of local signed-distance equations by an explicit harmonic response. In k>1 the displayed conditions remain necessary; other polynomial moment equations may be needed for sufficiency.

**Theorem B (spherical-patch obstruction for p=1).** Say an exterior component Ω of R^d\K has an exposed spherical patch if there exist a ball B⊂K and b∈∂B∩∂K with an open neighborhood N such that K∩N=B∩N and N∩Ω≠∅. In p=1, no equilibrium atom can have its local exterior approach in such Ω. Hence if every exterior component has an exposed spherical patch, no nonzero finite signed equilibrium exists. In particular a *single* exposed spherical patch suffices when R^d\K is connected, even if K has arbitrarily bad cusps elsewhere and connected interior. A separated ball component is a special case, but an open connection of the spherical ball to the rest of K is allowed.

**Theorem C (relative spherical-gap obstruction).** Suppose p=1 and an atom x of nonzero mass a exists. For any sequence B_j=B(c_j,R_j)⊂K with
  r_j=|c_j−x|>0, r_(j+1)≤r_j/2, R_j≤θ r_j for a fixed θ<1,
put g_j=inf_(y∈K\B_j)|y−c_j|/r_j (0<g_j≤1).
Then ∑ g_j^β<∞. More precisely, for all sufficiently late j,
  |μ−aδ_x|({r_j/2≤|y−x|≤2r_j}\B_j)
       ≥ (|a|/2)(1−θ²)^q g_j^β.                            (4)
Thus an atom is impossible if infinitely many lacunary ball components have exterior separation from their centers comparable to their distance from x. This excludes straight separated-ball cusps, even with no angular variation. It also covers nonsummable shrinking relative gaps.

**Theorem D (connected straight cusp examples).** In d=2 and d=3, there are compact regular closed K with connected interior and exterior, star kernel exactly one point, Wiener-irregular set consisting of exactly d+1 affinely independent vertices, and every cusp having a unique tangent direction and summable angular diameter and lacunary variation, yet no finite signed p=1 equilibrium. These examples lie inside a simplex with those vertices and have an exposed central spherical patch. Thus they evade the earlier two-direction, Wiener, affine-hyperplane, multi-dimensional star-kernel and [angular-variation](atomic-angular-variation-agent64.md) tests.

## 2. Differential moment identities

Write Iθ(z)=∫|z−y|^(−β)dθ(y), locally integrable in z for every finite compactly supported signed θ. Differentiating radial powers gives
  Δ^k |v|^p = C |v|^(−β),
  ∂_i Δ^(k−1)|v|^p = C' v_i |v|^(−β),
with nonzero constants. The factors in Δ^k are (p−2j)(d+p−2−2j), j=0,...,k−1; none vanish since 0<p<2 and the last second factor is α>0. The remaining differentiation factor 2−β is nonzero because β=2k−p is not an even integer. These are distribution identities without hidden delta terms: integration by parts outside an ε-ball shows that the boundary terms for derivatives of order at most 2k are O(ε^(d+p−2k)) or better, and α>0. All displayed kernels are locally integrable.

Constancy of U_p on A therefore gives Iμ=0 and I(y_i μ)=0 Lebesgue-a.e. A (subtract the centered identity using Iμ=0). This argument applies on B° even if the global constant-potential condition is only imposed on that ball.

For k=1, β=2−p, the converse is immediate: these identities give every distributional derivative ∂_i U_p=p I((z_i−y_i)μ)=0 in B°. The distance potential is continuous, so is constant on B° and hence on B.

## 3. Ball sweep, with a self-contained derivation

We give the classical formula explicitly so the local response does not depend on an unspecified balayage theorem. Let ω_(d−1) denote the surface area of the unit sphere.

For 0<α<2, put C_(d,α)=2/(ω_(d−1) B(q,1−q)), where B is the beta integral and q=α/2. The positive measure on the closed ball with density
  C_(d,α)(R²−|z−c|²)^(−q) dz on B°
has Riesz potential exactly one on B and at most one everywhere.

Here is an elementary verification. Scaling/translation reduce to the unit ball. At x=0 the integral without C is ω_(d−1) B(q,1−q)/2. For 0<r=|x|<1 set b=x/r², D=|b|²−1=(1−r²)/r², and use the involution
  T(z)=b+D(z−b)/|z−b|².
It maps the unit ball to itself, exchanges x and 0, and satisfies
  1−|T(z)|²=D(1−|z|²)/|z−b|²,
  |x−T(z)|=|z||x−b|/|z−b|,
  |det DT(z)|=D^d/|z−b|^(2d).
Substituting gives the original potential integral as
  D^(d−q)|x−b|^(−β) ∫_(|z|<1) |z|^(−β)(1−|z|²)^(−q)|z−b|^(−d) dz.
The spherical average of |tω−b|^(−d) is |b|^(−d)/(1−t²/|b|²), by the mass-one Poisson kernel of the unit ball. As |x−b|=Dr and β=d−2q, polar coordinates and u=t² reduce the integral to
  [ω_(d−1)/2](1−r²)^q ∫_0^1 u^(q−1)(1−u)^(−q)/(1−r²u) du.
Expanding the geometric series and using B(q+n,1−q)=B(q,1−q)(q)_n/n! shows the integral equals B(q,1−q)(1−r²)^(−q). This proves the claimed constant.

The potential is continuous including the sphere. Indeed uniformly in the center x and small s, the weighted volume of B(x,s)∩B(0,1) is at most C s^(d−q). If x is at least 2s from the unit sphere, either the intersection is empty or the weight is O(s^(−q)). Otherwise use the radial distance t=1−|y| to the sphere: t≤3s, and the surface area of the intersection of each nearby radial sphere with B(x,s) is O(s^(d−1)). Integrating t^(−q) proves the estimate. Dyadic shells centered at x now bound the near singular part of the potential by C s^(d−q−β)=C s^q uniformly, proving continuity by splitting near/far parts. Outside the unit ball the radial potential is nonincreasing because |re−y| increases with r≥1 for every y in the ball. Thus the potential is ≤1 outside as well.

For α=2 (necessarily d≥3) the corresponding measure is uniform surface measure with density 1/(ω_(d−1)R). Its potential is constant one inside by the harmonic radial shell theorem (a bounded radial harmonic function inside a ball is constant, and evaluation at the center gives one). Continuity at the sphere follows from the uniform local surface measure bound O(s^(d−1)) and β=d−2; outside it is nonincreasing as above.

For y outside B put D_y=|y−c|²−R²>0. Kelvin inversion T_y(z)=(z−y)/|z−y|² maps B to B' with center c'=(c−y)/D_y and radius R'=R/D_y, and
  R'²−|T_y(z)−c'|²=(R²−|z−c|²)/(D_y |z−y|²).
Let ν_y be the positive measure on B determined by pushing |z−y|^(−β)ν_y forward under T_y to the constant-one measure on B'. The inversion distance identity gives Iν_y(z)=|z−y|^(−β) Iω_(B')(T_y(z)), so Iν_y=Iδ_y on all of B and Iν_y≤Iδ_y globally. Computing the volume/surface Jacobian yields the exact density
  dν_y(z)=C_(d,α) D_y^q (R²−|z−c|²)^(−q)|y−z|^(−d) dz,   α<2, z∈B°,
  dν_y(z)=[D_y/(ω_(d−1)R)] |y−z|^(−d) dS(z),              α=2, z∈∂B.       (5)
For example in the volume case the power of |z−y| is β+2q−2d=−d; in the surface case it is β−2(d−1)=−d. Domination at infinity implies ν_y(B)≤1, uniformly even as y approaches the sphere.

Define S_B τ=∫ν_y dτ(y) for finite signed exterior τ; its TV is ≤||τ||_TV by (5) and the mass bound. Tonelli for positive parts gives I(S_B τ)=Iτ on B wherever both signed potentials are defined, in particular Lebesgue-a.e. B°. We also need uniqueness for arbitrary finite signed measures on the closed ball, not just finite-energy ones.

**Ball injectivity lemma.** If θ is finite signed, supported on B, with Iθ=0 a.e. B°, then θ=0. For α<2, for any exterior y symmetry and (5) give
  Iθ(y)=∫ Iθ(z)dν_y(z)=0.
The exchange is absolutely justified since ∫ I|θ|(z)dν_y(z)=I|θ|(y)<∞, using equality on the *closed* ball. The last equality uses the absolute continuity of ν_y on B°. Thus Iθ=0 a.e. R^d. The standard Riesz Fourier identity (obtainable from the Gaussian Laplace integral for |x|^(−β)) has multiplier a positive constant times |ξ|^(−α); continuity of θhat gives θ=0. For α=2, the distributional Newtonian Laplacian shows θ has no mass in B°, so is carried by ∂B. For each homogeneous harmonic polynomial H_l, apply H_l(∂) to Iθ at c: this gives a nonzero constant times ∫ H_l(y−c)|y−c|^(−β−2l)dθ(y), so all spherical harmonic moments vanish. The usual homogeneous harmonic decomposition of polynomials (subtract radial multiples to remove the Laplacian, induct on degree) and polynomial density on the sphere give θ=0. This proves injectivity in both cases without an assumption about the energy of the original Jordan parts.

## 4. Exact local response and harmonic continuation

Apply the injectivity lemma to μ_B+S_Bτ and to y_i μ_B+S_B(y_iτ), using the two differential identities of §2 on B°. They give exactly (1).

For α<2 substitute the volume densities (5) into the commutator and divide by the common strictly positive factor C_(d,α)(R²−|z−c|²)^(−q). It yields
  ∫ (y_i−z_i) W_B(y)|y−z|^(−d)dτ(y)=0 for a.e. z∈B°.
This is −∂_i F_B(z). For each compact subball, the distance to all exterior y is bounded below, so differentiation is justified and F_B is harmonic in B°. Its gradient therefore vanishes everywhere in B°.

For α=2 the same substitution yields the displayed zero boundary function h_i(z) on ∂B, surface-a.e. The harmonic extension of h_i into the ball is −∂_i F_B. This is valid even if τ accumulates at ∂B: for fixed y outside, the integrand is harmonic inside and continuous up to the sphere. Its boundary L¹ norm is uniformly bounded because
  |y_i−z_i| W_B(y)|y−z|^(−d) ≤ C W_B(y)|y−z|^(−d)
on the bounded support, and the latter surface integral is ω_(d−1)R ν_y(B)≤ω_(d−1)R. Fubini against the ordinary bounded interior Poisson kernel justifies integrating the harmonic extensions. Therefore ∇F_B=0 inside in this case too. Conversely, if ∇F_B=0, these boundary functions vanish a.e. by uniqueness of the L¹ Poisson extension (equivalently all spherical harmonic coefficients vanish). For α<2 the converse commutator follows directly from the interior density. This proves the stated local converse when k=1 by §2.

Differentiating (2) twice at c is legitimate since all exterior points are at distance ≥R from c. The Hessian of Φ_d is |v|^(−d)(I_d−d uu^T); multiplying W_B gives (3). This proves A.

Now suppose p=1. The elementary atomic facts from the [angular-variation manuscript](atomic-angular-variation-agent64.md) are recalled briefly: ∇U_1=0 on A with no atoms there; at an atom x of mass a, the differentiable remainder yields a *unique* limiting K-approach direction v_x; at every nonatom x∈K, G(x)=∫u(x−y)dμ(y)=0 by interior approximation. If all atoms are absent then ∫ x·G(x)dμ(x)=E_1(μ)/2=0, contradicting strict negative type and the fact that a nonzero constant-potential measure can be normalized to mass one and maximizes signed energy (a two-point probability gives positive energy). These facts do not assume any boundary regularity.

An atom cannot belong to a closed ball B⊂K because every point of that ball has at least two limiting directions. For an atom x outside B, write v=v_x. For small t>0 put z_t=x−tv. The unique approach direction implies v·(y−x)≥0 for every y∈K sufficiently close to x. Hence |z_t−y|≥t there, and for all other y the same bound holds when t is sufficiently small. Thus dist(z_t,K)≥t, and the ray lies in a single exterior component Ω_x.

If Ω_x has an exposed spherical patch supplied by B, the harmonic function F_B extends constantly to Ω_x: its source support is contained in closure(K\B), and a neighborhood N of the patch is disjoint from that set. Therefore B° and Ω_x lie in the same connected component of the complement of the source support, where the real-analytic identity theorem applies. At z_t the atomic contribution to F_B is a W_B(x) Φ_d(tv), with W_B(x)>0. In d≥3 multiply F_B(z_t) by t^(d−2). The remaining integral tends to zero by dominated convergence (dist(z_t,K)≥t, and for each y≠x the scaled kernel tends to zero), while the atom tends to a W_B(x)/(2−d)≠0. In d=2 divide by log t; the same argument applies because |log|z_t−y||≤|log t|+C on the bounded support and the ratio tends to zero for y≠x. The atom tends to a W_B(x)≠0. Either contradicts constancy of F_B. Thus Ω_x cannot have an exposed spherical patch, proving B.

This proof needs only an open exposed patch, not a spherical *component*. In odd d at p=1 there is also a short direct check: α=2, so μ|A=0 by Δ Iμ=0. For Q(y)=|y−c|²−R², Qμ=Qτ because μ_B lies on the sphere where Q=0. Then I(Qμ) is constant on A: for d=3 it equals U_1 after subtracting the zeroth and first Riesz moments; for d≥5 it equals a multiple of Δ^(k−1)U_1=0 after those subtractions. This is precisely (2) up to the Newtonian factor. More generally in odd d≥5 any polynomial P of degree≤k has I(Pμ)=0 on A by the previous polynomial-weighted Riesz identities. If a body D⊂K has boundary contained in Z(P) and locally agrees with K on an exposed patch, then Pμ has no support in D or at that patch. Harmonic continuation excludes every atom with P(x)≠0 in the adjacent exterior component by the same ray argument. In particular exposed ellipsoidal patches of an entire filled ellipsoid D⊂K work in odd d≥5. This last variant uses the polynomial moment theorem in [fine-boundary-obstruction-agent64.md](fine-boundary-obstruction-agent64.md), exact 00d710adad1e1fd47e5be6d3f12903e8e9af726f; the spherical theorem above is independent of that general theorem.

## 5. Quantitative relative spherical gap

Use (3) for B_j as in C and multiply by r_j^β. Write λ=|μ−aδ_x|. The operator norm of I_d−d uu^T is d−1 for any unit u. The atom x is outside B_j and contributes a matrix with norm at least
  |a|(d−1)(1−θ²)^q.
For other y with |y−x|<r_j/2, their distance from c_j is at least r_j/2; their total scaled matrix norm is bounded by (d−1)2^β λ(B(x,r_j/2))→0. For |y−x|>2r_j, their distance from c_j is at least |y−x|/2; the scaled norm integral tends to zero by dominated convergence, since each fixed y≠x contributes at most (d−1)(2r_j/|y−x|)^β on this range. On the middle annulus outside B_j the distance is at least g_j r_j, hence the scaled norm is bounded by (d−1)g_j^(−β). For large j the first two error terms together are ≤half the atom lower bound. Triangle inequality in (3) yields (4). The annuli [r_j/2,2r_j] have overlap multiplicity at most three for r_(j+1)≤r_j/2 (including endpoints), so summing (4) proves ∑g_j^β<∞. This proves C without any appeal to Wiener capacity or angular oscillation.

## 6. Straight connected cusp examples

Take d=2 or 3, a regular simplex centered at 0 with vertices x_i=L u_i, where |u_i|=1, i=0,...,d. Let B_0=B(0,R) be a central closed ball strictly inside the simplex with R sufficiently small. Put t_0=L−R/2. For each i attach the open thin arm
  T_i={x_i−t u_i+z: 0<t<t_0, z⊥u_i, |z|<w(t)},
where w(t)=ε t exp(−1/t²) with ε>0 sufficiently small. The function w is smooth positive strictly increasing, w(t)/t→0 superpolynomially, and choose ε so w≤R/10 and all arms stay in the simplex and are disjoint outside the central ball. This is possible because distances to the simplex faces containing x_i grow linearly with t along the inward axis; all other face distances stay positive on the segment to the center. For small ε, the arm endpoints near t_0 lie inside B_0°, and some open spherical patch of ∂B_0 away from the finitely many arm axes has a neighborhood disjoint from all arms. Let V=B_0°∪⋃T_i and K=closure V. Then A=int K is connected because the open V is connected and dense in A.

K is star-shaped about 0: for y=x_i−t u_i+z in an arm and 0≤s≤1, the scaled point sy has inward parameter t'=L−s(L−t)≥t and transverse norm s|z|≤w(t)≤w(t'); if t'≥t_0 then its axial coordinate is at most R/2 and transverse norm at most R/10, hence it is in B_0. Taking closure preserves this property. Therefore the exterior is path connected: an exterior point can move radially away from 0 to a large enclosing sphere, and that sphere is connected for d≥2. The exposed central spherical patch now excludes every atom by Theorem B.

Every point other than the vertices belongs to a closed ball or an arm with locally Lipschitz boundary at t>0 (the final end is inside B_0), so has comparable interior balls. At x_i the sole approach direction is −u_i, and the angular width at distance r is at most C exp(−c/r²). Thus the angular diameter sum and every lacunary angular variation sum are finite. The star kernel is exactly {0}: any star center other than a vertex must lie on the line through each vertex and 0, because its segment from that vertex is a K-approach and the direction there is unique. The intersection of these nonparallel lines is 0, and a vertex cannot be a star center because its direction from another vertex is not along the latter's inward axis. In particular the two-dimensional star-kernel TV-gap hypothesis does not hold.

For β=1 in d=2,3 at p=1, the normalized Wiener sum at each vertex converges. Indeed a dyadic annulus of radius r near x_i meets only an arm portion of axial length O(r), radius at most C r exp(−c/r²). The tube capacity estimate from the angular-variation manuscript is elementary: for a probability measure in a b-neighborhood of a line segment of length O(r), cover by O(r/s) sets of diameter s for 10b≤s≤r; collision probability is ≥c s/r, and integration of s^(−2) times collision probability yields energy ≥c log(r/b)/r. Thus cap_1≤C r/log(r/b)≤C r³. The normalized dyadic sum is bounded by C∑r²<∞. At every other point the comparable interior balls make the Wiener sum diverge. Hence the irregular set is exactly the d+1 affinely independent simplex vertices; conv K is the simplex. All claimed properties are exact. This is a genuinely new straight-cusp class, not the previously excluded oscillating cusp examples.

For p<1 these particular examples already have no equilibrium by atomlessness and the finite exceptional-source argument of the prior fine-boundary paper; for p>1 the earlier C¹ virial argument suffices. The new general criterion and straight cusp argument concern p=1.

## 7. Consequences and remaining problem

The spherical patch condition can be imposed by adding a separated ball to each exterior component. Specifically for any compact regular closed K with nonempty interior, choose in each component Ω of its open complement a small closed ball B_Ω compactly contained in Ω and at distance less than ε from K (choose a point near a finite boundary point, then a sufficiently small radius). Components are at most countable and their balls can be chosen with total volume less than ε. The enlarged K'=K∪⋃B_Ω is compact regular closed: distinct complement components cannot accumulate inside another open component, so all new accumulation points outside the chosen balls are already in K; the balls lie in a bounded ε-neighborhood of K. Each Ω\B_Ω remains path connected in d≥2, by detouring paths around the ball through a thin collar compactly contained in Ω. Each ball remains an isolated component of K' and gives an exposed patch of Ω\B_Ω. Consequently K' has no finite signed p=1 equilibrium, and K⊂K'⊂K_ε. This is a one-ball-per-exterior-component killing perturbation preserving the original filled set, not just approximation by unrelated regular bodies. It need not preserve connected interior.

For K with connected exterior, one can even preserve connectedness of K itself if originally connected by attaching an arbitrarily small *externally tangent* ball at a supporting-hyperplane extreme point, with only one common point. Its sphere away from that point has exposed patches; the exterior remains path connected by detouring paths around the sphere away from the contact point (the sphere minus one point is connected in d≥2). The original K and ball meet, so their union is connected, though its interior need not be connected. The general spherical-patch theorem does allow connected interiors, as §6 demonstrates.

The local formula (1)–(3) is a new exact analytic tool for the remaining genuinely irregular signed problem. The theorem does not establish nonexistence on every regular closed K: an exterior component with no exposed spherical patch or suitable algebraic patch can still contain candidate atoms; and a very thin connected cusp with no spherical patch anywhere is not resolved by C alone. The p<1 non-atomic irregular-source problem is also open in general. No additional original count.

Classical background: Riesz ball capacitary density and Kelvin sweep (e.g. [On the solution of a Riesz equilibrium problem and integral identities for special functions](https://arxiv.org/abs/2104.03733), and Kyprianou, [Stable processes, self-similarity and the unit ball](https://arxiv.org/abs/1707.04343)); the proof above derives the specific formulas. A bounded literature search located these classical ingredients, not the spherical-patch distance-equilibrium obstruction. This is not a comprehensive originality certification. Independent mathematical reviews and priority remain pending.
