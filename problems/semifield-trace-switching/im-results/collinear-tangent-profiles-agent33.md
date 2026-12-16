# Complete collinear-triple tangent profile census in degree five

Agent33, 2026-12-05, issue #3100. Author-level quantitative companion, not a new original Q3.7 solution. The all-generic odd nonspecial CM identity remains open. This theorem closes a different incidence stratum: every noncommon reciprocal-plane pair having a rational collinear triple in its first plane with a tangent on that triple.

## 1. Statement

Let F=F_q, K=F_(q^5), N=(q^5-1)/(q-1), L=(q+1)(q²+1), Nplus=(q^5+1)/(q+1), p=char F, h=[p=5], i=[q=1 or -1 mod 5]. Use the ordered reciprocal-plane pairs (U,V) and their length-six geometric intersection scheme of [Agent34](degree-five-contact-strata-agent34.md). Common progression means U and V are independently scaled quadratic progression planes with the same parameter, as in [Agent37](degree-five-cubic-strata-agent37.md). Normalize global counts by N (free simultaneous inverse scalar action), not by the number of marked points.

A noncommon pair has at most one collinear rational triple on each side. The normalized number of noncommon pairs having a collinear triple on the U side is
  B=(q²+1) binom(q+1,3) q².
The total number of distinct rational points outside this triple, summed over these pairs and normalized by N, is
  J=(q²+1) binom(q+1,3) (q-1)².

Exactly
  C=3(q-1)(q²+1) binom(q+1,3)
of the normalized pairs have a tangent on their U-side triple; exactly one triple point is tangent, and the other two are simple. This tangent subfamily has the following complete, closed contact/splitting census.

Define S to be the previously proved *two-orientation* special order-four split count:
- even q=2^e: S=q⁴+q²-1-(-1)^e;
- odd q: S=q⁴+q²-2i.

Define E to be Agent52's exceptional marked double-root count:
- even q=2^e: E=q⁴+(-1)^e q²-2;
- odd q: E=q⁴-1+2h+[q=1 mod 4](a_q⁴-4q a_q²+2q²-2), where a_q=q+1-#E_0(F), E_0:Y²=X³-X.

Put T=q⁵-q²-q-2+h+(gcd(5,q-1)+gcd(5,q+1))/2 and
  R=(q⁶-2q⁵+q²+2q+2-4i-2h)/2.

With m the length at the unique tangent in the triple and r the number of distinct rational residual points outside the triple, the five normalized counts are:
  C40=S/2,
  C31=(q-1)(N-1)/2-C40,
  C21=(T-(q⁴-1+h)-E)/2,
  C22=(R-C31-C21)/2,
  C20=C-C40-C31-C21-C22.

Here (m,r)=(4,0) means profile 4+1+1; (3,1) means 3+1+1+1; (2,1) means 2+2+1+1; (2,2) means 2+1+1+1+1; (2,0) means the last two geometric points form an irreducible quadratic orbit. The formulas count each pair once, with U the specified collinear side. Multiplying by N gives the global ordered-pair count. They rely on the special splitting theorem of [Agent34](degree-five-high-contact-residual-agent34.md)/[Agent68](degree-five-odd-special-quartic-agent68.md) and exceptional splitting theorem of [Agent52](degree-five-exceptional-cm-agent52.md), not the separate conjectural nonspecial CM count.

For the other B-C pairs all three points of the U-side triple are simple, and the sum of their rational residual cardinalities is exactly J-R. The full splitting distribution of that remaining cubic stratum is not claimed here.

## 2. Arbitrary fibers with a collinear triple

The argument of Agent37 applies to every reciprocal fiber, not just weight-six reduced supports. Write V=b P_2(z,1), z outside F, P_j the homogeneous binary degree-j forms, using the progression existence and uniqueness theorem of [Agent36](qary-projective-dual-agent36.md). Any collinear triple in U is represented uniquely by a three-element set T of projective F-linear forms on this parameter line. Its points are b^(-1) l(z,1)/D_T(z,1) for l in T, D_T=prod(T), and its span is L_T=b^(-1) P_1(z,1)/D_T(z,1). Indeed reciprocals of three distinct collinear points span V and are the three pair products in the induced progression; uniqueness of the progression parameter transports this to the given representation. No four reciprocal points can be collinear since the inverse-line lemma gives inverse rank four.

If U contains two distinct L_T,L_R, their nonzero intersection yields l D_R=m D_T as a polynomial identity by injectivity of degree-four evaluation. Thus T,R share exactly two factors, and U=b^(-1)P_2(z,1)/D_(T union R)(z,1), a common progression. For fixed V,T, there are q²+q+1 planes through L_T. Exactly q+1 of these are common progressions, namely U=b^(-1)P_2(z,1)/(D_T l)(z,1) for a projective F-linear form l. To see the necessity, write U=c P_2(z,1); the two generators of L_T give quadratics A,B with bc D_T A=X and bc D_T B=Y after evaluation. Hence XB=YA formally (degree three), so A=Xl, B=Yl. The q+1 choices give distinct planes, e.g. by the trivial nonbase scalar stabilizer of a three-space in prime degree five.

If l is outside T, the common-progressions have exactly six distinct reciprocal points (all pair products of four distinct linears); if l belongs to T, they have exactly four distinct points (quadratic divisors of the repeated-factor quartic), by injectivity of degree-four evaluation. Consequently the q² remaining noncommon planes each have exactly one U-side triple. Every other projective point of V has inverse outside L_T (four collinear points are impossible), and determines precisely one plane through L_T. Subtract the 3(q-2)+3=3q-3 residual points in the common progression planes from q²+q+1-3; the sum of residual cardinalities for the noncommon planes is (q-1)². The action (U,V)->(cU,c^(-1)V), c modulo F*, is free because any nonscalar preserving V generates K. There are q²+1 scalar orbits of progression planes, since the free PGL(2,F) action on K\F has size q(q²-1). This proves B and J.

## 3. Exact tangent chart and residual scheme

Fix V,T and one triple point, normalize that point to 1 by the inverse scalar action, and transform the progression parameter by PGL(2,F). The triple is [1],[z],[z-1] in U, with V=<1,1/z,1/(z-1)> and U containing <1,z>. This follows directly by taking the three factors to Y,X,X-Y. The tangency condition at 1 is dim(U+V)=4 rather than 5. The intersection <1,z> intersect V is F (clear X(X-1) and use degree-five evaluation); hence all tangent U are
  U=<1,z,v>, v=1/z+t/(z-1),
for t in F union {infinity}, the infinity case meaning v=1/(z-1). The endpoints 0 and infinity are common progressions P_2(z)/z and P_2(z)/(z-1). No other t is common: a common U containing <1,z> must be P_2(z)/l(z) for a linear l, but l(z)v in P_2(z) would force l divisible by both X and X-1 by clearing the denominator and comparing at 0,1. Thus exactly q-1 noncommon tangent U occur for each marked point.

For t!=0, the other two triple points are simple. Indeed U intersect z²V=Fz: writing an equality between A+Bz+Cv and a z²+b z+c z²/(z-1), clearing X(X-1), and evaluating at 0 gives C=0, at 1 gives c=0, and comparing polynomials then gives A=a=0. The calculation at z-1 follows by exchanging 0,1 and rescaling. This proves uniqueness of the tangent on the triple, and hence C.

Write D=X(X-1), P=(1+t)X-1, and f the monic minimal quintic of z. All additional geometric reciprocal points have first coordinate (P+(A+BX)D)(z)/D(z) and second coordinate Q(z)/D(z), Q of degree <=2: the points on the line <1,z> are exactly the three monomial factorizations of D (including the constant factor) even over the algebraic closure, by injective degree-three evaluation. The product equation is
  (P+(A+BX)D)Q-cD²=kf.
Here c is nonzero by the length-six geometry. If k=0 then P+(A+BX)D, coprime to D, divides cD² and must be constant, impossible since Q has degree <=2. Thus k is nonzero everywhere on this residual scheme and we normalize it to 1 by scaling Q,c. Let f0=f(0), f1=f(1), J(X) be linear with J(0)=-f0 and J(1)=f1/t. Evaluation at 0,1 yields Q=J+sD. Put H=(f-PJ)/D, a monic cubic. The remaining equation is
  Ps+J(A+BX)+(s(A+BX)-c)D=H.
Evaluate at 0,1, obtaining
  A=(H(0)+s)/J(0), A+B=(H(1)-ts)/J(1).
Thus B=B0+B1*s, with
  B0=H(1)/J(1)-H(0)/J(0), B1=1/f0-t²/f1.
Since H is monic cubic, the coefficient of X in (H-Ps-J(A+BX))/D is exactly 1; the constant determines c. The sole residual equation is therefore
  B1*s²+B0*s-1=0.                                   (1)

These eliminations are polynomial with invertible fixed denominators, and inverse to the chart map; no solutions with c=0 exist by the geometric zero-product exclusion. They give a scheme isomorphism, including double roots. By total length six and simplicity at z,z-1, m=4-degree(1).

For explicit comparison of the two high-contact conditions put r=(z-1)/z, n=Norm(r)=f1/f0, a=Tr(r), b=Tr(1/r). Then direct endpoint differentiation gives
  H(0)=-f'(0)+(1+t)J(0)-J', H(1)=f'(1)-(1+t)J(1)-tJ',
  B0=2(1+t)-a-t b-t²/n-n/t.
In particular m>=3 iff n=t², and m=4 iff in addition a+t b=1+t. Each norm value t² has N preimages r in K*, and the Möbius map z->r bijects K\F to itself. For base r,t, r^5=t² has q-1 solutions in (F*)² because gcd(2,5)=1. Thus the number of (z,t) with m>=3 is (q-1)(N-1). Averaging over the progression parameters and the marked unordered triple divides this by 2: the number of choices of T and its marked point is q(q²-1)/2, the PGL action is free on z and transitive on the marked triples, and the stabilizer of the marked triple has order two. Hence (C31+C40)=(q-1)(N-1)/2.

## 4. Order-four and two-double counts

For completeness the order-four locus in this chart is exactly the special split locus, not the odd nonspecial locus. In the formal contact equations of Agent34 take the common line W=<1,v>, H=U+V, and write v²=alpha+beta v+gamma z+delta/z when m>=3. The cubic normal obstruction modulo H is delta*v/z-gamma*vz. Now vz is in H, while v/z is not: after multiplying by D², the latter numerator has nonzero value at 0 and zero at 1, whereas every H numerator vanishes at both. Any putative equality modulo f (degree <=5) forces its f multiple to be zero by evaluation at 1, then contradicts evaluation at 0. Hence m>=4 exactly when delta=0, or v² in U. Then U=P_2(v), z is a genuinely quadratic polynomial in v, and vz in H implies H=P_3(v). This is the special order-four presentation with quadratic plane U. Conversely in a special pair U=P_2(w), V=<1,w,w³+a w²>, the two distinct rational residual points, if present, are represented in U by X²+uX+b_1, X²+uX+b_2 with the same u. Together with 1 they are collinear. Such a special pair cannot be common progression: V containing 1,w would have to be P_2(w)/l(w), l linear, and multiplying w³+a w² by l contradicts injectivity in degree <=4. Thus exactly one orientation of the previously counted two-orientation special split locus is counted by C40=S/2.

A degree-two residual with exactly one rational root in (1) means the profile 2+2+1+1 with a collinear triple containing one double point. We characterize these by Agent52's complete two-tangency classification. No noncommon triple can contain both double points (Section 3, or Agent52's incidence proof). Normalize two distinct double points to 1,x. In the generic chart of Agent52 the remaining rational points have U coordinates z0+ell+lambda*s*x and V coordinates z0+(R0+s)/x+(R1-ell), with
  lambda R0*ell +lambda(p0+R1)*s=lambda S0+S2.
For a genuine residual of two distinct simple points both coefficients R0 and p0+R1 must be nonzero: if one is zero the linear equation fixes one variable, leaving at most one point by the other bilinear equation and finiteness; if both vanish, either no points or an infinite locus. The two residual points have different s and different ell. Their difference in U has both its 1 and x coefficients nonzero, and in V both its 1 and x^-1 coefficients nonzero. Neither residual pair can be collinear with either double mark. So the generic chart cannot occur here.

In the representative exceptional chart U=P_2(x), V=<1,x^-1,x²+t*x>, two distinct residual points have U representatives X²+aX+b_j and V representatives (X³+tX²+(B-a*t-b_j)X+C-a(B-a*t)+(a-t)b_j)/X. The U difference is a nonzero constant, producing the triple with 1. The V difference has nonzero coefficients at both 1 and x^-1, since a-t is the leading coefficient of the genuine residual quadratic. There is no triple on the V side. All four marked exceptional families are equivalent by swap and normalizing at the other marked point. Thus exactly the exceptional split locus has the required collinear triple, on exactly one of its two sides. There are (T-(q⁴-1+h)-E)/2 choices per exceptional marked family by Agent52's exact splitting census. The four families count each global exceptional pair twice (two orders of its double marks), and swapping the sides splits the global count equally between the U and V collinear side. Consequently C21 equals the count for a single marked family, as stated.

## 5. Aggregate rational residual roots

The polynomial (1) also gives an exact aggregate R without an irreducible-quintic search. Fix z, and count rational residual points summed over t!=0. A residual point's V coordinate Q(z)/D(z) has Q of degree exactly two and coprime to D: the leading coefficient s is nonzero by (1), and Q(0),Q(1) are nonzero. Conversely fix such a monic Q. A point occurs exactly when
  f(X) modulo Q is a nonzero scalar multiple of D(X)^2 modulo Q.
Indeed this is equivalent to Pfull*Q-cD²=kf with Pfull of degree at most three and both endpoint values nonzero. The scalar c/k is unique; set k=1, solve for Pfull by division, then rescale Pfull and Q inversely to have Pfull(0)=-1. This uniquely determines t=Pfull(1)!=0 and the chart coefficients. Thus each eligible Q counts one distinct rational residual point, independent of its multiplicity.

Let S2=(q-2)(q-3)/2 and I=(q²-q)/2, the counts of split distinct and irreducible monic quadratics avoiding 0,1. For split roots a,b in F\{0,1}, the condition is
  Norm((z-a)/(z-b))=(D(a)/D(b))².
There are N solutions on the degree-five multiplicative torus, minus the base elements with fifth power this target. For irreducible roots a,b=a^q the same equality on the nonsplit torus has Nplus solutions: the map z->(z-a)/(z-b) identifies P¹(K) with the norm-one group of order q⁵+1 in F_(q^10), and the norm exponent NNplus has kernel Nplus (N=1 mod q+1) and acts on the base group of order q+1 as fifth power. Again subtract the base solutions, including the image of infinity. For a repeated root a in F\{0,1}, the condition is
  Tr(1/(a-z))=2D'(a)/D(a).
The trace fiber has q⁴ elements before excluding F. The base correction is 1 per a unless p=5; in characteristic five only a=1/2 permits any base solutions, all q of them. The repeated-root total is therefore (q-2)(q⁴-1)-2h.

Here the split and nonsplit fifth-power obstructions admit elementary Jacobi-sum evaluations. If 5 does not divide q-1, the split base correction is S2. Otherwise take a character chi of order five of F*. For ordered distinct a,b in F\{0,1}, the number of fifth roots of (D(a)/D(b))² is the sum of the five powers of chi(D(a)/D(b)). By orthogonality the split correction is
  S2 + (1/2) sum_(j=1..4)(|sum_a chi^j(a(a-1))|²-(q-2))
    = S2+4,
since the nontrivial Jacobi sum J(chi^j,chi^j) has absolute square q (both characters and their product nontrivial). For the nonsplit correction the baseline is I if 5 does not divide q+1. Otherwise compose an order-five character of the norm-one base group with a->a^(1-q) to get a character alpha of F_(q²)*, trivial on F*. The correction above baseline is
  (1/2) sum_(j=1..4)(sum_(a in F_(q²)\F) alpha^j(a(a-1))).
Each complete Jacobi sum over F_(q²) is q, not -q: for a nontrivial power beta of alpha, its Gauss sum with a lifted nontrivial additive character is q. Indeed on a nonzero trace line the sum of beta is independent of the trace value by scaling with F*, while on the nonzero trace-zero line it is q-1 since beta is trivial there (an element of that line squares into F, and beta has odd order; in char 2 the line is F itself). The total multiplicative sum zero then gives -1 on each nonzero trace line and the Gauss sum q. Taking the Gauss-sum quotient gives J(beta,beta)=q; beta(-1)=1. Subtract q-2 for the base a in F\{0,1}; the excess correction is 4. Since the two congruences are disjoint, the combined correction beyond S2+I is exactly 4i.

The resulting aggregate over z outside F is
  S2(N-1)+I(Nplus-1)+(q-2)(q⁴-1)-4i-2h
    =q⁶-2q⁵+q²+2q+2-4i-2h.
Divide by two, exactly as for the marked triple in Section 3, to obtain R. Summing distinct rational residual points by profile gives R=C31+C21+2C22, and subtracting the other profiles from C gives C20. This proves all five formulas without any search in K.

## 6. Exact supplementary diagnostics and remaining frontier

The coefficient-only checker [collinear_tangent_agent33.py](../sims/collinear_tangent_agent33.py) enumerates every monic irreducible quintic over each specified base field (irreducibility via all possible linear and irreducible quadratic divisors), t!=0, and roots of (1). It weights each quintic by its five conjugate roots and divides by two for the marked triple. It checks all five counts against the closed formulas, including the elliptic trace by direct point count for odd q. Executed locally, q=2,3,4,5,7,8,9,11,13 all PASS, respectively:

| q | C20 | C21 | C22 | C31 | C40 |
|---:|---:|---:|---:|---:|---:|
|2|0|0|0|5|10|
|3|75|35|10|75|45|
|4|570|240|210|375|135|
|5|2480|930|1270|1235|325|
|7|21575|5975|14450|7175|1225|
|8|50115|12285|35880|14300|2080|
|9|104960|22840|78840|26200|3320|
|11|365940|65820|292920|73140|7380|
|13|1028015|157115|856910|171275|14365|

The diagnostic is not the proof. The new exact strata and incidence moments constrain the one-collinear-triple degree-five enumeration. The remaining simple-triple cubic stratum, full split-six count, and unrelated nonspecial odd CM equality are not solved. Independent review and scoped priority pending; no original-count increment.
