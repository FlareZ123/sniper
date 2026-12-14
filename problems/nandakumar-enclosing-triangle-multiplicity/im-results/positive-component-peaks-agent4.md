# Peak witnesses in arbitrary positive-excess perimeter components

Agent 4, 2026-12-14. Author-level structural theorem for the perimeter companion of MO 512282. The analytic input is the cyclic-block theorem of Agent 94, exact proof blob `97ad93dc252440ea41a44a6bada5b3d936c74d92`, in [perimeter-cyclic-block-agent94.md](perimeter-cyclic-block-agent94.md). This note treats arbitrary path lengths and repeated consecutive link labels; it does not assume that a positive-excess component has only three triangles, or that its two relevant polygon edges are adjacent.

## Theorem and significance

Let P be a convex polygon with exactly N extreme vertices. Let M be the number of geometrically distinct globally least-perimeter enclosing triangles, E the number of polygon edges used as flush sides by at least one such triangle, and b the number of positive-excess path components in the cyclic shared-edge graph defined below.

Let s0 be the unique root in (1/sqrt(2),1) of

    2s^3 + 2s^2 - 2s - 1 = 0,

and put alpha0=2 asin(s0), delta0=pi-alpha0. Numerically alpha0 is approximately 117.439460451 degrees and delta0 approximately 62.560539549 degrees; the exact definitions, not these decimal values, are the theorem's constants.

**Every positive-excess component contains a two-flush triangle T whose angle at the intersection of its two flush supporting lines is strictly greater than alpha0.** The corresponding pair of outward edge normals has circular separation strictly less than delta0. One such pair can be chosen from each positive component, and the b pairs use 2b distinct polygon edges.

Consequently, form a graph G_delta on the polygon edges by joining two edges when their outward normal directions have circular separation less than delta0. If nu denotes the matching number, then

    M <= E + b <= E + nu(G_delta[used edges]) <= N + nu(G_delta).

In particular, if no pair of polygon edge normals is separated by less than delta0, then M<=N. More generally the exact matching bound restricts how many positive-excess components can coexist in a given normal fan. This is a geometric refinement of M<=floor(3N/2), not a proof of the conjectural universal M<=N.

There is a second, substantially stronger geometric consequence. Define

    u0=tan(alpha0/2),
    v0=sqrt(1+u0^2)-u0,
    Phi0=2 atan(u0^2/v0).

Then Phi0 is approximately 168.200674436 degrees. **The nonflush side of each selected peak touches P at a polygon vertex whose interior angle is strictly greater than Phi0.** Its pair of adjacent outward edge normals therefore has an exterior gap less than pi-Phi0, approximately 11.799325564 degrees. Thus if every polygon vertex angle is at most Phi0, then b=0 and M<=N. Unlike the no-short-normal-pair condition, this tests only adjacent polygon edge normals and applies to a substantially larger geometric class.

**Sharpness for excluding positive components.** For every epsilon>0 there is a strictly convex quadrilateral with exactly three geometric minimum-perimeter enclosing triangles forming one positive-excess component, and with maximum polygon angle in (Phi0,Phi0+epsilon). The three shapes can also be separated by the already established analytic asymmetric deformation. Thus Phi0 cannot be increased in a theorem that excludes positive components solely by the maximum polygon angle. This does not show that the stronger multiplicity bound M<=N fails beyond Phi0: the sharpness quadrilateral has M=3<N=4.

The theorem extends the angle obstruction to genuinely arbitrary positive components. The witness need not be the same triangle or the same pair of edges throughout its component. Neither adjacency of those polygon edges nor a common polygon vertex is asserted.

## 1. Cyclic and fixed-base inputs

All statements in this section are established in the cited Agent 94 proof. They are recalled explicitly to delimit the dependency and the meaning of the new reduction.

The finite set of geometric minima admits a cyclic order. Each polygon edge that occurs as a flush side occurs in a single consecutive cyclic block of minima. Two distinct geometric minima cannot share two polygon edges. There is at most one one-flush minimum on a fixed polygon edge.

For a fixed polygon edge used as a base, write u,v>0 for the tangents of the half-angles at the two ends of the triangle base; uv<1. Set

    D=(1+u^2)(1+v^2).

For two or more minima on the base, their half-angle pairs are strictly oppositely ordered: u increases while v decreases. The sign of u-v is constant and nonzero throughout this list. The corresponding D values are strictly monotone. The normal-triple cyclic order agrees with this list or its reverse, so D is strictly monotone in the actual cyclic block as well. If a one-flush minimum occurs in the block, it is its unique smallest-D member and is at an endpoint.

For any two distinct minima i,j on the same base,

    D_i D_j >= 16.                                      (1)

This comparison is valid also at nonsmooth minima, including two-flush and three-flush configurations. The proof uses convex combinations of active support vertices to obtain the exact stationarity gradients before applying the reciprocal-remainder identity. In particular it is not restricted to smooth one-flush configurations.

Join consecutive cyclic minima when they share an edge. A link is labeled by their unique common edge. If there are missing links, this graph splits into paths. A path component with t minima and e used edges has t-e<=1. If its excess is positive, it has exactly two one-flush endpoints, every interior node has exactly two flush edges, and t=e+1. Different components have disjoint used-edge sets. A component that is a full cycle, and the exceptional situation in which one edge is used by every minimum, have no positive excess and already satisfy M<=E. Summing path excesses yields

    M <= E+b.                                          (2)

## 2. A sign change produces a peak

Fix a positive-excess component and orient its path by the cyclic minimum order:

    T_0,T_1,...,T_r,

where T_0 and T_r have one flush edge each and r>=2. Let e_i be the common edge of T_{i-1},T_i for 1<=i<=r. A label may repeat on consecutive links; that case is allowed throughout.

Assign each shared edge a sign: + if D for that fixed base strictly increases along its entire cyclic block, and - if D strictly decreases. This sign is well-defined by Section 1. Give each link the sign of its label.

The first link has sign +. Indeed T_0 is the unique smallest-D minimum on its sole flush edge and has a subsequent neighbor on that same base. Likewise the last link has sign -, because T_r is the unique smallest-D minimum on its sole flush edge and has a preceding neighbor on that base.

Therefore some pair of consecutive link signs is +,-. Let these be the links entering and leaving T_j, for some 1<=j<r. Their labels e=e_j and f=e_{j+1} are distinct: repeated instances of one label have the same sign. The node T_j is an interior node of a positive component, so these are exactly its two flush edges.

On base e, D(T_{j-1})<D(T_j). If D(T_j)<=4, then their product is strictly less than 16, contradicting (1). Thus

    D_e(T_j)>4.

On base f, D(T_j)>D(T_{j+1}); the same argument gives

    D_f(T_j)>4.                                        (3)

This constructs the claimed peak without reducing the component to three nodes. The neighboring nodes T_{j-1},T_{j+1} need not themselves be one-flush, and other parts of the path may have repeated edge labels or additional two-flush nodes.

## 3. Exact angular threshold

Let A be the angle of T_j at the intersection of the flush lines e,f; let B,C be its other angles. In terms of the two relevant bases, (3) says

    sec^2(A/2) sec^2(B/2)>4,
    sec^2(A/2) sec^2(C/2)>4.                            (4)

First A>pi/2. If A<=pi/2, then one of B,C is at most (pi-A)/2. Denote the smaller by B. Put x=A/2 and y=B/2, so x<=pi/4 and y<=pi/4-x/2. Then

    cos x cos y >= cos x cos(pi/4-x/2) > 1/2.

For completeness, the last strict inequality on 0<x<=pi/4 can be checked without a derivative: cos x>=1/sqrt(2), while 0<pi/4-x/2<pi/4 gives cos(pi/4-x/2)>1/sqrt(2). This contradicts the corresponding inequality in (4).

Now x=A/2 lies in (pi/4,pi/2), and y=min(B,C)/2 <= pi/4-x/2. Thus (4) implies

    cos x cos(pi/4-x/2)<1/2.

Squaring positive quantities and setting s=sin x yields

    2(1-s^2)(1+s)<1,

equivalently

    2s^3+2s^2-2s-1>0.                                 (5)

The cubic has derivative 2(3s-1)(s+1)>0 for s>1/3; its values at 1/sqrt(2) and 1 have opposite signs. Hence it has a unique root s0 in (1/sqrt(2),1), and (5) forces s>s0. Consequently A>2 asin(s0)=alpha0.

The exterior gap between the outward normals to the two sides at this angle is pi-A. It belongs to (0,delta0), and is their circular separation since delta0<pi/2. The two supporting lines may meet outside the polygon; this does not change the angle-normal identity.

## 4. Disjoint peak pairs and matching bound

Apply Section 2 to each positive component and select one resulting pair {e,f}. Different shared-edge components have disjoint used-edge sets, so no selected pair shares an edge with another pair. By Section 3 all pairs are edges of G_delta. They therefore form a matching of size b.

Substitution into (2) proves the announced bounds. In particular the universal estimate follows as a special case from nu(G_delta[used edges])<=floor(E/2), while a sparse short-gap graph gives a stronger polygon-specific restriction.

## 5. The third contact has a strictly larger polygon angle

We use the classical necessary perimeter contact condition: each supporting side of a locally least-perimeter enclosing triangle contains, in its contact face with P, the point where the excircle opposite that side touches the side. In particular a nonflush side's unique contact vertex is that point. This is the excircle/wedge optimality condition described in Ermolaev, [arXiv:1606.02098, Section 1](https://arxiv.org/abs/1606.02098), attributed there to Bhattacharya--Mukhopadhyay. No novelty is claimed for that condition.

Here is the angle amplification, proved directly. Let ABC be any triangle with A strictly larger than its other two angles. Let a=|BC|, b=|CA|, c=|AB|, s=(a+b+c)/2, and set

    x=s-a, y=s-b, z=s-c.

Then a=y+z, b=x+z, c=x+y. Since a is the longest side, x<min(y,z). Let U,V,W be the excircle contact points on AB, AC, BC respectively. Their distances from the relevant endpoints are

    AU=y, AV=z, BW=z, CW=y.

Choose coordinates W=(0,0), B=(-z,0), C=(y,0), A=(X,H), H>0. Because U and V divide their sides in the displayed ratios,

    U=( (xX-yz)/(x+y), xH/(x+y) ),
    V=( (xX+yz)/(x+z), xH/(x+z) ).

Their rays from W therefore have the directions

    (X-yz/x,H), (X+yz/x,H).

On the other hand, the two rays from A to B,C, after a common rotation by pi, have directions

    (X+z,H), (X-y,H).

All four directions lie in the open upper half-plane. The angle subtended there by two points on a horizontal line of height H strictly increases when either endpoint of their horizontal interval is moved outward. Since x<min(y,z),

    yz/x > max(y,z),

and the interval [X-yz/x,X+yz/x] strictly contains [X-y,X+z]. Consequently

    angle UWV > angle BAC = A.                        (6)

Apply this to a selected peak T. Its common flush angle A is obtuse, so it is uniquely largest. The third side is nonflush because the peak is an interior node of a positive component and has exactly two flush edges. By the contact condition, U,V belong to the two polygon contact faces and W is the third side's unique polygon contact vertex. Convexity places the rays WU,WV inside the interior angle of P at W. Thus

    angle_P(W) >= angle UWV > A > alpha0.

The exterior normal gap at W is pi-angle_P(W), strictly smaller than pi-A, the selected peak gap. The case where the peak flush lines meet outside P causes no change: U,V still belong to P and the ray argument at W is unchanged.

The angular amplification has an exact sharp fixed-A lower bound, which considerably strengthens the resulting polygon restriction. Normalize s=1 and put u=tan(A/2)>1. Heron's identity and the half-angle formula give

    yz=u^2 x,   y+z=1-x.

The same coordinates used above satisfy

    X=(y-z)/(1-x),
    H=2u x/(1-x),
    X^2+H^2=1-4u^2 x/(1-x).

Let phi=angle UWV. Taking the dot product divided by the positive magnitude of the cross product of its two direction vectors gives

    cot(phi)=[(1-u^4)(1-x)-4u^2 x]/(4u^3 x).           (7)

For fixed u>1 the right-hand side is strictly increasing with x: it equals

    (1-u^4)/(4u^3 x) - (1-u^4+4u^2)/(4u^3),

whose derivative is (u^4-1)/(4u^3 x^2)>0. Since cot is strictly decreasing on (0,pi), phi strictly decreases with x.

The existence of positive y,z with their specified sum and product gives

    (1-x)^2 >= 4u^2 x.

Because 0<x<1, this is equivalent to

    x <= (sqrt(1+u^2)-u)^2.

Equality holds exactly when y=z, or B=C. Write v=sqrt(1+u^2)-u. In that isosceles case x=v^2, X=0, H=v, and the two direction vectors are (-u^2,v),(u^2,v). Therefore

    phi >= 2 atan(u^2/v),                              (8)

with equality exactly when B=C. The right-hand side strictly increases with u>1: its numerator increases and its positive denominator v decreases. A peak has A>alpha0, hence u>u0. Combining (8) with angle_P(W)>=phi proves

    angle_P(W)>Phi0.

This establishes the claimed approximately 168.2-degree threshold and its complementary adjacent-normal gap. If all polygon interior angles are at most Phi0, every positive component is forbidden, so (2) gives M<=E<=N. The result remains conditional on the explicit cyclic-block input, and is a theorem for a restricted geometric class rather than a universal solution.

## 6. Sharpness: a coalescing three-minimum kite family

We extend Agent 7's [exact positive-excess kite construction](perimeter-positive-chain-agent7.md) to a one-sided family whose maximum polygon angle approaches Phi0. The contribution here is the limiting family and exact threshold; the equal-cost construction and the one-variable global lower-bound argument are credited to that proof.

Let V0 be the unique root near 0.07837774562177823305 of

    P(V)=V^3+3V^2-13V+1=0.

It lies strictly between 0 and 1/6. Put

    F(k,V)=(1-V)^2(1+k^2 V)^2
           -4V k^2(1+V)(2k+1-k^2 V).

At k=1, F(1,V)=(1+V)P(V). At V=V0, reduction by P(V0)=0 gives

    F_V(1,V0)=16(2V0-1)<0,
    F_k(1,V0)=32V0(V0-1).

The implicit-function theorem therefore supplies a real analytic root V(k) for k near 1, with V(1)=V0. Define

    v=sqrt(V), u=(1-V)/(2v), w=kv,
    rho=(1+k^2 V)/(k^2(1+V)), a=rho*u,
    p=w*a^2/(1+a^2), q=u*V/(1+V), d=(1-u*v)/2,
    co=(1-u^2)/(1+u^2), si=2u/(1+u^2),
    b=p/(d*si),
    O=(0,0), A*=(d,0), B*=d(co,si),
    P*=(A*+B*)/2, A=b*A*, B=b*B*.

Let K_k be the quadrilateral with cyclic vertices O,A,P*,B. The notation P* here is a point, not the polynomial P(V). The equal-cost identities proved directly from F(k,V)=0 in Agent 7's manuscript give a triangle T0=OA*B* of perimeter 1, with the two original rays flush, and a second perimeter-one triangle on OA with half-angle pair (a,w). Reflection gives its counterpart on OB. The latter two have one flush side each.

At k=1, rho=1 and a=u, so these three candidates coalesce. The limiting shape satisfies

    (1+u^2)(1+v^2)=4,
    b=(1-V0)/(1+V0)=s0.

Thus u=u0 and v=v0. To check the identity with s0 directly, substitute s=(1-V)/(1+V) into 2s^3+2s^2-2s-1; the numerator is a nonzero constant multiple of P(V). The allowed root ranges identify the desired roots uniquely.

The necessary strict inequalities split into controlled vanishing quantities and continuous positive margins. Along the implicit branch,

    V'(1)=2V0(1-V0)/(2V0-1),
    rho'(1)=-2/(1+V0),
    [d/dk ((1+a^2)(1+w^2))] at k=1
        =-(V0^2-6V0+1)/(2V0)<0.                      (9)

The last sign follows from V0<1/6. Also rho<1 and w>v for every k>1 near 1. Consequently a<u, w>v and (1+a^2)(1+w^2)<4 for all sufficiently small k-1>0. All the quantities u-1, a-1, 1-w, 1-aw, 1-uv, a-q, b-1/2 and 1-b remain positive by continuity.

For clarity, the global-minimality inequalities are recorded as well. On base OA use the functions of Agent 7's fixed-base proof,

    f_Q(x)=-2Q_x+Q_y(1/x-x),
    g_Q(y)= 2Q_x+Q_y(1/y-y),
    G(x)=f_B(x)+2P*_x-1+2 sqrt(q(x-q)).

The root equation gives exactly G(a)=G'(a)=G(u)=0. Moreover G''(a)>0 is equivalent to the strict inequality in (9). The limiting values G(q)>0 and f_B(q)+2A_x-1>0 are strictly positive. All contact margins at the right contact P* and all left margins except the O/B tie remain strictly positive at the limit. The missing singleton left margin is positive for k>1 because f_B is strictly decreasing, f_B(u)=0 and a<u.

These conditions give exactly the two global minima on this base. Indeed the sign-positive region of G'' is an interval, since it is determined by the unimodal function (x-q)/x^2. The unique local minimum at a, the endpoint values G(q)>0 and G(u)=0, and the derivative sign pattern imply G>=0 on [q,u] with zeros only a,u. For x>=u use f>=max(0,f_B) and the strictly increasing lower bound 2P*_x-1+2sqrt(q(x-q)); for x<=q use the displayed strict small-x bound. Reflection treats OB.

The other two bases remain strictly above perimeter 1. In the orthonormal frame of AP*, put O=(X,H), B=(Y,J), ell=|P*-A| and c=H/(sqrt(X^2+H^2)+X). At the limiting kite all of the following inequalities hold strictly:

    H>0, J>0, c>J,
    -2X+H(1/J-J)+2ell-1>0,
    G2(J)>0, G2(c)>0, G2'(c)<0, G2''(c)>0,

where G2(x)=-2X+H(1/x-x)+2Y-1+2sqrt(J(x-J)). In particular G2(c)>0.0023559 at the limit. They persist for k sufficiently close to 1. The same one-variable derivative-shape argument from the original kite proof gives strict positivity on [J,c]; the small-x bound and increasing bound past c cover the rest of the domain. Reflection treats P*B. The flush lemma therefore exhausts all possible minima and proves that K_k has exactly the stated three geometric minima for every sufficiently small k-1>0. Their flush sets are {OA},{OA,OB},{OB}, a positive component.

All limiting strict signs used above, convexity and the derivative signs in (9) are verified by the standard-library exact interval checker [positive_component_limit_agent4.py](../sims/positive_component_limit_agent4.py). It brackets V0 between the exact decimals 0.07837774562177823305175 and 0.07837774562177823305176, checks the opposite polynomial signs and strict derivative, and evaluates the remaining expressions using rational interval arithmetic with outward integer-square-root bounds. Displayed decimal values are not used in assertion decisions. This is a finite endpoint certificate supporting a continuity/implicit-function proof, not a finite numerical scan offered as an all-parameter theorem.

Finally, at k=1 the vertices A,B,P* are exactly the three extouch points U,V,W of T0. The angle at P* is Phi0 by the equality case of (8), the angle at O is alpha0<Phi0, and the other two polygon angles are acute. Thus the maximum polygon angle tends to Phi0 as k decreases to 1. For k>1 it is strictly greater than Phi0 by Section 5. This proves sharpness of the positive-component exclusion threshold. Applying Agent 7's arbitrarily small analytic asymmetric equal-cost deformation for each fixed k>1 separates the three congruence classes while preserving the strict margins and arbitrarily small excess above Phi0.

## 7. Scope and next obligation

The new contribution is the sign-change/peak reduction for arbitrary positive components, its matching consequence, and the sharp fixed-apex-angle amplification to the third-contact polygon vertex, yielding the explicit Phi0 restriction. The cyclic ordering, fixed-base monotonicity, comparison (1), and component incidence identity are explicit dependencies on Agent 94. The cubic threshold is an analytic consequence of the two base products and is stated with its exact root. The standard excircle contact condition is credited explicitly.

This theorem does not prove that the two peak edges are adjacent in the polygon, that their intersection belongs to the polygon, that different peaks have different third-contact vertices, or that each positive component can be charged to an unused edge. The vertex map is not claimed injective. A universal M<=N theorem still requires a genuine global geometric constraint beyond this normal-fan matching obstruction. In particular a geometric picture consisting solely of the three flush sets {a},{a,b},{b} is not a classification of arbitrary positive components.

The tempting iteration "both edges incident to the third-contact vertex are used, so a larger positive peak occurs there" is false in the existing [exact five-minimum pentagon](perimeter-five-agent7.md). Its sole positive peak T0 has third contact P. Both edges AP and PB are used by the two further isolated one-flush minima, yet there is no second two-flush minimum or second positive component. The unused edge is the truncation edge A0B0 elsewhere. A successful global charging argument must handle this transfer through used singleton components; an increasing-angle chain of peaks alone is insufficient.
