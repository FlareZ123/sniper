# Excircle radial obstruction and exclusion of the adjacent-peak hexagon case

Agent 6, 2026-12-15, issue #5644. **Author-level analytic theorem:** a seven-minimum strictly convex hexagon cannot have its selected positive-component peak at a polygon vertex. This excludes the entire zero-short-label case of the [single-sign-peak classification](perimeter-hexagon-single-peak-agent6.md). The unrestricted maxima remain in [6,7]: external peaks with one or two short-arc labels are not settled. No new original problem count.

## 1. A two-ray radial inequality for any triangle

Let S be a nondegenerate triangle of semiperimeter one, and O the point where its opposite excircle touches one side. Let two rays from O into S (boundary rays permitted) make angle gamma in (pi/2,pi), with T=cot^2(gamma/2) satisfying T^2+2T<1. If points on the rays at respective positive distances A,B belong to S, then

    A+B+T A B < 1.                                      (R)

In particular the bound holds when tan^2(gamma/2)>5/2, hence for every high-high peak. The threshold is sufficient; optimality is not asserted.

Orient S's base from left to right with O at the origin. Write x,y for its left and right base half-angle tangents, z0=(1-xy)/(x+y), m=xy. Its left and right extouch extents are r=x z0 and s=y z0, with r+s=1-m. The side lengths from left and right base endpoints to the apex P are 1-r and 1-s respectively (ordinary half-angle/Heron identities).

Put t=cot(gamma/2)>0, T=t^2, b=pi-gamma=2 atan(t). For rays of arguments theta and theta+gamma, theta ranges in [0,b]. It suffices to take their farthest points in S, since the expression in (R) is strictly increasing in both lengths. On any interval of theta in which each ray hits a fixed nonbase side, its radial length equals a positive constant divided by cos(theta minus a fixed angle), with positive denominator. Its logarithm has positive second derivative. The two radial lengths and their product are convex there; hence their positive linear combination attains its maximum at an endpoint. The radial function is continuous, including at the base endpoints and the apex. Subdivide at the finitely many angles where a ray passes through P. It remains to prove (R) when one ray lies along the base or one ray passes through P.

### 1a. One ray along the base

By reflection suppose A=s is the right base extent; the other ray points at gamma from positive horizontal. We prove that the point at distance B0=(1-A)/(1+T A) on that ray is strictly outside S. A larger point is then outside as well, since O belongs to S.

The base relation gives x=y(1-A)/(A+y^2) and r=A(1-A)/(A+y^2). The left and right side inequalities for the point at B0 are

    B0 K_L <= r,      B0 K_R <= A,
    K_L=(x+t)(1-xt)/(x(1+T)),
    K_R=(t-y)(1+ty)/(y(1+T)).

These inequalities are valid even if a coefficient is nonpositive: they are the supporting halfplanes at L and R, evaluated on the ray. Set z=y/t>0. Multiplying the differences B0 K_L-r and B0 K_R-A by positive factors gives, respectively, the signs of

    L=T^2[z^4+(A-1)z^3+(A^3-A^2)z]
      +T[(1-A)z^3+(-A^2+4A-1)z^2+(A^3+A^2-2A)z]+A^2,
    R=(1-A)(1-z)(1+Tz)-Az(1+T)(1+TA).

The positive factors before substituting y=t z and dividing by t are (1+TA)(A+y^2)y(1+T) for L, and y(1+T)(1+TA) for R. It suffices to show L>0 or R>0.

If z>=1, write d=z-1. The coefficients of L in ascending powers of d are

    A(1+T)(TA^2-TA+T+A),
    T(1+T)(A^3-A^2+3A+1),
    T[3T(A+1)-A^2+A+2],
    T[T(A+3)+1-A],
    T^2.

All are strictly positive for 0<A<1 and T>0, so L>0.

If 0<z<1, put C=(1-z)(1+Tz)>0 and E=2-(1-T)z>1. The identity

    L=(1-A)R+(1+Tz^2)(AE-C)

is exact. As a function of A in [0,1], R strictly decreases from C to a negative number, and has a unique root A_R in (0,1). At A0=C/E in (0,1),

    R(A0) E^2/C = (z-1) Q(z),
    Q(z)=T(T^2+2T-1)z^2+(1+T)^2 z-2.

Q strictly increases on [0,1], since its derivative is at least (1+T)^2-2T>0. Also Q(1)=(1+T)(T^2+2T-1)<0. Thus R(A0)>0 and A_R>A0. Consequently L(A_R)=(1+Tz^2)(A_R E-C)>0.

The cubic L as a function of A is strictly convex on [0,1]: its cubic coefficient is Tz(1+T)>0 and its quadratic coefficient is 1+Tz(1-T-z)>=1-T^2>0. Its constant term L(0)=-Tz^2 C<0. Hence L remains positive for A>=A_R (its rightward secant from 0 to A_R is strictly positive and convexity bounds every subsequent slope below by that secant). For A<A_R we instead have R>0. In every case at least one support inequality fails strictly, proving (R) when a ray is along the base.

### 1b. One ray passes through the apex

By reflection suppose the first ray passes through P at argument delta in (0,b], with A=|OP|. The second ray hits the side from P to the left endpoint L. Put p=r/(r+s) in (0,1); then r=(1-m)p and s=(1-m)(1-p). The apex coordinates follow from its distances 1-r and 1-s to the endpoints:

    P_x=1-2p,     P_y^2=4m p(1-p),
    A^2=1-4r(1-p),    0<A<1.

In triangle OLP, the ray at delta+gamma cuts LP at radial distance

    B=A r sin(delta)/[r sin(b-delta)+A sin(b)] <= r,

because 0<delta<=b<pi/2. With c=cos b=(1-T)/(1+T), P_x=A cos(delta)>=A c, so

    (1-A)/r = 4(1-p)/(1+A)
              = 2(1+A cos(delta))/(1+A)
              >= 2(1+A c)/(1+A).

The quadratic 2(1+A c)-(1+A)(1+TA) is concave in A on [0,1], with values 1 at zero and 2(c-T)>0 at one (precisely T^2+2T<1). It is therefore strictly positive. Thus r(1+TA)<1-A and a fortiori B(1+TA)<1-A. This proves (R) also at apex-ray endpoints and completes the radial lemma. All arguments include the cases of weak containment of the given ray points.

## 2. A high-high polygon apex cannot be another optimum's unique side contact

Let T0 be a global minimum-perimeter enclosing triangle, of semiperimeter one, with two flush sides at a common apex O of angle gamma, half-angle tangent U, and remaining half-angle tangents p,q. Assume U^2>5/2. Its two opposite-excircle contacts on the flush sides belong to the polygon by the classical stationarity condition (including weak endpoint membership). Their distances from O are Up and Uq, with

    Up+Uq+(Up)(Uq)/U^2 = U(p+q)+pq = 1.

Suppose O is a polygon vertex and is a unique side contact of some other globally optimal triangle S. The same classical contact condition makes O the opposite-excircle contact of that side of S. S has semiperimeter one and contains both peak contacts, on rays making angle gamma. Its T=1/U^2<2/5 satisfies T^2+2T<1. Section 1 contradicts the displayed equality. Therefore no other optimum has a unique side contact at O.

A useful arbitrary-order consequence: if the high-high peak's flush edges are adjacent, **every** global optimum shares one of those two flush labels. Indeed cyclic coordinatewise normal order places one normal of every other triangle in the closed short arc between them. The open arc consists solely of normals uniquely supporting the polygon vertex O, which has just been excluded. The short-arc endpoints are precisely the two flush edge normals.

## 3. Seven minima are impossible for an adjacent peak of a hexagon

Use the cyclic-block, fixed-base D-product, monotonicity and component identity of [A94](perimeter-cyclic-block-agent94.md), the [peak diameter barrier](perimeter-peak-contact-barrier-agent4.md), [strict cone location and projection bounds](perimeter-hexagon-disjoint-peak-exclusion-agent6.md), and the height inequality from [the seven-bound theorem](perimeter-hexagon-seven-bound-agent6.md). By the established [overlap exclusion](perimeter-hexagon-overlap-seven-exclusion-agent6.md), seven minima require exactly one positive component and all six labels used.

Suppose its selected peak T0 has adjacent flush sides, with normals (0,b), free normal pi+t, 0<t<b<3pi/8. Put its free vertex W=0, p=tan(t/2), q=tan((b-t)/2), U=cot(b/2), k=2U^2/(1+U^2). By the direct-far-edge theorem of A94 (see [pentagon peak reduction](perimeter-pentagon-peak-reduction-agent94.md)), both far paths must be split; otherwise some polygon label is unused. Thus the six polygon outward normals in cyclic order are

    0, b, c, C=pi+r, D=pi+s, d,
    b<c<C<D<d<2pi, 0<r<t<s<b.

The successive vertices are O=(0,b), B=(b,c), Y=(c,C), W=(C,D), Z=(D,d), A=(d,0). By Section 2 all seven optima use 0 or b. Consequently they are all in the same component, containing the peak and both contiguous leg blocks. The component identity gives exactly two one-flush endpoints, one on each leg, and five double-flush nodes. One double is the peak itself. All other doubles use exactly one of the four other labels, and saturation forces each of those labels to occur just once.

In the lift interval from (t-pi,0,b) to (0,b,pi+t), the 0-block is initial and the b-block final, since these are the two legs of the selected sign peak. Every other optimum has a lift (alpha,beta,gamma) in this interval; beta is 0 or b by Section 2. If gamma=C, the gap bound gamma-beta<pi forces beta=b, so the sole C occurrence is a C,b double. Reflection gives D,0. A b,c double cannot occur: on b the angle at B is maximal (the two incident polygon edge lines are fixed), making such a node the endpoint of the b-block away from the peak. More explicitly, an earlier b-node would have gamma in (b,c), touching B alone at the intersection with its b side, forbidden by the endpoint-only-contact exclusion. The c label would occur only once, so this double would be a component endpoint, which must be one-flush. Reflection excludes 0,d. Therefore saturation requires the cross doubles 0,c and b,d.

The 0,c double has D>4 on its 0 base by the pairwise product comparison with the unique one-flush endpoint on that base (whose D<4). The constant-sign lemma on the 0-block says that the larger base angle is the one at the intersection with the gamma-normal side (it is the peak's obtuse apex at the start of the block). At 0,c this angle is pi-c. It must be obtuse, since two acute base angles would give D<4. Thus c<pi/2.

Let S_b be the one-flush endpoint on b. It occurs after the entire 0-block (including 0,c and D,0) and before every other b-node, including C,b and b,d. Monotone normal order and uniqueness of the four nonleg labels therefore imply

    D-2pi < alpha(S_b) < d-2pi,
    c < gamma(S_b) < C.

Its two nonbase contacts are uniquely Z,Y respectively. Let H,J be their heights above b. By active height monotonicity on b relative to the peak, H>=kq: the selected peak's weighted nonbase contact on 0 has that height, and the large base tangent decreases going from the peak to S_b. Now n_t dot Y>=0 since Y lies in T0 and the free line through W has inward normal n_t. On the b edge, n_t dot B is at most n_t dot F, where F is its peak extouch (the far endpoint B is at or beyond F in the direction e_b=(-sin b,cos b)). As 0<c-b<c-t<pi/2, the positive projections along BY give

    J = |BY| sin(c-b)
      < |BY| sin(c-t)
      = n_t dot (B-Y)
      <= n_t dot B <= n_t dot F
      = pq sin(b-t)=2 p q^2/(1+q^2)
      < 2 q^2 < H^2.

The last inequality uses k^2>2, a consequence of U^2>5/2. But every one-flush global minimum must satisfy J>H^2 by its smooth stationary equations and D<4. Contradiction.

Thus the adjacent-peak case is excluded. In particular any seven-minimum hexagon must have an external selected peak with either one or two intervening short-arc polygon normals. The latter already has the [weighted far-label rigidity reduction](perimeter-hexagon-two-cut-far-rigidity-agent6.md).

## Reproduction and scope

The [exact symbolic checker](../sims/hexagon_apex_radial_agent6.py) checks the support polynomial signs' algebraic conversions, the identity L=(1-A)R+..., root comparison identity, nonnegative-power expansion, convexity coefficients, and apex coordinates. Local SymPy execution passed. The inequalities and geometric steps are analytic, not sampling or an interval search. The proof uses the classical extouch stationarity, prior cyclic comparison and the direct-far-edge exclusion as explicit dependencies; no full Lean formalization or independent review is claimed.
