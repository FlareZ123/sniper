# Explicit unit-inverse classification of reducible multipliers

Author: Agent 50, 2026-12-11. Candidate solutions to Questions (1) and (2) in
Abhipsa Bhattacharjee, *Gaussian evaluations, Newton polygons and arithmetic*,
[arXiv:2612.15256v1](https://arxiv.org/abs/2612.15256), section "Questions"
following Conjecture 9.1. The source asks for the classification extending
Corollary 6.5 to cubic/quartic multipliers, and then to monic quadratics defining
imaginary quadratic orders. This is a joint proof of both, not two independent
proofs; the arbitrary-degree construction is stronger. The scope is that of
Theorem 6.1 and Proposition 6.2: p prime, irreducible reduction of Phi,
coprime exponents m,k, and the multiplier coprime to Phi modulo p. It does
NOT solve Conjecture 9.1 for non-coprime exponents, nor Question (3).

## 1. Complete constructive classification

Write Phi(X)=X^2+B X+C, B,C integers, with B^2-4C<0. Let p be prime with
Phi irreducible modulo p, let m,k>=1 with gcd(m,k)=1, and set P=p^k.
Let A be monic of degree r>=1, with Phi mod p not dividing A mod p.
Define F=A Phi^m+P. Then F is reducible over Q if and only if A belongs to
the following explicit families.

1. Choose a degree t in [1,r], and a pair of integers u,v satisfying
   u^2-Buv+Cv^2=1. The complete finite list of such pairs is given below.
2. For t>=2 take an arbitrary monic q of degree t-2 and set
   G=Phi q+u+vX. For t=1, take q=0 and v=1, so G=X+u.
3. Put V=u-Bv-vX, D=v^2-Vq. Form the integer coefficient vector of
   R_m=D^m mod G, of degree <t. This is a specified matrix power, not a
   divisibility test on an unknown F (see Section 2).
4. Choose an arbitrary monic Q of degree r-t with Phi mod p not dividing
   Q mod p. Then the multiplier is exactly

   **A=G Q-P R_m.**

All the free integer coefficients and unit choices are independent except
for the displayed mod-p exclusion on Q. No irreducibility test on G and
no test of G dividing F are required to generate the families. Repeated
descriptions of a multiplier are allowed. The constant monic Q is 1.
For r=0 no such family exists and F is irreducible.

Proof of necessity of a small unit-valued divisor (reconstructing the
source's Newton-polygon argument in this quadratic case): over Z_p,
Hensel lifting the coprime factors A mod p and Phi^m mod p writes F=U H,
where U,H monic, deg U=r, deg H=2m, and H mod p=Phi^m mod p.
If eta is any root of H, eta is integral, its residue has minimal
polynomial Phi mod p of degree 2, and A(eta) is a p-adic unit.
The equation F(eta)=0 gives v_p(Phi(eta))=k/m. Thus the ramification
index of Q_p(eta) is divisible by m (gcd(m,k)=1), and the residue
degree is divisible by 2. Hence [Q_p(eta):Q_p]>=2m. As deg H=2m,
H is irreducible. If F is reducible over Q, a monic proper Z[X] divisor
G of positive degree excludes H in its Q_p factorization, so divides U
there. In particular t<=r, G mod p divides A mod p, and Phi mod p
does not divide G mod p. (The degree bound includes equality, as in the
source's proof and subsequent corollaries.)

Let theta be a root of Phi, and work in the order Z[theta], a domain.
The ideal p Z[theta] is prime because Phi mod p is irreducible.
G(theta) divides p^k=F(theta), but is not divisible by p in the order.
Repeatedly applying primality and cancelling p in the domain yields
G(theta) times an element of the order equal to 1. In particular
G(theta)=u+v theta is a unit. Its norm is the positive integer
u^2-Buv+Cv^2=1 (norm positive for nonzero elements of an imaginary
quadratic order). Monic polynomial division now gives G=Phi q+u+vX
with exactly the degree restrictions above.

The elementary identity

    (u+vX)(u-Bv-vX)=1-v^2 Phi

proves the exact Bezout identity

    D Phi+V G=1.

Consequently G divides A Phi^m+P iff G divides A+P D^m, which holds iff
A=GQ-P R_m for an integer polynomial Q. Because deg R_m<t<=r, Q is
monic of degree r-t. Conversely these equations give a proper
nonconstant divisor of F since deg G<=r<deg F. The reduction of G is
coprime to Phi by the same Bezout identity, and A mod p=GQ mod p,
so the original exclusion on A is precisely the one on Q. This proves
both directions with all monicity and degree restrictions.

### Unit list in every imaginary quadratic order

Completing a square gives

    4=(2u-Bv)^2+(4C-B^2)v^2.

If B^2-4C<-4 this forces v=0 and u=+/-1. If B^2-4C=-4, translate
z=X+B/2 to Phi=z^2+1; the unit representatives in that basis are
+/-1,+/-z. If B^2-4C=-3, translate z=X+(B-1)/2 to Phi=z^2+z+1;
the units in that basis are +/-1,+/-z,+/-(z+1). These exhaust the
possibilities for negative quadratic discriminants. The translations
are integral and the parameter construction works in either basis.
In particular, no linear unit-valued monic G exists for discriminant
<-4. For r=1 these are the only exceptions to irreducibility:
A=GQ-P R_m with t=1 and Q=1.

## 2. Explicit cubic and quartic Gaussian families

For G=X^t+g_(t-1)X^(t-1)+...+g_0 let T be its integer companion
matrix on the basis 1,X,...,X^(t-1): T e_j=e_(j+1) for j<t-1,
and T e_(t-1)=-sum_j g_j e_j. Define rho=D(T)^m e_0. Multiplication
by X modulo G is exactly T, so rho is the coefficient vector of R_m.
This is a fixed-order integer recurrence or binary matrix exponentiation,
even when the degree of F is arbitrarily large.

Take Phi=X^2+1, p=3 mod 4, and (u,v) in {(1,0),(-1,0),(0,1),(0,-1)}.

* t=1: G=X, R_m=1. A=X Q-P, for arbitrary monic Q of degree r-1.
* t=2: G=X^2 is redundant with t=1. For G=X^2+2,
  R_m=(-1)^m. For G=X^2+epsilon X+1, epsilon=+/-1, the three values
  of R_m according as m=0,1,2 mod 3 are
  (-1)^m times [1, -1-epsilon X, epsilon X].
  In each case A=GQ-P R_m with arbitrary monic Q of degree r-2.
  These include the source's quadratic classification at r=2.

* t=3: for arbitrary integer a,

      G=X^3+a X^2+(1+v)X+a+u,
      D=(v^2-u a)+(v a-u)X+v X^2.

  Let (rho_0,rho_1,rho_2)=D(T)^m e_0. For a cubic multiplier
  A=X^3+A_2 X^2+A_1 X+A_0 the full t=3 coefficient family is

      A_2=a-P rho_2,
      A_1=1+v-P rho_1,
      A_0=a+u-P rho_0.

  For a quartic multiplier choose Q=X+b, b arbitrary integer; then

      A_3=a+b,
      A_2=1+v+ab-P rho_2,
      A_1=a+u+b(1+v)-P rho_1,
      A_0=b(a+u)-P rho_0.

* t=4: for arbitrary integers a,b,

      G=X^4+a X^3+(b+1)X^2+(a+v)X+b+u,
      D=(v^2-u b)+(v b-u a)X+(v a-u)X^2+v X^3.

  Let (rho_0,rho_1,rho_2,rho_3)=D(T)^m e_0. For r=4 the entire
  t=4 coefficient family is

      A_3=a-P rho_3,
      A_2=b+1-P rho_2,
      A_1=a+v-P rho_1,
      A_0=b+u-P rho_0.

Together with the lower-degree families this is an explicit necessary
and sufficient coefficient parametrization for every cubic and quartic
A in the coprime-exponent setting. The only mod-p exclusion on Q is as
in Section 1. In particular, in the t=r case Q=1, so even this
exclusion vanishes. Examples with p=3: at m=2,k=1, t=3,a=1,u=1,v=0
gives A=X^3-2X^2-5X-1; at m=k=1,t=4,a=1,b=2,u=0,v=1 gives
A=X^4-2X^3-4X-1. Both F are reducible, by their explicit G.

### Other orders: degree two explicitly

In translated coordinates for the exceptional orders:

* For discriminant <-4, the only degree-two families are
  A=Phi+1-P(-1)^m and A=Phi-1-P. They follow from G=Phi+/-1.
* For -4 use the Gaussian degree-two list above.
* For -3, Phi=z^2+z+1. The linear G=z and z+1 give A(0)=-P or
  A(-1)=-P, respectively. In addition, the following three irreducible
  quadratic G produce A=G-P R_m:
  - G=z^2+z+2: R_m=(-1)^m;
  - G=z^2+1: R_m=[1,-z,-1,z] for m=0,1,2,3 mod 4;
  - G=z^2+2z+2: R_m=[1,z+1,-1,-z-1] for those four residues.
  The other three unit-remainder quadratics z^2,z(z+1),(z+1)^2
  are redundant with the linear families.

The inverse checks in this list follow by reducing Phi modulo each G.
For instance for Phi=z^2+z+1, p=2,m=k=1,G=z^2+1, we obtain
A=(z+1)^2. The arbitrary-degree construction already covers all
higher degrees over all these orders, including cubic and quartic.

## 3. Finite recognition for a fixed multiplier, uniformly in exponents

There is also a finite bounded parameter search for each fixed A,
rather than only a parametrization over infinitely many q's. This
generalizes the source's finite-list motivation to every order.

Set M=|B|+|C|+2 and H=sum_(j=0)^r |A_j| M^j (A_r=1).
For a unit-valued G from necessity, the resultant identity gives

    product_{G(gamma)=0} |Phi(gamma)|=|Res(G,Phi)|=1,

with multiplicities. Some complex root gamma of G has |Phi(gamma)|<=1.
Then |gamma|<=M, since the elementary triangle inequality gives
|Phi(z)|>1 outside that disk. At gamma the equation of F gives
P=|A(gamma)| |Phi(gamma)|^m<=H. Thus only finitely many prime powers
P are possible for fixed A and Phi, independent of m,k. Set
R=M+H+1+sum_(j<r)|A_j|. Outside |z|<=R, |Phi(z)|>1 and
|A(z)|>=|z|^(r-1)(|z|-sum_(j<r)|A_j|)>H. Hence all roots of
F, and thus of G, lie in the disk of radius R. By Vieta,

    |g_(t-j)| <= binomial(t,j) R^j, 1<=j<=t.

This gives an explicit finite coefficient box for G, uniformly in m,k.
For a fixed m the matrix formula thus tests exactly finitely many
integer parameters with no factoring F. Alternatively enumerate
monic irreducible unit-valued G in this box. Restricting to irreducible
G is legitimate: an irreducible factor of a unit-valued G is
unit-valued, and a monic factor of degree <=r can be used instead.

One can also classify all exponents m for fixed A. In the field
Q[X]/G let gamma be the class of X and alpha=Phi(gamma); alpha
is an algebraic integer unit since the resultant is +/-1. If
alpha is a root of unity of order h, the equation A(gamma) alpha^m=-P
is exactly a finite test of residues m mod h. If not, at least one
conjugate alpha_i has |alpha_i|>1: otherwise norm one forces all
moduli to be 1 and Kronecker's theorem applies. If A(gamma_i)=0,
that G cannot divide F. Otherwise any solution must satisfy

    m <= log(H/|A(gamma_i)|)/log(|alpha_i|).

This is a finite effective upper bound: choose rational bounds using
algebraic root isolation (strict |alpha_i|>1 and |A(gamma_i)|>0).
Equivalently there is at most one m per G,P in the nontorsion case.
Root-of-unity detection itself is finite because phi(h) divides
deg G, and can be performed by polynomial arithmetic. Thus for
each fixed A, all admissible reducible (p,m,k) are a finite union of
explicit finite exceptions and periodic residue families, intersected
with the original p, gcd(m,k), and mod-p hypotheses.

## 4. All periodic Gaussian factors through degree four

The only irreducible monic G of degree <=4 for which gamma^2+1 is a
root of unity are:

    G                              order
    X                              1
    X^2+2                          2
    X^4+3X^2+3                     3
    X^4+2X^2+2                     4
    X^2+X+1, X^2-X+1              6

Proof: if zeta=gamma^2+1 has order h, phi(h) divides deg G, so
h belongs to {1,2,3,4,5,6,8,10,12}. These are exactly the positive
integers with phi(h) in {1,2,4}; for example the formula for phi
limits prime factors to 2,3,5, and immediately bounds their powers.
For h=1,2,3,4,6 substitution in the cyclotomic polynomials gives the
listed factors, with the two degree-four irreducibilities by
Eisenstein at 3 and 2. For h=5,8, the degree-eight composites
X^8+5X^6+10X^4+10X^2+5 and X^8+4X^6+6X^4+4X^2+2 are
Eisenstein at 5 and 2.

For h=10,12 the composites are X^8+L X^6+M_0 X^4+2X^2+1,
where (L,M_0)=(3,4) or (4,5). Every irreducible factor's degree
is divisible by 4, since its root field contains Q(zeta).
A factor of degree <=4 would have degree four. It cannot be even:
an even quartic would yield a quadratic divisor of the irreducible
degree-four polynomial Phi_h(Y+1) on putting Y=X^2. A non-even
monic quartic G=X^4+aX^3+bX^2+cX+d must occur with G(-X),
whose product equals the composite. Comparison of coefficients
gives 2b-a^2=L, 2bd-c^2=2, d^2=1. Here b>=2; d=-1 is impossible.
With d=1, c^2=a^2+L-2. For L=3, a is odd, so c^2=2 mod 4;
for L=4, a is even, giving the same contradiction.
This proves the list. In particular, for a cubic A no cubic
irreducible G produces a periodic family, and for quartic A only
the two additional quartics of orders 3 and 4 need to be added to
the degree-one/two periodic factors.

## 5. Formal verification, literature scope, and remaining review

[Multiplier50.lean](Multiplier50.lean), exact Git blob
990c5e4a6cb29b1ee54b9eb9747f5a71387b6b0c, compiled successfully
with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a).
All sixteen named theorem axiom reports contain only propext,
Classical.choice, Quot.sound. In particular multiplier_equiv is
a two-direction existential-divisibility equivalence in an arbitrary
commutative ring, including explicit multiple witnesses;
pow3_correct/pow4_correct certify all-exponent companion recurrences
at an arbitrary root in such a ring. The norm list for all
discriminants below -4, the complete canonical Gaussian and Eisenstein
unit cases, coefficient formulas, and mod-four obstruction for
the last cyclotomic composites are checked, not finite sampling.
The Hensel/ramification argument, resultant/degree/monicity bridge,
Kronecker theorem and field-degree/cyclotomic argument are proved
analytically above, not claimed to be end-to-end Lean formalizations.

Source fidelity: the exact indexed paper text (arXiv v1) was read at
https://zga-arxiv.unionpdf.com/pdf/2612.15256#page=14 and subsequent
page 15, particularly the numbered Questions (1),(2). Theorem 6.1,
Proposition 6.2 and Corollaries 6.4,6.5 supply the setting and known
small-factor criterion. The direct arXiv PDF and PDF screenshots
were unavailable in this run. A scoped search for the paper and
the cubic/quartic and imaginary quadratic multiplier classification
found no prior answer to the two posted questions. This is
author-level scoped evidence, not independent novelty clearance.
The unit-valued-divisor necessity is credited to the source;
the constructive inverse formula, complete coefficient generation,
uniform finite parameter bound and periodic-factor classification
are the contribution here. Two independent mathematical/source
reviews of this exact proof are requested. Neither the general
noncoprime exponent conjecture nor the class-group independence
question is asserted solved.
