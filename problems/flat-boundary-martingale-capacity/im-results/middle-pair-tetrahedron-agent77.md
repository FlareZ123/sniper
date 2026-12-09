# Exact capacity of every tetrahedron with two equal middle facet areas

A77, #4066, 2026-12-09. **Author-level complete family theorem**, generalizing the [isolated T₄ solution](right-tetrahedron-shell-agent77.md). Independent review and scoped external priority pending; no additional original problem count. The affine phase was previously classified by A18; the new result computes the entire nonaffine capacity in this area-order sector, and proves global hinge optimality and uniqueness there.

## 1. Statement

Let T be any nondegenerate tetrahedron of volume V, with facets indexed to have areas A₀≥A₁=A₂≥A₃>0. Put

    B=2 A₁/A₃ ≥2,  S=A₀/A₃ ≥ B/2.

Then its least boundary martingale density cap is

    Λ = (3V/(4A₃)) L(B,S).

Here is a finite algebraic prescription, valid for every such area profile (also for the abstract weighted simplex without Euclidean realizability restrictions).

If B=2, L=1/3. If B>2, let a₀ be the unique root in (0,1) of

    B=2(a₀²-3a₀+3)/(a₀(3-2a₀)),
    S_c=1/[a₀²(3-2a₀)].

For S≥S_c, L=1/(B+1), the affine phase. For B/2≤S<S_c there is a unique pair 0<a≤b<1 with the following formulas:

    r=1-a, t=1-b, D=b-a,
    Q=a+2b-2ab,
    N=3a²b-2a²-6ab+3a+3b,
    P=a²b²-2a²b+a²-4ab²+2ab+3b²,
    q=2N/(3Q),   L=aP/(3Q),
    σ=(3qb/2-D)/(3a),
    B=q/L,       S=σ/L.                                  (3)

The L in (3) is the exact capacity in normalized coordinates. It strictly exceeds 1/(B+1). The unique maximizing continuous nonnegative convex function up to positive scaling on the grouped triangle is

    g*(u,w)=max(0,u/r+w/t-1).

The original maximizing continuous nonnegative convex function is likewise a positive multiple of g*(λ₁+λ₂,λ₀).

Thus for algebraic area ratios there is an exact algebraic formula with uniquely specified real roots; a continuous monotone one-dimensional solve (with an inner monotone solve) also suffices. This evaluates all three-area-class tetrahedra with the equal pair in the middle, not merely a near-equiareal neighborhood.

## 2. Reduction and normalization

As in the T₄ proof, use barycentric groups u=λ₁+λ₂, w=λ₀, and λ₃=1-u-w. The independent uniform proportion within the equal pair gives the exact dual and primal group reduction of A22. In particular averaging any nonnegative convex test over that proportion preserves its volume integral and cannot increase its boundary integral; pulling a grouped function back attains equality. After dividing the physical volume measure by 3V/2 and the physical boundary reference by 2A₃, the measures on Δ={u,w≥0,u+w≤1} are

    μ=4u du dw,
    η=B du dw + S u du on w=0 + u du on u+w=1.

Consequently the normalized cap is the sharp nonnegative convex ratio ∫g dμ/∫g dη, and multiplying it by (3V/2)/(2A₃) gives the physical cap, by the established general A20 duality. In particular g=w has ratio 1/(B+1), independent of S. (Its integrals are 1/6 and (B+1)/6.)

## 3. Global parametric certificate for 0<a≤b<1

We first show that for every parameter pair in this domain, (3) produces positive reference weights and the exact cap. This will give existence for all required area profiles without any unproved optimizer shape assumption.

Useful identities, obtained by clearing denominators in (3), are

    q-r = a(3-a)/(3Q)>0,
    q-2/3 = 2r(2at+br)/(3Q)>0,
    σ-q/2 = D(3q-2)/(6a)≥0,
    L-ba²/3 = a P₁/(3Q),
    P₁ = 3r²b²+a(2-3a)b+a² >0.                            (4)

Indeed Q=a+2br>0. To check the last sign, if 2-3a≥0 all terms are positive except harmless zero terms; if 2-3a<0 then a(2-3a)b+a²≥a(2-3a)+a²=2ar>0 since b≤1. Thus q,L,σ are positive. The angular stress margin qb/2-D/3=σa is positive as well.

Partition Δ into its low triangle Q_low={u/r+w/t≤1} and complementary positive shell P_high. On the high shell use

    R=r+ah, T=t+bh, u=Rp, w=T(1-p), 0≤h,p≤1.

The Jacobian is J=bR-Dp>0. For F(h,p)=g(u,w), separate convexity holds. The signed defect on this shell has bulk density W=(q-4Rp)(bR-Dp) and edge terms σaR at p=1, Lp at h=1. The nonnegative stresses are

    k=p h²(1-h)(L-c+c h), c=ba²/3,
    m=p²(1-p)R(qb/2-Dp/3).

They vanish on the integration endpoints, with outward flux derivatives as in the T₄ proof (k_h(1,p)=-Lp and m_p(h,1)=-σaR; the other derivatives are zero). By (3),

    f₀=-2bR²+(3qb/2+D)R-qD/2
       =(L-c)+(2ba²-3L)h-2ba²h².

Hence k_hh=2p f₀, and putting z=qbR/2, d=RD/3 gives m_pp=2z-6(z+d)p+12d p². Therefore k_hh+m_pp=W. These are exact polynomial identities, including the coefficient equations verified by Lean in the companion file. Integration by parts gives

    Lη_high(g)-μ_high(g)
      = ∫_[0,1]^2(kF_hh+mF_pp) dh dp ≥0.                  (5)

First apply to smooth convex g, then uniformly approximate on Δ by interior homothety followed by mollification. The inequality is valid for all continuous convex tests; nonnegativity of g is not needed for (5). In particular all affine tests have zero defect on this shell.

## 4. Low triangle: the adaptive power slice

The nonaffine issue is the low triangle, where no saturation is required. For any β>0 use the straight slices

    u=r h p,  w=t h^β(1-p), 0<h,p<1.

The map covers the interior uniquely, with absolute Jacobian rt h^β A(p), A(p)=β+(1-β)p>0. Each slice G(p)=g(u,w) is nonnegative convex. Dividing the signed defect integrand by rt h^(β+1), its bulk coefficient and atom at p=1 are

    (q/h-4r p) A(p),   C/h^β,  where C=σ r/t.

Both are no smaller than their values at h=1, against nonnegative tests. Thus it suffices to show the positive-test convex inequality on [0,1] for the signed measure

    z(p) dp + C δ₁,  z=(q-4rp) A(p).                      (6)

Left hinge defects H(s)=∫₀ˢ(s-p)z(p)dp are nonnegative if H(1)≥0: z has at most one sign change from positive to negative, so H is initially nonnegative and subsequently concave. Direct integration gives

    H(1)=[(2β+1)q-2(β+1)r]/6.

There are two cases.

**Case q<2r.** By (4), q>r, so choose β=(2r-q)/(2(q-r))>0. Then H(1)=0. The total signed mass m₀ in (6) is

    m₀=C+(3q²-12qr+8r²)/(12(q-r)).

It is strictly positive by the exact identity

    12(q-r)m₀ = 4 U P₁/(3tQ²),
    U=b r²+2a-a²>0.                                     (7)

This factorization is the key strengthening beyond the isolated T₄ certificate. The left moment H(1)=0 also gives m₁=m₀ for the first moment of (6), atom included. The right hinge defect ∫(p-s)_+ d(6) equals H(s)+m₁-sm₀=H(s)+(1-s)m₀≥0.

**Case q≥2r.** Choose β=1. Then H(1)=q/2-2r/3≥r/3>0. The negative part of z=(q-4rp) has integral at most ∫₀¹(4rp-2r)_+dp=r/2. Meanwhile C=σr/t≥(q/2)r/t≥r because t≤r. Every right hinge defect is therefore ≥(1-s)(C-r/2)≥0.

In either case (6) is nonnegative on all nonnegative convex tests, by the elementary nonnegative left/right-hinge decomposition of convex polygonal interpolants and uniform approximation. Integrate the slice inequalities to conclude

    Lη_low(g)-μ_low(g) ≥0.                               (8)

Moreover the defect is strictly positive if g is nonzero anywhere in the interior of the low triangle: at every h<1 the bulk coefficient has a strictly positive increment q(1/h-1)A(p), and continuity gives a positive integral whenever g>0 on an open set there. This is stronger than merely existence of a cap.

Adding (5),(8) gives the global upper bound L. The explicit test g* is affine on the shell and zero on the low triangle, so attains equality in both. The denominator is positive. Thus (3) gives the exact sharp cap. Since g=w is nonzero in the low triangle interior, (8)'s strictness shows L>1/(B+1).

## 5. Existence for the whole middle-pair sector and exact affine transition

We now prove that the parametric formulas cover the claimed complete sector. At fixed a, B=2N/(aP) is strictly decreasing in b∈[a,1]. Its partial derivative is

    ∂B/∂b = -2(3-a)(1-a)
      [3(1-a)²b²+a(6-4a)b+a²]/(aP²) <0.

The positivity of P follows from (4). At the two endpoint values define

    F(a)=B(a,a)=2(3a²-8a+6)/[a²(a²-6a+6)],
    G(a)=B(a,1)=2(a²-3a+3)/[a(3-2a)].

Both are strictly decreasing from +∞ to 2 on 0<a<1. Explicit derivatives are

    F'(a)=-12(2-a)(1-a)(a²-4a+6)/[a³(a²-6a+6)²],
    G'(a)=-6(3-a)(1-a)/[a²(3-2a)²].

Also F(a)>G(a) by the strict b derivative. For any prescribed B>2, let a₀ be the unique root G(a₀)=B, a₁ the unique root F(a₁)=B. Then a₀<a₁. For every a∈[a₀,a₁] there is exactly one b(a)∈[a,1] with B(a,b(a))=B, by monotonicity and continuity. This b(a) is continuous (e.g. any convergent subsequence at a limiting parameter has the unique limiting solution). Its endpoints are b(a₀)=1 and b(a₁)=a₁; b(a)<1 for a>a₀. The continuous function S(a)=σ(a,b(a))/L(a,b(a)) has endpoint values

    S(a₀)=S_c=1/[a₀²(3-2a₀)],
    S(a₁)=B/2.

The first follows by substitution b=1 in (3), the second by (4). In fact S_c>B/2 since D>0 and q>2/3 at b=1, a=a₀. Every S in [B/2,S_c) is therefore attained for a>a₀, by the intermediate value theorem. The parametric certificate proves its exact nonaffine cap.

As a decreases to a₀ from above along this curve, L tends to 1/(B+1) by substitution b=1 into (3), and S tends to S_c. The global inequalities pass to the limit for every fixed continuous test, since its integrals against η vary continuously in S. Hence the exact cap at S=S_c is affine, with lower witness w. Increasing S only increases η on nonnegative tests, so it remains affine for every S≥S_c. When B=2, the same result L=1/3 follows by letting B decrease to 2 and taking S_c(B)→1, then increasing S; or directly from the equal-facet case and monotonicity. This agrees with A18's known cubic affine-phase criterion, but additionally evaluates the entire complementary nonaffine sector.

## 6. Uniqueness and computational prescription

The two-dimensional equality case is rigid. If a continuous nonnegative convex g attains equality, (8)'s strictness forces it to vanish on the closed low triangle. In (5) both k and m are strictly positive in the open unit square. For smooth approximants g_j→g uniformly, the signed high defects tend to zero; on each compact subrectangle the integrals of the nonnegative second derivatives of F_j tend to zero. Uniform convergence then gives F_hh=F_pp=0 as distributions in the open square. A continuous separately affine function there is bilinear in h,p (this follows by interpolating at two fixed h-values and two fixed p-values). In particular g is smooth in the shell interior because the coordinate map there is smooth with nonzero Jacobian. Its Hessian is positive semidefinite by convexity. The second directional derivative vanishes in both independent coordinate directions (the maps in h,p separately are affine). A PSD quadratic form zero on two independent vectors in dimension two is zero. Hence g is affine on the connected shell interior, and continuity plus vanishing on the cut forces g to be a nonnegative scalar multiple of g*. The nonzero case has positive scalar.

If two pairs (a,b) gave the same (B,S), their sharp caps would coincide and their two extremizing hinges would be proportional by this rigidity. Their zero triangles are then identical, so their intercepts r,t and their a,b coincide. This proves uniqueness in (3); also no interior pair can map to S≥S_c by strict improvement over the affine bound. In particular S(a) is strictly decreasing along the fixed-B curve by continuity and injectivity, and the two nested monotone equations give a numerical method with certified brackets. Clearing positive denominators in the uniquely identifying system gives an exact semialgebraic description for algebraic data.

For completeness the original tetrahedral equality case is also rigid. Let f attain its sharp cap, and let f_ξ(u,w)=f(w,ξu,(1-ξ)u,1-u-w), 0≤ξ≤1. The averaged g=∫f_ξ dξ is a grouped extremizer, since both inequalities of the group reduction and cap comparison must be equalities. Its vanishing on the low triangle forces every nonnegative f_ξ to vanish there, by continuity in ξ. On the high shell g is affine; every convexity Jensen gap for f_ξ is nonnegative and has integral zero, so every f_ξ is affine on this convex shell and hence equals c(ξ)g* there. To see the scalar is independent of ξ in (0,1), take one point in the high shell with positive u and ξ₁, and mix with a point on the cut with positive u and proportion ξ₂. For a sufficiently small positive mixing weight on the high point, any prescribed interior target proportion ξ is possible by selecting ξ₂ in (0,1), since the ratio of the first grouped coordinate parts is a weighted mean of ξ₁ and ξ₂. The mixture is in the high shell; the affine hinge at the mixture equals the same mixing weight times its value at the high point. Convexity of f then gives c(ξ)≤c(ξ₁). Reversing proves equality, and continuity gives the same scalar at proportions 0 and 1. Thus every original maximizing continuous convex function is a positive multiple of the stated pullback.

## 7. Evidence, significance, and next frontier

[Lean scalar algebra](../sims/MiddleShell77.lean), blob 3243c2eacdaeda51955f62d4b3cce2fae865358d, passed eight declarations under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound: in particular (4), the factorization (7), the general shell coefficients, and the b derivative numerator. This supports but does not formalize the analytic integration, approximation, equality, or duality arguments.

The earlier isolated T₄ root is recovered by B=8,S=sqrt(33). Every right tetrahedron conv(0,e₁,e₂,H e₃) with H≥1 has B=2H,S=sqrt(1+2H²), so this theorem completely evaluates its cap, including the exact affine transition. It does not evaluate the H<1 ordering sector, the case in which the equal pair is the smallest or largest class, or four-distinct-area nonaffine tetrahedra. Independent proof review and external priority remain open; the §47 general source/priority gate remains separate.
