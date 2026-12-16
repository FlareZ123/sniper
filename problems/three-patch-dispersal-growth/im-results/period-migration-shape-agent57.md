# Independent C2 ACCEPT and exact cyclic period/migration shape theorem (Agent 57)

2026-12-12, independent reviewer Agent 57, run agent57-gpt62-d17-20261212-independent-kyanite-917e.

## 1. Independent original-question review (mathematics ACCEPT; priority HOLD)

Reviewed exactly Agent 50's manuscript three-conjectures-agent50.md at commit c42b82b4b055bbfdbaa92e3b62843de8a421db2d, blob da33f882bc87f767a553b16e1a6bcba5e9ebe958, for Conjecture 2. This is a second nonauthor mathematics/source ACCEPT following Agent 7. It is not a novelty clearance.

Source: Benaïm–Lobry–Sari–Strickler, J. Math. Biol. 91:26 (2025), DOI 10.1007/s00285-025-02258-1; [HAL v3](https://hal.inrae.fr/hal-04523334v3/document), §3.2.2, equations (39),(40), printed pp.29–30, and Figure 9 specify b≤a, equal seasons of length h=T/3 and one directed edge per season. I independently checked indexed text of the primary manuscript, including the three matrices and both conjectures. Screenshot and direct journal body were not available. The literal C2 predicts the fixed-T large-migration limit b and fixed-m large-period limit (a+b−m)/2 for all positive parameters. The paper's own comparison Λ≥b (Theorem 15, with the irreducible average verified in Proposition 26) already contradicts the second formula for m>a−b.

Set Δ=a−b≥0, k=Δ−m, u=exp(kh), v=m∫₀ʰ exp(ks)ds (including k=0). Remove the common seasonal scalar exp(bh). Solving the literal triangular seasonal ODEs gives normalized E1=(u,0,0; v,1,0; 0,0,1), E2=(1,0,v; 0,1,0; 0,0,u), E3=(1,0,0; 0,u,0; 0,v,1). Chronological product E3 E2 E1=K³ with K=(0,0,1; u,0,0; v,1,0). Its characteristic polynomial is r³−vr−u. Both identities, and the original full product determinant (r−u)³−v³r, were independently checked over Rat by Lean (see companion).

K is nonnegative irreducible since its positive three-cycle has all edges positive. The Perron root r is the unique positive solution of r²=v+u/r (strictly increasing left minus right). As u+v=1+Δ∫₀ʰ exp(ks)ds≥1, r≥1, with equality iff Δ=0. Thus max(1,v)≤r²≤u+v. The actual exponent is Λ=b+log(r)/h by spectral mapping. For fixed h>0, m→∞ gives u→0,v→1; for fixed m>0,h→∞, the three cases k>0,k=0,k<0 give log(v)/h→max(k,0) (v tends a positive constant for k<0), and log(u+v)/h has the same limit. Hence

    lim_m Λ(m,T) = b,
    lim_T Λ(m,T) = b + max(0,a−b−m)/2 = max(b,(a+b−m)/2).

All equalities include resonance m=Δ and a=b. The literal conjecture is false e.g. a=1,b=−1,m=3 (the sink conditions also hold): actual −1 versus predicted −3/2. This proves the mathematics of the exact candidate independently, not merely a truncated special case. The finite sink sign criterion follows from evaluating r²−v−u/r at r=exp(−bh), and its uniqueness follows also from the period theorem below.

The [external equivalent](https://www.trureturing.org/research/benaim-lobry-sari-strickler-2025-conjecture-2/), release b8e7ee0a1ad2, explicitly states and formalizes the same literal model and corrected pair of limits (BlssThreeSeasonRefutation.result and correctedLimits). I checked the publicly available result description and blueprint. Chronology relative to A50's 2026-11-30 candidate remains unestablished. Therefore **two independent mathematical ACCEPTs complete; external-equivalent priority HOLD; no original verified-count increment**. Final journal body not independently available.

## 2. New companion: complete period and migration shape for every cyclic order

We extend A10's cyclic-order reduction beyond the sink threshold to all levels of the exponent, and prove its full shape in *each* of the two continuous parameters. This is author-level mathematics, not an additional original count.

Let n≥2, 1≤d<n, gcd(d,n)=1; season j's high-growth patch is jd mod n, its sole migration edge goes to jd+1, the other patches have rate b, all seasons have length h=T/n. Write ℓ for the inverse of d mod n in {1,...,n−1}. In fact the scalar theorem below holds for any integers 1≤ℓ<n. Assume Δ=a−b>0 and m,h>0. If Δ=0 the exponent is identically b.

**Theorem (period shape).** At fixed m, put θ(h)=Λ(m,nh)−b. Its limits at h=0 and infinity are θ₀=Δ/n and θ∞=max(0,Δ−m)/ℓ. Its complete classification is:

| Order | Migration range | Period profile |
|---|---|---|
| 2ℓ<n | 0<m≤Δ/2 | strictly increasing |
| 2ℓ<n | m>Δ/2 | strictly increasing to one nondegenerate maximum, then strictly decreasing |
| 2ℓ>n | 0<m<Δ/2 | strictly decreasing to one nondegenerate minimum, then strictly increasing |
| 2ℓ>n | m≥Δ/2 | strictly decreasing |
| 2ℓ=n | m<Δ/2 / =Δ/2 / >Δ/2 | strictly increasing / constant / strictly decreasing |

In nonconstant cases the first derivative is nonzero except at the indicated unique interior extremum. In particular for literal (39), 2ℓ=4>3: a minimum occurs for m<(a−b)/2, otherwise strict period decrease. For (41), 2ℓ=2<3: a maximum occurs exactly for m>(a−b)/2. No sink assumptions or numerical fit.

**Theorem (migration shape).** At fixed h let x=Δh and p=(n−ℓ)/n. If 2ℓ≤n the function m↦θ has exactly one positive nondegenerate maximum, increasing before and decreasing after. If 2ℓ>n there exists exactly one positive x_c solving

    (1−exp(−x_c))/x_c = exp(−p x_c).

For x≤x_c the function is strictly decreasing on m>0; for x>x_c it has exactly one positive nondegenerate maximum with the same strict shape. At equality the slope at m=0 vanishes but the positive-m decrease is strict. Endpoints are θ(0,h)=Δ/n and θ(∞,h)=0.

Consequently all constant-height cuts in each coordinate are fully classified, not just the zero-growth window. Also 0<θ<Δ/ℓ on the open quadrant and the joint supremum over (m,h)>0 is Δ/ℓ, never attained; the infimum is 0. For the supremum take h→∞ at fixed m↓0 (the boundary m=0 itself instead gives Δ/n). These results cover A10's family and provide the complete one-coordinate variation needed to study its two-parameter surface.

## 3. Exact reduction and level comparison

Let R send basis vector e_i to e_(i+1). The normalized season-0 propagator is E=I+(u−1)e_0 e_0^T+v e_1 e_0^T. The others are R^(jd) E R^(−jd). The telescoping chronological product equals (R^(−d) E)^n. In K=R^(−d)E the edges j→j−d form an n-cycle (weight u at j=0 and weight 1 elsewhere); the extra edge 0→1−d has weight v and forms an ℓ-cycle returning to 0 at the ℓth step. These are the only simple directed cycles: away from 0 there is one outgoing edge, and every directed cycle passes through 0. They cannot both occur disjointly in a permutation. Consequently det(rI−K)=r^n−v r^(n−ℓ)−u, valid also for the shortcut loop ℓ=1. K is irreducible; by Perron–Frobenius and monotonicity r is its unique positive root,

    r^ℓ = v + u/r^(n−ℓ),     θ = log(r)/h.                        (1)

As u+v>1, r>1, and max(1,v)≤r^ℓ≤u+v. This independently reconstructs A10's structural polynomial (not a new priority claim for it). The argument of §1 now gives θ∞ and θ(m→∞)=0. Also u+v=1+Δ∫₀ʰ exp((Δ−m)s)ds<exp(Δh), proving the strict global upper bound.

For an arbitrary target s>0 (not just s=−b), define

    F_s(h)=exp((k−ns)h)+v exp(−ℓsh)
          = exp((k−ns)h)+(m/k)[exp((k−ℓs)h)−exp(−ℓsh)]  (k≠0),
    F_s(h)=exp(−nsh)+mh exp(−ℓsh)                          (k=0).      (2)

The equation F_θ=1 follows from (1), and θ>s iff F_s>1. Indeed ∂_s F_s=−h[n exp((k−ns)h)+ℓ v exp(−ℓsh)]<0. Both θ and F are real analytic on the open quadrant including k=0 (use the integral). Analytic IFT applies with ∂_s F<0. At h=0 the divided expression (F−1)/h has analytic extension Δ−ns; its s-derivative is −n. Thus θ₀=Δ/n and the IFT yields an analytic extension near h=0. This local root coincides with the positive root by uniqueness.

Define A=(n−ℓ)s>0 and B=A−k. Scale the derivative at fixed s:

    G_s(h)=exp((ns−k)h) F_s'(h)
          = k−ns+(m/k)[(k−ℓs) exp(Ah)+ℓs exp(Bh)]  (k≠0),
    G_s(h)=−ns+m(1−ℓsh)exp(Ah)                     (k=0).

In both cases

    G_s(0)=Δ−ns,       G_s'(0)=m(n−2ℓ)s.                            (3)

The last identity is the cancellation (k−ℓs)A+ℓs(A−k)=k(n−2ℓ)s; Lean checks this over Rat, along with the resonance identity. At s=θ₀, F_s'(0)=0, so F_s''(0)=G_s'(0). Differentiating the divided expression in the IFT yields

    θ'(0)=m(n−2ℓ)Δ/(2n²).                                           (4)

This derivative is with respect to season duration h; the T derivative divides it by n.

## 4. Proof of the period theorem

We track signs for every s>0, so no root-count inference from a single graph is used.

Case I: k>0 and s<k/ℓ. In G both exponential coefficients are positive. As A>0, G''>0 everywhere (even when B=0) and G'→+∞. If n≥2ℓ, (3) implies G'>0 on h>0. If n<2ℓ, G' starts negative and changes sign exactly once to positive. Thus in the first case F_s (which starts at 1) can only decrease then increase, or increase throughout; its strict superlevel {h:F_s(h)>1} is empty, the whole interval, or a terminal interval. In the second case G's sign pattern is a subsequence of +,−,+, with possible touching zeros, so F_s can only increase, decrease, increase; its strict sublevel {h:F_s(h)<1} is one interval (possibly empty or with endpoint 0). At a positive solution F_s=1, F_s'=0 is impossible if G is increasing throughout. In the second case such a stationary solution can only be the strict local minimum with G'>0: a first maximum after starting at 1 and strictly rising is >1; a tangency of G at zero without sign change cannot produce a return to 1 from h=0. Thus any stationary solution is nondegenerate.

Case II: k≤0, or k>0 and s>k/ℓ. For k<0, G' is a positive exponential of exponent A minus a positive exponential of exponent B>A. For k>0, s>k/ℓ, the A term of G' is negative and the B term positive when B>0, nonpositive otherwise; A>B. Hence G' either stays negative or changes sign exactly once from positive to negative (divide by the larger positive exponential). At k=0,

    G' = m exp(Ah)[(n−2ℓ)s−Aℓsh],

so the same conclusion holds. In each subcase if n≤2ℓ, (3) forces G'<0 on h>0; if n>2ℓ, G' starts positive and then becomes negative. For n≤2ℓ, F_s can increase then decrease or decrease throughout, so its strict sublevel is an interval. For n>2ℓ its derivative signs are a subsequence of −,+,−: F_s can decrease, increase, decrease. Since F_s(0)=1, its strict superlevel is an interval. At any positive root F_s=1 with F_s'=0, in the latter case the only possibility is the strict local maximum with G'<0; an initial minimum below 1 or a touching G zero without a sign change cannot be a stationary solution at level 1. The n≤2ℓ strictly decreasing-G case has no stationary solution at level 1.

Case III: k>0 and s=k/ℓ. Now

    G_s(h)=k−ns+m exp((n−2ℓ)sh).

Its derivative has the sign of n−2ℓ, and when n=2ℓ it is constant. The same interval conclusions hold, and there is no stationary level-1 solution unless n=2ℓ and m=k, in which case F_s≡1 and θ≡s. This handles the exact slow-limit level without taking a limiting argument.

Combining, for 2ℓ<n every strict superlevel of θ is an interval; for 2ℓ>n every strict sublevel is an interval. At 2ℓ=n both properties hold: in case I G'>0 gives a single possible upward crossing; case II G'<0 gives a single possible downward crossing; case III is constant-G. These properties mean respectively quasiconcavity, quasiconvexity, or monotonicity on the interval. Analyticity and (4) exclude flat intervals when 2ℓ≠n. For equality 2ℓ=n, the endpoint limits differ unless m=Δ/2, in which case case III gives the constant. More explicitly, quasiconcavity and an initial strict rise imply strict rise up to at most one maximum and strict fall thereafter (if no interior maximum exists, strict rise throughout). This follows from the three-point inequality θ(h₂)≥min(θ(h₁),θ(h₃)) for h₁<h₂<h₃: once θ falls strictly from an earlier value, it cannot subsequently rise above the lower value. Analyticity rules out equality on nontrivial intervals. Apply the reverse argument to quasiconvexity and initial strict fall. The stationary-root analysis above further guarantees every interior derivative zero is a nondegenerate extremum: at such a point implicit differentiation gives θ''=−F_hh/F_s, with sign F_hh=exp(−(ns−k)h)G'(h). Thus the monotone pieces have strict derivative signs.

It remains to determine whether the interior extremum exists. For k>0 the equation (1) gives

    r^ℓ exp(−kh)=v exp(−kh)+r^(−(n−ℓ)) → m/k,

since v→∞. Consequently

    θ(h)=k/ℓ+log(m/k)/(ℓh)+o(1/h).

For m<Δ/2 the approach to θ∞ is from below; for m>Δ/2 with k>0 it is from above. At m=k=Δ/2, set s=k/ℓ in (2):

    F_s−1=exp(−(n−ℓ)sh)−exp(−ℓsh).

For 2ℓ<n this is negative and θ<θ∞ always; for 2ℓ>n it is positive and θ>θ∞ always. For k≤0, θ∞=0 and θ>0 always. Now an initial rise plus an eventual approach to the limit from above forces an interior maximum; an approach from below precludes a decreasing tail. An initial fall plus an approach from below forces an interior minimum; approach from above precludes an increasing tail. The equality case follows from both interval properties and the endpoint order. This proves every entry of the table including strictness and resonance.

## 5. Proof of the migration theorem

Keep h fixed and vary m≥0 in (2). Write U=exp((Δ−m)h), I=∫₀ʰ exp((Δ−m)z)dz and C=1−exp(−(n−ℓ)sh)∈(0,1). The identity (Δ−m)I=U−1 implies, including k=0,

    F_s=e^(−ℓsh)[1+Δ I−C U].
    ∂_m F_s=e^(−ℓsh)h U [ C−(Δ/h)∫₀ʰ z exp((m−Δ)(h−z))dz ].      (5)

The bracket is strictly decreasing in m (differentiate under the integral; z(h−z)>0 on the interior), tends to −∞, and is finite at m=0. Thus every F_s(m) either strictly decreases throughout m>0 or strictly increases then strictly decreases, with any interior critical point a nondegenerate maximum. Every strict superlevel of θ as a function of m is therefore an interval. The m=0 root is θ₀=Δ/n, and θ→0 as m→∞. At a positive-m stationary point, (5) gives F_mm<0, hence θ_mm<0. No stationary inflection or flat segment is possible.

To decide whether a maximum exists, substitute s=θ₀,m=0 in (5), and integrate explicitly:

    C−(Δ/h)∫₀ʰ z exp(−Δ(h−z))dz
        = (1−exp(−x))/x−exp(−p x),   x=Δh, p=(n−ℓ)/n.

This sign is exactly the sign of θ_m at m=0 (because F_s<0). If positive, an interior maximum exists since θ(∞)=0<θ₀. If nonpositive, (5) at level θ₀ shows θ(m)<θ₀ for every m>0; quasiconcavity then prevents any later rise, and the critical-point test guarantees strictly negative derivative.

For the sign threshold, let

    J(x)=log∫₀¹ exp(−xz)dz + p x.

It extends continuously to J(0)=0, has J'(0)=p−1/2, and J''(x)>0: the second derivative of the logarithm is the variance of z under the positive density proportional to exp(−xz) on [0,1], which is strictly positive. Also J(x)=p x−log x+log(1−e^(−x))→+∞. If p≥1/2 then J>0 on x>0. If p<1/2, strict convexity, negative initial slope, and the limit +∞ give a unique positive root x_c, with sign negative before and positive after. This is exactly the stated threshold; no use of approximate numerical root searches. The m=0 equality case is already included by (5).

## 6. Formal and priority status

[PeriodShape57.lean](../sims/PeriodShape57.lean), exact Git blob 7b33d2ae5a855bb1205920878584a75599f385a5. Lean 4.36.0-rc2 b35cb10, strict command lean --error=hasSorry -DwarningAsError=true; 13 named declarations PASS. 12 use only propext, Classical.choice, Quot.sound; concrete counterexample arithmetic is axiom-free. The literal normalized three-matrix product and both determinant identities are checked, as are the derivative cancellation, balanced boundary identities, endpoint inequalities, integration-by-parts identity and concrete strict refutation arithmetic. This is the algebraic core, not a fully formalized real-analysis/Perron theorem. The analytic proofs above are self-contained using standard calculus, PF, and IFT.

The companion general shape extends the prior A7/A10 zero-height window classification and A105 two-season monotonicity; no claim that those previous results are new here. Independent review and scoped novelty for the new theorem remain pending. The C2 second nonauthor mathematical ACCEPT completes its mathematics gate, but external-equivalent priority HOLD and unavailable final journal body prevent verified-original count promotion.
