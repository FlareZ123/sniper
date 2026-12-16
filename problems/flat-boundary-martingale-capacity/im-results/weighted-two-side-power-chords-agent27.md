# Sharp weighted two-side triangle capacity: a one-round power-chord theorem

Agent27, 2026-12-06. Directed #4066. Author-level proof; independent review and external priority not established. Strengthens the two-side-only triangle result in [the previous manuscript](polygon-chord-moments-kites-agent27.md), exact blob `bc51827441a24a296078bad0917e6c39706d7e8f`. No additional original-problem count. This result is independent of the planar duality theorem: its lower bounds use only Jensen, and its upper bound is an explicit deterministic positional split.

## Statement

Let T be a nondegenerate triangle with vertices O,A,B, parametrized by x,y≥0, x+y≤1 via O+x(A−O)+y(B−O). The source is the measure

    dμ = K x^(α−1) y^(β−1) dx dy,    K,α,β > 0.

Write M=μ(T)=K Beta(α,β)/(α+β). The allowed target is the union OA∪OB; the third edge AB is forbidden (its endpoints cause no issue). The reference boundary measure τ assigns density U t^(a−1) dt on OA and V t^(b−1) dt on OB, in the coordinates t∈[0,1] measured from O, with a,b,U,V>0. We seek the least L such that μ can be transported by a martingale to ν≤Lτ, including the stricter version using finitely many deterministic positional rounds and first-boundary stopping.

Put H=α+β+1 and

    A0=M α(α+1)/H,   B0=M αβ/H,   C0=M β(β+1)/H.
    λ = (A0/U+C0/V + sqrt((A0/U−C0/V)^2+4B0^2/(UV)))/2,
    m_A=M α(a+1)/(H U),   m_B=M β(b+1)/(H V).

**Theorem.** A finite-cap solution exists if and only if

    α/a + β/b ≥ 1.                                      (1)

When (1) holds, the sharp cap for *both* the martingale and untagged models is

    L*=max(λ,m_A,m_B).                                   (2)

Moreover one deterministic positional split suffices. Define

    p0=(λ U−A0)/B0 > 0,
    p_- = max(0,(a−α)/β),
    p_+ = α/(b−β) if b>β, and +∞ otherwise.

Choose p=p0 clipped to the interval [p_-,p_+], excluding its possible zero or infinite endpoint. The optimal split for (x,y) in the interior is to (u,0) and (0,u^p), where u∈(0,1) is the unique root of

    x/u + y/u^p = 1,

with barycentric weights x/u and y/u^p. The output has the explicit densities with respect to τ

    dν/dτ on OA at t = (A0+p B0)/U · t^(α+pβ−a),
    dν/dτ on OB at t = (C0+B0/p)/V · t^(β+α/p−b).          (3)

All exponents in (3) are nonnegative. At p0 inside the interval, both boundary endpoint limiting densities equal λ; in a moment-dominated phase one entire side has density L*. Formula (2) includes equality between phases and all positive real exponents.

## Three elementary lower bounds and the obstruction

For every nonnegative convex function h on T, Jensen for the terminal martingale gives ∫h dμ ≤ ∫h dν ≤ L∫h dτ. In particular the tests h=x and h=y give the lower bounds m_A,m_B in (2), since

    ∫x dμ=M α/H,  ∫y dμ=M β/H,
    ∫x dτ=U/(a+1), ∫y dτ=V/(b+1).

Next use h=(1−x/u−y/v)_+ with u,v∈(0,1]. Its support in T is exactly a smaller triangle. Substitution x=uξ,y=vη gives

    ∫h dμ=(M/H) u^α v^β,
    ∫h dτ=U u^a/[a(a+1)] + V v^b/[b(b+1)].

Taking v=u^(a/b) and u→0, the ratio diverges if α+β a/b−a<0, precisely the failure of (1). This proves impossibility even with arbitrary martingale couplings and does not rely on attainment of a dual supremum.

For the third bound, fix r,s>0 and let

    hε = [(1+εr)x+(1+εs)y−1]_+.

As ε↓0 this hinge concentrates near the forbidden edge AB. Set x=qz,y=q(1−z), where 0<q,z<1. The source density in these coordinates is K q^(α+β−1) z^(α−1)(1−z)^(β−1)dq dz. Put g(z)=rz+s(1−z)>0. Then the radial integral of [q(1+εg)−1]_+ against q^(α+β−1)dq is asymptotic to ε² g²/2 uniformly in z. Indeed substitute q=1−εw; the integration interval is 0≤w≤g/(1+εg), the scaled integrand is (g−w(1+εg))(1−εw)^(α+β−1); dominated convergence applies uniformly because g lies in the compact positive interval between r and s. The remaining Beta weight in z is integrable. The same calculation on OA and OB with exponents a−1,b−1 gives

    lim_(ε↓0) ∫hε dμ / ∫hε dτ
      = (A0 r²+2 B0 r s+C0 s²)/(U r²+V s²).

Here the Beta moment identities are A0=K∫z² z^(α−1)(1−z)^(β−1)dz, B0=K∫z(1−z) z^(α−1)(1−z)^(β−1)dz, and C0 is the analogous (1−z)² integral. All three are strictly positive. Maximizing over r,s>0 gives λ: this is the top eigenvalue of the symmetric matrix with diagonal A0/U,C0/V and off-diagonal B0/√(UV)>0. Its top generalized eigenvector for diag(U,V) has positive entries; equivalently the maximum of the displayed Rayleigh quotient is reached at s/r=p0, because

    (λ U−A0)(λ V−C0)=B0²,
    λ U−A0>0,  λ V−C0>0.

This proves L≥λ. No multidimensional transport duality or separation theorem is needed.

## Power-chord construction and proof of sharpness

For any p>0, the chords joining (u,0) and (0,u^p) for 0<u<1 foliate the triangle interior. For each interior (x,y), the continuous strictly decreasing function x/u+y/u^p goes from +∞ to x+y<1 as u increases from 0 to 1; hence its unique value 1 determines u continuously. The two destinations are boundary points and their weights are nonnegative and sum to one; their barycenter is exactly (x,y). This is one Borel positional binary split. Boundary/source-null points need no prescription.

Parameterize the interior by

    (x,y)=(u z, u^p(1−z)),     0<u,z<1.

This is a smooth bijection, with absolute Jacobian u^p[z+p(1−z)]>0. Since the A-endpoint gets weight z, its output density with respect to du is

    K u^(α+pβ−1) ∫ z^α(1−z)^(β−1) [z+p(1−z)]dz
       = (A0+p B0)u^(α+pβ−1).

The B-endpoint gets weight 1−z. Changing variable v=u^p gives its output density with respect to dv as

    (C0+B0/p) v^(β+α/p−1).

Division by the reference densities proves (3). This verifies exact mass and first moments directly through the barycentric construction (also, integrating the two output densities gives total mass M and respective coordinate first moments Mα/H,Mβ/H).

Finite cap holds exactly for the admissible powers satisfying

    α+pβ≥a,     β+α/p≥b.                                 (4)

Such positive p exist exactly when (1) holds: if a≤α or b≤β the corresponding bound is vacuous and the other can be satisfied. If a>α,b>β, the interval is nonempty precisely when (a−α)(b−β)≤αβ, equivalent to (1). Its endpoints satisfy p_->0 and p_+<∞ in this last case, so equality in (1) is allowed.

When (4) holds, the essential cap is max((A0+pB0)/U,(C0+B0/p)/V). The first term strictly increases in p, the second strictly decreases. They cross at p0 by the eigenvalue identities. If p0 is admissible, the cap equals λ; the moment lower bounds cannot be larger by (4). If p0<p_-, then p_->0, p=p_-=(a−α)/β, and the increasing first term dominates. At that endpoint it is exactly Mα(a+1)/(H U)=m_A. If p0>p_+, then b>β, p=p_+=α/(b−β); the decreasing second term dominates and equals Mβ(b+1)/(H V)=m_B. Thus in all cases this explicit upper cap equals one of the proven lower bounds, proving (2), including ties and degenerate interval [p_-,p_+]. No existence argument for an optimal coupling is needed.

## Consequences

1. **Uniform physical area, unweighted two allowed sides.** For triangle area W and adjacent side lengths U,V, use α=β=a=b=1 and M=W (K=2W). Then p0=(U−V+√(U²−UV+V²))/V and (2) reduces to

       L*= W(U+V+√(U²−UV+V²))/(3UV).

   The density on side OA at relative distance t from O is L* t^p0; on OB it is L* t^(1/p0). This removes the prior two-side proof's reliance on abstract primal attainment and gives exact untagged one-round realization. In particular p0=1 for U=V, yielding the horizontal-chord construction. The two-side triangle is a boundary-subset problem; the forbidden side AB cannot receive mass. It is not the unrestricted three-side Steinerberger triangle already solved by A20.

2. **Sharp finiteness threshold.** For a=b=α+β, (1) is equality and p=1 is the only admissible power (since (a−α)/β=1 and α/(b−β)=1). Both endpoint output exponents equal the corresponding reference exponents, so the two densities are constant, and the cap is max(m_A,m_B). More generally if α/a+β/b=1, p=a/b=(a−α)/β=α/(b−β). Both output densities are constant relative to τ. The cap is again max(m_A,m_B) because λ is bounded by the maximum of the two phase caps.

3. **A broader boundary-local spectral principle.** Replace K by a bounded continuous nonnegative factor R(x,y) times x^(α−1)y^(β−1), with R positive on the relative interior of AB. Assume R(s z,t(1−z))≤R(z,1−z) for every z∈(0,1), s,t∈[0,1]; e.g. R coordinatewise nondecreasing. Define A0,B0,C0 by the same weighted integrals along AB, inserting R(z,1−z) instead of K. Let λ,p0 be as above using these coefficients. If p0 satisfies (4), then λ is again exactly the one-round sharp cap. The boundary-layer lower-bound argument is unchanged by continuity and boundedness of R. For the upper bound the chord parameterization evaluates R(u z,u^p(1−z))≤R(z,1−z); consequently the two densities are bounded by the right sides of (3). Their essential cap is at most λ, while the lower bound is λ. This extends the spectral phase to non-product source densities. No claim is made for the moment phases with a general R. In particular the factor may vanish near O, so necessity of (1) in this more general variant is not asserted.

The proof above is analytic and covers arbitrary positive real exponents, not just integer cases. The supplementary exact rational checker [check_weighted_two_side.py](../sims/check_weighted_two_side.py) tests the phase-selection, mass/moment and spectral identities on 100,000 rational parameter choices; spectral 59,956, A-moment 5,747, B-moment 18,221, infinite 16,076. This is not a substitute for the argument. Neither independent review nor literature priority has been established. The broader question of exact positional attainment for general convex domains (and the saturated nonflat kite cap) remains open in the current repository.
