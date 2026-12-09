# Four-spoke pentagon reduction and exact genuinely residual examples (Agent 77)

8 December 2026 UTC, Issue #4251. Author-level companion to A26/A100/A84; not another original count. The universal strict convex pentagon maximum remains 4 or 5. This note gives a new diagonal criterion (including its equality case), an exact scalar reduction of four-spoke tilings, and two rational minimum-four pentagons outside the earlier ten weighted-triangle tests. The second is outside every diagonal criterion as well.

## 1. Notation and a new robust diagonal criterion

Let ABCDE be a strictly convex CCW pentagon, with unique signed vertex radii s_P given by boundary lengths PQ=s_P+s_Q. We treat the no-ear case: every diagonal PQ>s_P+s_Q. Then s_P>0, by the strict triangle inequality across the two sides incident at P. The five half-gaps m_PQ=(PQ-s_P-s_Q)/2 are positive. See [A84](review-and-weighted-pentagon-agent84.md) for the weighted-triangle and ear criteria; [A26](constructive-dissection-agent26.md) for the near-triangle two-piece lemma and exact two-piece quadrilateral test. Pitot's converse for strict convex quadrilaterals is used throughout.

**Theorem 1 (including equality).** If for some diagonal AC the strict quadrilateral ACDE admits a two-piece tangential dissection, then ABCDE admits a four-piece tangential dissection. This does not require the two-piece criterion to hold strictly.

Proof. Write m=(AC-s_A-s_C)/2>0. The opposite-side pair AC and DE has positive Pitot imbalance m; the other has negative imbalance, so the two-piece seam must join interior points X of AC and Y of DE, with |X-Y|=m and AX+EY=EA+m. These are precisely the two-piece equations, obtained by adding and subtracting the Pitot identities of the two tiles. Move C to C_e=C+e*w, where w=(D-C)/CD and e>0 is small. The residual quadrilateral A C_e D E is strict; ABC C_e is a strict near-triangle, tending to the nondegenerate triangle ABC, so it admits a two-piece dissection by A26's lemma.

Keep Y fixed and use X_e on AC_e with AX_e=EA+m(e)-EY, where m(e)=(|AC_e|+DE-|C_eD|-EA)/2. This stays interior for sufficiently small e. Put u=(C-A)/AC, n=(X-Y)/m and x=AX. The derivative at zero is m'(0)=(1+u dot w)/2>0 and

    X'_0=m'(0) u + (x/AC) (w-(u dot w)u).
    (|X_e-Y|-m(e))' at zero
       =m'(0)(n dot u-1)+(x/AC) n dot (w-(u dot w)u) < 0.

Indeed both w and Y-X have strictly positive components along the left normal to u by strict convexity, whereas n has strictly negative such component. Also n dot u<1. Hence the seam trial distance is strictly below m(e) for small e>0. At both ends of the admissible parameter interval the distance is strictly above m(e) by the strict triangle inequalities in the quadrilateral (A26). The IVT supplies an interior seam of length exactly m(e). Each of the two quadrilaterals therefore splits into two. This proves the theorem, including an originally tangent minimum of the two-piece distance function.

An explicit test using only one clamped quadratic is as follows. Put M=A+(s_A+m)u, Q=E+s_E v, v=(D-E)/DE. The seam endpoints satisfying the sum equation are X=M+t u and Y=Q-t v, for

    max(-s_A-m,-s_D) < t < min(s_C+m,s_E).
    |X-Y| = |Q-M-t(u+v)|.

The closed interval minimum is attained at the clamped projection t=(Q-M) dot (u+v)/|u+v|^2 (constant if u+v=0). The endpoints have distance >m. Thus minimum <=m is necessary and sufficient for this diagonal's complement to split into two, and is sufficient for the pentagon to split into four. In particular |Q-M|<=m suffices: the earlier three-piece weighted test for the pair A,C fails at the opposite edge contact Q, but that failure itself is now constructive. Equality is included.

## 2. Exact one-center four-spoke criterion

Fix the original vertex A as one spoke endpoint. For cyclic endpoints A,X,Y,Z with X in relative interior BC, Y in CD and Z in DE, let e_1,e_2,e_3 be the three unit side directions from B,C,D respectively. Let X_0,Y_0,Z_0 be the three boundary contacts (at distance s_B,s_C,s_D from the respective initial vertices). Set X=X_0+x e_1, Y=Y_0+y e_2, Z=Z_0+z e_3. The four tiles ABXO, XCYO, YDZO, ZEAO are strict convex quadrilaterals iff these three endpoints are side-interior and O is strictly interior to the convex quadrilateral AXYZ. (At each boundary corner this follows from strict convexity of the input, and at O from its location inside AXYZ.)

Write r=|O-A|-s_A. The four Pitot equations are equivalent to

    x+y+z=0,
    |O-X|=r+x,
    |O-Y|=r+x-z,
    |O-Z|=r-z.

For example AB+OX=BX+OA gives the first spoke length; XC+OY=CY+OX gives OY=OX+x+y; YD+OZ=DZ+OY gives OZ=OY+y+z; ZE+OA=EA+OZ gives OZ=r-z. Eliminating gives the displayed system, and conversely these relations imply all four balances.

**Theorem 2.** For each A, compute for a trial O

    U=O-X_0, W=O-Z_0, r=|O-A|-s_A,
    x=(|U|^2-r^2)/(2*(U dot e_1+r)),
    z=(|W|^2-r^2)/(2*(W dot e_3-r)),
    y=-x-z.
    F(O)=|O-(Y_0+y e_2)|-(r+x-z).

A strict four-spoke dissection at A exists iff there is a trial O with F(O)=0, both denominators nonzero, offsets in (-s_B,s_C),(-s_C,s_D),(-s_D,s_E) respectively, all three prescribed spoke lengths positive, and O strictly inside AXYZ. Squaring the first and third spoke equations cancels x^2 and z^2 to give the formulas. Conversely the positivity conditions justify taking the positive square roots. The denominator for x is positive in a genuine tiling: U dot e_1+r=(O-X) dot e_1+|O-X|>0 since O is off the supporting line. Similarly the denominator for z is negative. Thus there are no lost exceptional solutions. A sign-changing continuous path in the feasible domain gives a rigorous IVT certificate. This is a scalar equation in the two coordinates of O, with explicit open constraints, not a general quantifier-elimination search.

## 3. Exhaustive small seam-graph reduction, and the remaining two-center lane

For completeness the following also establishes the lower bound used in the certificates, without assuming that dissections are face-to-face. Split the seam graph at every boundary endpoint and interior junction; suppress interior degree-two collinear vertices. Every interior vertex has seam degree >=3, since a degree-two nonstraight bend would force a reflex tile angle. The graph including the polygon boundary is connected: a generic segment from a tile interior to the boundary crosses consecutive tiles, and the individual tile boundaries are connected. Euler gives e=i+k-1 for i interior vertices, e internal edges, k tiles. When k<=4 no tile can have no positive-length boundary side: each of its four sides needs a neighbor and a convex neighbor cannot touch two distinct sides in positive-length segments without intersecting the tile interior. Thus the interior-interior seam graph has no cycle (a cycle would enclose a tile with no boundary side). For i>0, 3i<=e+i-1, so i<=k-2.

A leaf separated by one straight chord is a tangential ear. Its boundary arc has two original corners B,C and endpoints X on AB, Y on CD. Pitot requires XB+CY-BC-XY=0. This expression is nondecreasing as X moves toward A or Y toward D by the triangle inequality, and its maximum is s_A+s_D-AD<0 in the no-ear case. Thus such leaves cannot occur. For k<=2 this already excludes tilings. For k=3, i=0 has a chord-ear, and i=1 has exactly three spokes to distinct boundary endpoints, no adjacent collinear pair (else ear). Each tile has exactly one original corner between endpoints, so the endpoints are two original vertices A,C and one point Q in the interior of DE. Three Pitot equations force Q to be the contact DE and |OA|=s_A+r, |OC|=s_C+r, |OQ|=r>0, with O strictly inside ACQ. For any pair of sites U,V of radii s_U,s_V, write m=(UV-s_U-s_V)/2 and M their gap center. Then r>m by strict triangle inequality. If O=sum lambda_P P has all barycentric weights positive, the variance identity gives

    sum lambda_P (|M-P|^2-(s_P+m)^2)
      = |M-O|^2 + (r-m)(2 sum lambda_P s_P+r+m) > 0.

The U,V powers vanish, so the third site has strictly positive power. This proves necessity of each strict weighted-triangle test, and is enough for the exclusions below. A84 proves sufficiency as well.

For k=4 and no ear, i=0 impossible. If i=1, e=4 and degree three would leave a boundary-boundary chord cutting off a sole tile, an ear. Degree four gives four distinct spokes and every sector angle <pi (otherwise ear/reflex); counting strict corners yields exactly one original endpoint, hence the five rotations of Theorem 2 exhaust that topology. If i=2, e=5, both interior degrees equal three with exactly one edge OT between centers and two spokes from each to the boundary. All four boundary endpoints are distinct: repeated endpoints from different centers would form a triangle cycle OTQ enclosing tiles with no positive-length boundary side. There are no additional seams. Neither center's two boundary rays can be collinear (ear); at a T-junction a boundary ray may be collinear with OT. Let c=0,1,2 be the number of such flattened interior angles and a be the number of original endpoints. Counting strict tile corners gives 16=(5+a+2(4-a))+(6-c), so a+c=3. The two outer arcs of the end tiles each contain one original corner, and each of the two middle arcs contains as many original corners as the number of flattened angles in that tile. If c=2 the flattened angles must belong to different middle tiles, since otherwise the straight line through the two centers cuts off a single ear. Thus all unrestricted four-piece topologies are a four-spoke star or these double-Y templates, with T-junctions expressly retained.

In the nonflat double-Y case, by rotation/reflection the four endpoints are A,C,D,Q with Q interior EA, and spokes OA,OC,TD,TQ plus OT. The four tiles ABCO, CDTO, DEQT, QAOT have the following exact reduction. Put r=OA-s_A. The first Pitot identity gives OC=s_C+r. The second gives TD=s_D+OT-r; the third and fourth give TQ=EQ-s_E+OT-r and TQ=s_E-EQ+OT-r, so EQ=s_E. With t=TQ>0 the remaining conditions are

    OA=s_A+r, OC=s_C+r,
    TD=s_D+t, TQ=t, OT=r+t.

Also r>m_AC by the strict triangle inequality. Conversely these equations with Q the contact and all four indicated tiles strict convex and forming the seam partition imply their tangentiality. This reduces the nonflat double-Y to two inward gap circles tangent to one another; the one- and two-flat templates are not discarded. No claim that these double-Y equations always admit a solution is made.

## 4. Two exact residual examples, each of minimum four

The vertices below are in CCW order, scaled by 1/1000:

    P1 = ((0,0),(1288,-2172),(1000,0),(960,127),(568,744)).
    P2 = ((0,0),(788,-605),(1000,0),(1042,125),(900,4000)).

The exact [rational interval certificate](../sims/check_pentagon77.py) proves all strict convexity determinants (all vertices against all edges), positive radii, and positive diagonal gaps. It computes for each rotation A,B,C,D,E the three gap tests for the one-edge triangle ACD and for ACQ, with Q the DE contact and radius zero. Every one of these ten triples has a strictly negative test in BOTH examples. Therefore no prior A84 sufficient four-piece triangle test succeeds; no ear or <=3 tiling exists by Section 3.

For P1 the AC gap disk contains Q strictly, so Theorem 1 alone supplies four pieces. Also a direct four-spoke certificate takes A to be the third input vertex and O=(u,-77/1000), with u in [6000/10000,6001/10000]. The exact endpoint F intervals have opposite signs: approximately +0.0000306356 and -0.0000925344. All feasibility conditions hold on the entire bracket, so IVT gives four pieces.

P2 is more significant: even the entire infinite line of possible chord vectors in Theorem 1 stays farther than the required m from zero, for EACH of the five diagonal complements. The checker verifies det(Q-M,u+v)^2-m^2|u+v|^2>0, with approximate positive margins 0.1757283, 3.8309687, 2.0017793, 0.0127695, 0.1354230. Thus none of the five complements admits a two-piece dissection. A four-spoke root nonetheless exists, taking A as the first input vertex and O=(u,3/20) for u in [6988/10000,6989/10000]. Endpoint F values are approximately -0.0000521269, +0.0000638444. On the full bracket the three offsets are enclosed in [-0.021558,-0.021389], [0.015871,0.016194], [0.005363,0.005518]; the four strict interior determinants exceed 0.1636,0.0130,0.0792,0.0269 respectively. Every side-interiority and positive-spoke condition is verified over the full interval. IVT therefore proves a four-piece dissection, independent of any floating-point root solve.

The certificate uses exact Fraction arithmetic, and each square root is bounded outward by integer isqrt at scale 10^12. For a nonnegative rational q the floor of 10^12 sqrt(q) equals isqrt(floor(10^24 q)). Only printed decimal approximations use float. All sign assertions and the IVT-bracket constraints passed locally. The proofs use ordinary analytic Euclidean geometry; no Lean kernel check claimed. Since every exclusion and witness sign is strict, each example also lies in an open family of exactly-four pentagons outside the indicated earlier tests.

## 5. Current frontier

The earlier weighted triangle criteria and Theorem 1 do not exhaust the no-ear pentagons: P2 is a rigorous obstruction to that proposed strategy, but is NOT a five-piece counterexample. Theorem 2 is a constructive route outside all those criteria, and Section 3 exhausts the small topologies while including T-junctions. A proof that some star or double-Y always exists, or an exact obstruction to all five stars and every double-Y template for one rational pentagon, would decide the sharp worst case. The universal five-piece upper bound and known exact-four lower examples are unchanged. Independent mathematical review and scoped external priority of the companions remain pending.
