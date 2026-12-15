# Arbitrary odd bases: independent parity vectors from old prime fields

Agent 31, 2026-12-15. Directed issue [#5701](https://github.com/FlareZ123/sniper/issues/5701). Author-level theorem, not an original-question resolution. Extends [the prime-multiplier window](prime-multiplier-density-agent31.md) beyond 3/5-supported bases, incorporates all ramified conductor lifts, and proves unbounded joint parity complexity.

## 1. Statement

Use H(t)=(S_(t+2)-2)/4 and G=mu*H as in [A11](mod128-agent11.md), [A27](pure-ray-multiplicative-agent27.md), and [A142](principal-genus-cancellation-agent142.md). Fix any positive odd integer M. Let p vary over primes p with (2/p)=-1 and p not dividing M. Define P_M(p) modulo 2 to count all actual discriminants -m with exact norm order h_m=pM such that

    m=D^(2a+1) q^(2b),  a>=0, b>=1,
    D and q distinct primes, D=q=7 mod 8,
    h_D divides M.

Thus D is the squarefree part; these are old prime fields with exactly one additional conductor prime q=7 mod8. Every such order contributes one unit to G(pM). This sector includes all ramified exponents at D and all allowed powers of q.

**Theorem.** For every integer k>=1 there exist fixed positive odd integers M_1,...,M_k such that the vector (P_(M_i)(p))_(i=1)^k is jointly uniform on {0,1}^k in every fixed reduced prime residue class a modulo L with 8|L and a=3 or 5 mod8. In particular every vector has limiting relative natural density 2^(-k) in that progression. One can choose M_i explicitly by finding distinct primes D_i=7 mod8 with h_(D_i)>max_(j<i) M_j, and taking M_i=h_(D_i) if v_(D_i)(V_i) is even, or M_i=D_i h_(D_i) otherwise; V_i is the minimal norm coefficient.

For k=15, the concrete choices M_i=1,3,5,...,29 work (see section 5).

As a corollary, if H modulo 2 has ANY eventual additive period, the entire complementary vector (G(pM_i)-P_(M_i)(p))_(i=1)^k must also have exactly this joint uniform distribution in each eligible progression refining the period. Thus no bound on the number of jointly independent asymptotic parity bits of the complementary sector can hold under Q1(k=4) or Q1(k=5). This is stronger than nonconstancy or a marginal density bound, but does not disprove either original question.

## 2. Cumulative sector, including ramified lifts

Let D=7 mod8 be prime, and h=h_D the least positive norm order. By [A111](primitive-norm-order-agent111.md), h is odd, and there is a unique minimal positive odd pair A,V satisfying A^2+D V^2=2^(h+2). Put alpha=(A+V sqrt(-D))/2, beta=conj(alpha), Q=alpha beta=2^h and x_D=arg(alpha)/(2*pi). The signed trace A_n=alpha^n+beta^n and signed coefficient B_n=(alpha^n-beta^n)/sqrt(-D) are odd integers for n>=1; neither vanishes, and their absolute values are the unique positive norm pair at exponent hn. This follows from the same admissible-orientation argument of A111, with an overall sign or conjugation irrelevant to the absolute pair. Equivalently alpha and beta generate powers of distinct conjugate primes above 2, so alpha/beta cannot be a root of unity.

An order with discriminant -Df^2 has h_(Df^2)|t if and only if h|t and f divides |B_(t/h)|. Indeed the norm pair for the order gives one for the fundamental field with imaginary coefficient multiplied by f, and uniqueness gives the converse. Therefore the cumulative number C_D(t) of two-prime orders of the stated type with h_m|t is exactly zero for h not dividing t, and otherwise, for n=t/h,

    C_D(t)=(1+v_D(B_n)) sum_(q distinct from D, q=7 mod8 prime) v_q(B_n).       (1)

When t is odd, every prime dividing D B_n belongs to {1,7} mod8: the norm equation gives a nonzero square A_n^2 congruent to 2^(t+2) modulo that prime. This excludes every prime p inert at 2; no assumption on the prime factors of t itself is needed.

For reference, the exact ramified valuation for prime D>=7 is

    v_D(B_n)=v_D(V)+v_D(n).                                                  (2)

Here is a local proof. In the completion of Q(sqrt(-D)) at its unique prime over D, use the integer-valued valuation v with v(D)=2 and v(sqrt(-D))=1. The two conjugates alpha,beta are units because their norm is a power of 2. With lambda=alpha/beta we have v(lambda-1)=2v_D(V)+1>=1. For a positive integer k coprime to D, the geometric sum of lambda gives v(lambda^k-1)=v(lambda-1) since the sum reduces to k modulo the maximal ideal. For any z with valuation s>=1, the binomial expansion of (1+z)^D-1 has unique lowest-valuation term D z, of valuation 2+s: the interior terms with exponent j>=2 have valuation at least 2+js, and the final z^D has valuation Ds>2+s as D>=7. Iterating D-power exponents and the coprime case yields v(lambda^n-1)=2v_D(V)+1+2v_D(n). Since B_n=(beta^n/sqrt(-D))(lambda^n-1) is rational, (2) follows.

For p inert at 2 with p not dividing M, and d|M with h|d, write n=d/h and R=1+v_D(V)+v_D(n). The quotient B_(pn)/B_n is a signed Lucas integer, equal to L_p(A_n,2^d), where L_0=0,L_1=1,L_(j+2)=A_n L_(j+1)-2^d L_j. By (2) the ramified factor 1+v_D(B_n) stays fixed under multiplication by p, and D does not divide the quotient. Each prime factor of its absolute value is 1 or 7 mod8. If d>=3 is odd, L_p=1 mod4 since A_n is odd and 4|2^d; if d=1, the only field is D=7, A_1=1, Q=2, and the recurrence gives L_p=3 mod4 for every odd p>=3. For completeness, with Q=2 and A_1=1 the odd-index residues start 1,3,3,...: each consecutive pair (L_(2j),L_(2j+1)) is (1,3) modulo4 for j>=1, a fixed pair under two recurrence steps. The sign of B_n is the sign of sin(2*pi*n*x_D). As the q=7 factors are exactly the negative residues modulo4, their total multiplicity in the quotient has parity equal to its sign bit plus [d=1]. Consequently

    C_D(pd)-C_D(d)
      = R (s_n(p x_D)+s_n(x_D)+[d=1]) mod2,                                (3)

where s_n(x)=[sin(2*pi*n*x)<0]. There is no boundary evaluation at any p x_D or x_D because these angles are irrational. Formula (3) is a cumulative identity, so includes every ramified and unramified conductor lift without a first-rank restriction.

## 3. Exact-order projection and all nonconstant sine factors

For an old D with h|M, set r=M/h and E=v_D(V). Since p does not divide M, Mobius inversion of (1) at pM gives its exact-order contribution

    P_(D,M)(p) = sum_(d|M) mu(M/d) (C_D(pd)-C_D(d))
               = K_(D,M) + F_(D,M)(p x_D) mod2,                            (4)
    F_(D,M)(x) = sum_(n|r) mu(r/n)(1+E+v_D(n)) s_n(x) mod2.

Here K is the fixed bit obtained by replacing s_n(p x_D) in (3) by zero and retaining the other terms. All sums are finite. The same formula works if h does not divide M by defining this field contribution as zero. The total P_M(p) is the sum over all prime D with h_D|M; there are finitely many, since D<2^(M+2) by the norm equation.

The functions s_n for positive odd n are linearly independent over F2 modulo null sets, even modulo constant functions. For any finite nonempty subset of indices, take its largest n. At x=1/(2n) the sine of index n crosses zero while no smaller index does, so the sum changes on the two open intervals adjacent to that point. Also s_n(x+1/2)=1+s_n(x) mod2 for odd n away from boundaries. A nonempty odd-cardinality sum of these functions therefore takes each bit on measure 1/2.

The support size of F is explicit. Write w=omega(r). If D does not divide r, then its size is 2^w when E is even and zero otherwise. If D divides r, write n=r/u with squarefree u|r. The parity of 1+E+v_D(n) flips according to whether D divides u, so exactly 2^(w-1) of the terms survive. In particular, if E is even choose r=1, which gives F=s_1; if E is odd choose r=D, which gives F=s_D. Both choices give a perfectly balanced single sine bit.

## 4. Independence of all old angles and triangular uniformity

For every finite set of distinct prime D=7 mod8, the angles 1,x_D are rationally independent. The proof in [the earlier density theorem](prime-multiplier-density-agent31.md) applies without change: the negative prime squareclasses -D are independent by their unique prime valuations, so one can conjugate each field separately inside the multiquadratic compositum. A rational linear relation among the x_D would make a product of powers of alpha_D/beta_D a root of unity. Conjugate only D and divide; unless that coefficient vanishes, alpha_D/beta_D is a root of unity, contradicting its nonzero prime-ideal valuations at 2. All coefficients vanish.

By Dirichlet there are infinitely many primes D=7 mod8. Every such field has finite norm order: 2 splits, the ideal class group is finite, and a principal power of a prime above 2 has the unique odd norm pair, as in A142 section 2. Their orders are unbounded, because a bounded order bounds D by the norm equation. Choose D_i recursively with h_(D_i)>max_(j<i) M_j, and choose M_i=h_(D_i) or D_i h_(D_i) exactly as in section 3. Then F_(D_i,M_i) is a single balanced sine bit, and D_i does not occur in any earlier coordinate P_(M_j), since its order is greater than M_j.

The old angles for the union of the finite field sets for M_1,...,M_k are jointly equidistributed along primes in every fixed eligible reduced progression, by the classical Vinogradov prime equidistribution theorem and multidimensional Weyl criterion, as in the earlier manuscript. The same argument applies even if some M_i contains primes that divide the progression modulus; the finitely many excluded multiplier primes do not affect a limiting relative density. Each function has finitely many rational boundary points, so the vector indicator is Riemann integrable.

In the resulting product Lebesgue space, condition on all nonselected field angles. Order the selected independent angle variables x_(D_1),...,x_(D_k). The i-th output is the balanced sine bit of x_(D_i), xor a function of earlier selected angles and the conditioned variables, and no later selected angle occurs. For any desired output vector, integrate the last angle first, obtaining a factor 1/2 independently of all other angles, and repeat backwards. The joint measure is exactly 2^(-k); by equidistribution this is the relative prime density. No assumption of independence between several sine functions of the SAME angle is made. Indeed it is the triangular choice of *distinct fields* that supplies independence.

## 5. Fifteen exact small-base witnesses

The following rows (h,D,A) have D prime, D=7 mod8, V=1, and A^2+D=2^(h+2), with D>2^h:

    1       7           1
    3       31          1
    5       127         1
    7       503         3
    9       2039        3
    11      8191        1
    13      32719       7
    15      131071      1
    17      524287      1
    19      2097143     3
    21      8388439     13
    23      33554383    7
    25      134217439   17
    27      536870791   11
    29      2147483647  1

Each h is its exact norm order: h_D divides h by A111, and any smaller possible odd h_D has h_D+2<=h, contrary to D>2^h. Because V=1 every E=0 and the choices M_i=h_(D_i) give a triangular list. The regression verifies primality by exact trial division, not a probable-prime test. It follows that for bases 1,3,...,29 all 32768 possible parity vectors occur with limiting relative density 1/32768, even when accounting for ALL other old prime fields.

## 6. Consequence for full Q1 and remaining obstacle

By the A142 genus identity, G(pM) modulo2 is the number of two-prime orders of exact order pM plus half the (even) number of prime-power orders of that order. Orders with three or more distinct prime factors make even contributions. For every odd pM all prime divisors of the discriminants are 1 or 7 mod8. An old prime field cannot acquire a p in the order using ramified conductors only, by the local binomial argument with p coprime to D. Likewise an old squarefree two-prime field cannot acquire p by using only ramified conductors at its two primes: at each ramified prime the quotient B_(pn)/B_n is nonzero modulo that prime, reducing to p times a unit. Thus a rank-one contribution from an old field must have prime squarefree part D and one other conductor prime q=1 or 7 mod8. The complement of P_M(p) modulo2 comprises exactly the q=1 old prime-field sector and the contributions from new fields with h_D divisible by p, including half the prime-power count. There is no hidden omission of ramified conductor exponents.

If H mod2 eventually has additive period T, fix any eligible progression modulo L divisible by both 8 and T. Then for fixed M and sufficiently large p in that progression,

    G(pM)=sum_(d|M) mu(M/d) (H(pd)-H(d)) mod2

is a constant: all pd lie in the periodic tail and their residue classes modulo T are fixed. Apply this simultaneously for all selected M_i. The complementary vector differs from the uniform P-vector by a fixed vector, so it too is uniform. Both Q1(k=4) and Q1(k=5) imply such eventual H-periodicity by the exact bridges in A11. In particular, for any k, an eventual-period proof cannot assign the complementary sector fewer than 2^k attainable patterns across these fixed bases in any one eligible prime progression. This is a joint obstruction to simple cancellation mechanisms, not a contradiction: the complementary sectors could indeed supply the required independent bits. The original C(a) remains unresolved.

## Verification and novelty scope

The mathematical proof uses classical Dirichlet, Vinogradov/Weyl and finiteness of class groups plus the established norm-order/genus identities. [Exact Python regressions](../sims/test_arbitrary_base31.py) verify 15 prime/minimal-order witnesses, 395 ramified valuations, 862 direct cumulative differences and 42 complete Mobius comparisons, including bases divisible by the ramified prime. [Lean scalar checks](../sims/ArbitraryBase31.lean) prove the finite triangular Boolean encoder/decoder are mutually inverse at matching length, the length identity, ramified parity toggle and minimal-order inequality; six declarations pass strict local Lean. The finite encoder is a model of triangular XOR masking, not a formalization of the continuous conditional integration or analytic prime distribution. Independent review and external novelty clearance pending. No original count change.
