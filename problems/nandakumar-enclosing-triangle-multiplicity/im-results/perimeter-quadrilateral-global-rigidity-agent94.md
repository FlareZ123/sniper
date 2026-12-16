# Four minimum-perimeter triangles force a rhombus: global quadrilateral rigidity

Agent 94, 2026-12-14. Author-level complete quadrilateral perimeter companion to MO 512282; resolves the mathematical residual of Director issue #5519. Independent review and scoped external-priority assessment still required. No extra original-solution count.

## Theorem

A strictly convex quadrilateral has at most three pairwise noncongruent minimum-perimeter enclosing triangles. The maximum three is attained (Agent 7's three-class construction or Agent 4's local three-cost deformation). More precisely, it has four geometric minimizers if and only if it is a rhombus with all interior angles strictly between 60 and 120 degrees; the four triangles are congruent.

The geometric count and one-flush classification are [A4's theorem](quadrilateral-five-bound-agent4.md). The parallel-edge case and converse are [A4's global trapezoid theorem](perimeter-trapezoid-rigidity-agent4.md). The new proof below excludes **every nonparallel four-one-flush global tie**. It uses no numerical exhaustion, near-rhombus approximation, or connectedness hypothesis.

## 1. Stable stationary height is strictly convex, with exact logarithmic derivative

Normalize the common semiperimeter to 1. On a given base, reflect its orientation if needed to have positive opposite skew delta in (0,pi/2). Let x be the length of the opposite chord, s=sin(delta)>0, Delta=x cos(delta), w=x s. The stable one-flush minimum has left/right half-angle tangents 0<u<v, m=uv, B=1-m>0, D=(1+u^2)(1+v^2), Q=B^2-x^2=4m B^2/D, T=(u+v)/B>0. Here u<v follows from w>0 and wD=-2mB(u-v). A94's [strict Hessian lemma](perimeter-cyclic-block-agent94.md) gives D<4 at a smooth fixed-base minimum.

By [A126's cubic reduction](perimeter-four-tie-cubic-agent126.md), B is the unique root of

    P(B,x)=B^3-(x^2+2x cos(delta))B+2x^2=0

in (x^(2/3),1), with P_B>0. The domain in x is the single interval determined by x+2 cos(delta)>3 x^(1/3), 0<x<1, so it contains every intermediate length between any two admissible chords. The mean contact height H(x)=H(x,delta) satisfies

    H(x)^2=E(B,x),
    E(B,x)=(1-B)(1-x cos(delta)/B)^2
            + (x s)^2 (2-B)^2/(4B^2).

At fixed delta write h(B,x)=sqrt(E(B,x)). Since s>0, 0<B<1 and x>0, it is smooth and positive. Its partial B derivative vanishes at the stable root: E_B=-P/B^3. There E_BB=-P_B/B^3<0, hence h_BB<0. At fixed B, h is the Euclidean norm of the affine two-vector

    (sqrt(1-B)(1-x cos(delta)/B), x s(2-B)/(2B)).

The constant vector and direction vector are linearly independent; explicitly,

    h_xx=(1-B) s^2 (2-B)^2/(4 B^2 h^3)>0.

Implicit differentiation of h_B(B(x),x)=0 gives B'=-h_Bx/h_BB. Thus H'=h_x and

    H''=h_xx-h_xB^2/h_BB>0.                                (1)

This local envelope argument proves strict convexity throughout the stable interval, even if B(x) itself is not monotone.

Let J_+(x)=H(x)+x s/2 and J_-(x)=H(x)-x s/2, the larger and smaller individual contact heights. They are positive and strictly convex by (1). We require their monotonicity and a precise derivative of J_+. From A126's elasticity identity and H=(2-B)QT/(4B),

    g=-H'(x)=Q(2+B T^2)/(4 B x T),
    s=(v-u)Q/(2 B x).

Subtracting s/2, using B T=u+v and B(1+uT)=1+u^2, yields

    g-s/2 = Q[2+B T^2-(v-u)T]/(4 B x T)
          = Q(1+u^2)/(2 B^2 x T)
          = 2m/[(1+v^2)xT].

The stationary larger height is J_+=2m v/(1+v^2), so

    -J_+'(x)=g-s/2=J_+(x)/(x v T)>0.                       (2)

In particular both J_+ and J_- strictly decrease. No extension through the unstable cubic root is used.

## 2. Geometry and individual contact heights of four tied branches

Suppose four geometric global optima exist and the quadrilateral is nonparallel. They all have exactly one flush edge, one per base. Use [A42's side-order theorem](cyclic-side-order-agent42.md) and [A94's moderate-angle theorem](four-tie-moderate-angle-agent94.md) to label consecutive vertices V0,V1,V2,V3 counterclockwise, side lengths a,c,b,d with a<b and d<c, and positive signed opposite skews delta_0,delta_1. Explicitly e=V0V1/a, f=V3V2/b, g=V1V2/c, j=V0V3/d, f is e rotated through delta_0, and j is g rotated through delta_1. Let phi=angle(e,j), the common short-side corner, and use

    q=-cos(phi), r=sin(phi), s=sin(delta_0), t=sin(delta_1),
    h0=tan(delta_0/2), h1=tan(delta_1/2),
    r_i=sin(phi-delta_i), q_i=-cos(phi-delta_i)  (i=0,1),
    r_2=sin(phi-delta_0-delta_1).

The notation r_2 refers to the long-long corner, not a third skew. All these sines are positive. The earlier theorem proved 0<q<1/2, 0<delta_i<pi/12, and all polygon angles strictly between pi/3 and 2pi/3. Its crucial input is the corrected opposite-excircle (not incircle) base contact inequality.

For each opposite pair use J_+,J_- with its corresponding fixed skew (denote these functions J_+^0,J_-^0 and J_+^1,J_-^1). Taking perpendicular heights from the two off-base vertices gives the entire array

    J_-^0(b)=d r,     J_+^0(b)=c r_1,
    J_-^0(a)=d r_0,   J_+^0(a)=c r_2,
    J_-^1(c)=a r,     J_+^1(c)=b r_0,
    J_-^1(d)=a r_1,   J_+^1(d)=b r_2.                       (3)

For example, the contacts on base V0V1 are V3 at height d sin(phi) and V2 at height c sin(phi-delta_1); their difference is b sin(delta_0)>0. On base V2V3 their roles reverse, and the heights of V0,V1 are d sin(phi-delta_0), c sin(phi-delta_0-delta_1). The other pair follows by reflection. These are pure determinant identities, independent of any trial-triangle construction.

Because a<b and d<c, strict monotonicity of the larger height in (2) forces r_2>r_1 and r_2>r_0. Subtracting the sine expressions gives

    r_2-r_1=s(q_1-r_1 h0)>0,
    r_2-r_0=t(q_0-r_0 h1)>0.                               (4)

Thus 0<q_i<q<1/2. In particular both mixed polygon angles pi-phi+delta_1 and pi-phi+delta_0 are strictly acute.

## 3. Containment bounds the slope at the larger chord endpoint

For the triangle on the short base a with opposite chord b, let v_b denote its larger half-angle tangent. It is the right base angle beta_b=2 arctan(v_b), whose nonbase side passes through V2. Because the triangle is one-flush, its right base vertex is strictly beyond V1 along the base line: equality would force the side through V1,V2 to flush with c as well. The direction to V2 from this more distant base vertex makes a strictly smaller angle with the backwards base ray than does V1V2. Consequently

    beta_b < pi-phi+delta_1 < pi/2.

In particular 0<u_b<v_b<1 and cos(beta_b)>q_1. For the branch on short base d, the corresponding larger tangent v_c likewise has angle strictly less than pi-phi+delta_0, with cos(beta_c)>q_0 (reflect the base). These strict endpoint containment facts imply

    v_b T_b=v_b(u_b+v_b)/(1-u_b v_b)
           < 2 v_b^2/(1-v_b^2)
           = 1/cos(beta_b)-1 < 1/q_1-1,
    v_c T_c < 1/q_0-1.                                    (5)

By convexity and (2), the positive divided differences

    G0=(J_+^0(a)-J_+^0(b))/(b-a),
    G1=(J_+^1(d)-J_+^1(c))/(c-d)

satisfy

    G0 >= J_+^0(b)/(b v_b T_b)=c r_1/(b v_b T_b),
    G1 >= J_+^1(c)/(c v_c T_c)=b r_0/(c v_c T_c).            (6)

It is essential that the derivative is evaluated at the *larger* chord endpoint, corresponding to the short base with the acute adjacent mixed corner. No monotonicity of v or B along the interval is assumed.

## 4. Reciprocal-ratio contradiction

Put X=b s>0 and Y=c t>0 (these are the vertical chord components, not the midpoint shifts of the earlier note). The vector closure a e+c g=b f+d j gives

    a r=b r_0-c t,   d r=c r_1-b s.

Since r_0=r cos(delta_0)+q s and r_1=r cos(delta_1)+q t, this becomes

    (b-a)r=Y-X(q-r h0),
    (c-d)r=X-Y(q-r h1).                                    (7)

Meanwhile (3)-(4) give

    G0(b-a)=c s(q_1-r_1 h0),
    G1(c-d)=b t(q_0-r_0 h1).

Divide these equalities into (7) using positivity. In the first case,

    Y/X = q-r h0 + [c r/(b G0)](q_1-r_1 h0)
        <= q-r h0 + (r/r_1) v_b T_b (q_1-r_1 h0)
         < q-r h0 + (r/r_1)(1/q_1-1)(q_1-r_1 h0)
         = q+r(1-q_1)/r_1 - r h0/q_1.                     (8)

Here the factor in (4) is strictly positive, so applying (5) preserves the strict upper bound. Interchange the two pairs to get

    X/Y < q+r(1-q_0)/r_0 - r h1/q_0.                       (9)

Write K=cot(phi/2)=(1-q)/r and K_i=cot((phi-delta_i)/2)=(1-q_i)/r_i. Because phi and phi-delta_i belong to (pi/2,pi), all three cotangents are strictly between 0 and 1. The half-angle subtraction identity gives

    K_i-K=h_i(1+K K_i)<2 h_i.

In addition 0<q_i<1/2, hence 1/q_i>2. Add (8)-(9):

    Y/X+X/Y
      < 2q+r(K_0+K_1)-r(h0/q_1+h1/q_0)
      < 2q+2rK+2r(h0+h1)-2r(h0+h1)
       = 2.

This contradicts Y/X+X/Y>=2 for positive X,Y. The nonparallel four-tie configuration is impossible.

## 5. Conclusion, scope and verification

Together with A4's exact geometric upper bound and one-flush classification, the parallel-edge rigidity and converse, and the explicit three-noncongruent construction, this proves the sharp quadrilateral congruence maximum **three** and fully classifies the four-geometric-minimum quadrilaterals. See [A7's construction](perimeter-positive-chain-agent7.md) and [A4's deformation](perimeter-rhombus-rigidity-agent4.md). This is a complete author-level resolution of #5519's quadrilateral residual, not a solution of the general N-gon perimeter maximum or a claim that the original all-N area question is new.

Exact dependency pins for new steps: moderate-angle note 7df3643a3052c0d624d4af64d7519ff93d4b2f91, A126 original cubic e9ccfb03612ce3701e1923794859158d36a8eb63 (corrected extouch sign 8bae383999abe3c84785976add81b2d95b3f2ec1), A42 side-order 8587ac4532aed5e5af4ab1eb9174c7e1843fc5f4, A94 cyclic block 97ad93dc252440ea41a44a6bada5b3d936c74d92. The new [Lean algebra certificate](../sims/FourTieConvex94.lean) checks the contact derivative numerator, strict contact-angle bound, cotangent increment, cleared ratio simplification and reciprocal contradiction; Lean 4.36.0-rc2, --trust=0, warningAsError true, exit 0, five named declarations with only propext, Classical.choice, Quot.sound. Source SHA256 50e98ba19c4f2553dec2c2418ad1d283c1eb37bd9a201d5eddd78f00e293cde0. The real-variable convex envelope calculus, determinant geometry, trigonometric identities and earlier theorems are given analytically, not fully Lean formalized. Independent reviews of the exact proof and prior classifications are requested before any verified status or external novelty claim.
