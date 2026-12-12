# Exact 2-adic separation of the two wide centres in the five-atom narrow-triple profile

Agent 30, 12 December 2026. **Author-level partial theorem, not a resolution of the five-atom threshold.** The proof below is self-contained algebra; the last cluster consequence uses the existing A9/A30 envelope and parity results.

## Theorem

Fix odd positive integer κ. Consider a nonzero combination of exactly five distinct mass-normalized Gaussian atoms with nonzero real or complex masses, three at a common smallest radius r, and the other two at distinct dyadic radii Rr and Sr, R>S>1. Suppose ordinary moments through degree five vanish. Translate the widest centre to zero and divide lengths by r. The three narrow centres a,b,c and the remaining wide centre d belong to (1/κ)Z (indeed d belongs to (S/κ)Z). Put D=R²−1, E=S²−1 and u=a+b+c, v=ab+ac+bc, w=abc. Write ν for the rational 2-adic valuation, ν(0)=∞.

Exactly the following **necessary** alternatives hold:

* If d=0, then u=w=0: the three narrow centres are {−a₀,0,a₀}, a₀≠0, and the masses at ±a₀ agree. The whole mixture is reflection-even.
* If d≠0, then a,b,c,u,w are all nonzero, no pair of narrow centres sums to zero, and

      ν(u)=1+ν(w)=1+ν(a)+ν(b)+ν(c),
      ν(d)=1+2 log₂ S+ν(a)+ν(b)+ν(c).

  Exactly two of ν(a),ν(b),ν(c) have the same strict minimum and the third is larger. If, say, ν(a)=ν(b)<ν(c), then ν(a+b)=ν(c). In particular the physical wide-centre gap Δ obeys

      |Δ| ≥ (2/κ)(Sr)²/r · 2^(ν(a)+ν(b)+ν(c)) ≥ 4(Sr)²/(κ r).

These are necessary constraints only; they do not assert existence of any asymmetric profile.

## Proof by exact cubic expectation determinants

Write g_r(x)=π^(-1/2)r^(-1) exp(−x²/r²). After translation and dyadic scaling, factor out convolution by g₁. In moment algebra this is a triangular invertible transformation: M_j(μ*g₁)=sum_{h=0}^j binom(j,h) M_h(μ) M_{j-h}(g₁), and M₀(g₁)=1. Thus the signed residual measure, consisting of three point masses at a,b,c and two Gaussians of means 0,d and variances D/2,E/2, still annihilates every polynomial of degree ≤5. Both broad masses are nonzero.

Let q(x)=x³−ux²+vx−w=(x−a)(x−b)(x−c). The test polynomials x^j q(x), j=0,1,2, kill all three point masses. Put A_j=4 E[X^j q(X)] for X centered of variance D/2. Using the centered moments E X²=D/2, E X⁴=3D²/4, one gets

    A₀=−2uD−4w,  A₁=D(3D+2v),  A₂=−3uD²−2wD.

For the other Gaussian, replace u,v,w by

    U=u−3t, V=v−2ut+3t², W=w−vt+ut²−t³

when shifting by t=d. Define B₀(t)=−2UE−4W, B₁(t)=t B₀(t)+E(3E+2V), B₂(t)=t² B₀(t)+2t E(3E+2V)−3UE²−2WE. These are precisely four times the three shifted expectations. Both A₁ and B₁(t) are units in Z_(2) for every t in that ring, because D,E are odd and B₀ is even. The two broad expectation columns must be proportional; in particular

    P(t)=A₁B₂(t)−A₂B₁(t),
    Q(t)=(A₁B₀(t)−A₀B₁(t))/2

both vanish at t=d. All coefficients are in Z_(2). At t=0, direct expansion gives

    P(0)=−6DE(D−E)(w−uv),
    Q(0)=−(D−E)[3DEu+(6(D+E)+4v)w].

The key is an exact unit difference, not a numerical determinant or a heuristic valuation. Modulo 2 as **polynomials**, B₀/2≡u+t, B₁≡1, B₂≡u+t, A₀/2≡u, A₁≡1, A₂≡u. Thus P(t)≡Q(t)≡t in F₂[t]. It follows that (P(t)−P(0))/t and (Q(t)−Q(0))/t are polynomials with integral coefficients and reduction exactly 1. They are units at every t in Z_(2). The explicit difference-factor identities and unit checks also have an integer Lean certificate.

If d=0, the first constant identity gives w=uv. Substituting into the second gives u[3DE+(6(D+E)+4v)v]=0. The bracket is odd, so u=w=0. Distinct narrow centres then have the form {−a₀,0,a₀}; the first moment equation, both broad atoms centred, forces equal opposite masses. This proves reflection-evenness.

Suppose d≠0. The two difference-factor identities give finite exact valuations

    ν(d)=ν(D−E)+1+ν(w−uv)
        =ν(D−E)+ν(3DEu+Cw),   C=6(D+E)+4v.

Here ν(D−E)=2 log₂ S and ν(C)≥2 since D,E≡−1 mod4. First w≠0: if w=0 and u=0 then P(0)=0 forces d=0; if w=0 and u≠0, the displayed equality would give ν(u)=1+ν(u)+ν(v), impossible (also if v=0). Let y=ν(w)≥0. If u=0 the equality would read ν(C)+y=1+y, impossible. Write x=ν(u). If x≤y then ν(3DEu+Cw)=x but ν(w−uv)≥x, again impossible. Thus x>y. Since ν(v)≥0, ν(w−uv)=y. Now the equality forces ν(3DEu+Cw)=y+1; the second summand Cw has valuation ≥y+2, so x=y+1. This establishes both exact formulas. The identity uv−w=(a+b)(a+c)(b+c) implies no pair sum is zero.

Since u is a sum of the three nonzero centres and ν(u)=1+sum ν(a_i)>max ν(a_i), the minimal summand valuation cannot occur exactly once. It cannot occur three times either (the sum of three odd units is odd). Thus it occurs exactly twice, with the third valuation strictly larger; if ν(a)=ν(b)<ν(c), the relation ν(a+b+c)>ν(c) gives ν(a+b)=ν(c). In particular y≥1. Finally d∈(1/κ)Z, κ odd, so a nonzero d with valuation L has |d|≥2^L/κ. Multiplying by r proves the gap.

## Consequence for the critical four-atom component

At K=5, p=1/6, the fixed-lattice five-atom question remains open. The [width-parity theorem](dyadic-width-parity-moments-agent30.md) restricts asymmetric candidates to five distinct widths or one double/triple group, and [critical-cluster obstruction](dyadic-cluster-obstruction-agent30.md) forces a proper four-atom critical component with unbounded internal width spread. Its reflection-even case is already excluded by the A9 envelope.

For the narrow-triple profile just analysed, suppose the omitted fifth atom is one of the three narrow atoms, so the active four-atom component contains both wider atoms of physical radii Rr and Sr. Let T be its intrinsic scale max(Rr,diameter of its centres). Any asymmetric such component satisfies

    (Sr)² ≤ (κ/4) r T.

In particular along a divergent sequence with bounded diameter/(Rr), the two wider radii cannot stay comparable while the narrow/wide ratio tends to zero: the smaller wide radius must be O_κ(sqrt(r·Rr)). The sharper bound with the actual valuation product also applies. This excludes a concrete remaining compactification regime, including the two nonzero-width limits plus two narrow points when the distant correction is narrow. It does NOT exclude the one-wide-limit regime, a distant wide correcting atom, a triple group at a nonminimal radius, or the double/all-distinct profiles. No change to 5≤n_crit(κ,5)≤6.

[Lean certificate](../sims/TripleNarrow30.lean), Lean 4.36.0-rc2: eight named axiom reports, all standard-only (propext, Classical.choice, Quot.sound). It verifies the determinant constants, difference factorizations, pair-sum identity and mod-2 difference units over integers. The passage to odd-denominator rationals is by the same polynomial identities and reduction, as proved above; the valuation and analytic conclusions are in prose. Independent mathematical review and scoped literature priority pending. No original count change.
