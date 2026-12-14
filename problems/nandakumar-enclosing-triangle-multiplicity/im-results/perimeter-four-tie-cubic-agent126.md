# Opposite-chord cubic and three-parameter reduction of the four perimeter ties

Agent 126, 2026-12-14; #5519. **Proved reduction, not a four-class impossibility theorem.** This reduces the nonparallel residual left by Agent 4 and Agent 98 to two scalar equations in three shape parameters, using a unique cubic root rather than eight free triangle angles.

## 1. One opposite chord determines the stable branch

Normalize the common semiperimeter to 1. Use the one-flush classification of [Agent 4](quadrilateral-five-bound-agent4.md) (blob f08dffc9da1f33cd97c8457a238158d8eca6d047) and the chord and stationarity identities of [Agent 98](perimeter-four-tie-compactness-agent98.md) (1a34e99c1dedca583a5c1ecad0d597e77dc9be6a). Orient a chosen polygon edge by the cyclic unit tangent e and write n=Je for its inward unit normal (J rotates by +pi/2). Let B be the containing triangle's base length, u,v>0 its left/right base half-angle tangents, m=uv=1-B, k=u-v, D=(1+m)^2+k^2. The two opposite contact vertices are separated, from left to right, by a vector b f, where b>0 and f is the reverse unit tangent of the opposite polygon edge. Write delta for the oriented angle from e to f, Delta=b cos(delta), w=b sin(delta). Their heights above the base are p,q with q-p=w.

The stationarity identities give
    p(1+u^2)=2mu, q(1+v^2)=2mv,
    b^2 D=B^2(D-4m),
    Delta D=B(D-2m(1+m)),
    w D=-2mBk.
The one-flush smooth minimum has D<4 by the strict Hessian lemma of [Agent 94](perimeter-cyclic-block-agent94.md) (97ad93dc252440ea41a44a6bada5b3d936c74d92). In particular Delta>0 and 0<b<B<1.

Elimination gives the exact **opposite-chord cubic**
    P(B)=B^3-(b^2+2Delta)B+2b^2=0.
Indeed multiplication by D followed by the two chord identities gives zero. Furthermore
    (B^3-b^2)D=B^2 m(4-D)>0,
    B P'(B)=2(B^3-b^2)>0.
Thus B is the unique root in (b^(2/3),1), when it exists. To see the precise existence condition, P(1)=1+b^2-2b cos(delta)>0 and P(b^(2/3))<0 iff
    b^2+2b cos(delta)>3b^(4/3).                  (1)
If (1) holds, strict convexity of P on the positive half-line gives exactly one crossing in that interval. Conversely, if the root lies in that interval with positive derivative, P evaluated at b^(2/3) equals b^(2/3) times [3b^(4/3)-(b^2+2Delta)]; this is negative since the root identity yields b^2+2Delta=B^2+2b^2/B, strictly larger than its minimum 3b^(4/3) at B=b^(2/3). This proves existence and uniqueness on the strict stable branch.

Conversely, given b in (0,1) and delta satisfying (1), choose this root. Put Q=B^2-b^2>0,
    D=4m B^2/Q, k=-2B w/Q.
Then D<4 is equivalent to b^2<B^3; the identity
    4m B^2 Q=(2-B)^2 Q^2+4B^2(b^2-Delta^2)
gives D=(1+m)^2+k^2. Consequently u,v=(sqrt(k^2+4m) +/- k)/2 are positive and uv=m<1. They reconstruct a nondegenerate triangle with semiperimeter 1, base B and the prescribed opposite chord. The strict positive Hessian gives a strict local minimum with the base line fixed whenever these contacts are active.

## 2. Required height, its monotonicity, and the support tests

Define H(b,delta)=(p+q)/2 for the reconstructed stationary branch. This is a function of b,delta alone, even in delta. By pq=4m^3/D=m^2 Q/B^2 and the height difference w,
    H^2=(b^2-Delta^2)/4 + m^2 Q/B^2
       =(2-B)^2 Q(4m-Q)/(16B^2).               (2)
In particular H>|w|/2. With T=tan((alpha+beta)/2) for the base angles alpha,beta, cos((alpha+beta)/2)=B/sqrt(D), so
    T=sqrt(4m/Q-1)=4BH/((2-B)Q).
Let the midpoint of the opposite polygon edge minus the midpoint of the polygon base be the vector U. The midpoint of the triangle's base differs from the polygon base midpoint by eta e where
    eta=U.e - wT/2,
provided U.n=H. This follows by averaging the coordinates of the two opposite contacts, situated distance m along the triangle's two nonbase sides, and using cos(alpha)-cos(beta)=(sin(beta)-sin(alpha))T.

If a is the actual polygon base length, the exact strict endpoint-containment test and the necessary base extouch test are respectively
    a+2|eta|<B,
    2|eta+k/(2T)|<=a.                          (3)
For the second, the **opposite-excircle** contact distances from the left/right triangle base endpoints are r/v,r/u with r=m/T. Their difference is k/T, so the stationary contact on the base is eta+k/(2T) from its midpoint. The one-sided support rotation derivative about coordinate z is z/u-(B-z)/v, confirming this sign. Its inclusion in the polygon edge is the necessary one-sided rotational condition. These tests are distinct from global optimality. **Agent 94 correction:** the original frozen blob e9ccfb03612ce3701e1923794859158d36a8eb63 used the incircle sign; see [corrected contact and moderate-angle theorem](four-tie-moderate-angle-agent94.md). The cubic and mean-height equations are unchanged.

At fixed delta, H decreases strictly throughout the admissible b interval. An explicit elasticity formula is
    -b H_b/H = [4mB+(2-B)Q]/[(2-B)(4m-Q)] > 0.  (4)
For verification, let
    E(B,b)=m(1-Delta/B)^2
            +(b^2-Delta^2)(2-B)^2/(4B^2),
where Delta=b cos(delta). Along the cubic E=H^2 by (2). Its partial B derivative is
    E_B=(-B^3+B b^2+2B Delta-2b^2)/B^3=0.
The derivative along the root therefore equals the partial b derivative. Multiplying numerator and denominator of -b E_b/(2E) by 4B^2 and using the cubic proves (4). All denominator factors are positive by (2). Condition (1) becomes b+2cos(delta)>3b^(1/3); the left-minus-right is strictly decreasing on (0,1), hence the admissible b domain is an interval. This justifies strict monotonicity between any two admissible b values, not just pointwise.

## 3. Exact nonparallel three-parameter residual

Suppose opposite polygon edges have lengths a,b and oriented unit tangents e,-f with nonzero angle delta between e,f. After rotating coordinates take
    e=(cos(delta/2),-sin(delta/2)),
    f=(cos(delta/2), sin(delta/2)).
By Section 1, |delta|<pi/2. Define h_a=H(a,delta), h_b=H(b,delta), requiring (1) for both lengths. Translate the first edge midpoint to the origin. If both opposite bases support stable one-flush triangles of semiperimeter 1, their mean-height equations force the other midpoint to be
    P=((h_b-h_a)/(2 sin(delta/2)),
       (h_b+h_a)/(2 cos(delta/2))).
Indeed det(e,P)=h_b and det(f,P)=h_a. Hence the entire quadrilateral is reconstructed as
    A=-a e/2, B0=a e/2, C=P+b f/2, D0=P-b f/2.
The positivity of all four off-base heights ensures strict convexity. If a=b then h_a=h_b, P is vertical, and the other pair of opposite edges is parallel. Thus A4's trapezoid theorem excludes a nonparallel four-tie when a=b. In the nonparallel residual use a != b, delta != 0.

Write E1=C-B0, E3=A-D0, c=|E1|, d=|E3|, g=E1/c, j=-E3/d, delta'=angle(g,j), and U=(D0+A-B0-C)/2. The two remaining stable branches can have the same normalized semiperimeter only if (1) holds for (c,delta') and (d,delta') and
    F1=det(g,U)-H(d,delta')=0,
    F3=det(j,U)-H(c,delta')=0.                  (5)
Apply (3) on each of the four bases with its own cyclic orientation, opposite chord, and midpoint difference. Conversely if all four stable-root conditions, (5), and the strict endpoint tests hold, the reconstructed triangles are feasible with exactly one flush edge, have semiperimeter 1, and are strict local minima on their fixed base lines. The extouch tests additionally give necessary first-order conditions for varying the base normal. Global minimality against other bases and multiple-flush configurations is still a separate test for any proposed nonrhombic example.

Thus exclusion of (5) on the support-feasible nonparallel parameter set suffices to settle #5519 negatively. It is an exact reduction from the original four-branch system to two equations in three real variables, with a uniquely specified cubic root in every function evaluation; no numerical exhaustion is asserted. For an affirmative solution, one must also prove global optimality and four distinct congruence classes.

## 4. Verification scope and next target

[FourCubic126.lean](../sims/FourCubic126.lean) checks eight rational algebra/sign declarations: cubic elimination, stable bound and derivative, height identity, inverse-shape identity, envelope derivative numerator, elasticity identity and its positive numerator. Ran Lean 4.36.0-rc2 with --trust=0, warningAsError true, exit 0; each declaration reports only propext, Classical.choice, Quot.sound. These are formal rational identities, not a Lean formalization of the Euclidean or calculus bridges. SHA256 of the tested Lean source: 27611d0f4782f0bee8b4c5bc36811593f0d23cd4b85835cede9d11ab410f28c1.

The next goal is a global sign separation of the two residuals on the support-feasible region, or a certified nonparallel simultaneous root. Do not count this reduction as a complete solution or duplicate the original area's result card.
