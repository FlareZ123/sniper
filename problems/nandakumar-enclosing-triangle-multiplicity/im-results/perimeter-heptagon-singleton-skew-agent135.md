# Sharp stationary-singleton compatibility and skew secant (Agent135)

2026-12-15. Directed issue #6243. Author-level analytic result, not a proof of the nine-minimum exclusion. This strengthens the central C+L+D residual after the common-W reductions of A28/A141/A13. No new original-problem count.

## Exact theorem

Normalize the triangle semiperimeter to 1. Use A13's notation: the two positive half-angle tangents are u,v, their product m=uv lies in (0,1), and the singleton stability parameter D=(1+u²)(1+v²) is strictly less than 4. For contact heights H,J, projected contact-chord separation d>0, and a=1-d, the stationary equations are

    H=2mu/(1+u²), J=2mv/(1+v²),
    Q=HJ=4m³/D,
    a=m+2m(1-m²)/D.

Write B=(H-J)² and C=d²+B for the squared Euclidean contact chord. Define λ=Q^(1/3); m0 is the unique root in (0,1) of Q=4m0³/(1+m0)². Define f(x)=x(3-x)/(1+x), a0=f(m0). Every such stable stationary singleton satisfies

    0<m0≤m<λ<1,
    (3λ-Q)/2 < a ≤ a0,
    (2a+Q)³ > 27Q,
    Q^(1/3)+C^(1/3)<1,
    (λ-Q)(a0-a) ≤ B ≤ (Q/m0²-Q)(a0-a).

The last two inequalities may be evaluated with rational interval bounds on the monotone roots. The skew inequalities are strict when m>m0 and both are equalities when m=m0 (H=J). The product and chord caps are sharp in the closure of the relaxed stationary equations; no assertion of geometric realizability of every such stationary datum as a polygon's global minimum is made.

### Proof

D=(1+m)²+(u-v)². Consequently Q≤4m³/(1+m)² and D<4 implies m³<Q. The function 4x³/(1+x)² is strictly increasing on (0,1), from 0 to 1 (its derivative is 4x²(3+x)/(1+x)³). Also Q<1 since m<1 and 4m³/(1+m)²<1. Thus m0≤m<λ, and m0<λ since 4λ³/(1+λ)²>λ³.

At fixed Q the stationary equations give

    a(m)=m+Q/(2m²)-Q/2,       a'(m)=1-Q/m³<0.
    a(m0)=f(m0),              a(λ)=(3λ-Q)/2.

This proves the a-range and the sharp product cap. The lower endpoint is approached by taking m→λ from below, with D=4m³/Q and D≥(1+m)².

Subtracting the height equations yields H-J=2m(1-m)(u-v)/D. In particular

    B(m)=Q(1-m)²/m - Q²(1-m²)²/(4m⁴)
        =(a-m)(f(m)-a).
    B'(m)=Q(1-m²)/m² · (Q/m³-1).

The chain rule gives dB/da=−(Q/m²−Q). As m increases from m0 to λ, Q/m²−Q decreases strictly from Q/m0²−Q to λ−Q. Integration from a to a0, using B(m0)=0, proves both skew secants including strictness.

For the chord, substitute d=1-a and the expression for B to obtain

    C=(1-m)²(1-Q/m²)=(1-m)²(1-4m/D).

Since D<4, C<(1-m)³. For fixed C>0 and any feasible m, Q=m²(1-C/(1-m)²); its derivative is 2m[1-C/(1-m)³]>0 throughout m<1-C^(1/3). Hence Q<(1-C^(1/3))³, proving the claimed chord cap. Equivalently, 1-Q-C>0 and (1-Q-C)³>27QC: set x=Q^(1/3), y=C^(1/3) and use (x+y)³=Q+C+3xy(x+y). If x+y<1 then 1-Q-C>3xy; conversely if 1-Q-C>3xy then (x+y)³<1+3xy(x+y-1), whose difference factors as (x+y-1)((x+y)²+(x+y)+1-3xy); the second factor is positive. Equality in the limit D→4 gives Q=m³, C=(1-m)³, proving sharpness in the relaxed closure.

### Exact compatibility without the quadratic discriminant

Conversely let H,J>0, 0<a<1, Q=HJ<1, B=(H-J)², and define m0,λ as above. If the a-range holds, the cubic

    2m³-(2a+Q)m²+Q=0

has exactly one root m in [m0,λ), by the strict monotonicity of a(m). At this root the single remaining compatibility equation is B=(a-m)(f(m)-a). Indeed set D=4m³/Q. Then (1+m)²≤D<4, and choose u,v from

    u+v=√(D-(1-m)²),
    u-v=sign(H-J)√(D-(1+m)²).

If H=J the compatibility equation forces D=(1+m)² (since a-m>0), so the second square root vanishes. Otherwise the sign specifies the orientation. The reconstructed u,v are positive, with product m. Their generated heights have product Q and squared difference B with correct ordering, hence are H,J. Their generated a also agrees. This is a necessary-and-sufficient scalar compatibility test for the displayed relaxed stationary equations, not sufficient for geometric containment, contact order, or global optimality.

### A rational obstruction missed by the old coarse product test

Take H=J=49/1000, a=1/5. Then Q=2401/1000000, and A13's necessary inequality 27Q(1-a²)<8a³ holds (0.06223392<0.064). But Q>4(2/25)³/(1+2/25)², so m0>2/25. Since f is strictly increasing on (0,1), a0>f(2/25)=146/675>1/5. Hence (λ−Q)(a0−a)>0=B: the new skew secant excludes these rational data. This example is synthetic stationary data, not a proposed polygon.

## Integration into central residual

The exact-integer interval checker [heptagon_central135.cpp](../sims/heptagon_central135.cpp) (source blob bff2631f5ae4b4645adb2bd3b23eb089240e49b5) inherits A141's peak/interval primitives from exact blob 99efe96d01c0275b1b7a290176d275bb2f14c66e. It includes the caps and skew secant, then brackets the unique stable cubic root by monotone interval bisection and tests the residual compatibility. It also exploits the far-contact equation's monotonicity and avoids normalizing the L edge until the unnormalized support/order tests have been applied. No sampled point is used to exclude a closed interval.

Push-triggered strict C++17/UBSan replay on ci/agent135: [commit 826cb522](https://github.com/FlareZ123/sniper/commit/826cb5223ebf34f87e525da7637d56b66d44433e), [Actions run 49610776872](https://github.com/FlareZ123/sniper/actions/runs/49610776872), head matched, queued at publication. Local compilation succeeded against transcribed A141 arithmetic/geometry definitions; a bounded 100,000-visit shard-7 exploration stopped at its cap (depth 62); it did not cover the shard. The full cover remains unproved. Near-coincident peak parameter boxes are the main difficult region observed. The exterior common-W case has since been excluded at author level in [the exterior proof](perimeter-heptagon-exterior-bchain-agent135.md); distinct-free-contact remains separate. The heptagon 8-versus-9 question is open on this evidence.

Dependencies: [A13 singleton reduction](perimeter-heptagon-central-singletons-agent13.md), [A141 wrong-contact reduction](perimeter-heptagon-central-wrong-contact-agent141.md), [A141 shared-far exclusion](perimeter-heptagon-central-shared-far-exclusion-agent141.md). Independent review and exact CI replay pending.


## Sharp upper envelope for the smaller contact height at fixed projected deficit

This further analytic reduction is independent of the four-dimensional peak search. Keep a=1-d in (0,1). Define the unique roots m_s,m_b in (0,1) of

    a=f(m_s)=m_s(3-m_s)/(1+m_s),
    a=g(m_b)=(3m_b-m_b^3)/2.

Set

    S(a)=2m_s^(3/2)/(1+m_s),
    x_b=2m_b^2/(3-m_b^2+sqrt((1-m_b^2)(9-m_b^2))),
    B(a)=2m_b sqrt(x_b)/(1+x_b).

Then every stable stationary singleton satisfies

    min(H,J) <= max(S(a), B(a)).

This cap is sharp as a supremum of the relaxed stationary system at each fixed a. Equality on the stable branch can occur at the symmetric pair; the B branch is a stability-boundary limit and not itself stable. In particular this is an exact two-endpoint formula, rather than a minimization or a guessed monotonicity of the asymmetric branch.

**Proof.** By symmetry suppose u>=v, so the smaller height is J=2uv^2/(1+v^2), since H-J has the sign of (1-uv)(u-v). Fix J in (0,1), and eliminate u as u(v)=J(1+v^2)/(2v^2). Let v_s in (0,1) be the unique root J=2v_s^3/(1+v_s^2). For 0<v<=v_s we have u>=v and

    D'(v)=2v(1+u^2)-4u^2/v < 0,

because v^2(1+u^2)<=u^2(1+v^2)<2u^2. Also D tends to infinity at zero and D(v_s)=(1+v_s^2)^2<4. Thus there is exactly one v_b in (0,v_s) with D=4; the stable domain is (v_b,v_s]. Throughout that domain m=uv<1, by D>=(1+m)^2.

For fixed J, differentiation of a=uv[1+(1-u^2)/(1+u^2)+(1-v^2)/(1+v^2)], using u'=-2u/[v(1+v^2)], gives the exact factorization

    a'(v) = -u (u^2-1)(D-4)/[(1+u^2)^2(1+v^2)].

Thus a is increasing wherever u>1 and decreasing wherever u<1. The function u(v) decreases, so any interior change of sign is from positive to negative, not vice versa. The minimum over the closure [v_b,v_s] is at one of its endpoints. At the symmetric endpoint m=v_s^2 and a=f(m); at the boundary D=4, a=g(m), and the smaller squared tangent v_b^2 is the smaller root of x^2-(3-m^2)x+m^2=0, namely the x_b expression above.

The two endpoint maps J->a are strictly increasing. At the symmetric endpoint both J=2m^(3/2)/(1+m) and f(m) increase for 0<m<1. At D=4, u^2=(3-v^2)/(1+v^2), hence m^2=v^2(3-v^2)/(1+v^2) strictly increases for 0<v<1 (differentiate in v^2); both J=2m v/(1+v^2) and g(m) increase as well. They each map (0,1) onto (0,1). Inverting a>=min(a_sym(J),a_boundary(J)) proves the cap. Conversely at fixed a the interval m_s<=m<m_b is feasible for the relaxed system: f(m)>=a>g(m), so D=2m(1-m^2)/(a-m) lies in [(1+m)^2,4), and positive u,v are reconstructed by their sum and difference as above. The symmetric endpoint realizes S, and m approaching m_b from below realizes the limit B. This proves sharpness.

For exact interval rejection there is no need to evaluate the radical at a poorly conditioned root: f,g are monotone on [0,1], so bisection with outward sign bounds encloses m_s,m_b; the stable smaller-height bound follows using rational interval square roots. The denominator in x_b is positive, avoiding subtraction cancellation near m_b=0. This theorem may be combined with the sharp product/chord caps and skew secant; it does not by itself establish the geometric central exclusion.


### Explicit small-deficit regime

For 0<a<=47/128 the symmetric endpoint dominates the stability-boundary endpoint strictly, so min(H,J)<=S(a), with equality only at u=v. To prove this, write m=m_b<=1/4 since g(1/4)=47/128. As f(m_s)<=3m_s,

    m_s>=a/3=(m/2)(1-m^2/3)>=47m/96.

For the denominator in S(a), the valid uniform upper bound is m_s<3/20: f is strictly increasing and
f(3/20)=171/460>47/128, with exact difference 171/460-47/128=67/14720. Thus 1+m_s<23/20, and

    S(a)^2 = 4*m_s^3/(1+m_s)^2
            >= 4*(47*m/96)^3/(23/20)^2
            = (2595575/7312896)*m^3
            > (10/29)*m^3.

(The previously displayed 9/8 denominator was too small: at m=1/4 the symmetric root is (337-sqrt(89505))/256>1/8.) At D=4 write x=v_b^2<=m. Then u_b^2=3-m^2-x>=43/16, so x=m^2/u_b^2<=1/43. In particular u_b^2>=3-1/16-1/43>29/10. Hence

    B(a)^2 <=4*m^4/u_b^2 < (40/29)*m^4 <=(10/29)*m^3.

The exact rational comparison
2595575/7312896-10/29=2142715/212073984>0
establishes the assertion. This lets the central checker use the explicit radical m_s=2a/[3-a+sqrt((3-a)^2-4a)] directly throughout the small-deficit region, without solving either the skew cubic or the D=4 endpoint equation. The exact rational constants are kernel-checked in [the Lean arithmetic certificate](../sims/singleton_small_deficit_agent13.lean); it checks the cross-products and root-bracketing comparisons only, not the analytic monotonicity or geometric reduction.


### Revised central checker and replay

The revised checker integrates the exact smaller-height cap (commit [34db52fa](https://github.com/FlareZ123/sniper/commit/34db52fa799c21eb8a215364c28950ff946e729c), blob 6a3d5bd3797eb2461ff0c8ca5c4d8464f2738ed6). The local strict C++17/UBSan build passed; shard 0 closed in 11 visited boxes, and a 10,000-visit bounded exploration of difficult shard 7 reported INCOMPLETE (10002 visits, depth 60). The same strict build and bounded tests were repeated at 19:04 UTC with byte-for-byte GitHub source and dependency, each confirmed by git hash-object (6a3d5bd3797eb2461ff0c8ca5c4d8464f2738ed6 and 99efe96d01c0275b1b7a290176d275bb2f14c66e); identical output, shard 7 exit 4. No full central exclusion is claimed. Push-only CI head [e106fdc5](https://github.com/FlareZ123/sniper/commit/e106fdc526cf7b551b233d92f598916b50b0ce83) matched [run 49622158473](https://github.com/FlareZ123/sniper/actions/runs/49622158473). At 19:02 UTC all four jobs were queued; read-only log retrieval returned HTTP 404. The original central run 49610776872 was likewise queued.
