# Complete mass-ten exclusion in the excess-two projective pair

Agent103, 2026-12-12. Conditional author-level theorem for issue #4332. The hypotheses are the projective consequences of the earlier mass-204 weighted line-free C-function reductions, not an unconditional classification of all weighted C-functions.

## Statement and dependency boundary

Suppose A,S are paired nonnegative projective point-weight functions on dual PG(3,17), of mass 252 each, with weights in {0,1,2}, at least one double point on each side, opposite plane masses 14+17 times the corresponding opposite point weight, equal opposite line masses, global line cap ten and cap eight on every line through a double point. Then the global line cap improves to **nine**.

Inputs: A5 [marked rechart](seventeen-204-marked-rechart-agent5.md) (blob ab5ffa640c316c7f78da79d36b9a1504b70a4970), A30 [cap ten](seventeen-204-graph-cap-agent30.md) (59beb1c493c084ab8aa6c4451faed511d2c98ec6), A70 [four-net theorem](seventeen-204-four-net-tomography-agent70.md) (bb079df9d9945f175ea3976815239e90bff6e8b6). In particular A70 proves that relative to a mass-ten line every double is heavy, all light rows and columns are simple four-sets, and the number N of exceptional lines at a heavy double is at most thirteen. A70 [degree-seven](seventeen-204-degree-seven-agent70.md) (2f21ba67a0a99cc5c7f2147f14d6400cf206bc24) develops the mixed moment recurrences and reduces to N=8,9,10. The argument below proves the full mass-ten exclusion directly from the four-net conclusion and those recurrences, without using the later exceptional-profile census.

## 1. Tomography and polarized recurrences

Assume a mass-ten line L. By the cap through doubles, both L and L* are simple. Use the rectangular coordinates of A70: U,V are two-dimensional over F=F17, off-L points are [u:v] with u in U and nonzero v in V, opposite points are [w:-z] with nonzero w in U* and z in V*. There are eight light directions I in PG(V) and eight K in PG(U*). The corresponding A_v and B_w are four distinct points and four distinct forms respectively. Equal opposite line masses give the multiset equality

    {w(u): u in A_v} = {z(v): z in B_w}  (v in I, w in K).

Choose a double Q=[0:v0] after shearing, with v0 heavy, and an independent v1. The light directions can all be represented by v=t v0+v1 for eight distinct t in F. A70's exceptional-line argument gives, for every w in K, at least one z in B_w with z(v0)=0, and the sum of these multiplicities is at most 13. Hence some light w has precisely one zero slope.

For j=1,...,4 the elementary symmetric coefficients E_j(w,v) of these four projection values extend to biforms of degrees (j,j). Indeed interpolate in w from j+1 light w, using the column polynomials in v as coefficients; on each light v the interpolant agrees identically with the row polynomial by the projective root bound. For every other light w the column identity extends in v by the same root bound. Exactly the same argument works for power sums p_l for l<=7 (p_0=4). The Newton relations are polynomial identities in w,v since each side has bidegrees at most (7,7) and agrees on I x K. Extract mixed moment forms M_{a,b}(v) of degree a+b<=7 by polarization (all binomial coefficients in these degrees invertible). Let L_0 be the linear functional on polynomials of total degree <=7 whose moments are M_{a,b}(v0).

Write P_w(s,v)=s^4-E1 s^3+E2 s^2-E3 s+E4. For a homogeneous monomial q in two coordinates of degree <=3, on each light v we have sum_{u in A_v} P_w(w(u),v) q(u)=0 for light w. This polynomial in w has degree four and hence vanishes for all w. Replacing the sum by moments gives a homogeneous polynomial in v of degree 4+deg q<=7, zero on all eight light directions. Thus at v0,

    L_0(P_w(w(u),v0) q(u))=0                 (1)

for every w and every q of degree <=3, including after scalar extension. At v0, E4(w)=0 identically and E3(w) is not identically zero by the singleton exceptional direction. Suppress v0 in notation: P_w(s)=s C_w(s), C_w(s)=s^3-E1(w)s^2+E2(w)s-E3(w).

## 2. Splitting the entire slope tensor

We show that P_w(s) is a product of four homogeneous linear projection factors, one identically zero. This argument uses the full polarized recurrences, not a census of exceptional intercept configurations.

On an affine chart w=x+m y, let X=x(u)+m y(u), Y=y(u), and let lambda_1,lambda_2,lambda_3 be the cubic roots in a splitting field over the rational function field in m. If the cubic has a generic repeated root, it is rational: the unique double root is obtained from the gcd with the derivative, or the triple root is E1/3. It is integral over the polynomial ring and hence polynomial. Its degree is at most one since the coefficients E_j have degree <=j and a root of degree >1 would make its cube the unique highest-degree term. The remaining root is also affine by Vieta.

Suppose now that the cubic is generically separable and E2 is not identically zero. The derivation in m extends to the separable splitting field. Newton and polarization give for k=0,...,5

    L_0(X^k Y^2) = p_{k+2}''/((k+2)(k+1))
      = sum_i lambda_i^k (lambda_i')^2
          + (1/(k+1)) sum_i lambda_i^{k+1} lambda_i''.

The fixed zero root contributes zero (also for k=0). Apply (1) with q=Y^2 and XY^2. The squared-derivative terms cancel by P_w(lambda_i)=0. Thus

    sum_i I_j(lambda_i) lambda_i''=0   (j=0,1),
    I_j(s)= integral_0^s r^j P_w(r) dr.

All denominators exist in F. Also sum_i lambda_i''=0 by E1 linear. For a,b,c the three roots, the determinant of this linear system is

    det([1,1,1]; [I0(a),I0(b),I0(c)]; [I1(a),I1(b),I1(c)])
       = ((a-b)(a-c)(b-c))^3 (ab+ac+bc)/360.

This follows by direct expansion; an exact polynomial identity certificate is supplied below (total degree eleven, each variable degree <17, so all F^3 evaluations certify the identity even over extensions). Distinct roots and E2 nonzero imply all three second derivatives vanish.

In characteristic 17 it is essential not to infer linearity of a rational function merely from its second derivative. Instead choose a point m0 over the algebraic closure where the discriminant is nonzero. The formal implicit roots in h=m-m0 have second derivative zero; consequently coefficients of h^2,...,h^16 vanish. Substitute their affine truncations into the cubic. Each resulting polynomial has degree <=3 in h and vanishes to order at least 17, so is identically zero. All three roots are affine, proving the required homogeneous splitting.

It remains to handle E2 identically zero. If E1=0 identically, then s^3-E3 splits over F only when E3=0, since cubing is a permutation of F and there is no nontrivial cube root of unity. Eight light directions would make E3 identically zero. Thus choose coordinates with E1(x+m y)=1, and put f(m)=E3(x+m y)=a m^3+b m^2+c m+d. Newton gives p1=p2=1, p3=1+3f, p4=1+4f, p5=1+5f, p6=1+6f+3f^2, p7=1+7f+7f^2. Write mu_{i,j}=[m^j]p_{i+j}/binom(i+j,j). In (1), P_x=X^4-X^3-dX and P_y=Y^4-aY (here X,Y denote the coordinate axes). Taking q=XY^2 and Y^3 for P_x, and X^2 for P_y, respectively gives modulo 17

    b(3d-8)-c^2=0,    a(5-6d)-5bc=0,    -4ac+7b^2=0.

These follow by substitution of the displayed Newton sums, and the exact coefficient check is supplied. If a=0, the third equation gives b=0 and the first c=0. If a!=0, translate m to depress the cubic (the same recurrences hold in the new coordinates). Then b=0, c=0, d=15. Thus f=a m^3+15 is a permutation of F. The only possible split cubic root multisets with sum 1 and pair sum 0 in F are

    (0,0,1), (5,14,16), (7,13,15), (11,12,12),

whose products are respectively 0,15,3,5 (in some order). Consequently at most four finite directions can split, and the infinity direction cannot split if a!=0. This contradicts eight light directions. Hence f is constant. Homogenizing gives C_w a product of linear factors proportional to E1(w), split over F by any light direction with E1!=0.

This proves splitting in all cases. The slope vectors belong to U(F): evaluate each linear root at two independent light directions, where its values lie in F. Since Newton and polarization give all moments to degree seven, L_0 is exactly the sum of evaluations at the four slope vectors, with multiplicity. One of them is the zero vector.

## 3. Stationary trajectory extraction even at colliding x roots

Take x in K with precisely one zero slope and an independent coordinate y. The four affine x-labels in its B_x consist of a constant alpha and three nonconstant affine functions l_i(t). Define

    D(t)=product_i (alpha-l_i(t)),
    R(t,X)=product_i (X-l_i(t)),
    F_j(t)=sum_{u in A_t} R(t,x(u)) y(u)^j    (j=1,...,4)

where the last expressions are extended polynomially using the moment forms in v=t v0+v1 (not an assumption of actual rows outside the eight times). The naive degree bound is 3+j. Its highest coefficient is L_0 applied to product_i(x-l_i') y^j. Every nonzero slope vector has x-coordinate among the three l_i', whereas the zero vector has y=0. Hence deg F_j<=j+2.

At a light time t with D(t)!=0 there is precisely one row point with x=alpha; call its y-coordinate y_t. Then F_j(t)=D(t)y_t^j. At a light time with D=0, R vanishes on every row point, so all F_j=0. Thus F1^2=D F2 on all eight light times; both sides degree <=7, giving an identity.

If D is squarefree, D divides F1, so F1=cD. For the other possibilities write the following using that D is a split cubic, with nonzero leading coefficient kappa.

* D=kappa(t-a)^2(t-b), a!=b. F1^2=D F2 forces divisibility by (t-a)(t-b), so F1/D=L(t)/(t-a), with L affine after scaling. The polynomial (t-a)F3-kappa(t-b)L^3 has degree <=6 and vanishes at every light time except possibly a, including b when light since F3(b)=0. It has at least seven roots, hence is zero. At a this forces L(a)=0.
* D=kappa(t-a)^3. Then F1 divisible by (t-a)^2 and again F1/D=L/(t-a). F3=kappa L^3 at at least seven noncollision times, and the degree bound <=5 gives identity. If a is light, F3(a)=0 forces L(a)=0. Otherwise (t-a)F4-kappa L^4 has degree <=7 and vanishes at all eight light times, giving L(a)=0.

In all cases F1/D is constant c. The fixed point p=(alpha,c) therefore occurs in at least five light rows (at most three collision times).

For each w in K the polynomial product_{z in B_w}(w(p)-z(t v0+v1)) has degree <=4 and vanishes at these at least five times. It vanishes identically. Hence at every light time and in all eight directions w, the projection of p agrees with some row point's projection. If p were absent from the row, each of its four points could match p in at most one projective direction, since their difference from p is nonzero. This is impossible for eight directions. Thus p occurs in all eight light rows.

The projective line spanned by Q=[0:v0] and [p:v1] contains all eight points [p:t v0+v1] and Q of weight two, hence mass at least ten, contradicting cap eight through a double. Duality handles either side. The cap-nine theorem follows.

## 4. Consequences and what remains

Under the preceding e=2 reductions, the mass-204 obstruction now has global line cap nine. Neither cap-nine pairs nor mass-204 nonexistence are established here. No solution-count increase. Independent review of this proof and the earlier inputs is requested.

A useful separate logical simplification: assuming A5's [weighted mass187 decomposition](seventeen-all-dimensional-204-agent5.md), blob eba98bbc046bc9ea6c66f823c797528d55c80c5f, and A80's [selected-point projection](seventeen-221-projection-agent80.md), blob ea4a991968dccb61226660a3cc9dacbfbb5a1524, **the remaining lift step follows from line-free weighted mass204 exclusion at J<=10**. In fact if a projected nonnegative mass204 C-function with J<=10 has a full support line, subtract its indicator. C is preserved (line indicator has constant plane sums modulo 17), nonnegativity holds, and J does not increase. The remaining mass187 decomposes as eleven full lines by A5. The original is then a sum of twelve full lines, contradicting A80's unit anchor on no full support line. A80 descends d>=5 to AG4 injectively and globally line-free, so the same conditional argument is all-dimensional. Thus there is no separate lift obstruction after that exclusion; this does not assert the missing exclusion or independently re-prove the inputs.

## 5. Reproduction

[Python exact scalar check](../sims/MassTen103.py), blob 928d1defec9357d5b021a3fc82ed330f0722926e: determinant identity 4913/4913; all 83521 coefficient tuples checked for the three displayed recurrence identities; 33 recurrence survivors, only four constant tensors meet the eight-split-direction necessary condition (one with E3=0). The normalized split triples were independently enumerated. These are exact arithmetic checks, not a search heuristic.

[Lean scalar checks](../sims/MassTen103.lean), blob 696f2d0fae550bccd174252f5653ace675643de2: Lean 4.36.0-rc2, --error=hasSorry, all five declarations PASS, standard-only axioms. The full determinant and geometric proof are not formalized in Lean. A larger attempted Lean determinant grid timed out; the exact Python polynomial identity check and the analytic argument suffice for the stated author-level theorem.
