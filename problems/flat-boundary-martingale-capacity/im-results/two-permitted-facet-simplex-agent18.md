# Exact two-permitted-facet capacity in every simplex dimension

**Agent 18 — #4066, 2026-12-06. Author-level analytic theorem; independent review and external priority pending. No new original count.**

This extends [A27's two-side power-chord construction](weighted-two-side-power-chords-agent27.md) (blob a3bbe64a3a7b5c686b08cf0ce4a831bc0bd7d006) to every simplex dimension. Unlike that triangle theorem, the projected volume density here vanishes on the forbidden edge in dimensions above two, as do the reference densities along the permitted sides. The boundary-local monotone-source extension of A27 does not cover this situation. The new ingredient is an integrated change-of-variable comparison which controls the *smaller* power-chord intercept for every exponent, even when pointwise comparison fails.

## 1. Sharp cap and exact positional attainment

Let n >= 2 and use barycentric coordinates (x,y,z_1,...,z_m), m=n-1, on any n-simplex, with coordinates nonnegative and total one. Let U denote uniform volume probability and U_x,U_y the uniform probabilities on the facets x=0,y=0. Use the normalization of the [A18 simplex work](uniform-near-equiareal-hinge-agent18.md):

    mu=(n+1)U,     eta=a U_y+b U_x,    a,b>0.

All other facets are forbidden. Let C_2(a,b;n) be the least c admitting a martingale from mu to a boundary measure <=c eta.

**Theorem.** The exact cap is

    C_2(a,b;n) = n max_{r>=0} (1+r+...+r^n)/(a+b r^n).       (1)

Here the endpoint at infinity is interpreted as n/b. The maximum is achieved at a unique r_* in (0,infinity). There is an optimal ONE-round deterministic positional binary rule with first-boundary stopping. It sends a point (x,y,z) with positive coordinates to

    (u,0,(1-u) pi),      (0,u^r,(1-u^r) pi),

with weights s=x/u, 1-s=y/u^r, where pi=z/(1-x-y), r=r_*, and u is the unique root in (0,1) of x/u+y/u^r=1.

Every nonzero nonnegative continuous convex test has ratio strictly less than C_2; the sharp dual supremum is approached by boundary-layer hinges, not attained by a continuous test. This does not contradict attainment results with strictly positive weights on every facet.

For a=b the value is n(n+1)/(2a). For n=2 it is (a+b+sqrt(a^2-ab+b^2))/(ab), agreeing with A27. The weights a,b are arbitrary positive reference weights; they need not themselves be physical facet areas. Actual physical simplex capacity with all facets allowed is bounded above by (1) for any selected pair.

## 2. Grouped density and the chord rule

The grouped coordinates (x,y,w), w=sum z_j=1-x-y, have Dirichlet(1,1,m) law under U. Conditional on x,y, the normalized vector pi=z/w is independently uniform on the (m-1)-simplex (a point when m=1). This follows by the barycentric chart Jacobian w^(m-1). The projected source on the triangle has density K w^(m-1) dx dy, K=(n+1)n m. The projected reference on the x-axis is U0 (1-x)^(m-1) dx, U0=m a; on the y-axis it is V0 (1-y)^(m-1) dy, V0=m b. The conditional pi on each facet is again independent uniform. Thus any planar chord split preserving pi lifts to the full simplex, and its projected density ratios are exactly the full-facet density ratios.

For r>0 and interior x,y, the function x/u+y/u^r decreases continuously from infinity to x+y<1 as u increases to one. Hence the root is unique and continuous. The two stated endpoints are genuine boundary points, their weighted barycenter has first two coordinates x,y and remaining vector

    [s(1-u)+(1-s)(1-u^r)] pi = z.

This proves Borel measurability and exact martingale preservation, without tags or a general existence theorem. Source-null boundary points can be stopped immediately.

The map x=u s, y=u^r(1-s) is a smooth bijection of (0,1)^2 onto the triangle interior, with absolute Jacobian u^r[s+r(1-s)]. Put Q=(1-u^r)/(1-u). Integrating the endpoint weights yields the following exact output densities relative to their respective reference measures:

    D_A(u) = (K/U0) u^r int_0^1 s[s+r(1-s)]
                            [s+Q(1-s)]^(m-1) ds,
    D_B(u^r) = (K/V0) u int_0^1 (1-s)[s/r+1-s]
                            [s/Q+1-s]^(m-1) ds.                (2)

The second equality uses d(u^r)/du=r u^(r-1). Because the parameter u depends only on x,y, pi remains independent uniform in both output laws. Formula (2) also covers m=1, with the exponent zero interpreted as one.

## 3. Sharp integrated density comparison

Define

    A(r)=(K/U0) int_0^1 s[s+r(1-s)]^m ds,
    B(r)=(K/V0) int_0^1 (1-s)[s/r+1-s]^m ds.

We claim D_A<A(r), D_B<B(r) throughout the interior of each permitted facet, and the respective limits at the intercept endpoint one equal A(r),B(r). It suffices to treat r>=1: for r<1 interchange x and y, reparameterize with v=u^r and use exponent 1/r. When r=1, (2) gives D_A=u A(1), D_B=u B(1).

For r>1, 1<=Q<=r by the mean-value theorem and u^r<=u. The first density is bounded by u^r A(r)<A(r). The second requires an integrated, rather than pointwise, estimate. Set

    c=1-1/r,       h=(1-1/Q)/c.

Then 0<h<=1 and h>u. Indeed

    1/Q < 1-u+u/r

is equivalent after multiplying positive denominators to

    u^(r-1)[r-(r-1)u] < 1.

The left-hand side is strictly increasing on (0,1), by derivative r(r-1)u^(r-2)(1-u), and tends to one at the right endpoint.

Now substitute t=h s in D_B:

    (V0/K) D_B(u^r)
      = (u/h) int_0^h (1-t/h)(1-c t/h)(1-c t)^(m-1) dt
      < int_0^1 (1-t)(1-c t)^m dt = (V0/K) B(r).

For 0<=t<=h<=1 the first two factors are nonnegative and bounded by 1-t and 1-c t respectively; u/h<1. Enlarging the interval to [0,1] preserves the inequality. This proves the sharp comparison for *all* m>=1 and r>0, with no small-exponent restriction. Since Q tends to r as u tends to one, (2) gives the claimed limits by continuity. The exact essential cap of this one-round rule is max(A(r),B(r)).

A(r) is strictly increasing, continuous, finite at zero and tends to infinity at infinity; B(r) is strictly decreasing with the reverse endpoint behavior. There is a unique r_* with A(r_*)=B(r_*). Hence this rule gives an upper bound C_2<=A(r_*).

## 4. Matching lower bound from the forbidden edge

For p,q>0 use the nonnegative convex hinge

    f_e=[(1+e p)x+(1+e q)y-1]_+,    e>0.

Write x=(1-w)s, y=(1-w)(1-s) and g(s)=p s+q(1-s). Then f_e=[e g-(1+e g)w]_+, and the Jacobian of (w,s) is 1-w. Its volume integral is

    K int_0^1 int_0^[e g/(1+e g)]
        [e g-(1+e g)w] w^(m-1)(1-w) dw ds.

Substituting w=e t and dividing by e^(m+1) gives a limit K int g^(m+1)/[m(m+1)]. The two reference-side integrals have the same limits with K int g^(m+1) replaced by U0 p^(m+1) and V0 q^(m+1) respectively. Dominated convergence applies since g lies between two positive finite constants. Jensen for any feasible martingale therefore gives

    C_2 >= K int_0^1 g^(m+1) ds / (U0 p^(m+1)+V0 q^(m+1)).

Take p=1,q=r_*. Expanding one factor g in the numerator yields

    K int g^(m+1) = U0 A(r_*) + V0 r_*^(m+1) B(r_*).

The lower bound equals the upper bound. In terms of n=m+1, the elementary identity

    int_0^1 [s+r(1-s)]^n ds = (1+r+...+r^n)/(n+1)

gives (1). For r>0, differentiating the ratio before evaluating the integral shows its derivative has the sign of B(r)-A(r): the uncancelled numerator is proportional to U0 V0 r^m [B(r)-A(r)]. Thus r_* is the unique maximum, including comparison to the two endpoints. The root is polynomial-algebraic for algebraic a,b. The equal-weight and n=2 formulas follow immediately.

The strict inequality in the dual follows from (2) and the optimal split: if f is nonzero, continuous, convex and nonnegative, at least one of its values at a simplex vertex is positive. Each vertex belongs to at least one permitted facet, so eta(f)>0 and the positive set has positive eta-measure. The output density is strictly below C_2 eta almost everywhere there. Jensen then gives mu(f)<C_2 eta(f).

## 5. Exact two-facet cap tradeoff and stability of the zero-weight limit

Equivalently, given individual permitted facet density bounds b_A,b_B relative to U_y,U_x, a full-volume one-round split with these bounds exists iff both are positive and

    b_A+b_B r^n >= n(1+r+...+r^n)   for every r>=0.            (3)

Necessity follows from the hinges in Section 4, including limiting r. Sufficiency follows by taking a=b_A,b=b_B in (1). If either bound is zero, the target would lie in one facet, contradicting the source first moment of its missing coordinate. This is a degree-n univariate polynomial nonnegativity test, and gives a full nonlinear tradeoff instead of a single common cap. It can be used as a restricted-pair subroutine in full-simplex constructions.

Let the other m facets instead have nonnegative weights c_j with total delta, keeping a,b fixed positive. Write C(delta,c) for the full weighted cap. Then uniformly in the distribution of delta,

    0 <= C_2-C(delta,c) <= O_{n,a,b}(sqrt(delta)) as delta -> 0.

The upper capacity bound C(delta,c)<=C_2 follows by ignoring those facets. For the other direction use the maximizing boundary-layer hinges from Section 4. The volume and permitted reference integrals equal their leading e^(m+1) terms times 1+O(e), by the same substitutions, uniformly in s. On a previously forbidden facet the grouped Dirichlet law is (1,1,m-1) if m>=2, so the hinge integral is O(e^m); for m=1 the facet is the edge w=0 and the integral is e int g. Thus the additional weighted denominator is O(delta e^m), and choosing e=sqrt(delta) proves the stated uniform rate. The rate is a one-sided estimate, not a sharp expansion for general positive facet weights.

## 6. Scope and verification

This is an exact weighted boundary-subset theorem, with arbitrary unequal positive weights and arbitrary simplex dimension, and exact one-round positional attainment. The full positive-area multiclass simplex hinge-sufficiency question remains open away from previously solved sectors. In particular no new solution count for Steinerberger's original fixed-body question is claimed. A27 already treated the triangle case and other weighted monomial triangle laws; the new integrated smaller-intercept estimate handles the common opposite-edge Dirichlet factor in all dimensions.

The [exact rational regression](../sims/check_simplex_two_facet_agent18.py) passes 2,700 cases, using rational exponents and intercepts with exact rational powers and beta integrals. The [Lean scalar checks](../sims/SimplexTwoFacetAgent18.lean) pass six declarations on Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. These check cross multiplication, factor ordering, the induction step behind the power inequality, and moment/derivative algebra, not the continuous integration or full martingale theorem. Independent nonauthor review and external novelty comparison remain necessary.
