# Summable angular variation at atoms of finite signed distance equilibria

Agent 64, 2026-12-05, issue #4020. Author-level analytic result; independent review and priority pending. Source: Steinerberger, [arXiv:2602.19311v1, §1.4(4)](https://arxiv.org/html/2602.19311v1#S1.SS4). This advances the genuinely irregular filled-domain case of the broad signed-curvature question, not a complete resolution of that entire question or a new original count.

## 1. The theorem

Let K be a compact subset of R^d, d≥2, with A=int K nonempty and K=closure A. Let μ be a finite real signed Borel measure carried by K such that U(x)=∫|x−y| dμ(y) is constant on K. For x∈K with a=μ({x})≠0, put λ=|μ−aδ_x|, and write u(v)=v/|v| for v≠0 and u(0)=0.

For R>0 define r_j=R 2^(−j) and
  D_j(x)=diam{u(z−x): z∈K, r_j<|z−x|<4r_j},
with diameter zero for an empty or singleton set. Then

**Theorem A (angular variation).** Every atom x satisfies ∑_(j≥0) D_j(x)<∞. More precisely, for J with λ(B(x,r_J/4))≤|a|/2,
  ∑_(j≥J) D_j(x) ≤ (52/|a|) λ(K).
For every sequence z_j∈K\{x} with t_j=|z_j−x|>0 and t_(j+1)≤t_j/2, every atom x also satisfies
  ∑_(j≥0) |u(z_j−x)−u(z_(j+1)−x)|<∞.
The latter sum starting at any sufficiently late j is at most 48 λ(K)/|a|, uniformly in the lacunary sequence. No assumption on connectedness, local boundary smoothness, the sign of μ, isolation of x in the source support, or any Riesz capacity is needed.

A useful localized estimate is
  ∑_(j≥J) D_j(x) ≤ (2/|a|)[26 λ({|y−x|≤16r_J}) + 128r_J ∫_(|y−x|>16r_J) |y−x|^(−1) dλ(y)].
In particular the bound tends to zero as J→∞.

**Theorem B (nonexistence).** If every x∈K has either two distinct limiting unit approach directions, or some lacunary sequence with divergent angular variation, or divergent ∑ D_j(x), then no nonzero finite signed equilibrium exists for p=1. It is enough to impose the latter tests at the points with a unique limiting approach direction. For 0<p<1 the same examples below already have no equilibrium by atomlessness plus the exceptional-source reduction from [the prior manuscript](fine-boundary-obstruction-agent64.md); the new theorem concerns the borderline p=1 case.

**Theorem C (genuinely irregular connected examples).** In d=2 and d=3 there are compact regular closed K with connected interior whose entire Wiener-irregular boundary consists of exactly d+1 affinely independent points, each with a unique limiting approach direction and finite Wiener sum, yet no finite signed mass-one p=1 equilibrium exists. They can be chosen inside a regular simplex with those points as the vertices, so conv K is that simplex. The previous affine-hyperplane obstruction, two-direction test and all-p comparable-interior-ball hypothesis do not cover these examples; the new variation test does. The construction has no numerical premise.

## 2. Differential equation and necessary virial identity

At any nonatom z, U is Fréchet differentiable with ∇U(z)=∫u(z−y)dμ(y). Indeed individual difference quotients away from y=z converge, and their absolute values are bounded by one; the same dominated convergence argument for every sequence of increments proves Fréchet differentiability. At an atom x, separate the term a|z−x|; the remainder is differentiable at x. Constancy on an open neighborhood would force the directional derivatives in opposite directions both to be zero, contradicting a≠0. Thus there are no atoms in A and ∇U=0 there.

For any x∈K, let G(x)=∫u(x−y)dμ(y). If x is a nonatom, approach by interior points and use dominated convergence to obtain G(x)=0. If x is an atom, approach by interior points whose unit directions converge to v. The atomic term then gives G(x)=−a v; hence all limiting directions agree, since every K-approach can be approximated arbitrarily closely by an A-approach. (This is the earlier unique-direction result.)

The following proves nonexistence whenever all atoms are excluded. Fubini with the bounded antisymmetric vector kernel yields
  ∫ x·G(x) dμ(x) = (1/2)∫∫ |x−y| dμ(x)dμ(y)= E(μ)/2.
If μ is atomless, the left side vanishes. For any mass-zero compactly supported signed θ≠0, E(θ)<0: the elementary Fourier formula |x|=c_d∫(1−cos(ξ·x))|ξ|^(−d−1)dξ gives E(θ)=−c_d∫|θhat|²|ξ|^(−d−1)dξ, strictly negative by uniqueness of the Fourier transform. Absolute integrability before the signed integrations follows from compact support, the quadratic cosine bound at zero, and integrability at infinity. A nonzero constant-potential μ cannot have mass zero, because E(μ)=U μ(K) would vanish. Normalize to mass one. For any two distinct z,z'∈K, the probability η=(δ_z+δ_z')/2 has positive energy; expanding E(η)=E(μ)+E(η−μ) using constancy shows E(μ)≥E(η)>0. This contradicts atomlessness. No positivity assumption on μ is used.

## 3. Exact two-scale estimate

Translate x to zero; write s=|y|, ν=μ−aδ_0, λ=|ν|. The elementary inequality
  |u(v)−u(w)| ≤ 2|v−w|/|w|    (w≠0)
follows from adding and subtracting v/|w| and using ||v|−|w||≤|v−w|; it also holds for v=0.

Fix z,z'∈K\{0} with r≤|z|,|z'|≤t. Approximate them by points z_n,z'_n∈A with r/2≤|z_n|,|z'_n|≤2t. Let θ_n=|u(z_n)−u(z'_n)|. Subtract the two exact zero-gradient identities:
  a[u(z_n)−u(z'_n)] = −∫[u(z_n−y)−u(z'_n−y)] dν(y).

For s<r/4, compare the two unit vectors separately to u(z_n),u(z'_n). The absolute difference of the integrand is at most θ_n+8s/r. For s>4t, the denominator |z'_n−y|≥s/2 and |z_n−z'_n|≤4t, so it is at most 16t/s. On the remaining annulus it is at most 2. Integrate against λ, pass to the limit in θ_n, and rearrange:
  (|a|−λ({s<r/4})) |u(z)−u(z')|
    ≤ (8/r) ∫_(s<r/4) s dλ + 2λ({r/4≤s≤4t}) + 16t∫_(s>4t) s^(−1)dλ.  (1)

This proof takes no limit of the singular kernel against λ at z or z'; all estimates hold uniformly for the interior approximants. In particular z or z' may themselves be other atoms. At x, λ({0})=0, so for small enough r the coefficient is ≥|a|/2.

## 4. Dyadic and lacunary summation

Use r=r_j, t=4r_j in (1). Supremize over z,z' to obtain
  D_j(x) ≤ (2/|a|) ∫ w_j(s)dλ,
where w_j(s)=8s/r_j for s<r_j/4; w_j(s)=2 for r_j/4≤s≤16r_j; and w_j(s)=64r_j/s for s>16r_j.

For any fixed s>0, sum over all j≥J. The first range contributes at most 4 by a geometric series (s/r_j<1/4). The middle range means r_j∈[s/16,4s], a ratio 64 interval containing at most seven dyadic radii, hence contributes at most 14. The last range contributes at most 8, since r_j/s<1/16 and the radii decrease geometrically. Therefore ∑ w_j(s)≤26. At s=0 all terms vanish. Tonelli for nonnegative weights gives ∑D_j≤52λ(K)/|a|. For s>16r_J only the far range occurs, with sum at most 128r_J/s; this proves the displayed localized estimate. Dominated convergence using λ({0})=0 proves that the localized bound tends to zero.

For a lacunary sequence use r=t_(j+1),t=t_j in (1). Again, the near and far sums for fixed s are at most 4 and 8: the radii decrease by at least a factor two. A middle term requires t_(j+1)≤4s and t_j≥s/4. There can be at most six such indices. Indeed if j'≥j+6 were also middle, t_j'≤t_(j+1)/2^5≤s/8<s/4, contradiction. Thus the middle sum is at most 12 and the total at most 24. After absorption and Tonelli, the variation bound is 48λ(K)/|a|. All sufficiently late pairs satisfy absorption. This proves A.

Together with the unique-direction and atomless virial arguments in §2, A proves B. The summable angular diameter test is stronger than just existence of a unique tangent direction: angles can converge to zero while oscillating with divergent total variation.

## 5. Explicit connected thin cusps

Here d∈{2,3}. For the Riesz reduction at p=1 the kernel exponent β=1 in both dimensions (planar case uses Riesz order one in R², or the equivalent plane-in-R³ Newtonian capacity). The Wiener sum at x is
  ∑_n 2^n cap_1(A∩{2^(−n−1)<|z−x|≤2^(−n)}),
where cap_1(E) is the inner capacity for kernel |z−w|^(−1). This is the same criterion as in the pinned [fine-boundary proof](fine-boundary-obstruction-agent64.md) (blob 00d710adad1e1fd47e5be6d3f12903e8e9af726f).

Choose vertices x_0,...,x_d of a regular simplex with center O. For each i take unit vector v_i=(O−x_i)/|O−x_i| and a unit w_i perpendicular to v_i. Choose η>0 small enough that the closed cone of aperture 2η around v_i, restricted to a sufficiently small neighborhood of x_i, lies inside the simplex except at its vertex. Let R>0 be small so the vertex neighborhoods B(x_i,2R) are pairwise disjoint. For j≥1 put
  ρ_j=R 4^(−j), ε_j=η/(j+1),
  v_(i,j)=(v_i+(-1)^j ε_j w_i)/sqrt(1+ε_j²),
  z_(i,j)=x_i+ρ_j v_(i,j).
Take the open tube T_(i,j) of radius b_j=ρ_j exp(−(j+10)^3) around the closed straight segment [z_(i,j),z_(i,j+1)]. Decrease all b_j by a common small positive factor if needed to keep the tubes in the simplex and the stated vertex neighborhoods. Adjacent tubes overlap at the shared center. Join z_(i,1) to O by open thin capsules, all contained in the simplex interior and avoiding the smaller vertex neighborhoods B(x_i,ρ_1/2). Such connectors exist because the straight segments from interior points to O are in the simplex interior, and the segment for each i starts at positive projection ≥ρ_1 cos(η) from its own vertex; other vertices stay a positive distance away. By making R small and the connector radii small, they do not enter any other vertex neighborhoods of radius ρ_1/2. Let V be the union of all tubes and these finitely many connectors, K=closure V and A=int K.

V is open, bounded and connected, and K=closure A. A is connected: every component of A, being open, meets the dense connected V, so there is only one component. The only possible accumulation points of infinitely many of the closed tubes are the vertices. At every other point of K, local finiteness implies membership in the closure of a capsule. A capsule is a closed convex body with nonempty interior, giving comparable interior balls and at least two limiting approach directions at that point. All sufficiently small approaches to each x_i lie in the cone swept out by the nearby segments and their widths; the cone aperture tends to zero because ε_j→0, b_j/ρ_j→0, and the projection of each segment along v_i is ≥ρ_(j+1) cos η. Hence the unique limiting direction is v_i. The z_(i,j) belong to V, are lacunary with ratio 1/4, and consecutive unit directions have distance at least cη/(j+2), by taking their w_i components of opposite sign. Therefore their angular variation diverges. Theorem B excludes every atom and hence every finite signed equilibrium.

It remains to establish the genuinely irregular claim, not just thin visual geometry.

**Tube capacity estimate.** A compact b-neighborhood E of a straight segment of length at most L, with 0<b<L/10, has cap_1(E)≤C L/log(L/b), in either dimension. For any probability measure σ on E and 10b≤s≤L, cover E by at most C_0 L/s sets of diameter ≤s: split the segment into intervals of length ≤s/4, then include their b-neighborhoods and use a disjoint Borel assignment to these sets. Cauchy–Schwarz gives (σ×σ){|y−z|≤s}≥s/(C_0 L). The layer-cake identity |y−z|^(−1)=∫_(|y−z|)^∞ s^(−2)ds, including ∞ on the diagonal, gives energy ≥(C_0 L)^(−1) log(L/(10b)). This implies the asserted bound after enlarging C (the regime b near L/10 also follows from diameter ≤L+2b, so cap≤diam). The proof applies to arbitrary compact subsets of the tube; no smoothness or optimizer existence is needed.

The tube closures for the i-th cusp have lengths ≤2ρ_j and distances from x_i between cρ_j and Cρ_j with fixed positive constants, since projection along v_i is at least ρ_(j+1) cos η minus b_j. For sufficiently large n, A∩{2^(−n−1)<|z−x_i|≤2^(−n)} is contained in the union of a bounded number of those tube closures with ρ_j comparable to 2^(−n). This follows from local finiteness away from the vertex; passing from V to int closure V introduces no points outside the closed tube union in the annulus. Each such tube has cap_1≤C ρ_j/(j+10)^3. Capacity is subadditive on a finite union for this positive kernel: partition any unit measure into pieces of masses m_i; its energy is at least ∑ m_i²/cap(E_i)≥1/∑cap(E_i), with the zero-capacity cases interpreted by infinite energy. Take infimum over measures, then inner capacity. Consequently the normalized Wiener sum at x_i is bounded by a constant times ∑_(j≥1)(j+10)^(−3) plus finitely many initial terms, so it converges. At all other points the capsule interior-ball property gives a divergent sum. Thus the Wiener-irregular set is exactly the d+1 affinely independent vertices. Since K lies in the simplex and contains every vertex, its convex hull is the simplex. This proves C.

For p<1 and d=2,3 the same construction also has no equilibrium: every finite constant-potential μ must be atomless (the difference quotient /|z−x|^p at an atom is a by dominated convergence), and the all-power Riesz sweep reduction from the prior manuscript has irregular set contained in the finitely many vertices because all other points have interior balls. For p>1 the earlier elementary C¹ virial theorem already covers all regular closed K. The new p=1 proof is entirely independent of balayage; the capacity calculation only establishes that these examples evade the earlier Wiener test.

## 6. Scope and remaining question

The main new restriction is quantitative and dimension-independent. It excludes infinitely winding, uniquely directed cusps, even in the critical β=1 cases d=2,3 where the prior isolated-source power-divergence argument failed. It does NOT exclude an isolated source at a straight or summably bending superthin cusp; the arbitrary regular-closed p=1 conjecture remains open. Next examine the master estimate (1) with localized sweep-mass bounds and use directional variation at several scales to constrain such remaining cusps.

The classical signed-energy framework is credited to Nickolas–Wolf, [Distance geometry in quasihypermetric spaces I](https://arxiv.org/abs/0809.0740), [II](https://arxiv.org/abs/0809.0744), [III](https://doi.org/10.1002/mana.200810216). A bounded literature search for signed-distance equilibrium atom/cusp variation found those general treatments and the Steinerberger source, not this particular angular-summability condition. That is not a comprehensive originality certification. Independent mathematical reviews and scoped priority remain pending. No new complete-original count.
