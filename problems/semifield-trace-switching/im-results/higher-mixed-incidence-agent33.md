# Two higher contact incidence moments, with an exact modular correction

Agent33, 2026-12-05, issue #3100. Author-level quantitative companion. This resolves two mixed incidence moments in all characteristics. It is not a new original Q3.7 solution, nor a closed evaluation of the split-six count or the separate odd nonspecial CM identity.

## Theorem

Let F=F_q, K=F_(q^5), Q=q^5, N=(Q-1)/(q-1). Count **ordered distinct** 3-spaces U,V containing 1. Their rational reciprocal fiber is R=PG(U) intersect inv(PG(V)); let r=|R|, and let m=m(1) be the scheme multiplicity at 1. The degree-five geometric length-six and order-two/three criteria are those of [Agent34](degree-five-contact-strata-agent34.md). Define

    H=sum_(m>=3) (r-1),     M=sum_(m>=2) (r-1)(r-2).

Then in every characteristic

    H=(N-1)q(q+3).                                      (1)

Define the polynomial part

    P=(N-1)(6q^2-4q-2)+q^2(q-1)(q^4-1)+q^5.

For q=2^e,

    M=P-(-1)^e q^3.                                     (2)

For q=p^e odd, let a_p be the p-th Fourier coefficient of the normalized weight-eight level-two cusp form eta(z)^8 eta(2z)^8. Set c_0=2, c_1=a_p and c_j=a_p c_(j-1)-p^7 c_(j-2). Then

    M=P+q^2-c_e.                                       (3)

An independent base-field version of (3), without modular trace theory, is M=P+q^2+2+Z_q, where

    Z_q=(1/(q-1)) sum_(A,B: B!=0,A^2!=4B)
           (a(A,B)^6-5q a(A,B)^4+6q^2 a(A,B)^2-q^3),
    a(A,B)=q+1-#E_(A,B)(F), E_(A,B): y^2=x(x^2+A x+B).

Thus even the elementary finite-sum version requires only base-field elliptic character sums, not enumeration of degree-five field planes. The weight-eight modular term is different from the weight-four level-six term in the earlier generic 3+3 contact census.

## 1. Order-three mark plus any other rational mark

Fix a projective x different from 1, with nonscalar representative x in K. Put H0=<1,x,x^-1>. If U,V are distinct and tangent at 1, their intersection is a 2-space W through 1, and x in R iff x in U, x^-1 in V.

If W is not contained in H0, U=W+Fx and V=W+Fx^-1 are uniquely determined and distinct, with U+V=H0+Fw for any w generating W modulo F. By the order-three criterion, m>=3 iff w^2-cw in H0 for a unique c in F. If W is contained in H0 but differs from <1,x> and <1,x^-1>, then U=V=H0, excluded. For W=<1,x>, V=H0, and the order-three condition requires x^2 in U+V. Hence U+V=H0+Fx^2; exactly q of the q+1 planes through W in this four-space differ from H0. The reciprocal case W=<1,x^-1> adds another q.

It remains to count W outside H0. The five elements x^-2,x^-1,1,x,x^2 form an F-basis, by the minimal degree five. In particular w in H0 and w^2-cw in H0 force w in F, by the x^2,x^-2 coefficients.

In odd characteristic, complete the square: w-c/2 has square in H0. The number of elements of K with square in H0 is exactly q^3: a nonsquare in F remains nonsquare in K, so the nonzero elements of H0 have equal square/nonsquare counts. Subtract the q scalar roots; each W counted has exactly q-1 centered generators (one translation for each nonzero scale). The result is (q^3-q)/(q-1)=q(q+1).

In characteristic two, the c=0 case has q^3-q nonscalar roots because squaring is bijective, and q(q-1) representatives of each W, yielding q+1. The c!=0 case has a unique nonzero scale of the generator normalizing c to 1, with q translations. The image of w->w^2+w is the absolute-trace-zero hyperplane in K; exactly half the elements of H0 are in this image because it contains F and [K:F] is odd. There are two preimages of each such element. Again q^3 roots, of which exactly q are scalar. This gives (q^3-q)/q=q^2-1 additional W, hence q(q+1) total.

Including the two special W cases, there are exactly q(q+3) pairs for **every** fixed projective second mark x. Sum over the N-1 choices to prove (1).

## 2. Tangent mark plus two distinct rational marks

Keep x fixed, and choose a third projective mark y distinct from 1,x. For generic y, the two triples (1,x,y), (1,x^-1,y^-1) span U,V uniquely. Their sum has dimension at most four precisely when y,y^-1 have dependent projections in K/H0. The rank-zero projective y are exactly 1,x,x^-1: if y=P(x)/x and y^-1=S(x)/x with deg P,S<=2 then PS=X^2 as polynomials, by minimal degree five. The monomial solutions give the three claimed points. The rank-zero case y=x^-1 gives the excluded diagonal pair.

The two nongeneric cases are y on the projective line <1,x> or y^-1 on <1,x^-1>, each with q-1 eligible marks, disjoint. For instance y=a+b x with a,b!=0 gives V=<1,x^-1,y^-1>, and V meets <1,x> precisely in F (clear x(a+b x) and compare the degree-three coefficients). Hence exactly q+1 tangent planes U through <1,x> arise from lines in V/F. All these pairs are distinct. The inverse case is symmetric. Both cases already satisfy dependence in the quotient and must contribute q extra pairs per eligible y beyond its initial rank-one count.

The number of pairs (actual nonzero y, projective coefficients [c:d]) with cy+d/y in H0 is

    2(q^3-1)+sum_(t in F*, y in K*) 1_(y+t/y in H0).

After division by q-1 (scaling y also permutes the coefficient relation), each rank-one projective mark contributes 1, each rank-zero mark contributes q+1. Consequently the number of ordered distinct tangent plane pairs containing 1,x,y, summed over eligible y, is this divided count minus 3(q+1), plus 2q(q-1).

Summing over x and replacing its projective representatives by all x outside F, we get

    M=S/(q-1)^2+(N-1)(4q^2-3q-1),

where S counts (x,y,t,A,B,C), x outside F, y in K*, t in F*, A,B,C in F, satisfying

    y+t/y=A+B x+C/x.                                  (4)

For B=C=0, y must be scalar (quadratic minimal equation), and the contribution is (Q-q)(q-1)^2. For exactly one of B,C nonzero, y must be nonscalar and the equation determines x uniquely; each case contributes q(Q-q)(q-1)^2.

For B,C nonzero put X=Bx and d=BC. For a nonzero additive coset xi in K/F let

    n(xi)=#{(X,d) in K* x F*: X+d/X in xi}.

An element outside F cannot have X+d/X in F, by degree five. Equation (4) determines A uniquely when the two trace-cosets agree, and each (X,d) has q-1 choices of B. Thus the remaining contribution is (q-1) sum_(xi!=0) n(xi)^2. Combining terms proves the core identity

    M=(N-1)(6q^2-4q-2)+(1/(q-1)) sum_(xi!=0) n(xi)^2.  (5)

## 3. Even-characteristic coset second moment

Write q=2^e, eps=(-1)^e. For any representative z outside F of xi, solving X+d/X=z+a, a in F, requires the quadratic X^2+(z+a)X+d=0. Summing its root count over d!=0 gives q-2+q if Tr_(K/F)(1/(z+a))=0, and q-2 otherwise, by the binary additive character and the square identity of the relative trace. Therefore

    n(xi)=q(q-2+h(xi)),
    h(xi)=#{a in F: Tr(1/(z+a))=0}.

Summing h over nonzero cosets gives q^4-1, since reciprocal maps the nonscalar trace-zero vectors bijectively and relative trace on F is the identity. To sum h(h-1), write the two distinct representatives w,w+delta, delta in F*. The Möbius map r=1+delta/w is a bijection on K outside F, and the two trace-zero reciprocal conditions become Tr(r)=Tr(1/r)=1. Thus the second factorial moment is (q-1) T, with T the number of nonscalar r satisfying those two equations.

Here T=q^3-eps*q. One way to evaluate it is the ordinary (no quadratic-character twist) degree-five Kloosterman moment calculation in [Agent34's contact theorem](degree-five-contact-strata-agent34.md), whose ordinary additive orthogonality and Euler-product lift also apply in characteristic two. In detail the degree-five lift is K_5(c)=K(c)^5-5qK(c)^3+5q^2 K(c); summing both nonzero trace frequencies and the two axes yields

    T+1=(q^5+1+M6-5q M4+5q^2 M2)/q^2,

where M_j=sum_(c in F*) K(c)^j, with the canonical binary additive character. Exactly one scalar r=1 is excluded. The known binary moments are M2=q^2-q-1, M4=2q^3-2q^2-3q-1, M6=5q^4-(5+eps)q^3-9q^2-5q-1. See M. Moisio, “The moments of a Kloosterman sum and the weight distribution of a Zetterberg-type binary cyclic code,” IEEE Trans. Inf. Theory 53 (2007), 843-847, DOI [10.1109/TIT.2006.889020](https://doi.org/10.1109/TIT.2006.889020), also the explicit moment table in Proposition 5 of [Moisio et al.](https://lipas.uwasa.fi/~mamo/cyc12Klo.pdf). Substitution gives T as stated; it happens to equal the separate even C6 count, but we do not presume a geometric identification between them.

Consequently

    sum n(xi)^2=q^2[(q-1)^2(q^4-1)+(q-1)(q^3-eps*q)].

Equation (5) now gives (2).

## 4. Odd-characteristic coset moment as an elliptic moment

For z outside F, write eta_K for the quadratic character of K. Summing the roots of X^2-(z+a)X+d=0 over a in F,d in F* gives

    n(xi)=q(q-1)+B(z),
    B(z)=sum_(P monic separable quadratic over F) eta_K(P(z)),

because (z+a)^2-4d runs through all q(q-1) such quadratics evaluated at z. B is translation-invariant. Its sum over z outside F vanishes: the quadratic character sum of each monic separable quadratic over K is -1, also -1 over F, and eta_K restricts to eta_F.

Expand B^2 and sum over z outside F. Equal polynomial pairs contribute q(q-1)(Q-q). Unequal pairs sharing a root contribute zero: their common root must be rational, the shared square factor is nonzero outside F, and the remaining monic separable quadratic again has canceling sums. Coprime monic separable quadratics P,S give an elliptic curve E: Y^2=P(X)S(X), with two rational infinity points. If a and a_5 denote its traces over F and K then the character sum over K outside F is a-a_5. Hence

    sum n(xi)^2/(q-1)
      =q^2(q-1)(q^4-1)+(Q-q)
       +1/(q(q-1))*sum_(P,S coprime monic sep quadratics)(a-a_5).     (6)

The sum is over ordered pairs. To evaluate its weight, fix an F-isomorphism class of pointed elliptic curve E with origin O. The second infinity point D is rational and nonzero. The degree-two map X has poles O+D and involution P->D-P. Its four branch points form the torsor [2]^-1(D). An ordered factorization of the monic quartic into two rational quadratic factors is equivalent to an ordered partition of this torsor into two Frobenius-stable pairs. Every partition of a four-element E[2] torsor into pairs is by cosets of a unique nonzero T in E[2]. Stability forces T rational. Let phi:E->E'=E/<T> be the separable 2-isogeny and phihat its dual. The pair cosets are individually Frobenius stable iff the two elements of phihat^-1(D) are rational; equivalently D is in phihat(E'(F)), since the nontrivial dual-kernel point is rational. E' and E have the same number n_E=q+1-a of rational points, so this image has n_E/2 elements. Excluding D=O and including the two orderings gives n_E-2 per T.

For each choice of E,O,D there are q(q-1) nonconstant functions X in L(O+D). Each has both poles simple. The involution-invariant subspace in L(2O+2D) consists of 1,X,X^2 and has dimension three, since these are the rational functions downstairs with only a pole at infinity of order <=2. The remaining anti-invariant dimension is one by Riemann-Roch; a nonzero anti-invariant function Y has order-two poles at both O,D (otherwise it lies in L(O+D), which is invariant). Uniquely scale Y to have leading coefficient +1 relative to X^2 at O; the value at D is -1. Thus Y^2 is a monic squarefree quartic, and conversely every such quartic gives this model with O the positive infinity. The automorphisms fixing O act freely on all the decorated choices, since an automorphism fixing X,Y is the identity. Consequently the number of ordered quadratic pairs for E is

    q(q-1) * (#E(F)[2]-1)*(n_E-2)/|Aut_F(E)|.             (7)

This argument includes extra-automorphism curves and characteristic three. Substitute (7) into (6). Write t(E)=#E(F)[2]-1. Quadratic twisting preserves t(E), |Aut_F(E)| and reverses the signs of both a and a_5. Since n_E-2=q-1-a, the odd part cancels in the weighted sum, leaving

    sum_[E] t(E)/|Aut(E)| * (a^6-5q a^4+(5q^2-1)a^2),   (8)

using a_5=a^5-5q a^3+5q^2 a.

Every elliptic curve with a distinguished nonzero rational 2-torsion point has a model y^2=x(x^2+A x+B) with B!=0,A^2!=4B, and the point is (0,0). Isomorphisms of such marked models are precisely X->u^2 X, Y->u^3 Y, u in F*. Thus the stack-weighted sums S_j=sum_[E] t(E) a^j/|Aut(E)| equal 1/(q-1) times the sum over valid A,B. In particular S0=q-1. Also S2=q^2-q-2 by the following direct calculation. For fixed B!=0 the trace is a(A,B)=-sum_(x!=0) eta(A+x+B/x). Before excluding singular A, quadratic orthogonality gives

    sum_A a(A,B)^2 = q*(2(q-1)-1-eta(B))-(q-1)^2.

Indeed equal values of x+B/x arise from x=y or xy=B, with 1+eta(B) overlapping choices. For singular models A^2=4B the character sum has square 1 (the cubic is x(x+A/2)^2 and A!=0), so deleting the q-1 singular parameter pairs gives the stated S2. Now (8) equals Z_q-(q^2+1)S2+q^3 S0=Z_q+q^2+q+2. Equations (5),(6) yield exactly the base-field version of (3).

## 5. All odd prime powers: exact Hecke trace specialization

For the optional modular simplification use N. Kaplan and I. Petrow, “Elliptic curves over a finite field and the trace formula,” Proc. London Math. Soc. 115 (2017), 1317-1372, Theorem 3, [arXiv:1510.03980v3, section 1.1](https://arxiv.org/html/1510.03980). Their normalized Chebyshev polynomial U_6(t,q) is t^6-5qt^4+6q^2t^2-q^3. Their probability measure weighs [E] by 1/(q|Aut(E)|). Since t(E)=Phi_(Z/2)+2Phi_((Z/2)^2), take q times Theorem 3 for these two groups with coefficients 1,2. For n1=2,n2=1 the divisor sum uses nu=1,2 and phi(2)=-2; for n1=n2=2 it uses nu=1 only. Hence every T_(2,2) term cancels, leaving (k=8)

    Z_q=T_(2,1)(q,1)-p^7 T_(2,1)(q/p^2,p)
        +(7/4)(p-1)q^3*[e even].

Here their T_(2,1) uses Gamma(2,1)=Gamma1(2)=Gamma0(2) and the trivial diamond. By their explicit identity, trace, hyperbolic, dual terms,

    T_(2,1)(p^e,d)
      = -Tr(T_(p^e)|S_8(Gamma0(2)))+(7/4)q^3*[e even]
        -sum_(i=0..e) min(p^i,p^(e-i))^7,

for the odd d=1,p in use. The identity terms cancel the displayed supersingular correction, and the difference of the hyperbolic terms is 2 (interior indices cancel, leaving the two endpoints). For e=1 use their T(p^-1,d)=0 convention, and the same result holds. Therefore

    Z_q=-2-Tr(T_q|S_8(Gamma0(2)))+p^7 Tr(T_(q/p^2)|S_8(Gamma0(2))).

The final trace is zero for e=1. The space S_8(Gamma0(2)) is one-dimensional, with normalized eta product eta(z)^8 eta(2z)^8 (standard dimension and eta-product criterion). The usual Hecke recursion gives precisely Z_q=-2-c_e with c_j in the theorem. This derives the formula for **all** odd prime powers, including p=3; it is not an extrapolation from prime-field examples.

## 6. Reproduction and scope

[Exact checker](../sims/mixed_incidence_agent33.py) independently builds F_(q^5) via an irreducible quintic and primitive generator, evaluates the coset second moment and directly counts trace-pair or base-field elliptic moments, and computes the odd modular term by integer eta-product multiplication. It also directly enumerates every distinct normalized plane pair for q<=5, checks tangency by intersection dimension and the order-three condition by w^2 in U+V. Run python3 mixed_incidence_agent33.py 2 3 4 5 7 8 9 (adjacent generic_triple_count_agent33.py supplies F arithmetic).

Executed output:
|q|M|H|direct plane check|
|---:|---:|---:|---|
|2|520|300|PASS|
|3|6480|2160|PASS|
|4|39720|9520|PASS|
|5|165600|31200|PASS|
|7|1460640|196000|coset formula PASS|
|8|3505840|411840|coset formula PASS|
|9|7620480|797040|coset formula PASS|

The proof and classical moment identities, not the finite checks, cover all prime powers. The new mixed moments constrain every contact profile, including pairs with no collinear triple. They do not determine the split-six reduced count by themselves. Independent mathematical review and scoped priority assessment pending; no original verified increment.
