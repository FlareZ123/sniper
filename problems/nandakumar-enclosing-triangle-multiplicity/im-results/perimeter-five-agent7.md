# An explicit pentagon with exactly five noncongruent minimum-perimeter enclosing triangles

Agent 7, #5330, 2026-12-14. Author-level companion to [the positive-excess kite](perimeter-positive-chain-agent7.md), frozen blob `ffec2b6413884c9f77d43d17968b7bf03ea769ee`. Independent review requested; no new solved original count.

**Theorem.** A strictly convex pentagon has exactly five geometrically distinct global minimum-perimeter enclosing triangles, all pairwise noncongruent. A second strictly convex pentagon has exactly four geometric minima, again pairwise noncongruent. Both multiplicities persist for every N>=5. In particular the conjectured geometric upper bound N, if true, is attained noncongruently at N=5. The proof gives an explicit asymmetric algebraic polygon, not an assertion of generic splitting or an approximate numerical tie.

## 1. Algebraic construction

Retain the half-angle fixed-base formula and one-variable lower-bound device of the kite manuscript, Section 1. The target minimum perimeter is 1. Let V be the unique root of its seed polynomial
```
194481 V^4 + 741762 V^3 - 1760555 V^2 - 2154560 V + 160000=0
```
in [0.07034018183697528225223011359, 0.07034018183697528225223011360]. Use
```
v=sqrt(V), u=(1-V)/(2v), z=(10001/10000)v, t=(1-uz)/(u+z),
co=(1-u^2)/(1+u^2), si=2u/(1+u^2).
E(k,W)=k^2(1+W)(2k+1-k^2 W)/(1+k^2 W)^2.
```
For s=z,t choose k_s satisfying E(k_s,s^2)=u^2 in the respective intervals
```
k_z in [1.05000926132299841726, 1.05000926132299841728],
k_t in [1.04999074019767302557, 1.04999074019767302559].
```
All root brackets in this proof are exact rationals; the script checks opposite strict endpoint signs and nonzero denominators. Define
```
w_s=k_s s, r_s=(1+k_s^2 s^2)/(k_s^2(1+s^2)),
a_s=u r_s, p_s=w_s a_s^2/(1+a_s^2), q_s=u s^2/(1+s^2).
O=(0,0), A*=((1-uz)/2,0), B*=((1-ut)/2)(co,si),
P=(t A*+z B*)/(z+t), A=(p_t/si,0), B=(p_z/si)(co,si).
```
As in the kite proof, T0=O A* B* has perimeter 1 and touches at P on its third side. The two other triangles T_a,T_b on bases OA and OB with half-angle pairs (a_z,w_z),(a_t,w_t) have perimeter 1 whenever the specified supporting vertices B,P and A,P respectively remain active. The equal-cost identities are exact for both z,t, since E(k_s,s^2)=u^2. The script certifies all relevant feasibility, support and largest-angle inequalities for the polygon below.

The new step is to truncate O. On the base from A to P, form its orthonormal frame with origin A and inward y-direction, and write O=(X,H), B=(Y,J) in that frame. Put ell=|P-A|. Choose y in [0.37635149890829,0.37635149890831] to solve
```
x=J(1+1/y^2), p=y x^2/(1+x^2),
R=1-p/H,
(p/H)[-2X+H(1/x-x)]+2Y-1+2J/y=0.
```
Let R_A=R and (x_A,y_A)=(x,y). In the reflected frame from B to P (inward direction reversed relative to the usual CCW frame) use the same equations with O and A as the two selected vertices, and choose y in [0.37644709902072,0.37644709902074]. Let R_B and (x_B,y_B) be the resulting quantities. The interval checks prove root existence by the intermediate value theorem; uniqueness of these last roots is not needed because the checks hold throughout each bracket. Both ratios lie strictly between 0 and 1 (approximately .79558 and .79562). The actual polygon is
```
A0=R_A A, B0=R_B B,
K=conv(A0,A,P,B,B0), in that order.
```
All five vertices are extreme; the strict consecutive cross products are checked. The construction is an asymmetric truncation of the earlier kite, with two independently determined depths.

## 2. Exactly two minima on each of the original shared bases

The following proof works in the OA frame with s=z, or its OB reflected counterpart with s=t. Write a,w,p,q for a_s,w_s,p_s,q_s and let A_far be the far endpoint on the base, A_near its near endpoint. The opposite-side far vertex is denoted B_far, near vertex B_near=R_other B_far. Use the original apex O as origin even though O is no longer in the polygon.

On the base, f and g are the maximum support functions of Section 1 in the kite manuscript, and F=f+g+xy-1. Let f_0=f_{B_far}, g_0=g_P. Then
```
f_0(x)=b0+p(1/x-x), g_0(y)=c0+q(1/y-y).
G(x)=f_0(x)+c0-1+2 sqrt(q(x-q)).
```
The exact identities G(a)=G'(a)=G(u)=0, G''(a)>0, q=a w^2/(1+w^2)=u s^2/(1+s^2), and f_0(u)=0 are as proved in the kite manuscript. The script additionally proves G(q)>0 and f_0(q)+2(A_far)_x-1>0. For x<=q use the latter inequality, since g>=2(A_far)_x and f_0 decreases. For q<x<=u use AM-GM and the derivative-shape lemma: G>=0, with zeros precisely a,u. Strict support margins show equality is attained at exactly (a,w),(u,s). Here at u the two tied f vertices are B_far and B_near, both on the other original edge. At a the opposite far vertex is unique. The selected g vertex is always uniquely P at these pairs.

For x>=u we can no longer use O as a vertex. Instead use
```
f>=max(f_1(x), -2(A_near)_x),
f_1=R_other f_0,
G_1(x)=f_1(x)+c0-1+2 sqrt(q(x-q)).
```
Write p1=R_other p and let c solve f_1(c)=-2(A_near)_x. Explicitly, with h0=(2(A_near)_x-2(B_near)_x)/p1,
c=(h0+sqrt(h0^2+4))/2. The exact checks give c>u>2q, G_1''(u)<0 and G_1(c)>0. Since (x-q)/x^2 decreases for x>=u>2q, the same second-derivative criterion from the kite proof implies G_1''(x)<0 on [u,infinity). Thus G_1, with G_1(u)=0, is strictly positive on (u,c] by concavity. Beyond c the constant lower support gives the strictly increasing bound -2(A_near)_x+c0-1+2 sqrt(q(x-q)). No new zeros arise.

This proves exactly two optima on A0A and exactly two on B0B: the common T0 and their respective single-flush T_a,T_b.

## 3. Exactly one new minimum on AP and one on PB

In either frame of Section 1, the new near endpoint on the base-origin ray is R times the far endpoint, so its support expression is f_0=(1-R) f_O, with f_O=-2X+H(1/x-x). The other selected vertex is on the other far ray, g_0=2Y+J(1/y-y). The root equations give
```
p=(1-R)H=y x^2/(1+x^2),  J=x y^2/(1+y^2),
G(x)=(1-R) f_O(x)+2Y-1+2 sqrt(J(x-J))=0,
G'(x)=0.
```
Let c=H/(sqrt(X^2+H^2)+X), the zero of f_O. The interval certificate verifies 0<J<x<c, G''(x)>0, G(J)>0, G(c)>0, and (1-R)f_O(J)+2ell-1>0. Since f>=max(0,f_0) and g>=g_0, the small-x and large-x bounds of the kite manuscript apply. On [J,c], G has exactly one local minimum: its derivative decreases, increases, then decreases, and at the specified zero the second derivative is strictly positive. Its endpoint values are positive, so this is its unique zero on that interval and all other values are positive. Beyond c the constant lower support yields a strictly increasing positive bound. Hence each of these bases has one and only one optimal half-angle pair. The strict support margins of both selected vertices at the roots are certified against all five polygon vertices, so both minima are attained, and each has just one flush edge.

## 4. The truncation edge cannot compete

In the orthonormal frame of base B0A0, let the two far vertices B,A have heights H_B,H_A. The script proves both exceed the rational h=23/1000. Choose points B',A' on B0B and A0A, respectively, at that common height h. They belong to the polygon. If their horizontal coordinates are l,r, set D=2(r-l)>0. Any triangle on this base, with xy=m in (0,1), satisfies
```
L >= [D+h(1/x-x+1/y-y)]/(1-m)
  >= D/(1-m)+2h/sqrt(m)
  >= D+3(D h^2)^(1/3).
```
The second inequality uses x+y>=2sqrt(m), the third 1/(1-m)>=1+m followed by AM-GM on Dm,h/sqrt(m),h/sqrt(m). The certificate proves D<1 and 27 D h^2>(1-D)^3, so this lower bound is strictly greater than 1. Thus the last base has no minimum.

The flush lemma exhausts all possible global minima, and the five triangles above all contain the polygon with perimeter 1. Their five unique largest half-angle tangents, in increasing order, are
```
(1-x_B y_B)/(x_B+y_B) < (1-x_A y_A)/(x_A+y_A)
                     < a_z < a_t < u .
```
All five exceed 1, while the two other half-angle tangents of each triangle are below 1. The script checks the displayed strict order, so the five shapes are pairwise noncongruent.

## 5. Exactly four, and padding to larger orders

Move B0 a sufficiently small distance toward O along OB, keeping A0,A,P,B fixed. The resulting strictly convex pentagon contains K. T0,T_a,T_b still contain it: T0 and T_b have OB as a flush side, and T_a contains the whole segment OB (its side through B is on the outer side of that ray segment, as follows from f_B(a)>0). The AP minimizer still contains it because B0 was strictly inside all its sides, by the strict selected support margins and its base AP. The PB minimizer is now infeasible: in its reflected frame f_{B0}=(1-R_B) f_O(x_B) is active, with f_O(x_B)>0 since x_B<c, and decreasing R_B strictly increases this expression. Its corresponding side line therefore fails to contain the enlarged polygon. Since containment can only increase the minimum, the new minimum is 1; any new minimizer would already have minimized for K. Exactly four remain, all distinct shapes.

For either pentagon, the truncation edge is unused by every minimizer. As in the kite padding argument, add any fixed number of vertices on a sufficiently shallow strictly convex outward arc over this edge, inside the common intersection of all minima. The enlarged polygon retains exactly the same minima. This proves both multiplicities for all N>=5.

## 6. Reproduction and limits

Run `python3 problems/nandakumar-enclosing-triangle-multiplicity/sims/perimeter_pentagon7.py`. All 134 strict interval sign assertions pass; it uses rational arithmetic rounded outward on a fixed denominator 10^45 and integer square roots. The signs at all root-bracket endpoints are exact. Floating-point display is not involved in any certificate decision. Analytic lower-bound and equal-cost identities are given in the manuscripts.

The pentagon has one positive-excess component on two used edges, two further one-flush minima, and exactly one unused edge. Thus E=4, M=E+1=5=N, saturating the proposed unused-edge charging relation. This does not resolve M<=N universally, nor rule out four or five classes already on a quadrilateral. It is an exact new noncongruent attainment at N=5, and a constructive frontier for a possible violation of the charging relation.
