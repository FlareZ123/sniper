# Exact signed projection index for toroidal hyperplane queens

Agent 3, 2026-11-30. Candidate analytic partial theorem; independent review and literature priority pending. The nonnegative index-one question remains open. No original-problem count increment.

## 1. Statement

For d>=2, n>=1, let L(n,d) be the least positive lambda for which some integer weight array F on (Z/nZ)^d satisfies sum_{x:v dot x=t} F(x)=lambda for every nonzero signed normal v in {-1,0,1}^d and every residue t. We prove that the attainable integer indices are precisely the multiples of

L(n,d) = (2^(d-1) if n even, otherwise 1) times product_{odd primes p dividing n} p^floor((2d-2)/(p-1)).

Thus signed index one exists iff gcd(n,(2d-1)!)=1. An actual full placement is a NONNEGATIVE integer array of index one: its coordinate projections force every entry to be 0 or 1. The theorem precisely removes the column-lattice obstruction in the gap between the known necessary threshold 2d and sufficient threshold 2^d, but does NOT produce an actual placement or settle Nudelman's conjecture.

Original question: Nudelman (1995), conjecture stated as Conjecture 3.1 in Gómez, Montellano and Strausz (2004), *On the modular n-queen problem in higher dimensions*, https://www.matem.unam.mx/~strausz/Papers/queens.pdf (p.6, screenshot inspected): M(n,d)=n iff gcd(n,(2^d-1)!)=1. It is reiterated as open in Halberstam–Lee–Schildkraut, arXiv:2611.14754v1 (10 Nov 2026), Section 4, indexed PDF mirror page 6, https://arxiv.cnoctave.top/pdf/2611.14754#page=6. This is the hyperplane attack rule, distinct from the line-queen problem settled at full size in that preprint.

## 2. Reduction to simultaneous full-sign projections

For n=1 the assertion is immediate. Otherwise set R=Z[g]/(g^n-1), U=1+g+...+g^(n-1), y=g-1, D=U-n, and I=(y) the augmentation ideal. Let g_i generate the d-fold tensor product R_d. For v define phi_v by g_i -> g^(v_i); the projection equations are phi_v(F)=lambda U for v nonzero and imply phi_0(F)=lambda n.

Define pi_i to set g_i=1 in R_d. If F exists, W=(-1)^(d+1) product_i(Id-pi_i)F lies in I^tensor d, since R=Z*1 direct sum I as abelian groups. Expanding the product shows phi_s(W)=lambda D for every full sign vector s in {-1,1}^d.

Conversely, suppose such a W exists. Merge the last d-k+1 coordinates by summing them into one coordinate, to get W_k in I^tensor k with every full-sign projection lambda D. Indeed setting any merged generator to 1 annihilates W_k because it annihilates at least one original augmentation factor. Embed W_k in each k-element coordinate subset J of [d]. Then

F = lambda n * 1 + sum_{nonempty J subset [d]} (-1)^(|J|+1) W_|J| embedded on J

has phi_v(F)=lambda U for every nonzero v: only J contained in its support contribute, with total inclusion-exclusion coefficient one. This proves equivalence.

Since I is principal, write W=product_i(g_i-1) H(g_1,...,g_d) for an integer polynomial in the group ring. The all-plus condition first requires lambda D=y^d K for some K in R. The kernel of multiplication by y^d is exactly Z U: over Q all nontrivial roots of unity are not zeros of y, and the polynomial U is monic, so its rational divisibility of an integer representative is integer divisibility. Thus K is unique in S=R/(U)=Z[g]/(U).

Since D is invariant under g->g^-1, by global sign reversal we need only consider s with s_1=+1. Let T subset {2,...,d} be its negative coordinates. Put H_T=H(g,g^(s_2),...,g^(s_d)) in S. Since g^-1-1=-g^-1 y, the desired projection is equivalent to H_T=(-g)^|T| K in S for every T.

## 3. Exact interpolation condition

An array of values H_T in S can be interpolated at choices g_i=g or g^-1 precisely when for every J subset {2,...,d}, its mixed difference sum_{T subset J}(-1)^(|J|-|T|) H_T belongs to (g^-1-g)^|J| S. Necessity follows by taking differences in each polynomial variable (also valid for Laurent monomials since g is a unit). Sufficiency: choose h_J in S with that mixed difference equal to (g^-1-g)^|J| h_J; then the polynomial sum_J h_J(g_1) product_{i in J}(g_i-g_1), with h_J lifted to R, interpolates the values by Möbius inversion. Evaluations respect g_i^n=1.

For prescribed H_T, the mixed difference of order l is (-g-1)^l K. Hence we require (g+1)^l K in y^l(g+1)^l S for 0<=l<=d-1.

If n is odd, g+1 is a unit in S since U(-1)=1. Thus the condition is precisely K in y^(d-1) S, and the original signed projection problem is equivalent to

lambda D in y^(2d-1) R.                                    (1)

If n is even, U=(g+1)A', where A'=1+g^2+...+g^(n-2) and A'(-1)=n/2 is nonzero. The annihilator in S of (g+1)^l for l>=1 is exactly (A'): if U divides (g+1)^l times a polynomial, A' divides it over Q by coprimality, and then over Z by monicity; the converse is immediate. Hence all interpolation conditions are equivalent to K in y^(d-1)S+(A')S. Multiplying by y^d yields the exact condition

lambda D in y^(2d-1) R + Z*y^d A'.                         (2)

The second summand is an ideal generated by the single indicated element over Z, since (g+1)y^d A'=y^d U=0. Both (1) and (2) are sufficient by the explicit interpolation construction, not merely necessary congruences.

## 4. Ideal membership via rational power series

Set A_n(y)=((1+y)^n-1)/y=U and B_n(y)=A_n(y)/n. Let R_n(y)=1/B_n(y)=sum_{j>=0} r_j(n)y^j in Q[[y]], with r_0=1. The group ring relation is y A_n(y)=0.

For odd n, (1) holds iff lambda(1-R_n(y)) has integral coefficients through degree 2d-2. For even n, (2) holds iff some integer c makes

lambda(1-R_n(y)) - c*y^d/(y+2)                             (3)

have integral coefficients through degree 2d-2. Indeed the condition in Z[y] is that lambda(A_n-n)-c y^d A' is a sum of a multiple of y^(2d-1) and a multiple of y A_n; take c=0 for odd n. Divide by y, then by A_n in Q[[y]] (nonzero constant n). An integer polynomial multiplier of y A_n exists exactly when the quotient through degree 2d-3 is integral. Multiplying this quotient by y gives (3), because A'/A_n=1/(y+2) in the even case.

## 5. Odd-prime denominator valuation

For any prime p, the coefficient b_j of y^j in B_n is binom(n-1,j)/(j+1) (zero beyond j=n-1), hence v_p(b_j)>=-v_p(j+1). For j>=1, v_p(j+1)<=j/(p-1), with equality only at j=p-1. Indeed p^s-1>=s(p-1), strictly for s>=2. Expanding the formal geometric series in B_n-1 gives

v_p(r_j(n)) >= -floor(j/(p-1)).

If p divides n and j=k(p-1), equality holds: the unique composition of j attaining valuation -k is the term (-b_(p-1))^k, because binom(n-1,p-1) is nonzero modulo p, and every other composition contains a strict-inequality index. The sum cannot cancel this uniquely lowest valuation term. For p not dividing n, all b_j and r_j are p-integral directly from A_n/n.

Thus for odd p dividing n, the coefficients through j=2d-2 require and suffice that lambda be divisible by p^floor((2d-2)/(p-1)). The c correction in (3) has only powers of 2 in its denominators. When n is odd this already proves the formula.

## 6. The 2-primary case

Suppose n is even. By the same valuation argument with p=2, v_2(r_j(n))=-j for every j>=1. The c term starts at degree d, so the coefficient at degree d-1 forces 2^(d-1) to divide lambda.

Write lambda=2^(d-1) L0, and a_j=2^j r_j(n), a 2-adic integer. For j=d,...,2d-2, integrality at 2 of the coefficient of (3) is exactly the congruence

c = (-1)^(j-d+1) L0 a_j mod 2^(j-d+1).                    (4)

The lower degrees are already integral. The congruences are compatible: write n=2h and substitute y=2z. Directly from the geometric series,

B_n(2z)=(1+z) B_h(4z(1+z)),

so (1+z) sum_{j>=0} a_j z^j = R_h(4z(1+z)). The coefficient of z^k on the right is a sum of terms with powers j>=ceil(k/2) of 4z(1+z); by v_2(r_j(h))>=-j each term has valuation at least j. Hence

v_2(a_k+a_(k-1)) >= ceil(k/2).

For consecutive congruences in (4), d<=j<=2d-3, their right sides differ up to sign by L0(a_(j+1)+a_j). Its valuation is at least ceil((j+1)/2)>=j-d+1, the exponent of the smaller modulus. Thus one may choose the integer c representing the last congruence modulo 2^(d-1); it automatically satisfies all earlier ones. This includes d=2, when there is just one congruence.

Together with the odd-prime factors, this makes every required coefficient integral at every prime and hence integral over Z. Equations (1)–(3) construct the signed array. Conversely every required prime exponent was necessary. QED.

## 7. Simpler explicit index-one construction

When gcd(n,(2d-1)!)=1 and d>=2, n is odd. The valuation bound above shows that r_j(n) is integral for 1<=j<=2d-1 (a new prime denominator could first occur at an even index p-1>=2d). Consequently D is divisible in R by y^(2d), by the coefficient criterion with one more degree.

Let Delta=g+g^-1-2=y^2 g^-1. For each k<=d choose H_k in R with Delta^k H_k=D. The inverse involution fixes D and Delta, so H_k-H_k^* is killed by Delta^k and is a multiple of U. Its augmentation is zero, so it is zero: H_k is symmetric. Embed H_k along one anchor coordinate in any k-element coordinate set J and multiply by the k coordinate Laplacians Delta_i=g_i+g_i^-1-2. This array has projection D for every signed normal nonzero on J, and zero otherwise. The inclusion-exclusion in Section 2 yields F of index one.

The accompanying Python verifier constructs these arrays directly and checks every signed normal and residue. For (n,d)=(7,3) it obtains a 79-support signed array with L1 mass 193 and weights in [-5,7]. For (49,3) it obtains 625 support points and weights in [-31055,27641]. Additional examples (11,4), (13,5), (35,2) passed. These are signed arrays, NOT placements.

## 8. Consequences and remaining work

- The exact column-lattice obstruction is independent of prime exponents; for n=3 or n=2 it agrees with the forced constant array by all projective directions. For n=5,d=3 the index is 5, for n=7,d=3 the index is 1, for n=14,d=3 it is 4.
- The known necessary full-placement condition gcd(n,(2d-1)!)=1 follows from the index formula; the previously known Bernoulli/moment proof supplies independent context. The new sufficiency is only for signed integer weights.
- Every sufficiently large multiple of L(n,d) admits a nonnegative integer array of uniform index: take a signed array of index L, use finitely many residue classes of multiples of L modulo n^(d-1), and add enough copies of the everywhere-one array of index n^(d-1). The latter index is itself a multiple of L. This eventual-index observation does not establish index one.
- Linear integer congruences alone cannot rule out n=7,49,77 at d=3. A proof of Nudelman's stronger conjecture must exploit nonnegativity or additional structure. Conversely a positive resolution in the gap may use signed trades as an ingredient in absorption, but usable absorbers and an actual matching remain separate proof obligations.
- Pairwise subset-sum functions form a cyclic difference matrix with 2^d rows. General cyclic difference matrices can exceed the smallest prime divisor bound; this analogy does not settle the more restrictive additive-cube condition.

Evidence: exact rational coefficient regression through n=80,d=12 (869 cases), including removal of each prime factor of the predicted minimum index; explicit signed witness checks in five examples. Reproduction: ../sims/signed_projection_index_agent3.py. The argument is analytic for all n,d; no Lean check or independent review yet. Targeted searches on 30 Nov 2026 for Nudelman hyperplane queens, signed integer lattice and congruence obstructions retrieved Nudelman (1995), Gómez et al. (2004) and the 2026 preprint, but no matching signed-lattice index theorem. This is scoped provisional novelty only.
