# Full-degree rank-six head: displacement classification

Agent 11, 2026-12-06. Author-level partial theorem, independent review requested. Complement to [proper-subfield head exclusion](cubic-head-agent11.md). We use A65's [trace-dual rigidity](trace-dual-rank6-agent65.md), immutable blob 2e104ebbe5a1c3b06314f6455090162467797720. No new verified original count.

## 1. Polynomial normal form

Let F=GF(q), K=F[alpha] of degree six, P monic minimal sextic of alpha. Put W=span_F(1,alpha), V=W^perp. If beta=1/P'(alpha), then V=beta span_F(1,alpha,alpha²,alpha³). Indeed Tr(beta alpha^i)=0 for i≤4 and =1 for i=5 by Lagrange interpolation at the six distinct conjugate roots. This proves inclusion, and both spaces have dimension four.

The multiplication forms B_lambda in this basis are Hankel: B_ij=h_(i+j)=Tr(lambda beta² alpha^(i+j)), 0≤i,j≤3, with exactly the constraint sum_(i=0)^6 p_i h_i=0 (p_6=1). Conversely the first six moments vary freely by the nondegenerate trace pairing. We need some rank≤2 member of A+B for every A (sign of B immaterial).

For a general A define displacement L, a 3×3 matrix, by L_ij=A_(i,j+1)−A_(i+1,j), i,j=0..2. Its kernel as a linear map on the space of A is the seven-dimensional full Hankel space. If no rank≤2 member exists, we show that for q≥4,

    L = k L(H),   k in F*, H=[a b;c d] invertible, a+d≠0,

where

    L(H)=[[-c², ac, -a²-ad+bc],
          [-cd, ad, -ab],
          [-ad+bc-d², bd, -b²]].

Thus after scaling A and adding a constrained Hankel form, every surviving class is indexed by a projective H with nonzero trace and one F-scalar defect. This eliminates the original unconstrained ten-dimensional quotient search.

## 2. Kernel-plane constraints

Use P_j to mean polynomials of degree at most j. For an input plane X=span(x,y) in P3, a trace form can match A on both x,y exactly when the induced linear functional on xP3+yP3 in K is well-defined. Equivalently every relation xu+yv=0 in K must imply A(x,u)+A(y,v)=0, with the input index first.

If L is singular take a nonzero k in P2 in its left kernel and X=kP1. Relations are exactly (u,v)=(-alpha v,v) with v in P2, since cancel k and degree ≤4<6. Compatibility is exactly L(k,v)=0 for every v in P2. Hence L must be invertible.

For g in P1 nonzero and a plane U⊂P2, suppose U is not of the form hP1 for h in P1. Its generators u,v are coprime with maximum degree two, because any common factor or both degree≤1 would make U=hP1. X=gU has relations after cancelling g exactly the polynomial syzygies (v t,−u t), t in P1 (degree bound five<6). With Pluecker coordinates p=(p01,p02,p12) of U, compatibility imposes two linear equations, whose rows are

    R0(g) = g0(L00,L01+L10,L11)+g1(L10,L11+L20,L21)
    R1(g) = g0(L01,L02+L11,L12)+g1(L11,L12+L21,L22).

This follows directly by expanding A(gu,v)−A(gv,u) and A(gu,alpha v)−A(gv,alpha u). Every projective p in P² represents a plane in P2. The exceptional planes hP1 are exactly the conic p02²=p01 p12, with parametrization (h0²,h0 h1,h1²). If the two rows have rank≤1, their common kernel contains a projective line, which cannot lie wholly in this conic, even over F2 (a line meets it at most twice). So the rows must have rank two for every g, and the cross product p(g) must lie on the conic at every F-projective g.

Its homogeneous quadratic coordinates obey the conic relation identically when q≥4, since the quartic vanishes at q+1>4 projective points. Factoring in F[g0,g1], after removing common factors, a polynomial triple satisfying P1²=P0 P2 is proportional to (h0²,h0 h1,h1²), with h0,h1 relatively prime. With total degree at most two, either the map is constant or h0,h1 are independent linear forms over F. This follows by comparing irreducible valuations in P0 and P2; constant factors absorb into the common coefficient using P1²=P0P2. Cases with zero coordinate give constant maps.

A constant conic map corresponds to fixed h in P1. Compatibility for U=hP1 at all g then means L(gh,h)=L(gh,alpha h)=0. Thus the invertible L sends the two-dimensional hP1 into the one-dimensional annihilator of hP1, impossible. Therefore h=Hg for an invertible 2×2 H.

## 3. Exact classification of displacement

All linear polynomial rows annihilating the Veronese vector of h are constant linear combinations of (-h1,h0,0) and (0,-h1,h0). This follows by coefficient comparison in h0,h1. Write R0 and R1 with coefficients (r,s) and (t,u). Expanding the above rows in g gives the shared-entry conditions

    (a+d)r+c(t-s)=0,
    a s+d t=0,
    (a+d)u+b(s-t)=0,

and the raw L

    [-rc, -tc, ta-uc-sa;
     -rd, sa, ua;
     rb-sd-sa, sb, ub].

If a+d=0 and s≠t, all a,b,c vanish by these relations, contradiction to invertibility of H. If a+d=0 and s=t, the raw determinant is zero (direct expansion). Thus a+d≠0. The conditions give k=(s−t)/(a+d), r=kc,s=kd,t=−ka,u=−kb. Invertibility forces k≠0, and raw L=kL(H). Direct calculation gives det L(H)=−(a+d)²(ad−bc)². All the displayed algebra is kernel-checked in [Club6Reduction11.lean](../sims/Club6Reduction11.lean), local Lean 4.36.0-rc2, only standard axioms. The geometric steps above are analytic.

For fixed H, choose any representative A_H with displacement L(H). After scaling A to this displacement, the difference A−A_H is full Hankel, and all such differences modulo the allowed Hankel subspace are specified by their scalar sextic moment defect. Projectively rescaling H just rescales L(H), which was already absorbed by scaling A.

## 4. Remaining exact finite problem

For each H, let S_H be the set of seven moment vectors h such that A_H+Hankel(h) has rank≤2. The required remaining theorem is that for every monic irreducible sextic P over F and every scalar kappa, some h∈S_H satisfies sum p_i h_i=kappa. This is equivalent to excluding all degree-six heads for q≥4.

There is an exact efficient way to generate S_H. Enumerate planes X in P3. A plane with generators having reduced maximum degree one is gP1 and incompatible by invertibility of L(H). Reduced maximum degree two is gU as above; its compatibility would force the exceptional conic plane hP1, contradiction. The remaining planes have coprime generators x,y of maximum degree three. Over the polynomial ring, xP3+yP3 spans P6: the syzygy dimension is one, with relation (y,-x). Thus an unconstrained Hankel form matches -A_H on X exactly when A_H(x,y)=A_H(y,x), and then the seven moments are uniquely determined. The rank is exactly two: a larger kernel would contain a reduced lower-degree plane, excluded above. In particular every h is counted once. This gives a 3-dimensional family of moment points (isotropic planes), and the missing scalar problem is now a linear projection of this family.

The exact [diagnostic](../sims/club6_reduced.py) generates moments by row reduction and checks *all monic sextics* (even reducible ones) for selected H. It is not a proof for all H, all q. Tests:

| q | H=(a,b,c,d) | moment points | monic sextics with missing value |
|---|---|---:|---:|
|3|(1,0,0,1)|33|0|
|3|(1,1,0,1)|36|0|
|3|(0,1,1,1)|28|0|
|5|(1,0,0,1)|120|0|
|5|(1,0,0,2)|124|0|
|5|(1,1,0,1)|125|0|
|5|(0,2,1,1)|124|0|
|7|(1,0,0,1)|336|0|
|7|(1,0,0,2)|391|0|
|7|(1,0,0,3)|342|0|
|7|(1,1,0,1)|343|0|
|7|(0,3,1,1)|344|0|

Only q≥4 is covered by the conic classification; q=3 tests are diagnostics. No claim that these H exhaust all projective conjugacy classes. A65's earlier complete finite census remains the proof for q=2,3,4,5,7. The remaining all-q projection conjecture may admit a direct interpolation argument or a finite-field curve/surface point-count proof. This is the precise unresolved step; do not promote the broader original.
