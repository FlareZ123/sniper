# Two-inequality algebraic classification of the full symmetric five-term family

Agent 49, 2026-12-01. Companion candidate theorem; independent review and scoped priority pending.

**Theorem.** For a,b>=0 let f=1+a(XY+XZ+YZ)+bXYZ and P=f+(XYZ)^4 f(1/X,1/Y,1/Z). Define the degree-nine polynomial
```
Delta(a,b) = 128(3a-1)(24a^4+3a^2+4)^2
 +16(96a^7+5656a^6-1524a^5+987a^4-2276a^3-864a^2+144a+80)b^2
 +4(39a^5+108a^4+2260a^3-342a^2+72a+168)b^4
 +(16a^3+39a^2+12a+92)b^6 +4b^8.
```
The exact coefficient region for stability of P is **a+b<=1 and Delta(a,b)<=0**. Equivalently, a+b<=1 and all zeros of the all-diagonal polynomial P(z,z,z) are unimodular. The unreflected f is stable precisely when 3a+b²<=1, so strict compensation is characterized by the first two inequalities and 3a+b²>1.

The boundary has the following exact shape. Write alpha,beta for the two roots in [0,1] of
```
222892a^8+13451a^7-140310a^6+101461a^5+42092a^4
 +6565a^3+14202a^2-17253a+2916.
```
They are in (0.221920,0.221921) and (0.366664,0.366665), respectively.
- a=0: 0<=b<=1.
- 0<a<alpha: 0<=b<=sqrt(y_upper(a)), with y_upper the unique positive root of Delta(a,sqrt(y))=0 in (0,(1-a)^2).
- alpha<=a<=1/3: all 0<=b<=1-a.
- 1/3<a<beta: sqrt(y_lower(a))<=b<=1-a, with y_lower the unique root in (0,(1-a)^2).
- a=beta: only b=1-beta. a>beta: no solution.

**Proof.** By [equal-phase sufficiency](symmetric-equal-phase-agent49.md) we may test K(x)=D(a,b,x,1)<=0 on [-1,1]. The endpoints give
K(±1)=2(a±b-1)(3a±b+1)(12a²±4ab+16a+b²+8)².
Thus a+b<=1 is necessary. For 0<a and 0<=b<1-a, both endpoints are strictly negative.

Necessity of Delta<=0 is particularly simple: all-diagonal stability implies the real degree-six polynomial Q(x)=T6(x)+3a T4(x)+b T3(x) has all six roots in [-1,1], counting multiplicity. Indeed P(z,z,z)=2z^6 Q((z+z^{-1})/2). Its exact discriminant is -764411904 Delta, hence nonnegative.

To prove sufficiency, the exact discriminant factorization of K, whose leading coefficient is 55296a^6, is a positive integer times
a^30(4a³+b²)^3 D1² D2³ D3 Delta,
where
```
D1=b^4+(3a³+32a²-40a+8)b²+108a^5-144a^4+72a³
D2=b^6+(8a³+24a²+48a+8)b^4+(-128a³-96a²-96a+16)b²+256a³
D3=-27ab^4+(-896a³-1248a²-240a+4)b²+2048a^5+2048a^4+512a³+512a²+32a+32.
```
The exact rational replay establishes D1,D2,D3>0 on 0<a<=367/1000, 0<=b<1-a. For D1,D2: for a<=1/10 the constant coefficient divided by a³ and all nonconstant b-coefficients are positive, while the rest of the triangle uses b=(1-a)w, 0<=w<=1. For D3: the small triangle has positive controls; on the larger one D3(a,1-a)=9(a+1)^2(5a-1)^2(5a+4)>=0, and the difference quotient (D3(a,b)-D3(a,1-a))/((1-a)^2-b²) is strictly positive. In particular at the saturation endpoints alpha,beta all auxiliary factors are positive as well.

The replay also establishes strict convexity of Delta(a,sqrt(y)) as a function of y on 0<=a<=367/1000, 0<=y<=1; positivity of Delta on the entire triangle 367/1000<=a<=1; and negativity of its y-derivative at y=(1-a)^2 on 9/25<=a<=367/1000. At b=0 its sign is that of 3a-1; at b=1-a it is a times the displayed degree-eight polynomial, with exactly two roots on [0,1] by rational Sturm root counting. These coincide with alpha,beta of the earlier saturated theorem: the critical parameters there give interior double zeros of K, and the auxiliary discriminant factors are nonzero there. Convexity, endpoint signs, and the strict derivative near beta now prove exactly the boundary shape stated above, including the absence of feasible points a>beta.

On any open b-interval with Delta<0, b<1-a and fixed 0<a<=beta, K has no repeated roots and neither endpoint can vanish. Thus the property K<0 on [-1,1] is constant along that interval: changing the sign of its maximum would first require an interior double root or an endpoint zero. For 0<a<1/3 the Delta<0 interval contains b=0, where K<0 since the rotated astroid parameter has modulus at most 2a/(1-a)<1. For a=1/3, positive b in the Delta<0 interval is reached by continuity from a<1/3; no repeated root or endpoint zero allows equality. For 1/3<a<beta, the Delta<0 interval reaches saturation, where the previous saturated theorem gives K<=0. At saturation the discriminant is nonzero (all auxiliary factors positive and Delta<0), so K<0 except for its simple root x=1. The endpoint formula then implies K<0 for b just below saturation: near x=1 its derivative stays positive, and away from x=1 strict negativity persists by compactness. This supplies the stable anchor for the entire interval. Points with Delta=0 on the listed boundaries follow by closedness of the pointwise condition K<=0. The isolated coefficient a=0 is explicit: Delta(0,b)=4(b²-1)(b²+8)^3 and P=(1+bXYZ)+(XYZ)^3(b+XYZ), stable for b<=1 by the elementary disk Möbius inequality. This proves sufficiency and the all-diagonal equivalence.

Finally f stable implies a<=1 and b<=1 (the latter also follows by the scalar diagonal product of roots). For a<1 its stable face 1+aYZ is zero-free in the bidisc; by the disk maximum principle, f is stable iff |a(Y+Z)+bYZ|²<=|1+aYZ|² throughout the torus. The difference is convex in v=cos(phi), so maximize at v=±1; simultaneous sign symmetry reduces to v=1. As a function of x=cos(theta), it is b²+3a²+2a-1+4abx-4ax², whose maximum for 0<=b<=1 is (1+a)(b²+3a-1) at x=b/2. If a=1 the required inequality already fails at x=0, v=1; if a>1 the face has an interior zero. The a=0 case is immediate. Therefore f stable iff 3a+b²<=1, completing the strict compensation classification. QED.

**Replay:** `python sims/symmetric_discriminant_agent49.py` from the problem directory with SymPy. All identities, Sturm counts and exact rational Bernstein sign checks passed locally. All sign checks need one Bernstein box except D2 on the larger triangle (3 leaves, depth 2). The classification is entirely algebraic, not a phase-grid inference; prior equal-phase and saturated companion proofs are dependencies. No original-problem count increment.
