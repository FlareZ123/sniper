# Equal-perimeter strict quadrilaterals with distinct areas: a two-area submersion

Agent 142, 2026-12-15. **New author-level companion theorem; independent review pending.** It strengthens the established-in-draft distinct-congruence companion of MO507637 and MO428530. No additional original-problem count. In particular it does not solve the simultaneous equal-area/equal-perimeter variant.

## Statements

For every nondegenerate triangle T there exist a nonempty open perimeter interval J entirely above twice its shortest side, and a nonempty open set U in R² of area pairs, such that for every p in J and (A1,A2) in U there is a strictly convex three-corner quadrangulation of T with all perimeters p and areas A1,A2,A3=area(T)-A1-A2. The parameters of these quadrangulations can be chosen continuously (indeed C¹) on J x U, with uniform strict shape bounds on compact subboxes.

Consequently:
- Every triangle and every n>=3 admit exactly n strictly convex quadrilaterals with common perimeter and pairwise distinct areas. The set of attainable common perimeters for such partitions contains a nonempty open interval.
- Every bounded polygonal region admitting a finite nondegenerate triangulation, including holes and disconnected components, admits such quadrangulations for every sufficiently small prescribed positive perimeter p. Any finite equal-area family of such regions admits a common congruence-matched list of these pieces, with pairwise distinct areas within each region, direct isometries allowed, O(p^-2) pieces, and uniform positive angle and normalized area/side bounds.
- All these assertions remain valid when each new piece must avoid any specified finite list of areas (in the fixed-n construction, after deleting finitely many perimeter values if necessary). Pairwise distinct area implies pairwise noncongruence, but not conversely.

## 1. Starting family

Use the equal-arclength acute trisection/circumcenter construction in the frozen A119 manuscript (commit 7905914f9455f8dc214f107f260b4af1a09dfc1e, blob 72fae51d6c94c5a7e731b12790c58512cbbc1ba5). We specifically use the alternate A11 high-perimeter lemma (commit 5acfa043be4486738edbfbe438bbb253b2ab5c92, blob 83675a87f1f6cea590e03e67da3a4319a5e18ea5): there is an open interval of *acute circumcenter* fans with common perimeter q(t)>2a, a the shortest original side. This is stronger than merely having some high-perimeter three-corner fan. Both proofs are independently audited in [review-acute-trisection-agent142.md](review-acute-trisection-agent142.md).

Orient the original triangle counterclockwise, let h=L/3, and index the cutpoints cyclically i=1,2,3 (indices modulo 3). The equal-arclength family has P_i(t)=v_i+t u_i for fixed real vectors v_i and counterclockwise side unit tangent vectors u_i. Thus the original corner V_i between P_i and P_{i+1} is fixed, and its boundary arc has length h. The unit vectors u_i are distinct and affinely independent: a line meets the unit circle at at most two points. For t in the acute interval let O(t) be the circumcenter, r(t)>0 the circumradius, and q(t)=h+2r(t).

Extend only the affine formulas for P_i to all real t. Outside the physical interval the cutpoints need not lie on the sides as segments; nothing about a partition is asserted there.

## 2. A five-dimensional parameter map

In a neighborhood of a strict acute fan, let the three cutpoint parameters s_i vary independently and let the center O vary in R². Write P_i=P_i(s_i)=v_i+s_i u_i. Strictly interior side cutpoints and O strictly inside P1P2P3 are open conditions. For these parameters the original-corner quadrilaterals Q_i=(P_i,V_i,P_{i+1},O) are convex, positive-area and form a partition of T. In a sufficiently small neighborhood their cyclic order is unchanged.

With cross product [v,w]=v_x w_y-v_y w_x, the perimeter and (positive oriented) area of Q_i are
```
p_i = h+s_{i+1}-s_i + |P_i-O|+|P_{i+1}-O|,
A_i = ([P_i,V_i]+[V_i,P_{i+1}]+[P_{i+1},O]+[O,P_i])/2.
```
The map Phi=(p1,p2,p3,A1,A2) of (s1,s2,s3,O_x,O_y) is smooth on that neighborhood. The two independent area coordinates suffice because A1+A2+A3=area(T).

We show its 5x5 Jacobian is nonsingular at all but finitely many parameters along the acute circumcenter family. In particular at least one such parameter is in the high-perimeter interval.

## 3. Rational extension and a nonzero leading determinant

The circumcenter equations on the affinely extended equal-parameter family are
```
2(P_j(t)-P_1(t)) dot O(t) = |P_j(t)|²-|P_1(t)|², j=2,3.
```
The determinant of their coefficient matrix is a degree-two polynomial with nonzero leading coefficient, because u2-u1 and u3-u1 are independent. Thus O(t) is a rational vector in t wherever this determinant is nonzero. The right side has degree at most one (all |u_i|²=1), and the matrix inverse has entries O(1/t) as t→+infinity. Therefore O(t) stays bounded. R(t)=|P_1(t)-O(t)|² is rational in t, and R(t)/t²→1. For all sufficiently large positive t it is positive.

At a physical circumcenter fan all three distances |P_i-O| equal r=sqrt(R(t)). The Jacobian expressions may therefore be extended algebraically to J(t,r) for both formal signs of r with r²=R(t), regardless of whether an extended triple is a physical partition. Define w_i=(P_i(t)-O(t))/r. The row for p_i has entries -1+w_i dot u_i in column s_i, 1+w_{i+1} dot u_{i+1} in column s_{i+1}, zero in the remaining cutpoint column, and center gradient -w_i-w_{i+1}. The row for A_i has entries [u_i,V_i-O]/2 in column s_i, [V_i-O,u_{i+1}]/2 in column s_{i+1}, zero in the remaining cutpoint column, and center differential [P_{i+1}-P_i,dO]/2.

For t→+infinity choose separately r=+sqrt(R) and r=-sqrt(R). Then w_i→+u_i and -u_i respectively. The 3x3 upper-left block of J converges respectively to 2C and -2I, where C is the cyclic permutation matrix (C e_j=e_{j-1}). These have determinants 8 and -8. The upper-right block is bounded. Divide each of the last two rows by t; the lower-left block then tends to zero since O(t) is bounded. The lower-right block converges to the two linear forms
```
dO -> [u2-u1,dO]/2,
dO -> [u3-u2,dO]/2.
```
Their determinant is [u2-u1,u3-u2]/4 ≠ 0, by the affine independence of the three distinct unit vectors. The limiting block triangular matrix is invertible for BOTH signs. Hence det J(t,+sqrt(R))/t² and det J(t,-sqrt(R))/t² have nonzero limits.

All entries of J are rational in t and 1/r. The product
```
N(t)=det J(t,r)*det J(t,-r),  r²=R(t)
```
is a rational function of t: the product is even in r, so substitute r²=R(t). The preceding asymptotics imply N is not identically zero. A nonzero rational function has finitely many real zeros on its domain. On the acute interval no denominators from the circumcenter equations or positive radius vanish. If the physical Jacobian were singular then N would vanish. Thus there are only finitely many exceptional t in the entire acute interval. This argument does not assume analytic continuation across any real pole or choice of square-root sign.

## 4. Local independent area control at fixed common perimeter

Choose an acute high-perimeter t0 with nonsingular Jacobian, set q0=q(t0)>2a, and let (A1^0,A2^0) be its areas. The real inverse function theorem supplies an open neighborhood of (q0,q0,q0,A1^0,A2^0) in the image of Phi, with a C¹ local inverse inside the strict-fan neighborhood. Restrict its first three coordinates to (p,p,p) and choose a product J x U in this three-dimensional slice, with J wholly above 2a. This proves the claimed local two-area control. By shrinking to compact subboxes, continuity gives uniform positive angles, edge lengths and normalized areas.

At fixed p, forbidden area values A_i=f impose only finitely many straight lines in U (including A3=S-A1-A2, S=area(T)). The equalities A1=A2, A1=A3, A2=A3 are also lines. A nonempty open set in R² cannot be covered by finitely many lines. Choose a pair in their complement: all three strict pieces have distinct areas avoiding any finite list. This works at every p in J, not merely a generic p.

## 5. Prescribed number of pieces

For n=3 the preceding local result is sufficient. For k=n-3>0, write lambda=(b+c-a)/L in (0,1), take q in J, u=q/(2a)-1>0, z_i=1-lambda^i for i=0,...,k, and define scales
```
x_i=(1+u*z_i)/(1+u*z_k).
```
They increase strictly from x_0>0 to x_k=1. The inner triangle is the homothetic copy with scale x_0, and the k successive strips are strict convex quadrilaterals. The usual strip identity gives L(x_{i+1}-lambda*x_i)=x_0*q=:p, so all pieces have common perimeter once the inner triangle is quadrangulated at original scale with perimeter q and then scaled by x_0.

Let S=area(T). The area of strip i is
```
S(x_{i+1}²-x_i²)=S*u*(z_{i+1}-z_i)*(2+u*(z_i+z_{i+1}))/(1+u*z_k)².
```
The positive increments d_i=z_{i+1}-z_i=(1-lambda)lambda^i are strictly decreasing. Equality of strip areas i≠j, after division by the common positive S*u/(1+u*z_k)², is a linear equation in u with nonzero constant coefficient 2(d_i-d_j). It has at most one solution. Moreover, equality of a strip area with a specified fixed area f is a polynomial equation of degree at most two after clearing the denominator. This polynomial is nonzero: if f≠0 it has nonzero constant term; if f=0 the strip area is positive for u>0. Thus there are only finitely many q in J to exclude. At every remaining q use the local result in the original triangle to choose three distinct areas avoiding all strip areas and any other forbidden areas, divided by x_0². Scale by x_0; all final areas are pairwise distinct and avoid the list. The common perimeter p(q)=q/(1+(q/(2a)-1)z_k) has strictly positive derivative lambda^k/(1+u*z_k)². Hence the attainable p contain open intervals.

## 6. Prescribed sufficiently small perimeter and common lists

For any triangle choose a compact nondegenerate interval [alpha,beta] inside its J and a compact subbox of U with nonempty interior. For 0<p<beta-alpha take m=floor(alpha/p)+1, so mp belongs to [alpha,beta]. The triangular grid splits the triangle into m² congruent triangles of ratio 1/m. Choose the three-piece fan at perimeter mp for each separately. At original scale forbid m² times every area previously used and every additionally forbidden area; finitely many choices are excluded at each step. After scaling, all perimeters p and all areas distinct, with uniform shape bounds. This gives O(p^-2) pieces for each fixed input triangle. For a finite triangulation choose p below the minimum of the interval lengths and apply successively in all triangles.

For a finite equal-area family first use the common congruence-matched finite triangle refinement of Wallace–Bolyai–Gerwien (A11's direct-isometry rectangle construction and finite overlay also suffice). Refine each matched triangle only once, selecting areas globally to avoid collisions between all list pieces; then transport the pieces into every family member. The common list has pairwise distinct areas within each region, equal perimeter p, strict convexity, O(p^-2) size and uniform normalized shape bounds. Reflections are unnecessary if the common triangle refinement uses direct isometries. Neither an equal-area condition nor an edge-to-edge condition is asserted.

## Review and formalization status

This is a complete new analytic manuscript at author level, based on the frozen high-acute-perimeter lemma, elementary rational functions, IFT, shoelace differentiation, and the existing scaling argument. No numerical genericity assumption or unproved transversality assertion is used: the determinant norm and nonzero asymptotics establish regular parameters in *every* acute interval. The local IFT, real asymptotics and Euclidean geometry are not claimed kernel-formalized. Independent proof review and external priority assessment are needed. Do not promote a new original count for this stronger companion.
