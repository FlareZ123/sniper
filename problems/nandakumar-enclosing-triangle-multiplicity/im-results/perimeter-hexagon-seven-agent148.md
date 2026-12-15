# Seven distinct least-perimeter enclosing triangles on a strictly convex hexagon

Agent 148, 2026-12-15. Author-level complete construction for the perimeter companion and Director task #5644. **There is a strictly convex hexagon with exactly seven geometrically distinct global minimum-perimeter enclosing triangles, all pairwise noncongruent.** Thus the proposed bounds M(P)<=N and f(P)<=N are false. Combined with Agent 6's separately established hexagon upper bound seven, this gives the sharp maximum seven for both counts (upper-bound review remains separate). No assertion of external priority or a new solved-original count is made.

The construction uses a rational two-angle seed, two stable leg roots, one scalar far-base root, and three nested scalar orientation IVTs. The global proof on every edge uses only explicit support lower bounds, not a local optimization or an assertion that stationary solutions are automatically global. The self-contained certificate [perimeter_hexagon_seven_agent148.py](../sims/perimeter_hexagon_seven_agent148.py) checks 312 strict signs by outward-rounded 192-bit integer dyadic intervals; exact equalities are proved below. Its floating-point conversions are display only. In particular it uses no numerical optimizer, sampled domain, or external library beyond Python's standard library. The decimal root brackets below specify their outward dyadic enclosures as implemented in the certificate; the dyadic endpoints are the actual certified endpoints.

## 1. Half-angle and support preliminaries

For a triangle with half-angle tangents x,y,z>0, xy+xz+yz=1. At semiperimeter one its side joining the vertices with tangents x,y has length 1-xy, and the excircle opposite that side touches it at distance xz from the x vertex. These identities follow from the tangent lengths of the incircle: the tangent length from x is proportional to 1/x, hence equals yz after dividing by 1/x+1/y+1/z. The opposite excircle reverses the two incircle tangent distances on that side. Also z=(1-xy)/(x+y).

For an oriented polygon edge use orthonormal coordinates in which its endpoints are (0,0),(ell,0) and the polygon is in y>=0. For any triangle with this supporting base and positive base half-angle tangents x,y, xy<1, both other sides can be moved inward to support the polygon. For vertices (X_i,H_i), set

    f_i(x)=-2 X_i+H_i(1/x-x),  g_i(y)=2 X_i+H_i(1/y-y),
    f=max_i f_i,  g=max_i g_i.

The left and right triangle base vertices then have abscissae -f/2,g/2. Indeed cot(alpha)=(1/x-x)/2 for base angle alpha. Therefore its perimeter is (f+g)/(1-xy). We will construct in semiperimeter-one units and divide all coordinates by two for the global proof, so the target inequality is

    F(x,y)=f(x)+g(y)+xy-1 >= 0.

A global minimizing enclosing triangle exists by compactness (bounded perimeter bounds diameter, the polygon has positive area, and a vertex of the containing triangle lies within its diameter of a fixed polygon point). Each side must support the polygon, since moving a nonsupporting side inward strictly decreases perimeter. At least one side is flush with a polygon edge: otherwise the three supporting vertices remain fixed on a small common rotation of the three support normals with their gaps unchanged. The perimeter at fixed angle gaps is linear in the three support offsets (side lengths are linear in them), which on this rotation are sinusoids. Hence perimeter is A cos t+B sin t with negative second derivative at the candidate minimum t=0, impossible. These facts reduce global minimization to the six bases.

## 2. A seed peak and the two exact leg ties

Set

    u=1.75245, v=0.349249, w=(1-uv)/(u+v),
    sigma=2u/(1+u^2), Q=(u^2-1)/(1+u^2),
    e1=(1,0), e2=(-Q,sigma), O=(0,0),
    A*=(1-uv)e1, B*=(1-uw)e2.

The rational decimals are exact. O,A*,B* are a triangle of semiperimeter one, with half-angle tangents u,v,w respectively, by uv+uw+vw=1 and the preceding side formula. Its free-side opposite excircle contact is

    W=(w A*+v B*)/(v+w)=c e1+d e2,
    c=w^2(1+u^2)/(1+w^2), d=v^2(1+u^2)/(1+v^2).

For the last equality use (u+v)(1+w^2)=(u+w)(1+v^2)=(v+w)(1+u^2), which follows directly from the angle-sum identity. Thus W is exactly on A*B* (not merely numerically close).

For s=v,w define

    E(k,s)=k^2(1+s^2)(2k+1-k^2 s^2)/(1+k^2 s^2)^2.

Choose k_s with E(k_s,s)=u^2 in the corresponding brackets below:

    k_v in [1.08743528229741251516368191916090753963,
            1.08743528229741251516368191916090753965],
    k_w in [1.02750658755245327479759142119355194246,
            1.02750658755245327479759142119355194249].

The certificate proves opposite signs and E_k>0 (the sign of 3k+1-s^2 k^2(k+3)), so these roots exist uniquely in the brackets. Put

    r_s=(1+k_s^2 s^2)/(k_s^2(1+s^2)),
    x_s=u r_s, y_s=k_s s,
    a=2 y_w x_w^2/((1+x_w^2)sigma),
    b=2 y_v x_v^2/((1+x_v^2)sigma), A=a e1, B=b e2.

In the half-scaled leg OA frame with origin O, the left contact B has height p=y_v x_v^2/(1+x_v^2), and the right contact W has height q=u v^2/(1+v^2)=x_v y_v^2/(1+y_v^2). Reflection across the angular bisector interchanges v,w and a,b. Thus both selected pairs have the exact stationarity identities p=y_s x_s^2/(1+x_s^2), q=x_s y_s^2/(1+y_s^2)=u s^2/(1+s^2). For any eventual base origin on the leg these heights do not change.

The corresponding selected lower support cost is exactly one, as follows. In half-scaled coordinates write G(x)=f_B(x)+2 X_W-1+2 sqrt(q(x-q)), with the analogous reflected expression. At the peak (u,s) we have G(u)=0: the two selected lines support the peak triangle, the right height equation gives sqrt(q(u-q))=q/s, and the peak perimeter is one. This remains true using the near or far endpoint of the opposite leg for the left term. Since E(k_s,s)=u^2, direct clearing of positive denominators yields

    (k_s-1)x_s^2+(k_s+1)x_s/u=2,
    p(s+y_s)(1+1/(u x_s))=2 s y_s,
    u-x_s=q(1/s^2-1/y_s^2).

Multiplying the last two identities in factored form gives

    p(u-x_s)(1+1/(u x_s))=2q(1/s-1/y_s).

This is exactly G(x_s)-G(u)=0, since sqrt(q(x_s-q))=q/y_s. Also G'(x_s)=0 by the left height stationarity. These equalities are independent of the cuts and the added vertex, whose strict support feasibility is checked after construction.

## 3. Exact far base AW and the first cut endpoint

In unscaled orthonormal coordinates based at A, with unit e_D=(W-A)/|W-A| and inward n_D=rot90(e_D), write O=(X,H), B=(Y,J), delta=1-Y, C0=X/H. Define for z>0

    x=J(1+z^2)/2, y=1/z, p=2x^2/(z(1+x^2)),
    R_D(z)=-delta+J z+(p/2)(1/x-x)-C0 p.

Choose a root z_D in

    [4.16290336269879987770694715371668,
     4.16290336269879987770694715371669].

The exact opposite endpoint signs of R_D prove existence by IVT. Let x_D,y_D,p_D be its values and A0=(1-p_D/H)A. The near contact A0 has AW-frame coordinates (C0 p_D,p_D). The right contact B has height J=2x_D y_D^2/(1+y_D^2); the left height is p_D=2y_D x_D^2/(1+x_D^2). For these two chosen supporting lines, in unscaled coordinates f+g+2xy=2: at the root f=2delta-2J z_D, while g+2xy=2Y+2J z_D. Thus the triangle has semiperimeter one exactly. No claim about another root outside the specified bracket is needed.

## 4. Three scalar orientation IVTs: truncation and the split far edge

We first establish a reusable inverse contact lemma. Fix a base line through Z, oriented by

    e(t)=((1-t^2)/(1+t^2), 2t/(1+t^2)), n=rot90(e),
    p=n dot (L-Z), q=n dot (R-Z), Delta=e dot (R-L), L2=|R-L|^2.

The contacts L,R are ordered for the left and right sides. Suppose p,q>0 and a number B_t satisfies

    B_t^3-(L2+2 Delta)B_t+2 L2=0,
    p q B_t^2=(1-B_t)[(B_t-Delta)^2+(q-p)^2],
    0<B_t<1, k=B_t-Delta>0.

Here B_t is the enclosing triangle's base length, not a polygon edge length. Put m=1-B_t and H0=k^2+(q-p)^2. Define

    C_a=(k+(q^2-p^2)/k)/2, C_b=(k-(q^2-p^2)/k)/2.

The cubic yields H0=m(B_t^2-L2) and (1+m)(B_t^2-L2)=2 B_t k. The product equation gives pq=m H0/B_t^2. Consequently

    C_a^2+p^2=C_b^2+q^2
      =H0(H0+4pq)/(4k^2)
      =H0^2(1+m)^2/(4 k^2 B_t^2)=m^2.

Define alpha,beta in (0,pi) with cosines C_a/m,C_b/m and sines p/m,q/m. Their sum is <pi because their cosine sum k/m>0. The identities

    H0=4m^2 cos^2((alpha+beta)/2),
    k=2m cos((alpha+beta)/2) cos((alpha-beta)/2)

show that the ratio of these two half-sum/half-difference cosines is H0/(2mk)=B_t/(1+m). Thus the positive half-angle tangents

    x=p/(m+C_a), y=q/(m+C_b)

satisfy xy=m. The left and right lines through L,R with angles alpha,beta meet the base at X_L-C_a and X_R+C_b; the base length is Delta+C_a+C_b=B_t=1-xy. Hence the triangle has semiperimeter exactly one and p=m sin alpha=2y x^2/(1+x^2), q=m sin beta=2x y^2/(1+y^2). This proves sufficiency of the two equations with the strict signs, not merely necessity of the cubic.

Use the lemma three times in succession, with the following rational outer brackets:

| Label | Z | L | R | t interval | B_t interval |
|---|---|---|---|---|---|
| L | A0 | B | A | [-.3909492505840592877227070630,-.3909492505840592877227070629] | [.9297,.9299] |
| C | W | A | B0 | [3.10972712125248529081436,3.10972712125248529081438] | [.9106,.9108] |
| E | B | A | B0 | [3.53752917052215246544910,3.53752917052215246544912] | [.8826,.8828] |

For L, after finding t_L, define B0=b0 e2 with b0=(n_L dot A0)/(n_L dot e2). Thus B0A0 is precisely its base line. Next solve C and E independently with this B0. Define the extra vertex Y0 as the intersection of W+lambda e_C and B+mu e_E, i.e.

    lambda=cross(B-W,e_E)/cross(e_C,e_E), Y0=W+lambda e_C.

For each of the three rows, the interval code proves the cubic has strictly positive B_t derivative and opposite signs at the two B_t endpoints uniformly for t in its bracket and all earlier parameter boxes. Therefore its unique root inside the B_t bracket is continuous in t. At each t endpoint the script refines the cubic root by monotone exact interval bisection and proves opposite signs of the product residual. IVT gives the desired t root. Uniformly refined B_t boxes are retained for subsequent checks. Thus the nested IVTs produce actual real solutions of the algebraic equations, not a floating-point root or an unverified multivariate solver result.

The polygon is the convex hull of A0,A,W,Y0,B,B0 in that order. For orientation, the unscaled coordinates are approximately

    A0=( .23488992056536, 0), A=( .32359936173688, 0),
    W =(-.09100734729019,.38103322503375),
    Y0=(-.20146628494249,.46026764201931),
    B =(-.31217448631724,.52829433313934),
    B0=(-.28179438817407,.47688195194640).

All six edge vectors are nonzero and every nonincident vertex is strictly on the inward side of every edge, certified by integer interval cross products. Thus the polygon is strictly convex, with exactly six extreme vertices. The leg edge orientations are as specified. The C and E directions must agree with the polygon orientations: their support lines go through W,Y0 and Y0,B, respectively, and the inverse lemma gives positive heights p,q of actual nonincident polygon vertices on their left side. Strict convexity forces that to be the inward orientation. The same argument applies to L. The polygon is contained in the peak triangle: the two leg halfplanes contain it by convexity, W is exactly on A*B*, and the other five vertices have strictly positive inward cross products on that free side. The two peak extouches are interior to the polygon leg edges (a0<uw<a, b0<uv<b); this and the vertex cross products are certified.

## 5. All seven feasible triangles and distinct shapes

In cyclic order the six single-flush candidates use these contacts and half-angle pairs; base 4 is reflected, with origin B0, to preserve the near-to-far orientation:

| Base index | Edge | Left contact | Right contact | Base half-angle pair |
|---|---|---|---|---|
| 0 | A0A | B | W | (x_v,y_v) |
| 1 | AW | A0 | B | (x_D,y_D) |
| 2 | WY0 | A | B0 | (x_C,y_C) |
| 3 | Y0B | A | B0 | (x_E,y_E) |
| 4 | B0B (reflected) | A | W | (x_w,y_w) |
| 5 | B0A0 | B | A | (x_L,y_L) |

In the half-scaled base frame the script proves x,y>0, xy<1, and all ten strict comparisons of the two selected f_i,g_i against every other vertex. It also proves the base extouch lies strictly between the polygon edge endpoints, by X_L-H_L(1/x-x)/2+xz/2. Each pair is therefore a containing triangle with precisely one flush side. Their exact costs and stationarity were proved in Sections 2-4 (the code's interval enclosures of zero residuals are only diagnostics). The seventh triangle is the peak, with the two leg edges flush, and W alone on its free line. Its containment has already been proved.

The seven unique largest half-angle tangents are strictly ordered, as certified:

    x_E < z_L < z_C < z_D < x_v < x_w < u,

approximately .9723698965, 1.3483280454, 1.3903939239, 1.4710498975, 1.5113732072, 1.6629292814, 1.75245. Each strictly exceeds the other two tangents in its triangle. Thus their largest angles differ and the seven triangles are pairwise noncongruent. All share perimeter one in the half-scaled polygon.

## 6. Global minimality and exhaustion, not just seven stationary points

The following one-variable support bound is adapted from the earlier positive-chain construction, but the proof and all strict signs are included. Work in a half-scaled base frame. For any chosen contacts L,R of positive heights p,q, x>q, AM-GM gives

    F(x,y) >= G_{L,R}(x)
     = -2 X_L+p(1/x-x)+2 X_R-1+2 sqrt(q(x-q)),

with equality in the right AM-GM term only at y=sqrt(q/(x-q)). In fact q/y+(x-q)y>=2 sqrt(q(x-q)). For x<=q, use f_L(x)>=f_L(q), g>=2 ell, xy>0. At an exact stationary one-flush cost-one pair, G(x)=G'(x)=0 by the established height identities. Also

    G''(x)=2p/x^3-sqrt(q)/(2(x-q)^(3/2)).

Its positive set is an interval, since it is equivalent to (x-q)/x^2>(q/(16p^2))^(1/3) and the left side increases up to 2q and then decreases. Thus G' decreases, then increases, then decreases (possibly some intervals empty). There is at most one local minimum in x>q: a negative-to-positive derivative crossing can occur only in the strictly increasing part, and stationary endpoints of that part cannot give another local minimum. A known zero with G''>0 is that unique local minimum. If both endpoints of a finite interval containing it are nonnegative, G is nonnegative throughout, with no other zeros except any zero endpoint. Otherwise a negative interior minimum or an additional interior zero would force another local minimum. This also applies at x=q by continuity.

**All six bases: small x.** For their respective contacts in Section 5 the certificate proves f_L(q)+2 ell-1>0 and G(q)>0. Thus x<=q cannot minimize. It proves G'' at the exact stationary x is positive in every case.

**Bases 1,2,5.** Let c be the unique positive zero of the strictly decreasing f_L(x), namely p/(sqrt(X_L^2+p^2)+X_L). The exact signs give q<x<c and G(c)>0. The derivative-shape lemma gives G>=0 on [q,c] with only the designated zero. Beyond c, use f>=0 (base origin vertex) and g_R+xy-1>=2 X_R-1+2 sqrt(q(x-q)), which is strictly increasing and positive at c. Therefore the designated triangle is the only cost-one triangle on each of these bases.

**Bases 0,4.** For the far endpoint L of the opposite leg, the exact ties give G(x_s)=G'(x_s)=G(u)=0, and the certified q<x_s<u, G''(x_s)>0 and G(q)>0 imply G>=0 on [q,u] with exactly these two zeros. For x>=u switch the left lower support to the near endpoint L' of the opposite leg (B0 on base 0, A0 on reflected base 4). Both endpoints lie on the peak side, so G_{L',R}(u)=0 exactly. Let c' be the positive zero of f_{L'}. The certificate proves u>2q, c'>u, G_{L',R}''(u)<0 and G_{L',R}(c')>0. The criterion for G'' and decrease of (x-q)/x^2 beyond 2q imply strict concavity on [u,c']. The chord from zero at u to the positive value at c' proves strict positivity for u<x<=c'. For x>=c' use f>=0 and the increasing right AM-GM term as before. Each of these bases therefore has exactly its singleton and the peak.

**Base 3 (Y0B).** The usual bound with L=A,R=B0 gives G(5)>0 and q<x_E<5, and the derivative-shape lemma proves nonnegativity on [q,5] with only the designated zero. For 5<=x<=9 switch the right lower support to A0, keeping L=A. Write q2 for the height of A0. The exact signs give q2<5, G_{A,A0}(5)>0, and

    sqrt(q2/(9-q2))-p(1+1/25)>0.

The last expression is a uniform lower bound on G_{A,A0}'(x) over [5,9], so this entire interval is strictly excluded. For x>=9 use f>=0 and the increasing right AM-GM lower term with A0; its value at 9 is strictly positive by the certificate. Thus base 3 has only the designated minimum too.

At each retained x, equality in AM-GM specifies the unique y, either its stationary partner or s at the peak. With those angles the supporting lines themselves are unique. All other triangles on every edge have perimeter >1. The flush lemma exhausts global minima, and the common peak counted on bases 0 and 4 is one triangle. Hence there are exactly seven geometric minima and exactly seven congruence classes. This proof does not depend on the previously proved universal hexagon upper bound to establish exact attainment by this particular polygon.

## 7. Reproduction, scope and remaining review

Run python3 problems/nandakumar-enclosing-triangle-multiplicity/sims/perimeter_hexagon_seven_agent148.py. Expected certificate: CERTIFIED seven distinct globally least-perimeter enclosing triangles; 312 strict interval signs. Its arithmetic uses integer floor/ceiling, integer square roots and exact rational input strings. Interval operations enclose all real parameter choices allowed by the nested IVTs; uniform endpoint signs establish existence, not merely approximate equal-cost residuals. The construction originally arose from an exploratory nonlinear search; the first plausible numerical candidate failed full support checking, and was discarded. Neither candidate search nor numerical global optimization is part of the proof.

The seven-class construction refutes the N upper conjecture in both counts. If Agent 6's independent upper bound of seven is accepted, the exact hexagon maximum is seven; it remains to independently review that upper theorem and this complete construction. The general upper floor(3N/2), the sharp smaller-order bounds and the all-order lower N are unaffected. This is a perimeter companion, not a new count of solved original problems. In particular no priority assertion concerning the original MathOverflow question or published literature is made.
