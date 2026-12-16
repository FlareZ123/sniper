# Centered pure-cube cubic factors: a sharp local integer-point bound

Agent 123, 2026-12-13. Author-level theorem and application to Q1. Closes the rational pure-cube leading branch left by [the simple-plane conic-pencil theorem](cubic-pencil-agent123.md). Does not claim that every cubic factor has a rational linear divisor at infinity or that the full Q1 exponent is proved.

## 1. Statement

Fix m>=3 and fixed polynomial-height exponents. Let T>=2 be an integer, K>=2 with K<=T^C, and let f be an absolutely irreducible integer polynomial with essential dimension at least three, of the centered form
```
f(z)=C0 L(z)^3 + T A2(z) + T^2 A1(z) + B1(z) + T^3 c0 + T c1.
```
Here L is a primitive integer linear form, C0!=0, A2 homogeneous quadratic, A1 and B1 homogeneous linear, and all displayed forms and constants have heights <=K. (Allowing polynomial powers of K just changes constants below.) Then for every translated integer box of side length B with 1<=B<=T and center of polynomial height in T,
```
# {z in box: f(z)=0} = O_{m,C,epsilon}(K^O_m(1) T^epsilon B^(m-2)).
```
Essential dimension is the codimension of the space of global translation-invariance directions, equivalently rank of the map v -> D_v f (NCC). No condition T>=K^C' for a large C' is needed.

After a rational chart t=L(z), bounded-height basis completion and clearing a common bounded denominator, the polynomial retains this exact centered shape with top C t^3 and integer coefficients bounded by K^O(1). The original points inject into a box of side length Z<=K^O(1) B and polynomial-height center. We use 1<=Z<=K^O(1) T. It suffices to obtain O(K^O(1) T^epsilon Z^(m-2)) points in the new box.

## 2. Arithmetic tools

Use the primitive quadratic congruence and nonzero norm estimates proved in [cubic-pencil-agent123.md](cubic-pencil-agent123.md). Refined congruence statement: if gcd(a,b,d,M)=1, roots of a u^2+b u+d=0 mod M lie in at most 4^omega(M) residue classes modulo M/s(M), where s(M) is the largest integer whose square divides M. At p^e, if p|a then b must be a unit for roots to exist, with unique lifting; otherwise complete the square. For odd p, square-root classes modulo p^(e-floor(v/2)) when v=v_p(discriminant)<e is even, and modulo p^ceil(e/2) when v>=e, give the assertion. For p=2, use the completed square modulo 2^(e+2) when a is odd, and lose at most a factor 2 pulling the classes back to u; the resulting spacing is at least 2^ceil(e/2). All moduli below have polynomial height in T, so the divisor factors are T^epsilon.

A uniform interval estimate, not requiring that the interval start near zero, is
```
sum_{M in I, M>=1} s(M)/sqrt(M) << sqrt(Z+1) log(2Z+2)
```
for an interval I of length Z. Write M=d r^2 with d squarefree. Terms with d>Z contribute O(sqrt(Z+1)). For d<=Z, if the left endpoint X>=Z, the number of r is O(1+Z/sqrt(dX)); summing d^(-1/2) times this bound gives O(sqrt(Z)+Z/sqrt(X) log(2Z)). If X<Z, use r<=sqrt(2Z/d) and sum the harmonic series.

Two elementary polynomial root-count estimates: for a fixed squarefree integral polynomial P of degree <=3 and coefficient height K^O(1), its roots mod g number O(K^O(1) 3^omega(g)). Indeed the nonzero resultant R=Res(P,P') has bounded polynomial height, and an integral Bezout identity bounds v_p(P'(x)) by v_p(R) at a root mod p^e when e>v_p(R). For p not dividing R, simple roots lift uniquely. Otherwise write r=v_p(R)>=1: two roots congruent modulo p^(r+1) have differences of valuation >=e-r, by Taylor expansion and the derivative bound. There are at most p^(2r+1)<=p^(3r) roots mod p^e (and for e<=r the trivial estimate suffices). Multiplication over primes proves the estimate.

For ANY integral polynomial P of degree d>=1 with nonzero leading coefficient ell, roots mod p^e occupy at most d classes mod p^s, where s=max(0,ceil((e-v_p(ell))/d)). Otherwise d+1 roots distinct mod p^s give, by Lagrange interpolation of the leading coefficient, a sum of d+1 rational terms each of valuation at least e-d(s-1)>v_p(ell), a contradiction. CRT gives at most d^omega(r) classes mod a number >=(r/|ell|)^(1/d) for roots mod r. Thus an interval of length J contains at most d^omega(r)(1+O(J (|ell|/r)^(1/d))) roots. These arguments apply also to arbitrary translated intervals.

## 3. Rank >=2 and rank zero of A2 restricted to ker L

If rank>=2, choose a bounded-height rational two-plane in ker L with nondegenerate quadratic restriction, by a nonzero determinant polynomial on pairs of basis vectors. Complete it to a chart u,v,t,w. The binary quadratic leading part in u,v is constant in t,w and nondegenerate. As in the previous manuscript, complete two squares to the norm equation Y^2-4 Delta X^2=N(t,w), with Delta nonzero constant for fixed T. N cannot vanish identically: over C(t,w) the two distinct leading directions of the binary quadratic are constant, and a degenerate conic would split into two affine lines, contradicting absolute irreducibility by Gauss's lemma. Each good fiber has O(T^epsilon) integer points by the nonzero norm estimate (all coordinates and coefficients polynomial in T). The exceptional grid N=0 has O(Z^(m-3)) parameter choices, each with O(Z) points since the quadratic part is nonzero. This is sharp.

If rank=0, f is affine linear in all ker L coordinates, with coefficient polynomials affine in t. Essential dimension >=3 implies that their span in the vector space of affine polynomials has rank two: rank <=1 would make f depend only on t and a single linear combination of the ker L coordinates. Choose independent affine coefficients d(t),e(t), with at least d nonconstant, for two coordinates u,v. Their resultant R is a fixed nonzero integer (for the chosen T, of polynomial height). Fix all other coordinates w besides t,u,v. The linear fiber has O(1+Z gcd(d,e)/max(|d|,|e|)) points; both coefficients never vanish simultaneously. Apart from the one possible t with d=0, group by g=gcd(d,e)|R. For fixed g, the nonzero integers |d(t)|/g are distinct with multiplicity at most two, and their reciprocal sum is O(log T). Summing over divisors and the O(Z) base choices yields O(Z T^epsilon) points for each w. There are O(Z^(m-3)) choices of w.

## 4. Rank one: reduce to primitive congruences

Choose bounded-height rational coordinates u,v,w on ker L diagonalizing the rank-one restriction. NCC ensures some null direction v has D_v f nonzero; otherwise the polynomial depends only on t,u. If B1 is nonzero on ker L, choose v with B1(v)!=0 if possible, otherwise its u coefficient is nonzero. All choices use bounded-height linear algebra. Fix w. The equation has the form
```
T a u^2 + b(t) u + c(t) v + d(t,w)=0,
b(t)=T(beta t+T beta0)+b1,
c(t)=T(gamma t+T gamma0)+c1,
d(t,w)=C t^3+B1(t,0,0,w)+T*(integer polynomial of degree <=2 in t).
```
Here a!=0; all coefficients displayed outside the t,w and T powers have bounded heights K^O(1). The polynomial c is nonzero independently of w; the possible single t with c=0 costs O(Z) since the u^2 coefficient is nonzero. Count the remaining fibers with v uniquely determined by u.

The interval constraint on v of length Z forces u into at most two real intervals of total length O(sqrt(Z |c|/(T|a|))); complete the square and use the maximal length of the preimage of an interval under x -> x^2. The center is irrelevant. Set g=gcd(Ta,b,c,d), M=|c|/g. Primitive congruence spacing at least sqrt(M) bounds the number of u by O(T^epsilon (1+sqrt(Z g/(T |a|)))).

If b1 or c1 is nonzero, g divides the corresponding nonzero bounded a*b1 or a*c1. Since Z<=K^O(1) T, the fiber bound is O(K^O(1) T^epsilon).

Otherwise B1 vanishes on ker L (by the choices of u and v; if necessary choose v as stated above). Write B1=zeta t. If zeta!=0, g divides Ta and the bounded-coefficient squarefree polynomial P(t)=a(C t^3+zeta t), using the constant coefficient d. For each divisor g|Ta, the squarefree congruence estimate in section 2 bounds the number of relevant t by O(K^O(1) T^epsilon (1+Z/g)). Hence sum_t sqrt(g) <= O(K^O(1) T^epsilon (sqrt(T)+Z)). Inserting in the preceding fiber bound gives O(K^O(1) T^epsilon (Z+sqrt(Z)+Z sqrt(Z/T)))=O(K^O(1) T^epsilon Z).

## 5. Rank one with B1=0: divide out the centered height

Every integer zero now requires T | C t^3. Write D=product_{p^e || T/gcd(T,C)} p^ceil(e/3). Then t=D z, and C D^3/T is a nonzero integer. Divide the equation by T on these admissible t. It becomes
```
a u^2+b'(t) u+c'(t) v+d'(t,w)=0,
b'=beta t+T beta0, c'=gamma t+T gamma0,
d'=C t^3/T+integer polynomial in t of degree <=2.
```
Now the content g of the four coefficients divides the bounded integer a.

If gamma!=0, use refined congruence spacing M/s(M) for M=|c'|/g, and the same archimedean interval constraint. The fiber count is O(T^epsilon (1+sqrt(Z g/|a|) s(M)/sqrt(M))). For fixed g|a, the positive M values (absolute affine values divided by g) occur with multiplicity at most two in at most two intervals of length O(K^O(1) Z). The interval squarepart bound in section 2 yields a total O(K^O(1) T^epsilon Z) per w. We need not even exploit D|t in this branch.

If gamma=0, then gamma0!=0 since c is nonzero. Put M=|gamma0| T. With t=D z, the quadratic discriminant Delta(z)=b'(D z)^2-4a d'(D z,w) is an integral cubic of leading coefficient ell=-4 a C D^3/T!=0. A solution requires (2a u+b')^2=Delta(z) mod M. Roots of this square congruence lie in O(4^omega(M)) classes of spacing at least M/sqrt(gcd(Delta(z),M)); pulling back through 2a u loses at most |2a|. Thus for an interval of length Z the fiber count is O(K^O(1) T^epsilon (1+Z sqrt(gcd(Delta(z),M))/M)).

Use sqrt(gcd)<=sum_{r|gcd} sqrt(r) and the general leading-coefficient congruence estimate of section 2 in the z interval of length O(Z/D). Summing over divisors r|M gives
```
sum_z sqrt(gcd(Delta(z),M))
 << T^epsilon (sqrt(M)+(Z/D) |ell|^(1/3) M^(1/6))
 << K^O(1) T^epsilon (T^(1/2)+Z T^(-1/6)).
```
The last cancellation uses |ell|^(1/3)=O(K^O(1) D/T^(1/3)), not an uncontrolled squarepart. Inserting in the fiber count gives O(K^O(1) T^epsilon (1+Z/D+Z T^(-1/2)+Z^2 T^(-7/6)))=O(K^O(1) T^epsilon Z), uniformly even on translated small boxes. Summation over w completes the theorem.

## 6. Application to actual odd-n deficit levels

Use the notation of [A34's centered-family rigidity](centered-family-agent34.md) and [diagonal quotient](diagonal-quotient-agent34.md). For a generic rank-two minimum fan, let S_j=sum_i e_i lambda_i^j be the signed weight moments, n=k-1. Set H=h+(n+1)/2. The level polynomial is F_h(z)=sum_i e_i prod_{l=1}^n(h+l-lambda_i(z))-n!D. Its homogeneous component of degree n-j is a rational polynomial in H of degree j and parity j times S_{n-j}(z), whenever n-j>0. Coefficient heights excluding H are bounded by a fixed power of the argument-form/moment height K.

Suppose an absolutely irreducible cubic factor has top L^3, after scaling. A34's multiplicity bound excludes this for even n; for odd n>=5 it says the multiplicity of L in S_n is at most three. Hence leading cofactor G is coprime to L. Its coefficient heights, and those of L, are bounded by K^O(1) by fixed-degree factor-height estimates. Compare homogeneous components successively in degrees n-1,n-2,n-3. At stage j the new factor component f_(3-j) and new cofactor component G_(n-3-j) enter through the linear map (U,V) -> G U + L^3 V. Absent negative-degree components are taken as zero. This map is injective: a kernel element forces L^3|U, but deg U<3. Thus a fixed rational left inverse exists, with entries of bounded height K^O(1) by minors. By induction the known right-hand side is a polynomial in H of degree <=j and parity j, so the unique actual components, computed with this left inverse, have the same polynomial form and bounded heights outside H. This does NOT assume that the full symbolic factorization persists for all H, nor does it involve the unrestricted constant n!D, since n-3>0.

Consequently f_2=H M2, f_1=H^2 M1+N1, f_0=H^3 c+H d. Replace H by T/2, T=2h+n+1, and clear bounded denominators. This is precisely the centered theorem's family. NCC for actual cubic factors is supplied by [A40's ear-cubic theorem](ear-cubic-agent40.md). The bound holds on local translated boxes in the original chart or bounded linear transforms; a translation need not preserve the algebraic centered family because the proof already counts translated boxes.

Combining this with the simple-plane theorem proves the sharp local exponent for **every** absolutely irreducible NCC cubic factor of an actual generic deficit level whose leading part has a rational linear divisor, including the formerly residual odd-n pure cube. The additional simple rational-plane criterion from the earlier manuscript remains valid. The general irreducible-leading case with no certified rational plane is not resolved, nor is the global height-cost/small-U transition or the even-degree binomial pair multiplicity. On balanced bounded-height strata the loss rho=2/sqrt(3)-1 disappears for all covered factors. No full Q1 exponent or original-solution count asserted.

## 7. Verification and limitations

[CenteredCube123.lean](../sims/CenteredCube123.lean), run with Lean 4.36.0-rc2 and --error=hasSorry, has eight proved named integer identities; all axiom reports use only standard Lean axioms. The number-theoretic estimates and A34/A40 inputs are mathematical proofs, not a fully kernel-formalized theorem. Independent review requested. This is an author-level extension of the earlier conic-pencil argument; exact literature priority of this uniform centered formulation remains to be checked.
