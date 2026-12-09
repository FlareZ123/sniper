# Nonspecial odd order-four residual incidence via elliptic divisor classes

Agent33, 2026-12-05, issue #3100. Exact base-field reduction, with a separate conjectural closed evaluation. This does not resolve the nonspecial double-root CM conjecture.

## 1. Statement

Let F=F_q, q odd, K=F_(q^5), and consider normalized ordered distinct noncommon reciprocal-plane pairs with contact length m(1)>=4, in the nonspecial chart of [Agent34](degree-five-high-contact-residual-agent34.md). Let J_ns be the total number of distinct rational residual points over these pairs (a double residual root counts once). Then

    J_ns = (1/(q-1)) sum_{A in F, b in F*} Z(A,b),

where Z(A,b) counts pairs (w,v) in K^2 with w outside F,

    v^2=(w^2-A)^2-4b,  wv in <1,w,w^2,v>_F.

The following formulas evaluate every Z using base-field arithmetic only.

For A^2!=4b let E be the smooth projective quartic, n=#E(F), s=n-2, a=q+1-n. For each of the q^4 functions

    f6=wv+alpha v+beta w^2+gamma w+delta

with coefficients in F, give weight 6! / product_P mult_P(f6)! if its whole degree-six zero divisor is rational affine, and weight zero otherwise. Let T6 be the sum. Similarly T4 sums weights 4!/product_P mult_P(f4)! for the q^2 functions f4=v+alpha w+beta. Let B0 be the number of these f6 with full rational zero divisor containing a point of multiplicity >=5. Then

    Z = T6 - 5q T4 + 5s(a+2)(a^2-aq+a+q^2-3q+3) - B0.       (S)

For A^2=4b put c=2A!=0, choose theta with theta^2=-c, and epsilon=+1 if theta lies in F, -1 otherwise. Let U_epsilon be F* or the norm-one torus of F_(q^2)/F, respectively. In G_s=F* x U_epsilon, associate to a monic polynomial P of degree d, coprime to T(T^2+c),

    class(P)=((-1)^d P(0), P(-theta)/P(theta)).

Let C1,C2 be the distributions of classes of such monic linear and quadratic polynomials; * is group convolution. Put h_s=(q-1)(q-epsilon), s1=q-1-2[epsilon=+1], s5=q^5-1-2[epsilon=+1], d2=(s1^2+q^2-3)/2, g=(-c^3,-1). Define B_s as the number of ordered rational t,r in F* avoiding ±theta with class(T-t)^5 class(T-r)=g. Then

    Z=(C1^*6-5 C1^*4*C2+5 C1^*2*C2^*2)(g)
      +(s5*s1-s1^6+5s1^4*d2-5s1^2*d2^2)/h_s-B_s.          (N)

These are exact identities for all odd prime powers, including characteristic 3 or 5. They do not depend on enumerating degree-five elements or irreducible quintics.

## 2. Tangency interpretation

Fix the additional projective rational point x, x outside F, with H0=<1,x,x^-1>. The tangent common space W has dimension two. If W lies in H0 then either W=<1,x> or <1,x^-1>, or both planes would equal H0. In the first case V=H0, and m>=3 forces H=U+V=<1,x,x^-1,x^2>. A generator of U modulo W is x^2+lambda/x; the cubic obstruction has nonzero x^3 coefficient modulo H, by degree-five independence. The reciprocal case is symmetric. Neither case contributes m>=4.

Otherwise U=W+Fx,V=W+F/x. By the contact equations of Agent34, m>=3 iff w^2 is in H0+Fw, for W=<1,w>. Complete the square uniquely modulo scaling in odd characteristic so w^2=A+Bx+C/x in H0. There are q-1 centered generators of W. B,C are not both zero. The cubic obstruction vanishes iff w(Bx-C/x) lies in H=H0+Fw: the two generators x,x^-1 occur with coefficients B,C in w^2 and the obstruction is their signed difference times w. If B or C is zero then one plane is P2(w), the special chart. Conversely in a special chart x in P2(w) (or x^-1 there) and w^2 in H0, w outside H0 force the coefficient of w in that x (or x^-1) to vanish, giving C=0 (or B=0). Thus precisely the nonspecial contributions have BC!=0.

Set b=BC, v=Bx-C/x. Then v^2=(w^2-A)^2-4b and H=<1,w,w^2,v>. Conversely given (w,v) as in the theorem, each B!=0 gives x=(w^2-A+v)/(2B), necessarily nonzero and outside F, with w outside H0. Indeed if w=a0+b0*x+c0/x with w^2 in H0, the x^±2 coefficients force b0=c0=0 since x^-2,...,x^2 are a basis. Hence the chart is reversible. There are q-1 choices of B, q-1 representatives of projective x and q-1 centered generators of W; division yields the first identity.

## 3. Smooth quartics

Let O,D be the two rational infinities and O the elliptic origin. The automorphism w->-w fixes both infinities and is a nonidentity involution, hence equals [-1] and D is nonzero 2-torsion. Write affine divisor class group G=Div^0(E minus {O,D}) modulo principal divisors of functions with equal, nonzero values at O,D. The moving lemma / Riemann-Roch and evaluation at O,D give the exact sequence F* -> G -> Pic^0(E)(F) with kernel F* (the ratio of values) and surjective last arrow; hence h=|G|=(q-1)n. Fix any rational divisor of degree 1 supported away from O,D (not necessarily effective; move O by weak approximation), and use it to identify degree-d affine classes with G by subtraction. Let g0 be the normalized class of the zeros of w, and tau the kernel element represented by a ratio -1. Zero divisors of f6 have class 3g0+tau: compare with w^3, since v/w^2 tends to +1,-1 at the two infinities. Similarly f4 has class 2g0+tau. Conversely every effective affine divisor in these classes is the zero divisor of a unique displayed normalized function. Riemann-Roch gives bases {1,w,w^2,v} and {1,w,w^2,w^3,v,wv} of the pole spaces 2(O+D),3(O+D); opposite leading values eliminate w^2 or w^3, and determine leading v or wv. The ratio condition requires both leading values nonzero. This also handles zeros of w with multiplicity.

Let C_d be the group distribution of degree-d effective affine rational divisors, normalized as above. For d>=3 each generalized class has q^(d-2) effective divisors: in an ordinary line bundle of degree d the two evaluations are surjective (kernel dimension d-2); prescribe both nonzero values in fixed ratio and quotient by scalar. In degree 2, the same evaluation is an isomorphism except for the line bundle O+D, whose affine divisors are exactly the q fibers of w=t, all in class g0. Thus

    C2=1_G+q delta_g0 - 1_{pi^-1(pi g0)},     sum C2=h+1.

Here pi is the ordinary Picard projection. For a character chi of G the divisor Euler series is L_chi(T)=sum C_d(chi) T^d, with log L_chi=sum_j S_j(chi) T^j/j, where S_j sums over affine points over F_(q^j) with orbit divisor repeated j/orbit_length times. Multiplicativity and unique factorization of effective divisors into closed points prove this identity formally. For nontrivial chi all d>=3 terms vanish, so L=1+S1 T+C2(chi)T^2, yielding

    S5=S1^5-5 C2(chi) S1^3+5 C2(chi)^2 S1.

For trivial chi, S1=s, S5=q^5-1-a5, a5=a^5-5qa^3+5q^2 a (elliptic Frobenius recurrence). Orthogonality counts (P,R) with P affine over F_(q^5), R affine rational, and normalized class of orbit(P)+R equal to 3g0+tau. For nonrational P, w outside F (otherwise v has degree at most two); precisely when wv in the indicated F-span, a normalized f6 vanishes at P, and its remaining zero R is rational affine. Uniqueness follows because two such functions differ by a section of degree <=4 and cannot both vanish on the degree-five orbit. Conversely the class condition gives that f6. The rational P terms are exactly B0, each divisor counted once since at most one point has multiplicity >=5, including a sixth power.

The full (P,R) count before subtraction is

    (C1^*6-5 C1^*4*C2+5 C1^*2*C2^*2)(3g0+tau)
    +(s S5-s^6+5(h+1)s^4-5(h+1)^2 s^2)/h.

For k even write T_k=C1^*k((k/2)g0+tau), where T2=0 by the degree-two distribution. The ordinary projected convolution U_k at (k/2)pi(g0) counts ordered k affine rational points with group sum (k/2)D. U2=s; U4=s^3-2s^2+4s by expanding (1_E-delta_O-delta_D)^*4 at O using D of order 2. C2^*2=(h+2)1_G+q^2 delta_{2g0}-(q+1)1_{pi^-1(2pi g0)}. Substitution gives

    T6-5qT4+5U4-5(q+1)s+(s S5-s^6+5s^4-5s^2)/h.

With s=q-1-a, direct substitution simplifies to T6-5qT4+5s(a+2)(a^2-aq+a+q^2-3q+3). Subtract B0 to obtain (S).

## 4. Singular quartics

Here v^2=w^2(w^2-c). At nonrational w set z=v/w and t=w+z, giving w=(t+c/t)/2, z=(t-c/t)/2 and v=wz. Then t in K* minus F*, conversely any such t gives nonrational w (otherwise t solves a quadratic). Multiplying f6=w^2 z+alpha wz+beta w^2+gamma w+delta by 8 t^3 gives a monic sextic G(T) of constant -c^3 with G(theta)=-G(-theta). Conversely these conditions describe exactly the four-dimensional affine space of such sextics: the four coefficient functions are independent by their Laurent coefficients (or by the parity decomposition into powers of w and wz), and the condition at ±theta is independent of leading and constant constraints, since theta!=0 and char odd.

A degree-five orbit in this sextic leaves a unique rational root, which cannot be zero or a node ±theta: at a node the condition forces both nodes to occur, impossible with the degree-five orbit. Thus the target group class is exactly (-c^3,-1). For d>=3, monic polynomials with fixed class have (q-1)q^(d-3) choices by interpolation at 0,±theta (in nonsplit case the last two values are conjugate, with q-1 nonzero choices for a fixed ratio, by Hilbert 90). Hence the character divisor Euler series on the punctured projective line truncates at degree two for nontrivial chi, just as above. There are s1 and s5 points over the two fields. The total degree-two divisor count d2=(s1^2+q^2-3)/2 follows by decomposing into rational pairs with repetition and closed degree-two points; the punctured line has q^2-3 points over F_(q^2), since both nodes become rational. The lift and character orthogonality give (N), subtracting precisely B_s for rational P. Multiplicity and all characteristic cases are included.

## 5. Exact computation and open closed form

The standalone [C++ checker](../sims/order4_elliptic_agent33.cpp) implements (S) using formal local jets at every affine rational point (w parameter for v!=0, v parameter for v=0), and (N) using the split/field quadratic algebra and finite group convolutions. Independent direct comparison enumerates monic irreducible quintics with square constant norm and counts roots of Agent34's normalized nonspecial residual quadratic. Compile with g++ -O3 -std=c++17 and run with q arguments 3 5 7 9 11 13 17 19 23.

| q | J_ns (both methods) | smooth sum Z | singular sum Z |
|---:|---:|---:|---:|
|3|130|200|60|
|5|2420|7960|1720|
|7|14250|73140|12360|
|9|52240|370640|47280|
|11|146040|1325500|134900|
|13|342210|3791160|315360|
|17|1335450|20116160|1251040|
|19|2344680|39994380|2209860|
|23|6154890|129519280|5888300|

All nine checks passed, including a nonprime field. A further q=25 run was not completed in the local time allowance. The data support the separate **conjecture**

    J_ns = q^5-q^4-3q^2-q+1+3 eta_F(5)-[p=5]

with eta(0)=0. No proof of this polynomial evaluation is asserted. Equations (S),(N) are exact independently of the conjecture. They reduce the aggregate residual incidence to base-field ordered tuple/divisor counts. Even an evaluation of J_ns would not alone determine the double residual count D_ns or prove the prior D_ns+C6=D_exc CM conjecture; it gives an independent linear constraint on the three residual splitting counts. Independent mathematical review and scoped priority assessment requested. No new original-problem verified increment.
