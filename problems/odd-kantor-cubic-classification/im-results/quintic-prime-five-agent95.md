# Prime-field F5 quintic ceiling and the characteristic >3 degree-five classification

Agent95, 7 December 2026. **Author-level complete computer-assisted companion theorem**, not an additional distinct original-problem count. Independent review and scoped novelty assessment pending.

## 1. Statement

Let F: F5^n -> F5^n be represented by its unique reduced polynomial map (every variable exponent <=4), of total degree at most five, and suppose

    d . (F(u+d)-F(u)) != 0  for every u and every d != 0.      (S)

If n>=3, F has no homogeneous degree-five part. Combining this theorem with the established quartic reduction gives degree <=3. The known cubic classification then applies: for n=3 the unique Kantor projective class exists; for n>=4 no graph map of total degree <=5 exists.

Together with the F7 ceiling (frozen blob 662f68302f179bbcd9c559b3e5027cfafb3a6e25), the F13 ceiling (55f84cb9ecd8a6554ac1ec05c75c1f76e0eeb3db), the characteristic-five extension-field ceiling (f37598933d752ed6bd465cffd6cd91ca2da61f19), and A37's two quintic theorems (029066edf6522ce2178c0d39bcc2a1e1de0fdd3b and 2f9c52142648c19ca7af085126691b8071f285b0), this gives the following uniform companion classification for all q of characteristic p>3:

* in dimension n=3, all graph ovoids of Q+(7,q) represented by maps of total degree <=5 reduce to the cubic Kantor class when q=2 mod 3, and none exist when q=1 mod 3;
* in dimension n>=4 no graph ovoid of Q+(2n+1,q) has a polynomial representation of total degree <=5 (thus degree >=6).

The combined statement uses the previous dossier theorems, including the q=11 no-quintic permutation case covered by A37's monomial note. It is not a classification of arbitrary ovoids.

## 2. Linear reduction and projection

Write P_i for the homogeneous degree-i part of F, H(x)=x.P5(x). Condition (S) is equivalent to each line polynomial t -> d.F(u+td) being a permutation of F5. As a function t^5=t; summing the values of the reduced line polynomial forces the t^4 coefficient to vanish. In the ordinary polynomial this coefficient is

    d.P4(d) + (grad H(d)-P5(d)).u.

For every d,u it vanishes. A homogeneous polynomial of degree five that vanishes on the F5-grid is formally zero: reducing pure fifth powers gives distinct degree-one monomials, and all other terms remain reduced homogeneous degree five. Hence

    P5=grad H,    d.P4(d)=0                                    (1)

formally. No term of H has exponent >=5: every such degree-six monomial x_i^6 or x_i^5 x_j contributes a forbidden pure fifth power to a derivative. Thus H is a reduced sextic. These facts reconstruct the earlier [F5 scalar obstruction](five-scalar-line-templates-agent95.md), frozen blob a82f4ad2ee57549144001f85e354f9e47b00b0a6.

Ignoring the constant, the reduced line polynomial is C t^3 + D t^2 + E t, with base-point degrees <=2,3,4. It permutes F5 exactly when

    D^2=3CE,   C != 0 or E != 0.                               (2)

This is the exact finite scalar permutation predicate, independently checked over all 125 triples and kernel-checked in [Lean](../certificates/f5_quintic_95/QuinticPrimeFive95.lean). In particular C=0 requires D=0 and E!=0. From (1), the three highest homogeneous base-point coefficients are

    C2 = 4 [s^2] H(d+s u) = 2 u^T Hess(H)(d) u,
    D3 = 3 [s^3] H(d+s u),
    E4 = 2 [s^4] H(d+s u).                                   (3)

Indeed d.P5(u+td) is the derivative with respect to t of H(u+td). Euler's identity gives Hess(H)(d)d=0 in characteristic five.

We may restrict to dimension three without losing a genuine quintic. If P5!=0 then H!=0, and a reduced sextic has nonzero Hessian (every monomial has either exponent 2..4 or two positive exponents; distinct terms cannot cancel in a fixed second partial derivative). The Hessian entries have degree four<5, so some d has nonzero Hessian. Its symmetric bilinear matrix has a vector p with p^T Hess(H)(d)p!=0, and p is independent of d since d is in the radical. Extend d,p to the columns of a rank-three matrix A. The map G(x)=A^T F(Ax) inherits (S); its reduced leading sextic potential is H(Ax) modulo terms x_i^5 x_j (including i=j). Indeed gradients of those terms consist solely of pure fifth powers, which reduce to linear terms. Their Hessians are zero, so the nonzero middle polar from d,p survives reduction and G has genuine degree five. This proves it suffices to exclude genuine quintics in n=3. The same description of the leading potential applies to every invertible base congruence, and multiplication of F by a nonzero scalar also preserves (S).

## 3. Exact scalar leading templates

For a fixed direction, choose a complementary two-space with coordinates (x,y) for the base; translating the base along d only translates the scalar line parameter. Denote the degree-two part of C by Q0. We need the set of possible homogeneous triples (C2,D3,E4) in (3) among all C,D,E of degrees <=2,3,4 satisfying (2) pointwise on F5^2. The following finite algorithm constructs a necessary superset, with all steps exhaustive.

Affine changes of base and simultaneous nonzero scaling normalize a nonzero C to one of

    xy+c, x^2+2y^2+c, x^2+c (c in F5), x^2+y, x, 1.

For rank two, complete squares; the two similarity classes are split and anisotropic. For rank one, complete the square in the nonradical coordinate; if the radical linear coefficient is nonzero, rescale it and translate to remove the constant. Rank zero means affine linear or constant. These transformations do not change the degrees, and translations do not change highest homogeneous parts.

For a normalized C, write Z={C=0}, N={C!=0}. Enumerate the kernel V_D of evaluation of degree<=3 polynomials on Z by exact modular row reduction. It contains the 3-dimensional space C times affine linear polynomials, since C!=0 and degrees are <5 individually. Select any linear complement Q_D. Every D is uniquely a representative D0 in Q_D plus C L with L affine linear. Condition (2) is invariant under

    D -> D + C L,
    E -> E + (2DL + C L^2)/3.                                (4)

Thus enumerate every quotient representative D0 (at most 5^7 choices). On N solve the linear evaluation system for E of degree<=4 with prescribed values D0^2/(3C); enumerate its whole affine kernel and retain E nonzero on Z. Add all 25 possibilities for the homogeneous linear part of L in (4), which suffice for top triples. The top cubic and quartic coefficient vectors are updated by exact polynomial convolution. This is exhaustive: every polynomial is reduced, the linear systems enumerate full nullspaces, and (4) preserves E on Z. The certificate generates these counts of distinct pairs (D3,E4) over the possible constants/lower C of each normalized leading C2:

| Normalized family | Number of top pairs |
|---|---:|
| split rank two | 700 |
| anisotropic rank two | 900 |
| rank one (includes radical-linear C) | 525 |
| C=x | 104 |
| C=1 | 663 |

To obtain templates in arbitrary transverse coordinates take every invertible 2x2 matrix over F5 and every nonzero scalar acting simultaneously on all three forms. For C identically zero, add C2=D3=0 with all 3125 possible E4 (some may be impossible; allowing extras is harmless). The resulting mask on 5^12 possible coefficient tuples contains exactly 94,325 entries. The source f5_local.py implements the complete quotient and interpolation computation; f5_global.cpp constructs the transform closure with binomial expansion and adds the safe zero-C superset.

## 4. Global leading census and common radical

The 19 coefficients of a reduced homogeneous ternary sextic are the monomials x^i y^j z^k, i+j+k=6 with all exponents <=4. If H!=0 choose a direction with nonzero Hessian as in Section 2; by congruence make it e1. Its transverse quadratic C2 is nonzero and can be normalized by a change in the other two basis vectors and output scaling to xy, x^2+2y^2 or x^2 in transverse coordinates. For the normalized direction e1, (3) specifies exactly the 12 coefficients of H with x-exponent 4,3,2, respectively three, four and five coefficients. For any one of the corresponding normalized template pairs, these coefficients are recovered by dividing by 4,3,2 respectively. The remaining seven coefficients (x-exponent 1 or 0) are free.

For each of the 31 projective directions d, normalize its first nonzero coordinate to one and choose the other two coordinate vectors as transverse basis. The coefficient of T^(6-k) s^(k-j) r^j in H(Td+s p+r w) is a linear function of the 19 coefficients, computed by the binomial theorem; multiplying by 6-k gives the line coefficient in (3). For k=2,3,4 these are the 12 mask digits. Check each direction by exact mask membership. This is a necessary test, so every possible genuine quintic appears in the survivor list of at least one normalization. The exhaustive C++ census is:

| Type at e1 | Normalized H tested | Pass e2 | Pass e3 | Pass all directions |
|---|---:|---:|---:|---:|
| split | 54,687,500 | 19,100 | 108 | 0 |
| anisotropic | 70,312,500 | 32,500 | 124 | 0 |
| rank one | 41,015,625 | 30,825 | 189 | 125 |

Total 166,015,625 normalized leading sextics. The script radical.py checks the 125 distinct survivors against all 31 projective vectors w: every survivor has exactly one projective common Hessian radical, i.e. Hess(H)(x) w=0 as a polynomial vector in x (check every degree-four coefficient).

Make that radical w the last basis vector, again reducing H modulo x_i^5 x_j. Those discarded terms have identically zero Hessian. Since the new reduced H has Hessian last column zero, all its monomials involving z vanish: if the z-exponent is >=2, the second z derivative detects it, and if it is one, a mixed derivative with another positive exponent detects it. All coefficients are reduced and second differentiation is injective on the monomials with nonzero factors for that derivative. Thus H is binary, of the form

    H=a x^4 y^2+b x^3 y^3+c x^2 y^4,   (a,b,c) != (0,0,0).

Its Hessian is

    Hess(H)=Q(x,y) (y,-x,0)^T (y,-x,0),
    Q=2a x^2+b xy+2c y^2.                                   (5)

Under a binary invertible congruence the Q factor transforms as det(A)^2 Q(Ax); an overall scalar is also allowed. Since Q determines (a,b,c), the rank-one, split rank-two and anisotropic rank-two similarity classes give precisely these three necessary leading representatives:

    (a,b,c) = (4,0,0), (4,0,1), (4,0,2).                      (6)

Indeed their Q forms are 3x^2, 3x^2+2y^2 (split), 3x^2+4y^2 (anisotropic).

## 5. Lower-degree reduction: P4 is tangent to the binary support

For every nonradical projective direction d=(d1,d2,d3), select p=(0,1,0) if d1=1 and p=(1,0,0) otherwise (d2=1); w=e3. Write base u=s p+r w. By (3) and binary H the leading coefficients are C2=A s^2, D3=B s^3, E4=C_* s^4 for constants A,B,C_* depending only on the binary direction.

The coefficient of r in C1 is zero. Otherwise fix any s; the resulting C(r) is nonconstant affine with unique root r0, D(r) has degree <=2 because D3 has no r, E(r) has degree <=3 because E4 has no r. D(r0)=0 gives D=C L with deg L<=1. At all four other field elements, (2) gives E=C L^2/3. Both sides have degree<=3, so equality holds also at r0, contradicting E(r0)!=0. For the radical direction d=w, the leading parts C2,D3,E4 all vanish, and the same argument on any base line excludes every nonconstant affine part of C. From the formal identity d.P4(d)=0 in (1), differentiation gives

    C1(u,d)=d.DP4(d)u= -P4(d).u.

We have proved P4(d).w=0 for all d, including d=w (C1(w,w)=0 also by d.P4(d)=0); interpolation of degree four gives (P4)_3=0 formally. Then x(P4)_1+y(P4)_2=0 yields

    P4=(-y,x,0) R3(x,y,z),                                  (7)

with homogeneous cubic R3 (10 coefficients). This is an exact reduction, not a local template assumption.

For a nonradical d, write ell=d2 p1-d1 p2, which is -1 or +1. Then

    d.P4(u+td)=ell s R3(td+s p+r w).

In particular D2 contains no r^2 term and E3 no r^3 term. The complete scalar coefficient shapes are therefore

    C=A s^2+l s+m,
    D=B s^3+d2 s^2+d1 s+d0 + r(k1 s+k0),
    E=C_* s^4+e3 s^3+e2 s^2+e1 s+e0
      +r(f2 s^2+f1 s+f0)+r^2(g1 s+g0).                   (8)

Their 16 lower coefficients fall into blocks

    P4: (l,d2,k1,e3,f2,g1)
    P3: (m,d1,k0,e2,f1,g0)
    P2: (d0,e1,f0)
    P1: e0 = H(d)+d.P1(d).                                 (9)

The extra H(d) in e0 is exactly the reduced t^5=t contribution. All other coefficients are the indicated ordinary polar coefficients of the homogeneous components. For the radical direction only the P3,P2,P1 third components contribute.

## 6. Exact local lists for the lower-degree solver

For each of the 14 triples (A,B,C_*) that occur in the three representatives (6), the script f5_complete_local.py enumerates all 16-tuples (9) satisfying (2) for the scalar shape (8) on the entire 25-point base grid.

Choose l,m and the five D lower coefficients arbitrarily (25*3125 possibilities). Write D=d(s)+r k(s). If C is not the zero polynomial then N={s:C(s)!=0} has at least three points. On Z={s:C(s)=0} require d(s)=k(s)=0. On N, coefficient comparison in r gives

    e(s)=d(s)^2/(3C(s)),
    f(s)=2d(s)k(s)/(3C(s)),
    g(s)=k(s)^2/(3C(s)),

where e includes the known C_* s^4 term, f has degree<=2 and g degree<=1. All three are solved by modular Vandermonde row reduction. The f,g solutions are unique if consistent since |N|>=3. Enumerate the full affine kernel for e after subtracting the known quartic (degree<=3 remaining). On Z test e(s)+r f(s)+r^2 g(s) !=0 for all five r. If C identically zero, require D identically zero, then exhaust all 5^9 coefficients of the remaining e,f,g polynomials in (8) and retain only root-free E on the grid. The pointwise identity is both necessary and sufficient for each local list. The code asserts the full and P4-projected list sizes (350/125, 13155/725, 525/125, 500/125, 525/125, 525/125, 500/125, 525/125, followed by six cases of 1075/225 in its explicit triple order). No univariate root interpolation is used beyond degrees that permit it.

## 7. Global lower-degree elimination

The script f5_lower.py uses all 30 nonradical projective directions in (8); the last direction is checked separately. For each representative (6), compute the 6x10 matrix of the P4 block from (7) by coefficient expansion in td+s p+r w. At e1 this matrix has rank six; take the full inverse image of every allowed P4 block via row reduction, including all 5^4 kernel elements. Test every other nonradical direction's local P4 projection. The three resulting counts are 625,625,725.

Translation of the base F(u) -> F(u+v) preserves (S) and changes P4 by Hess(H)(u)v. By (5) this is tangent and changes R3 by Q(x,y)(x v2-y v1). The two independent translation derivatives give a two-dimensional linear subspace; choose a row-reduced basis and fix its two pivot coefficients to zero. Every translation class has one such representative, and the program also checks closure of the surviving P4 list under the two basis translations. The normalized counts are 25,25,29.

For each normalized P4, retain the exact matching local rows in every direction. For the P3 block, let U_d be the six-dimensional coefficient tuple list from those rows, not necessarily a subspace. Choose u0 in U_d, compute the orthogonal complement N_d of the span of U_d-u0, and impose the linear equations N_d B_d P3=N_d u0, where B_d is the 6x30 polar evaluation matrix of the homogeneous cubic vector. All actual P3 must satisfy them. Solve the combined affine system by exact row reduction and enumerate its entire solution space; then test membership in the original U_d, not merely its affine hull. The maximal affine dimension is seven. Retain all matching local rows for each surviving P3.

Repeat the same affine-hull-plus-exact-list procedure for the 3x18 matrices of P2. For the linear part we remove the arbitrary skew part and use the six coefficients of the quadratic d.P1(d); its evaluation row is (d1^2,d1d2,d1d3,d2^2,d2d3,d3^2). At each direction the constant coefficient in (9) is offset by known H(d). Singleton local possibilities provide linear equations; enumerate their full affine solution spaces, then check every local E0 list. This gives exact exhaustion of all nonradical constraints, because every valid map has each block in its original local list and hence in its affine hull, and every candidate in the combined linear spaces is enumerated before applying the exact local filters.

Finally test direction d=w=e3. There P5 and P4 have third component zero, and t -> F3(x,y,t) is a polynomial of degree <=3; compute its C,D,E directly from P3,P2,P1, and apply (2) at all 25 (x,y). (Constant and skew parts of F never affect (S).)

| H representative | P4 before translation | Normalized P4 | P3 affine trials | P3 passes | P2 passes | P1 passes | Radical passes |
|---|---:|---:|---:|---:|---:|---:|---:|
| (4,0,0) | 625 | 25 | 16,125 | 14 | 14 | 14 | 0 |
| (4,0,1) | 625 | 25 | 1,953,125 | 4 | 4 | 4 | 0 |
| (4,0,2) | 725 | 29 | 1,953,125 | 65 | 65 | 41 | 0 |

All 59 remaining candidates fail the radical direction. This completes the proof in dimension three, and Section 2 proves the higher-dimensional claim.

## 8. Reproducible evidence and dependencies

From the problem directory run

    python certificates/f5_quintic_95/run.py

Requires Python 3, NumPy, and a C++17 compiler. The driver makes a clean temporary directory, copies the five sources and executes every stage with assertions and no preexisting generated data. The local complete replay passed; integer matrix operations are exact modulo five, with int64 bounds far below overflow (matrix dot products contain at most 30 entries except for modest evaluation/echelon matrices). C++ uses small bounded binomial products and integer masks (5^12 bits), with 64-bit counts. No external solver, numerical rank test, random sample, or unproved list of equivalence classes is used.

| Executed file in certificates/f5_quintic_95 | Git blob |
|---|---|
| f5_local.py | a3efbe98208b2cbc5187c69b5028e6a261313010 |
| f5_global.cpp | 571510e3d6273df6ca5009b83e80447236de979f |
| radical.py | c5df27b0841776e105c88d7c0070777610f5e01b |
| f5_complete_local.py | f267db7ccd63a0f835f9ceb0bed1cf681f766df0 |
| f5_lower.py | 22ff349d1eb59a9aa4a437f6209eef1000b226b7 |
| run.py | 4bace82444302228c310276c73aad1e1cf992ca8 |

[Lean](../certificates/f5_quintic_95/QuinticPrimeFive95.lean), blob 60cf26cee545031b8dae865c9dba00ab8ac3fcc6, checked locally on Lean 4.36.0-rc2: four finite declarations PASS, scalar cubic criterion, reduced quartic coefficient criterion, fifth power identity, and cubic nonzero-field-element sum. All axiom reports at most standard propext, Classical.choice, Quot.sound. The global leading census and lower-degree linear searches are exact computer-assisted proofs, not claimed end-to-end kernel-formalized.

The F5 genuine-quintic theorem itself is self-contained with the finite certificate. For the uniform all-fields corollary we rely on the separately recorded cubic, quartic and other quintic results, whose mathematical review statuses remain distinct. The graph-to-secant bridge is in the earlier A21 dossier (polar value of two graph points is minus their secant). This is a stronger companion classification of the already-counted intended original P5.4, not a newly counted original question. Independent review and scoped novelty assessment remain necessary.
