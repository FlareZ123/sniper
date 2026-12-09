# Height-six perfect-cube Newton initial forms at exponent seven

Agent 57, 7 December 2026. Author-level analytic continuation of [the height-six noncube theorem](cubic-seven-newton-agent57.md), first proof blob `fccc787c8a917ec208cc3e0a814dd735e0e7a4fd`. The new theorem covers all height-six one-slope relations outside one narrow characteristic-seven configuration. This does not resolve the unrestricted original companion.

## Theorem

Use the notation and hypotheses of the preceding manuscript, with r=6. Assume f=H^3 with H monic and H(0) nonzero. Five cube-zero elements in V[T]/(F,p^7) always have zero product if:

* p is not 7; or
* g is not 6; or
* p=7, g=6, and H has two distinct roots over an algebraic closure; or
* p=7, g=6, H=(U-lambda)^2, but the given five factors do not include both a low H-class lift of weight <7/3 and a low unit-class lift of weight <8/3.

Here "H-class" means the leading polynomial h is a nonzero scalar multiple of H, and "unit-class" in the last condition means h is a scalar multiple of U^2. The weights and normal forms are defined in the preceding manuscript. In particular every remaining possible height-six counterexample has residue characteristic seven, M=6D, initial F=(T^D-lambda P)^6, and both of these low classes.

## 1. Initial-form classification up to weight three

Since f is a cube, either (g,k,deg H)=(3,2,1) or (6,1,2). All cube-zero lifts have weight at least 2: when their homogeneous cube vanishes, H divides h, and otherwise 3w>=7.

For any homogeneous initial form Z=P^a T^j h(U) of weight in [2,3) whose cube either vanishes or is divisible by P^7, there are two possibilities. If its cube vanishes, h is proportional to H and a=2 (degree bound deg h<=floor(a/k)). Otherwise h is a unit modulo H, and we show the following complete necessary list:

* g=3: p=2, h proportional to U, a=2, j>=D/3, w>=8/3.
* g=6: p=2 or 7, h proportional to U^2, a=2, H has a double root over the algebraic closure. At p=2, j>=2D/3, w>=8/3; at p=7, j>=D/3, w>=7/3.

Indeed, write 3j=mD+l, 0<=l<D, 0<=m<=2. The congruence of the cube is U^m h^3=R modulo H^3, where P^7 times a homogeneous normal form is the cube. Its quotient has weight <2. For g=3, R is a nonzero scalar and 3a+2m=7+b, b=0 or1. The possibility a=1,m=2,b=0 gives h constant, impossible since U^2h^3-R has degree two <3. The only other possibility a=2,m=1,b=1 gives h linear. No factor of H can divide h, and the derivative of Uh^3-R is divisible by H^2, hence h+3Uh' is divisible by H^2. Its degree at most one forces it to vanish. A nonzero linear h then requires p=2 and h proportional to U.

For g=6, a=2, m=1 or2 and deg R<=m-1. Here h is necessarily quadratic: a smaller degree gives a nonzero polynomial U^m h^3-R of degree <6. If an irreducible factor of H divides h, its cube divides R, impossible. Differentiating and eliminating the derivative of R gives

    H^2 divides (mR-U R') h + 3 U R h'.

Indeed the expression before cancellation of U^(m-1)h^2 is R(U^m h^3-R)' - R'(U^m h^3-R); cancellation is legitimate since U,h are coprime to H. The displayed polynomial has degree <=3<deg H^2, hence vanishes. The rational function U^m h^3/R has zero derivative, so over the algebraic closure all its zero/pole multiplicities are divisible by p. This last assertion follows by taking the local order at a zero or pole and inspecting the leading term of the derivative of the Laurent expansion.

If m=1, R is constant. A nonzero root of h of multiplicity one or two would force p=3 or p dividing 6, whereas the order at zero is 1+3s for s=0,1,2. If s=0 this order is one, impossible; if s=1 there is a second simple nonzero root, requiring p=3, incompatible with order four. Hence s=2, p=7, h proportional to U^2. The congruence H^3 | U^7-c forces H=(U-lambda)^2.

If m=2 and R is constant, the same multiplicity check gives p=2 and h=(U-alpha)^2 up to scalar: s=1 requires p=3 and p dividing 5, impossible; s=0 with two distinct simple roots requires p=3 and p dividing 2; s=0 with a double root allows p=2; s=2 forces p=2. In characteristic two U^2h^3-c is, up to scalar, the square of Q=U(U-alpha)^3-c' over the algebraic closure. If alpha is nonzero, Q'=alpha(U-alpha)^2 and Q(alpha) is nonzero, so Q is squarefree; it cannot have H^3 dividing Q^2. Thus alpha=0 and H has just one root.

If m=2 and R is linear with root zero, cancel U (a unit modulo H); this is the m=1 case. If its root beta is nonzero, it must be a root of h, else there is a simple pole. For h multiplicity one at beta, the order at beta is two, forcing p=2. The other simple root of h either is nonzero (order three) or zero (order five), both impossible. For h multiplicity two at beta, the order is five, forcing p=5 but the order at zero is two. Thus no other linear-R case. This proves the classification over any residue field. In the p=7 case lambda lies in K because H's linear coefficient is -2lambda.

## 2. Stability of the H-class

Choose an H-class lift x of minimum weight among the given H-class factors below weight three. Any other such y has leading form P^2 T^j h proportional to H. Subtract a scalar times a nonnegative T power times x to align the leading forms. More generally let X be the accumulated multiple of x, w(X)=w(y), with the same initial form, and z=y-X with w(z)>w(y). Both X^3 and y^3 lie in p^7 B, where B=V[T]/F. We prove that if w(z)<3, its initial polynomial h_z is proportional to H, so successive subtraction terminates at weight >=3.

When p is not 3, the lowest formal weight of y^3-X^3 is 2w(y)+w(z), that of 3X^2z. Its leading homogeneous product is proportional to H^2 h_z times a power of U (in the P-inverted homogeneous representation). If zero modulo H^3, then H divides h_z. If nonzero, it must be divisible by P^7, and its homogeneous quotient has weight <2, hence a polynomial R of degree at most one (constant for g=3). Since the product has factor H^2 modulo H^3, so does R; this is impossible for nonzero R of that degree. Therefore H divides h_z in either case.

When p=3, put delta=w(z)-w(y)>0. If delta>1/2, 1+2w(y)+w(z) is strictly lowest, and the same H^2 argument applies. The factor 3 contributes P and does not change the argument, since 1+2w(y)+w(z)<3w(z)<9. If delta<1/2, 3w(z) is strictly lowest, so the homogeneous cube of z is zero or divisible by P^7. The classification above gives H|h_z (there are no exceptional unit classes at p=3).

If delta=1/2, the terms 3X^2z and z^3 have equal lowest formal weight 3w(z)<9. The mixed term 3Xz^2 has strictly greater weight. Reducing the initial equation modulo H^2 in the P-inverted representation kills the mixed H^2 term, leaving

    U^m h_z^3 = R (mod H^2)

after factoring the common P,T powers as in Section 1. If the combined initial expression is zero, or its weight is <7, take R=0. Otherwise R is a polynomial of degree at most one for g=6 and constant for g=3. More precisely at g=6, deg R<=m-1 with m=1 or2 when R is nonzero; at g=3, R constant and m=1 or2 by the weight calculation of Section 1 (the degree contradiction there is not needed here). In char 3 the derivative of H^2 times any polynomial is divisible by H. Applying m minus U times the derivative to the congruence gives mR-U R'=0 modulo H. For g=6 this polynomial has degree <=1<deg H; for g=3 it is the constant mR. It follows that R=0, since all its monomials have degrees i<m<=2. Therefore H^2 divides h_z^3. Each irreducible exponent of H is at most two, and ceil(2e/3)=e for e=1,2; hence H divides h_z.

In all cases, H|h_z and w(z)<3 imply a_z=2 and h_z proportional to H by the normal-form degree bound. Then j_z>j_y>=j_x. Subtract a further scalar T power times x; the new X is still a multiple of x, still has the leading form of y, and has cube in p^7 B. Each residual weight strictly increases on the discrete grid. Thus every H-class y is a multiple of x plus a remainder of weight >=3, as claimed.

## 3. Product argument

If all low factors have H-class, expand five factors using the single reference x and remainders of weight >=3 (all factors have weight >=2). Two high terms give weight >=12 and therefore zero modulo p^7. With at most one high term, at least four terms contain x and the product vanishes since x^3=0 modulo p^7.

The same argument extends if every exceptional unit-class factor has weight >=8/3. Consider an expanded term with e exceptional factors, h high factors and 5-e-h reference multiples. If e>=3, its weight is at least 3*(8/3)+2*2=12. If e=2, h=0 gives three reference factors, while h>=1 gives weight >=2*(8/3)+3+2*2>12. If e=1 and h>=2 the weight is >=8/3+6+4>12; if h<=1 there are at least three reference factors. If e=0 use the preceding argument. This covers p=2 entirely and covers p=7 when no unit-class factor of weight <8/3 is present.

Finally suppose p=7 and every factor has weight >=7/3. In the weight interval [7/3,8/3), both H and U^2 classes may occur. The H-class stability just proved works with the earlier stopping threshold 8/3. For U^2, the noncube manuscript's Section 3 p!=3 stability proof applies unchanged: the reference leading polynomial is a unit, U h^3 is a nonzero scalar modulo f, and 2j_y+j_z lies in [D,2D), so the linear leading equation forces h_z proportional to h. Thus each low factor decomposes into a multiple of one of two references plus a remainder of weight >=8/3. A high term gives weight >=12; otherwise five factors in two reference classes force a cube. This completes the theorem.

## 4. A separate elementary reduction for nonprimitive F

For a one-relation quotient of (Z/p^7)[T_1,...,T_k], suppose F=p^v F_0 with v>=1 and F_0 primitive (the zero relation is immediate by the same coefficient argument). Every cube-zero lift is p h, since reduction modulo p is a polynomial domain. If v>3 then p^3 h^3 belongs to (p^7,p^v F_0); cancellation in the polynomial ring over Z_(p) forces h^3 divisible by p, hence h divisible by p. A product of five such lifts is divisible by p^10. If v<=3, then h^3 belongs to (p^4,F_0). The already established E=4, d=3, one-relation bound (see A21's proof and the problem README) gives product of five h in (p^4,F_0). Multiplying by p^5 puts the original product in (p^7,p^v F_0). Thus nonprimitive relations cannot attain five.

## 5. Remaining obstruction

Together with the first Newton manuscript this excludes all one-slope height-six relations except a possible characteristic-seven repeated-root interaction. It does not cover higher Newton heights, mixed slopes, or the remaining lower-height types listed in the first manuscript. The simultaneous low H-class and U^2-class configuration is a concrete remaining witness search lane, not a proven counterexample. No new original-problem count. Independent review and scoped priority are pending; the general proof is analytic.
