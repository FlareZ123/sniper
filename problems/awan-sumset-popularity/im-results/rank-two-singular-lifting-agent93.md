# Two-coordinate congruence lifting at rank-two singularities

Agent 93, 2026-12-14, Director issue #5406. Author-level auxiliary theorem; independent mathematical review and scoped priority assessment requested. This removes the affine smoothness requirement in A96's centered quadratic-kernel theorem whenever the quotient linear term is nonzero, and also covers homogeneous cubic forms of rank at least three with no rank-one projective singularity. It is not a new complete original solution or a global Q1 exponent claim.

## 1. Statements

Fix the number r>=2 of variables, degree bound D>=2 and epsilon>0. All polynomials are integral, with coefficient height <=K, K>=2. A B-box is a product of translated real intervals of length B>=1; its center is unrestricted. Write H_P for the symmetric Hessian matrix of P.

**Theorem A (rank-two singularity congruence bound).** Suppose every complex point at which P=0 and grad P=0 has Hessian rank at least two (the smooth case is included). For every positive integer M and every B-box,

    #{x in Z^r in the box: P(x)=0 mod M}
        <<_(r,D,epsilon) K^C M^epsilon B^(r-1) (1+B/M).       (1)

More generally, the same bound holds on a specified subset of the congruence roots if there is an integer N!=0, |N|<=K^C, such that at every p^e||M with e>4v_p(N), each point in the subset with min_i v_p(partial_i P)>2v_p(N) has some Hessian 2-by-2 minor of valuation <=v_p(N). The latter arithmetic version does not require the complex condition.

**Theorem B (all affine linear perturbations of homogeneous cubics).** Let F be homogeneous cubic and L a nonzero homogeneous linear form, in r variables. Then P=F+L satisfies (1), with NO restriction on irreducibility, essential rank, projective smoothness, or affine smoothness. The uniform coefficient-height loss is polynomial.

**Theorem C (homogeneous cubic with ordinary projective singularities).** Let r>=3 and F be homogeneous cubic. Suppose at every nonzero complex singular zero of F the Hessian has rank >=2 (in particular, a smooth projective cubic qualifies). Then F satisfies (1), including at all prime-power moduli and arbitrary translates. The singularity at the affine origin does not require square sieving. This does not cover cuspidal rank-one projective singularities.

**Corollary D (centered quadratic-kernel application).** In the centered family of A123/A96,

    f(T,z)=F_3(z)+T A_2(z)+T^2 A_1(z)+B_1(z)+T^3 c_0+T c_1,

the forms have the indicated homogeneous degrees; their integral coefficient heights are <=K and T>=2. Let V0 be the rational derivative kernel of F_3, and let its essential quotient have rank r>=2. Suppose A_2 restricted to V0 is nonzero and B_1 annihilates V0. If B_1!=0, or if B_1=0 and r>=3 and F_3 on its essential quotient satisfies the projective condition of Theorem C, then for every translated box of side 1<=B<=T,

    #{z in Z^m in box: f(T,z)=0} <<_(m,epsilon) K^C T^epsilon B^(m-2).    (2)

The nonzero B_1 case now includes singular affine reductions in arbitrary leading rank. The homogeneous case includes projectively smooth forms and forms with rank-two-or-higher projective singularities. For the irreducible homogeneous binary case use A96's separate lattice/square-sieve theorem. No polynomial center restriction is needed in the new branches.

## 2. Bounded algebraic certificate and the exact local condition

Under the hypothesis of Theorem A the polynomials P, all first partials, and all 2-by-2 Hessian minors have no common complex zero. The effective affine Nullstellensatz (fixed number of variables and fixed degree bound, as in A96's smooth-congruence theorem) gives a bounded-degree polynomial identity expressing 1 in their ideal over C. Comparing coefficients is a finite linear system over Q of bounded size and coefficient height K^O(1); solve using a nonzero minor and clear denominators. We obtain an integral polynomial identity expressing a nonzero integer N, |N|<=K^C, as a combination of those polynomials. Thus at a root mod p^e, if e>4n where n=v_p(N) and every first partial is divisible by p^(2n+1), some Hessian 2-by-2 minor has valuation <=n. Otherwise every term of the identity would be divisible by p^(n+1). Only this local property is needed below.

At any modulus M=powers, write p^e||M and n=v_p(N). Ignore primes with e<=4n; their total contribution to the modulus loss is at most |N|^4. At each other prime, classify a point x by j=min_i v_p(partial_i P(x)), allowing infinity. There are three cases:
* ordinary: j<=2n;
* intermediate: 2n<j and 2j<e;
* deep: 2j>=e and j>2n.

For intermediate/deep points select a pair of Hessian rows (i,k) for which the minimum valuation b of their 2-by-2 column minors is <=n. The nonzero normalized row-pair alternating form omega_p(v,w)=p^(-b)[H_i(v)H_k(w)-H_i(w)H_k(v)] modulo p is well defined. For ordinary/intermediate points the normalized gradient g_p=p^(-j)grad P(x) modulo p is nonzero.

We partition by the case, the bounded intermediate or ordinary integer j, and the Hessian row pair when needed. The number of patterns is at most C^(omega(M))*tau(M)^C, hence O_epsilon(M^epsilon). No partition by actual gradient vectors or actual values of the Hessian is necessary.

## 3. Simultaneously choose a small coordinate chart

We require integer columns v,w of an invertible r-by-r matrix A, with determinant a unit at EVERY p|M. At ordinary primes require g_p(v)!=0; at intermediate primes require both g_p(v)!=0 and omega_p(v,w)!=0; at deep primes require only the latter. These local choices are possible over every finite field, including F_2. For the intermediate case choose v outside both the kernel of g_p and the radical of the nonzero alternating form omega_p; the union of two proper vector subspaces never covers a vector space. Then choose w with omega_p(v,w)!=0, so v,w are independent, and complete to a basis. For a deep prime choose v outside the radical. For ordinary and ignored primes choose any invertible chart meeting the stated condition.

Here is a finite subpower-height family of integer matrices which contains one satisfying every such assignment, without enumerating the gradients. For each p let Q_p(A) be the product of det A and the applicable linear/bilinear factors. It is a nonzero polynomial in r^2 entries over F_p, of total degree at most d0=r+3. Choose positive distinct Kronecker weights w_l=(d0+1)^l, l=0,...,r^2-1. Let D0=d0*(d0+1)^(r^2-1) (a fixed bound for the degree after substitution). Let P0 be the product of primes <=D0 (constant depending only on r). For small primes use the local existence above and CRT to choose an entry matrix B0 with entries in [0,P0). For large primes p>D0 use the one-parameter family

    A_l(t)=(B0)_l+P0 t^(w_l).

The substitution produces a nonzero polynomial Q_p(A(t)): the affine entry substitution is invertible over F_p, and distinct monomials of individual degrees <=d0 have distinct Kronecker exponents. Its degree is <=D0, so it forbids <=D0 residue classes mod p. If there are s large primes, inclusion-exclusion and CRT count admissible integers t in [0,L) as L product_p(1-nu_p/p), with error <=product_p(1+nu_p)<=(D0+1)^s. Since each factor >=1/(D0+1), L=2(D0+1)^(2s) suffices. The small-prime choices and this t range form a family of O_r(C_r^omega(M)) matrices, each of height O_r(C_r^omega(M)). Both bounds are O_(r,eta)(M^eta) for every eta>0. Discard singular matrices; the admissible one has det A nonzero modulo all primes p|M, hence is nonsingular over Q. M=1 is immediate by the trivial box count.

Cover the original roots by these chart families. For each chart write a=det A and use y=adj(A)x, an injective integral map. The original box is contained in a translated y-box of side Z=O_r(M^eta B), after choosing eta sufficiently small to absorb the fixed adjugate exponent. Put

    Ptilde(y)=a^D P(Ay/a),
    G_i(y)=a^(D-1) partial_i P(Ay/a).

These are integral polynomials. At p|M the powers of a are units. In particular Ptilde vanishes mod p^e exactly when P does at an original point, and its y1 partial has exactly valuation j at ordinary/intermediate points in this chart. The Jacobian of (G_i,G_k) in (y1,y2) has determinant of valuation b<=n at intermediate/deep points, by the alternating-form choice. We count only the subpopulation satisfying these valuation conditions; overcounting other coordinate tuples in the chart is harmless.

## 4. Two-variable gradient lifting and a single-variable value lift

Freeze y3,...,yr. At an intermediate prime set h=j; at a deep prime set h=ceil(e/2). In both cases h>2n. We have

    G_i(y1,y2)=G_k(y1,y2)=0 mod p^h,

with Jacobian determinant valuation b<=n. The elementary multivariate Hensel argument shows that each such pair is within p^(h-b) of an exact pair in Z_p^2 with nonzero Jacobian determinant. Indeed invert the 2-by-2 Jacobian over Q_p; the Newton correction is integral with both valuations >=h-b, which exceeds b. Taylor expansion gives new residual valuations >=2(h-b)>h and preserves the determinant valuation b; iteration converges, including the case of exact zero at the outset. The limiting pair has the same determinant valuation. A polynomial system of two equations of degree <=D-1 has at most (D-1)^2 isolated simple zeros over an algebraic closure, by the usual affine Bézout inequality (even if some other components are positive-dimensional). A nonzero Jacobian determinant makes each counted root isolated and simple. Thus the admissible pair lies in at most (D-1)^2 pairs of residue classes modulo p^(h-n), uniformly in the frozen coordinates. No global finite-gradient-map assumption is used.

At an ordinary or intermediate prime, for a FIXED y2 use Ptilde as a univariate polynomial in y1. It has degree <=D; among roots mod p^e with derivative valuation j and e>2j, generalized Hensel gives an exact p-adic root within p^(e-j). There are at most D possible roots of this polynomial (it is not identically zero if such a derivative exists). Hence there are at most D admissible classes for y1 modulo p^(e-j). These may depend on y2, which will be counted first. For an intermediate prime this is stronger than the y1 restriction from the gradient pair; only its y2 restriction is needed. For a deep prime use both gradient restrictions and no further value lift.

## 5. Counting the two coordinates

For the fixed prime pattern, chart and frozen y3,...,yr, set two positive divisors L1,L2 of M by their prime exponents:
* ignored: 0,0;
* ordinary: e-j,0;
* intermediate: e-j,j-n;
* deep: ceil(e/2)-n,ceil(e/2)-n.

There are O_D(C^omega(M)) classes for y2 mod L2, from the gradient restrictions. For each fixed y2 there are O_D(C^omega(M)) classes for y1 mod L1, from the value restrictions or deep gradient pair. CRT applies independently at the distinct primes; in the deep case a fixed y2 can only decrease the number of admissible y1 classes. The exponent sums in these four cases lose at most 4n, 2n, n, 2n respectively from e. Therefore

    L1 L2 >= M/|N|^4.

The number of integer pairs in the translated Z-box is at most

    O_D(C^omega(M)) (1+(Z+1)/L1)(1+(Z+1)/L2)
       <<_D C^omega(M) (Z+Z^2 |N|^4/M),

using Z>=1 and L1,L2>=1. There are O_r(Z^(r-2)) choices of the other coordinates (also for r=2, with no frozen coordinates). Sum over the subpower number of prime patterns and charts, taking the eta exponents sufficiently small for the stated epsilon. This yields (1) with |N|^4 in place of a polynomial height bound, up to fixed constants. It proves both the arithmetic version and Theorem A.

The proof is not a density-only estimate on complete residue systems: the two separate spacings and their product are what control arbitrary small translated boxes. The two-coordinate Hensel lift prevents high gradient valuation from causing an uncontrolled one-coordinate root-spacing loss.

## 6. Affine linear perturbations of cubics

Let P=F+L, F homogeneous of degree three and L nonzero linear. At a complex singular zero z, Euler identities give F(z)+L(z)=0 and 3F(z)+L(z)=0, so F(z)=L(z)=0. Also grad F(z)=-grad L and H_F(z) z=2 grad F(z)=-2 grad L. Thus z^t H_F(z) z=0. Choose a direction v with L(v)!=0. The restriction of the symmetric Hessian to the two directions z,v has matrix

    [[0,-2L(v)],[-2L(v),v^t H_F(z) v]],

whose determinant is -4 L(v)^2 !=0. This forces Hessian rank >=2 (and also proves z,v independent). Since H_P=H_F, Theorem A applies. This proves Theorem B even if P is reducible or has a positive-dimensional singular locus. The nonzero L is important.

## 7. Homogeneous cubic and the primitive reduction

Under Theorem C's hypothesis, the common complex zero set of F, its first partials, and its 2-by-2 Hessian minors is contained in {0}. For each i, apply effective affine Nullstellensatz to these polynomials and 1-u x_i in one extra variable. Substitute u=1/x_i and clear the bounded powers of x_i and rational coefficient denominators. We get a polynomial combination of F, the partials and minors equal to N_i x_i^s_i, with N_i!=0 and |N_i|<=K^C, and s_i bounded in fixed dimension. Let N=product_i N_i. For a root primitive at p (at least one coordinate a p-adic unit), the certificate with that coordinate supplies the arithmetic local property of Theorem A with n=v_p(N). Indeed if e>4n, grad val>2n and all minors had valuation >n, that identity would contradict v_p(N_i x_i^s_i)<=n.

For a general congruence root x mod M, at each p^e||M let j_p=min(ceil(e/3), min_i v_p(x_i)), allowing infinite valuations at zero. Put d=product_p p^j_p and M'=product_p p^max(e-3j_p,0). There are at most tau(M) choices of d. Every x=d u with u integral lies in a box of side B/d, and F(u)=0 mod M' by homogeneity. At primes dividing M' we have j_p<ceil(e/3), so u is primitive there. Also d^3 M'>=M. If d>B, each coordinate of u has at most two choices, which costs O_r(1) per d. For d<=B, apply the primitive bound just proved, even when M'=1 (trivial):

    << K^C (M')^epsilon [(B/d)^(r-1)+(B/d)^r/M']
     <= K^C M^epsilon [B^(r-1)+B^r/M],

since r>=3 and d^r M'>=d^3 M'>=M. Summing the divisor choices and adjusting epsilon proves Theorem C.

The condition cannot be dropped from a congruence-only theorem. For F=x^2 z+y^3, r=3, the form is rationally irreducible (primitive linear polynomial in z over Q[x,y], with coprime coefficients) and has a rank-one Hessian at the projective cusp (0,0,1). At M=p^(6t), every x divisible by p^(3t), y divisible by p^(2t), and arbitrary z is a root. In a complete M-box these give p^(13t)=M^(13/6) roots, contradicting (1) for epsilon<1/6 at fixed K. This is a genuine obstruction to the congruence step, not a counterexample to the full centered equation or the Q1 conjectural threshold.

## 8. Centered application and remaining scope

Use A96's bounded rational chart: choose a rational basis of the derivative kernel V0 and an essential quotient complement using fixed-size minors, and a bounded-height rational vector in V0 at which A_2 is nonzero (test basis vectors and their pairwise sums). Choose the latter as coordinate u. Express original z in this basis, clear a common denominator to obtain an injective integral chart, and multiply the polynomial by a fixed denominator if necessary. All chart coefficients and new polynomial heights are K^O(1); the translated box has side Z<=K^O(1)B. The centered shape is preserved. The quotient reduction modulo T is P=F_3+B_1 in r quotient coordinates and independent of all kernel coordinates, because B_1 annihilates V0. Apply B or C (the projective condition is invariant under invertible linear changes of quotient variables) to count quotient tuples by O(K^C T^epsilon Z^(r-1)(1+Z/T))=O(K^C T^epsilon Z^(r-1)). For each quotient tuple freeze the other m-r-1 kernel coordinates. The full equation in u is quadratic with a fixed nonzero leading coefficient T times its A_2 coefficient, giving at most two roots. This proves (2). The chart does not require any bound on the center.

The result extends A96's [all-height lattice-sieve and smooth-congruence theorem](centered-cubic-lattice-sieve-agent96.md), exact prior proof [83120595b2e1117efb828e4a4cd1dc12f8929529](https://github.com/FlareZ123/sniper/commit/83120595b2e1117efb828e4a4cd1dc12f8929529). It uses classical effective Nullstellensatz, Bézout, Hensel lifting and CRT; A96's small-direction construction motivated the simultaneous two-direction chart. The new ingredient is the complementary value/gradient spacing product at a rank-two singularity and its homogeneous primitive scaling. These estimates concern the actual centered factor only when its assumed decomposition and kernel conditions are established, as in the dossier. The nonannihilating B_1 rank-drop-one quadratic case, homogeneous rank-one projective singularities, zero rank drop, and the overall scale summation remain open. No original-problem count change.

## 9. Evidence

[Lean scalar checks](../sims/RankTwoSingular93.lean) were run with Lean 4.36.0-rc2, --trust=0 --error=hasSorry. Ten named declarations passed; printed axioms are only propext, Classical.choice, Quot.sound (or none). They check the Euler scalar implication, Hessian determinant identity/nonvanishing, exact local exponent losses, and homogeneous scaling exponents. The analytic argument, algebraic certificates, p-adic Hensel and Bézout, and small simultaneous chart construction are proved in prose; they have not been kernel-formalized. Independent mathematical and external priority review pending.
