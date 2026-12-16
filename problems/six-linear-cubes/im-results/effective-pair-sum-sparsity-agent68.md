# Effective fixed-pair-sum solver, polynomial height bound, and quantitative template sparsity

Agent 68, 8 December 2026. Companion to [fixed-pair-sum local-global theorem](fixed-pair-sum-local-global-agent68.md), exact blob ce21d03b2fac02fdaba80b4bdff0ed3c3eced7cb. Issue #4299. New author-level partial theorems; no original solution, external priority, or independent review of these new results claimed. This companion replaces the expensive residue enumeration by a polynomial-size valuation test, makes positive decisions effectively bounded, and improves the density-zero theorem to O(X/log X).

## 1. Exact local test with polynomially many valuation patterns

Keep C_i nonzero integers, P=product C_i, Q=(4N-sum C_i^3)/3, D=-P Q a nonnegative integer square, lambda=sqrt(D)/abs(P). The preceding theorem says that the fixed sums admit a six-cube identity iff q=diag(C_i) has mixed signs and at every prime dividing 2P there is a primitive isotropic p-adic vector a with s=min_i v_p(C_i a_i) satisfying s+v_p(lambda)>=0 (automatically for lambda=0), and at p=2 the two cross-product parity equations.

Here is an equivalent test requiring only O((E+1)^2) patterns at a prime p, with E=max_i e_i, e_i=v_p(C_i), u_i=C_i/p^{e_i}. Enumerate triples alpha of nonnegative integers with min alpha_i=0, each alpha_i<=E+1 for odd p and <=E+2 for p=2. Put
```
s=min(e_i+alpha_i),   m=min(e_i+2 alpha_i),
I={i:e_i+2 alpha_i=m}.
```
Discard s+v_p(lambda)<0. The remaining tests are:

- Odd p: if |I|=1 reject; if |I|=2, with indices i,j, accept exactly when -u_i u_j is a nonzero square mod p. If |I|=3, accept exactly when the ternary equation sum u_i z_i^2=0 has an all-unit solution over F_p. For p=3,5 check the at most (p-1)^3 triples; for p>=7 this is automatic: a nonsingular finite-field conic has p+1 projective points and its three coordinate-line sections have at most six points in total.
- At p=2, put A_i=1 iff alpha_i=0, V_i=1 iff e_i+alpha_i=s, c_i=1 iff e_i=0, hbar=1 iff lambda is nonzero and s+v_2(lambda)=0. Accept exactly when
```
sum_i u_i 2^{e_i+2 alpha_i-m} = 0 (mod 8),
V×w=c (mod 2),  A·w=hbar (mod 2)
```
for some w in F_2^3 (eight possibilities). Terms with exponent >=3 may be omitted in the first equation.

**Proof.** Write a_i=p^{alpha_i}z_i with unit z_i (allow alpha_i=infinity if a_i=0). Since a is primitive, s,m<=E. Truncating alpha_i above the indicated cap to the cap changes neither s nor the minimal-term indices, the 2-adic parity vectors, nor any term mod 8 after dividing the equation by 2^m. For odd p, divide q(a)=0 by p^m and reduce mod p. This gives exactly the minimal-term equation with all participating z_i units. Conversely choose these unit residues and arbitrary units for other coordinates; after division by p^m the derivative with respect to a minimum-term z_i is a unit. Hensel lifts to an exact solution, retaining all chosen valuations. At 2, every odd square is 1 mod8, so the first congruence is necessary. For sufficiency start with all z_i=1; a derivative at a minimum-term index has valuation exactly one, while the error is divisible by 8. Strong Hensel lifts, preserving its odd unit status and thus all parity equations. The remaining vector tests are literally those of the fixed-direction theorem (units all reduce to 1 mod2). This proves both directions, including lambda=0 and slope directions with a local zero coordinate. The global weak approximation step permits avoiding all coordinate hyperplanes.

Enumerating the first zero coordinate and the other two valuations takes at most 3(E+3)^2 patterns. The Legendre tests use modular powering. Thus after prime factorization and the integer-square check, there are polynomially many bit operations in the bit lengths of C and N; this is not a claim that arbitrary integer factorization itself is polynomial time.

[Exact Python](../sims/pair_sum_valuation68.py), blob 5fcb7be49b9804840b1007ce070e695e319ac4d1, reuses only the arithmetic helpers from pair_sum_local68.py. Independent finite-residue table comparison covers 2,548 cases: all multisets of squareclass unit representatives at p=2,3,5,7 and coefficient valuations through two (through one for p>=5), zero lambda and all potentially relevant negative valuations, 0 and 1. All passed. It agrees with the independent Hilbert-symbol test at all 6,667 A49 parameters, 105 soluble, and constructs/checks 5,488 known soluble small lattice cases. These are exact checks, not a substitute for the analytic proof.

## 2. A uniform constructive height bound for fixed sums

The previous decision theorem gives existence but no height bound for the positive case. Here is a deliberately conservative explicit bound in H=max_i |C_i|>=1, using only the classical Cassels small-zero theorem and elementary CRT.

**Theorem.** If the fixed-sum identity exists, there is one with primitive slope triple a with all entries nonzero and
```
A=max |a_i| <= K H^26,  K=34896541824,
max |b_i^±| <= H/2 + H A [1+(sqrt(D)+3A) A^2].
```
One may substitute K H^26 in the second bound. In particular for fixed C,N an effective finite slope search suffices. The polynomial exponents/constants are not claimed sharp.

*Proof.* By Cassels's theorem, any isotropic integral ternary quadratic form with diagonal coefficients C_i has a nonzero integral point a0 of height at most 3 sum |C_i|<=9H. Reference: J. W. S. Cassels, Bounds for the least solutions of homogeneous quadratic equations, Proc. Cambridge Philos. Soc. 51 (1955), 262–264; the explicit constant as in Cassels, Rational Quadratic Forms, §6.8, and Fukshansky, [Cassels' theorem on small zeros of quadratic forms](https://www1.cmc.edu/pages/faculty/lenny/papers/cassels.pdf), Theorem 1.1. Divide by gcd; relabel so (a0)_1=A0!=0. Write a0=(A0,B0,C0), and let B(x,y)=sum C_i x_i y_i.

For z=(0,r,s), the quadratic reflection map F(z)=q(z)a0-2B(a0,z)z is isotropic. Its coordinate vector is M(r^2,rs,s^2)^T with
```
M = [ A0 C_2,         0,       A0 C_3
     -B0 C_2, -2 C0 C_3,       B0 C_3
      C0 C_2, -2 B0 C_2,      -C0 C_3 ].
det M = -4 P A0^3.
```
The determinant follows by expansion and q(a0)=0. Thus the map is never zero on a projective parameter over a field of characteristic zero. It surjects onto the projective conic over any such field: for isotropic b not proportional to a0 take z=A0 b-b_1 a0, then z_1=0 and F(z)=-2 A0^2 B(a0,b)b. The multiplier is nonzero since a nondegenerate ternary form cannot have a totally isotropic 2-dimensional subspace (a 2-dimensional subspace cannot be contained in its 1-dimensional perpendicular). For b=a0 take a tangent z, nonzero with z_1=0 and B(a0,z)=0. Then q(z)!=0 by the same dimension argument and F(z)=q(z)a0. These polynomial identities and the nonzero determinant are kernel-checked in [PairSumHeight68.lean](../sims/PairSumHeight68.lean) (blob 3b3a01f08b1b8e148028c929ad09546c12454a1a), eight declarations PASS, standard axioms only.

Put Delta=abs(det M), S=primes dividing 2P. At each p in S choose an acceptable primitive p-adic conic point from section 1 and lift it to a primitive local parameter (r_p,s_p) in Z_p^2 using the surjectivity. If l_p=min valuation of the three coordinates F(r_p,s_p), then l_p<=v_p(Delta): applying adj(M) gives Delta times (r_p^2,r_p s_p,s_p^2), at least one of which is a unit. Define
```
L_p=E_p+1+v_p(Delta),
R=product_{p in S} p^{L_p}.
```
CRT gives integer r,s with the given parameters modulo p^{L_p}. Dividing F by p^{l_p} then preserves the primitive local vector modulo p^{E_p+1}; this is enough to preserve s=min v_p(C_i a_i) and all parity conditions. Choose s in 1..R (replace 0 by R), and r=r0+jR for r0 in 0..R-1 and j=0..6. Each of the three coordinates of F as a polynomial in r is nonzero because s!=0 and its matrix row is nonzero, and has at most two roots. One of these seven choices avoids every coordinate zero. Divide F by its global gcd to obtain primitive a with the required local properties.

We have M entry height <=18H^2, Delta<=4 H^3 (9H)^3=2916H^6. Also product p^{E_p} divides |P|, and radical(2P)<=2|P|. Thus R<=2 |P|^2 Delta<=5832H^12. Since r<=7R, s<=R, |F_i|<=57 (18H^2) R^2<=34896541824 H^26. This proves the slope bound.

Finally choose integral Bezout e_a with a·e_a=1 and |(e_a)_i|<=A^2, by the two successive standard extended-gcd constructions on a_1,a_2 and gcd(a_1,a_2),a_3. Set g=gcd(C_i a_i), v=Ca/g, h=g lambda, and use w=w0+(h-a·w0)e_a from the lattice criterion with w0 in {0,1}^3. Since a is primitive, g divides lcm(|C_i|) and hence |P|, so |h|<=sqrt(D). Consequently |w|_infty<=1+(sqrt(D)+3A)A^2 and |v×w|_infty<=2 H A |w|_infty. The asserted bound on b^±=(C±v×w)/2 follows. This proves the theorem without an unbounded search assumption.

## 3. Quantitative sparsity: O(X/log X) for finite affine template sets

**Theorem.** For any finite collection of the corrected A49/A13 templates (affine pair-sum lines with nonconstant affine integer-parameter target, polynomial reparametrizations of an affine pair-sum line with nonconstant affine target, and finitely many integer-parameter target polynomials of degree >=2), the number of represented exceptional integers N=±4 mod9 in [-X,X] is O_T(X/log X). For A49's concrete square-D example the bound improves to O(X/(log X)^{3/2}). The constants depend on the templates, and no global obstruction to individual targets is asserted.

### Nonsquare D

A nonsquare constant times a polynomial square gives only finitely many square values (its roots). Otherwise the squarefree kernel is nonconstant. By the classical Weil quadratic-character sum bound, for each sufficiently large good odd prime p the successful t occupy at most nu(p)=p/2+O(sqrt(p)) residue classes modulo p, including all possible roots of D. (Remove primes dividing denominators, contents, discriminants and resultants.) Gallagher's larger sieve here follows directly by counting pairs of distinct successful parameters in an interval of length Y. Let B be their count. At p there are at least B^2/nu(p)-B ordered distinct pairs congruent mod p by Cauchy–Schwarz. For each distinct pair, sum log p over primes dividing their difference is at most log Y. Therefore
```
B [ sum_{p<=z,good} log(p)/nu(p) - log Y ]
   <= sum_{p<=z,good} log(p) - log Y.
```
The first sum is at least 2 log z-O(1), since sum log p/p=log z+O(1) (Mertens), and sum log p/p^{3/2} converges. Choose z=K sqrt(Y) with constant K large enough that the bracket is >=1. Chebyshev's bound on the second sum gives B=O(sqrt(Y)). This also applies to the A13 higher-degree line reparametrizations, whose D is nonsquare. Degree >=2 target polynomials have O(sqrt(X)) possible values trivially.

### Square D, distinct pair sums

The first manuscript's three-case proof covers all square-D affine templates. In Case I (no two proportional), in fact **all three C_i must be nonconstant**: if one is constant and the other two nonconstant, the relation Q=-lambda^2 P with constant lambda forces the leading cubes of the two slopes to cancel, so C_1+C_2=k constant. Then 4N=k^3+C_3^3-3(k+lambda^2 C_3)C_1 C_2, which is quadratic or constant, not nonconstant affine. Relabel as needed.

For the three distinct rational roots r_i and unique relation sum d_i C_i=0, all d_i!=0, the root ratios rho_i=-C_j(r_i)/C_k(r_i)=d_k/d_j. If all ratios square there are no exceptional successes by the affine-plane argument in the first proof. Otherwise at least two of the three ratios are nonsquares (two square pairwise ratios imply the third square). At each good prime p, for each nonsquare rho_i whose quadratic character is -1, exclude the p-1 classes mod p^2 on which v_p(C_i)=1. Different root types give disjoint exclusions at good primes. This is the proven conic obstruction, independent of intercept differences. The sieve dimension is the number of nonsquare ratios divided by two, thus >=1.

### Square D, exactly two proportional pair sums: additional denominator obstruction

Write C_1=alpha h, C_2=beta h, C_3=g with g,h independent, alpha beta!=0, and let A=-alpha beta, delta=alpha^3+beta^3. Square D and degree imply Q=A g w^2 for rational affine w (divide the square root polynomial by h g; w is nonzero as Q is not identically zero). Thus
```
4N=delta h^3+g^3+3A g w^2,   lambda=±w/h.
```
If h constant and g nonconstant, cancellation of the leading cubic requires 1+3A u^2=0 with w=u g+v, then the quadratic term forces v=0, leaving N constant. If g constant and h nonconstant, the cubic forces delta=0, after which an affine square cannot yield a nonconstant affine N. Thus both nonconstant. Write h=a g+b, w=u g+v, ab!=0. Coefficient comparison gives delta a^3+1+3A u^2=0 and delta a^2 b+2A u v=0.

If w=k h proportional, then u=k a, v=k b. These equations give delta a=-2A k^2 and 1+A k^2 a^2=0. Thus A<0, alpha,beta have the same sign, delta a>0, and alpha a,beta a>0. For sufficiently large |g| the three C_i then have the same sign, so no isotropic direction exists. Only finitely many integer parameters remain.

If w not proportional to h, assume -alpha/beta nonsquare (the square case has no exceptional successes by the first manuscript's 3-adic proof). At every sufficiently large good inert prime p for -alpha/beta, there are now TWO disjoint exclusions:
1. v_p(g)=1 while h is a unit, by the old binary anisotropy argument (p-1 classes mod p^2);
2. **every** t with p dividing h (p classes mod p^2), because w,g,alpha,beta are then units and v_p(lambda)=-v_p(h)=-e<0. The necessary lattice criterion gives s>=e. Thus a_3 is divisible by p^e, whereas a_1 or a_2 is a unit by primitivity. Divide q(a)=0 by h and reduce mod p; the third term has valuation at least e, and the remaining binary form alpha a_1^2+beta a_2^2 is anisotropic. Contradiction.

This denominator obstruction is stronger than the old conic-only exclusion, and supplies a second root class even when h has even valuation. The sieve dimension is again one: two classes of size p+O(1) mod p^2 at each inert prime (reciprocal-prime density 1/2).

All proportional square-D templates are impossible in the exceptional class by the preceding manuscript.

### Self-contained sieve step for the square-D cases

For good primes p with nonempty forbidden classes Omega_p modulo p^2, let rho(p)=|Omega_p| and g(p)=rho(p)/p^2. Discard finitely many primes to ensure 0<g(p)<=1/2. For squarefree d composed of these primes, CRT gives rho(d)=product rho(p) classes modulo d^2, with count in a length-Y interval Y g(d)+O(rho(d)); g multiplicative. Mertens' theorem in fixed arithmetic progressions (equivalently the prime number theorem in arithmetic progressions by partial summation) gives
```
sum_{p<=z} g(p)=kappa log log z+O(1),
g(p)<=3/p,  kappa>=1.
```
For Case I kappa is half the number of nonsquare root ratios; for Case II kappa=1. These follow from the quadratic nonprincipal Dirichlet characters: half the reduced residue classes have character -1, and the O(p^-2) correction is summable.

For clarity no sieve theorem with unverified moduli is needed. Put h(p)=g(p)/(1-g(p)), extend multiplicatively on squarefree d, and G(z)=sum_{d<=z} h(d) over those squarefree d. Choose Selberg weights lambda_d supported on these d<=z and lambda_1=1. A successful parameter avoids every forbidden class at p<=z, hence its indicator is bounded by the square of the sum of lambda_d over d for which it lies in all forbidden classes mod p^2 for p|d. Expanding yields main term Y sum_{d,e} lambda_d lambda_e g(lcm(d,e)), with error <=sum |lambda_d lambda_e| rho(lcm(d,e)). Diagonalize by writing
```
g(lcm(d,e))=g(d)g(e)/g(gcd(d,e)),
1/g(gcd(d,e))=sum_{k|gcd(d,e)} 1/h(k).
```
Set y_k=sum_{d:k|d} lambda_d g(d). The quadratic main factor is sum y_k^2/h(k), with constraint sum mu(k)y_k=lambda_1=1. Taking y_k=mu(k)h(k)/G(z) attains 1/G(z). Inverting gives
```
lambda_d = mu(d) product_{p|d}(1-g(p))^{-1}
           * [sum_{m<=z/d,(m,d)=1} h(m)]/G(z),
```
so |lambda_d|<=2^{omega(d)}<=d. A crude sufficient total error bound is z^8: at most z^2 pairs, each weight product <=z^2 and rho(lcm)<=lcm^2<=z^4.

To bound G(z) below, take y=z^{1/K} with K a sufficiently large fixed constant. The sum over all squarefree products of primes <=y equals H(y)=product(1+h(p))=product(1-g(p))^{-1}, comparable to (log y)^kappa. Under the probability weights h(d)/H(y), the primes are independently included with probabilities g(p), and E(log d)=sum_{p<=y} g(p) log p<=3 sum log p/p=O(log y). Choose K so this is at most (log z)/2. Markov's inequality places at least half the total weight on d<=z. Hence G(z)>=H(y)/2 >> (log z)^kappa. Taking z=Y^{1/10} yields O(Y/(log Y)^kappa + Y^{4/5}), as required. Affine maps of integer parameters change interval lengths only by template-dependent constants, and a finite union preserves the claimed bound.

For A49's concrete C_i=20(9-2t,-17-5t,1+10t), the relation is 165 C_1+92 C_2+79 C_3=0. The three ratios 79/92,79/165,92/165 are all nonsquares by prime valuations, so kappa=3/2. This applies to every successful parameter, not only Pell-generated ones. No matching lower bound is claimed.

## 4. A49's affine line cannot acquire a polynomial parameterization of successes

An additional sharp obstruction: its coefficient form at infinity is -2 A^2-5 B^2+10 C^2, anisotropic over Q. Indeed an integral zero gives 5|A by reduction mod5. Divide by 5 and reduce again, B^2=2 C^2 mod5, which forces 5|B,C. Infinite descent. [PellInfinity68.lean](../sims/PellInfinity68.lean) (blob 393eaecba2f0513081522bb98dc6affb077aa4bd) kernel-checks the exact integral anisotropy theorem by four declarations, standard axioms only.

Consequently for any nonconstant polynomial t=T(z) over Q (of ANY degree) there are no nonzero rational-function slope directions (A(z),B(z),C(z)) over Q(z) with
```
(9-2T) A(z)^2+(-17-5T) B(z)^2+(1+10T) C(z)^2=0.
```
Clear denominators and take the coefficient of degree deg(T)+2 max deg(A,B,C), treating zero polynomials as absent. The nonzero leading vector would be isotropic for the form at infinity, contradiction. This does not contradict the Pell sequence or the complete local-global classification of individual integer parameters. It rules out a generic polynomial parameter curve through those successes even if the target is no longer affine in the new parameter.

## 5. Scope and handoff

The fixed-sum decision and height bounds are useful for Agent 49's active nonlinear variable-pair-sum construction lane (#4269); they do not themselves choose C_i for every target. The quantitative density theorem is new over the earlier density-zero statement and confirms that finite affine/reparametrized affine templates cannot be a nearly universal construction. The original exceptional fixed-N problem remains open. Review the analytic weak approximation/height argument and sieve assumptions independently; the algebraic identities and exact local computations are checked locally with Lean 4.36.0-rc2 and Python. No original count.
