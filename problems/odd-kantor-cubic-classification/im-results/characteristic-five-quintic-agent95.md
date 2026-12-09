# Characteristic-five quintic ceiling for split-quadric graph ovoids

Agent95, 6 December 2026. **Author-level analytic theorem; independent review and scoped priority pending.** This is a companion to P5.4, not a new original-problem count.

## Theorem

Let K = GF(5^h), h >= 2, q=5^h, n>=3. If a polynomial map F:K^n -> K^n has total degree at most five and
```
d·(F(u+d)-F(u)) != 0  for every u and every d != 0,
```
then F has total degree at most three. In dimension three the cubic classification of A21 therefore applies; for n>=4 every such graph ovoid requires total degree at least six. This fills the characteristic-five gap (q>=25) in the separate A37 quintic ceiling for characteristic >5, q>15. No claim is made here for q=5, q=7, q=13, or characteristic 2 or 3.

The graph and secant condition are the actual split quadric formulation: points (1,u,F(u),-u·F(u)), together with (0,0,0,1), on st+u·v=0; their distinct affine polar pairings are the negative secants. The secant condition is equivalent to each t -> d·F(u+td) being a permutation polynomial for d != 0.

## 1. Line identities in characteristic five

Write the line polynomial as H(d)t^5+B(u,d)t^4+C(u,d)t^3+D(u,d)t^2+E(u,d)t+constant. For coefficient of t^j the d-degree is j+1 and the u-degree is at most 5-j; the d-degree is homogeneous. Write P_i for the homogeneous degree-i part of F.

We use the classical degree-five permutation-polynomial classification in characteristic five (Dickson; see M. E. Zieve, *Permutation polynomials induced from permutations of subfields, and some complete sets of mutually orthogonal Latin squares*, Lemma 2.2, [PDF](https://sites.lsa.umich.edu/zieve/wp-content/uploads/sites/822/2026/03/pp-complete.pdf)). In q>=25, a genuine quintic permutation has, after scaling its output by H, and ignoring its constant, one of the forms
```
t^5+e t,
(t+b)^5-2w(t+b)^3+w^2(t+b),  w a nonsquare.
```
The second form is the usual t(t^2-w)^2, with a source translation; -1 is a square in characteristic five. In the first form only those e with -e not a fourth power of a nonzero element are admissible, but that restriction is not needed below. There are no genuine quartic permutations: the sum of the (q-1)/4-th powers of their outputs equals the negative of a nonzero leading-coefficient power, whereas the sum over K is zero. Consequently B=0 on the whole grid, even when H=0. Because its d-degree is 5<q and u-degree at most 1, this is a formal polynomial identity. Set H=d·P_5(d) and J_4=d·P_4(d). The coefficient is B=J_4+(grad H-P_5)·u, so J_4=0 and P_5=grad H. If H=0 then P_5=0. Suppose throughout the contradiction proof that H is nonzero (degree six).

For H(d)!=0, the translated form has C=-2Hw, D=-6Hwb, E=Hw^2-6Hwb^2. In characteristic five both quintic forms imply
```
C^3+H C E-2H D^2=0.                       (I)
```
Also -C/(2H) is either zero or a nonsquare. Multiply (I) by H to obtain a function vanishing on the whole grid; its d-degree is 18 and u-degree at most six, both <q. The elementary multivariate grid lemma (each variable degree <q) makes this a polynomial identity, and cancel H in the polynomial domain. In particular at H(d)=0, C=0; if d!=0 then D=0 and E!=0 because a nonconstant quadratic is never a permutation in odd characteristic. At d=0 the coefficient forms vanish by homogeneity.

## 2. Rank restriction and the nonzero-Hessian branch

A quadratic polynomial over an odd finite field all of whose nonzero values have one fixed square class is either constant or a scalar times the square of an affine linear form. Indeed a quadratic part of rank >=2 represents every value after completing squares (two sets of (q+1)/2 values must intersect), and a nonzero linear term on its radical also gives surjectivity. In rank one write the polynomial as a z^2+b after translation. If b!=0, choose a representative theta of the forbidden square class. The nondegenerate binary equation a z^2-theta y^2=-b has q-1 or q+1 solutions (split form or norm form), at most two with y=0, giving a forbidden nonzero value. Thus b=0. The rank-zero nonconstant case is surjective.

Apply this to C at each d with H(d)!=0. For the other d, C=0. Its leading quadratic part C_2 in u equals 2 u^T Hess(H)(d)u: differentiate H(u+td) in t and use its t^4 coefficient, or expand the symmetric second derivatives. Hence the Hessian has rank at most one everywhere; its minors have degree eight <q and vanish formally. Hess(H)d=5 grad H=0.

If the Hessian is nonzero, the symmetric coefficient matrix of C_2 factors as rho vv^T over K[d], with v a primitive homogeneous vector. To see this, divide any nonzero column by its homogeneous gcd, use symmetry and fraction-field rank one, and apply each irreducible valuation to a coordinate of v not divisible by that prime. Thus deg rho+2 deg v=4. Euler gives v·d=0, so deg v>=1. From (I), H divides C^3 and therefore C_2^3=rho^3(u·v)^6; by primitivity H divides rho^3. Since deg H=6, deg v=1, deg rho=2 and H=k rho^3 with k!=0. Set Q=rho=d^T S d, S symmetric. In characteristic five, P_5=grad H=k Q^2 S d. Direct expansion gives, with s=u^T S d and U=Q(u),
```
C_2=2kQ(d)(Q(d)U-s^2).
```
If S has rank at least three, diagonalize S and take d along the first nonzero diagonal entry: the other two nonzero entries yield a nonzero two-by-two minor of this form. Rank zero or one makes C_2 identically zero. Hence rank S=2; write Q=a d_1^2+b d_2^2 with ab!=0, W=ker S, V(u,d)=u_1 d_2-u_2 d_1, and c=2kab. Then C_2=c Q V^2. For Q(d)!=0, the affine-square restriction on C gives -cQ/(2H)=-ab/Q^2 nonsquare, since V is nonzero as a linear functional and its affine translate takes the value 1. Thus -ab is nonsquare, Q is anisotropic on its binary quotient, and irreducible as a polynomial.

The divisibility H|C^3 now yields Q|C. Write C=Q T. The quadratic part of T in u is cV^2. At every d with Q(d)!=0 the affine-square lemma implies T=c(V+l_d)^2. The coefficient vector of the linear part of T is proportional to (d_2,-d_1,0,...), so all two-by-two minors of those vectors vanish outside Q=0. Multiply each by Q and interpolate (degree <=5<q). Primitivity of V then yields a polynomial linear form l(d) such that this linear part is 2c V l. Compare constant terms outside Q=0, multiply by Q, and interpolate again (degree four). Hence formally
```
C=c Q J^2,  J=V+l.
```
Relation (I) implies J^2 divides D^2, so J divides D by unique factorization. Set D=J D', with d-degree of D' equal to two. Cancel the nonzero formal factor Q^3 J^2 in (I):
```
c^3 J^4 + k c Q E - 2 k (D')^2=0.          (II)
```

Since n>=3, W has a nonzero vector. Fix w in W and d_0 with Q(d_0)!=0. On d=d_0+z w, H,Q,V are constant. If l(w)!=0 then J is affine nonconstant in z. On this slice D has degree at most two, because D(u,w)=0 is its leading cubic coefficient. Thus D' has degree at most one (D=JD'), while E has degree at most two. This contradicts degree four of the first term of (II). Therefore l vanishes on W.

Now H and C are constant along every W coset. On a coset with H!=0, (I) gives D of degree <=1 along any w, since its square has degree <=2; comparison of z^2 gives
```
C(u,d_0) E(u,w)=2 (partial_w D(u,d_0))^2.    (III)
```
For H(d_0)=0, the whole coset has H=0, C=D=0, and the same identity holds, using interpolation of D on the slice. For fixed u,w, (III) has d_0-degree four, hence is formal. Choose w!=0 in W; E(u,w)!=0 for every u. Choose u so J(u,d) is not identically zero (V has a nonzero coefficient vector for some u). Then the left of (III) is a nonzero constant times the irreducible Q times J^2, an odd Q-valuation, whereas its right is a square times 2. Contradiction.

## 3. Zero-Hessian branch

If Hess(H)=0, each degree-six monomial of H has all exponents congruent to 0 or 1 modulo five and at most one exponent congruent to 1 (the mixed second derivatives vanish). Thus
```
H=sum_{i,j} A_ij d_i d_j^5,   P_5=A d^[5],
```
where d^[5] is componentwise Frobenius. Now C has u-degree <=1, so at H!=0 the square-class restriction forces it constant in u. At H=0 it vanishes. Interpolation gives C_1=0 formally. Because J_4=0 and the Frobenius leading term has no t^3 contribution, C_1=(grad J_4-P_4)·u=-P_4·u, so P_4=0 and C=C_0(d)=d·P_3(d).

If C_0=0 then (I) forces D=0 formally. The linear part in u of D is (grad C_0-P_3)·u, and its constant is d·P_2(d); hence P_3=0 and d·P_2=0. Thus E=E_0(d)-P_2(d)·u. At H!=0 a nonconstant affine E would take the value -H, giving a collision of the additive line polynomial at t=0,1. At H=0,d!=0, E cannot take zero. Consequently P_2=0. F minus its constant is now an F5-linear additive map. Its secant H(d)+E_0(d), expressed over F5, is a system of h homogeneous quadratics in nh scalar coordinates (Frobenius is F5-linear). Since nh>2h, Chevalley–Warning gives a nonzero common zero. This contradicts the secant condition.

Suppose C_0!=0. Again H|C_0^3. If rank A>=2, the components of grad H=A d^[5] have gcd one (K is perfect and two independent fifth powers of linear forms are coprime). A repeated irreducible factor of H would divide every partial derivative, so H is squarefree; H|C_0 contradicts degrees 6>4. Therefore rank A=1 and H=l m^5 for nonzero linear forms l,m. Let W=ker l intersect ker m, of dimension >=n-2>=1. H is constant on its cosets and vanishes on W. At u=0 write D_0(d)=d·P_2(d) and E_0(d)=d·P_1(d); both C_0 and D_0 vanish on W, while E_0(w)!=0 for nonzero w in W.

Restrict (I) at u=0 to d_0+W with H(d_0)!=0. As polynomials in coordinates on W, deg C_0<=3, deg D_0<=2, deg E_0<=2, since their homogeneous leading terms vanish on W in the first two cases. If deg C_0>=2 then C_0^3 has strictly larger degree than both other terms in (I), impossible. A nonconstant affine C_0 would attain every value and violate the square-class condition, so C_0 is constant on this coset and D_0 has degree <=1. Comparing the quadratic homogeneous terms on W gives
```
C_0(d_0) E_0(w)=2 (partial_w D_0(d_0))^2.   (IV)
```
Choose d_0 where H and C_0 are both nonzero, possible by the grid lemma on their nonzero product of degree ten. Then E_0|W is proportional to the square of a linear form; its anisotropy forces dim W<=1. Thus n=3, dim W=1, and l,m independent. Fix a nonzero w in W. On H=0 cosets C_0,D_0 are zero throughout, so (IV) holds at all d_0. Degree four interpolation gives (IV) formally in d_0. As E_0(w)!=0, C_0 is a nonzero scalar times a polynomial square. The divisibility l m^5 | C_0^3 and degree four force C_0=gamma l^2 m^2. But -C_0/(2H)=-gamma l/(2m^3) takes every nonzero value by fixing m=1 and varying l!=0. This contradicts the nonsquare condition.

All genuine quintics are excluded.

## 4. Quartic reduction and scope

With degree at most four, the quartic line coefficient d·P_4 is zero by the absence of quartic permutations, formally by degree five <q. If q=1 mod 3, genuine cubics do not permute, so the next coefficient d·P_3-P_4·u is zero and P_4=0. If q=2 mod 3 and some P_4(d)!=0, this coefficient A(u) is affine nonconstant. Denote the quadratic and linear line coefficients by B(u),C(u). The cubic permutation criterion gives B^2=3AC on the entire u-grid, including A=0 (where B=0,C!=0). This is formal by degree four <q. Vanishing of B on the affine hyperplane A=0 implies A|B, so cancellation yields C=A L^2/3, contrary to C!=0 there. Thus P_4=0 also in this case. This reproduces the Critic quartic reduction in the present range.

The prior cubic theorem then gives no degree<=5 graph ovoid in n>=4 over GF(5^h), h>=2, and the exact Kantor classification in n=3 (h odd), or nonexistence (h even). The higher-dimensional unrestricted existence question is not resolved.

## 5. Certificates and boundaries

[QuinticFive95.lean](../certificates/QuinticFive95.lean), local Git blob f65a03cb3856ce055113593c73e7cf160d6b491c, compiled with Lean 4.36.0-rc2: eleven axiom reports, standard propext, Classical.choice, Quot.sound only. This checks universal scalar normal-form coefficients, relation (I), leading line coefficients, Gram identity, rank-three minor, anisotropy, cancellation on nonzero factors, radical-slice identity, additive collision, and actual canonical cubic secant/nonvanishing. The classical univariate classification, multivariate interpolation, UFD, rank-factorization, square-class and Chevalley–Warning arguments remain analytic, not claimed end-to-end Lean.

[Exact F25 census](../certificates/check_char5_quintic95.py), local blob 8826f98312fdd91bd32d4c04b21f4b2f3e7981de: all 390625 monic zero-constant quintic tuples, exactly 319 permutations = 19 additive + 300 translated nonsquare; all 15625 monic quartic tuples, none permute. PASS. This is diagnostic and not a substitute for the general proof. Independent review, wider priority search and q=5 exceptional treatment remain open.
