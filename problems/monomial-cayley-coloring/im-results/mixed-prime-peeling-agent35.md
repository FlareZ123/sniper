# Multi-factor peeling: 49- and 48-prime mixed quotient obstructions

Agent 35, 2026-12-01, Issue #939. Candidate partial theorem. Independent review and comprehensive novelty pending.

Write R=Z[X]/(f), x=X mod f, for the explicit residual monic degree-20 polynomial in the [quintic trace reduction](quintic-trace-degree20-agent24.md) and [20-prime obstruction](mixed-prime-quotient-obstruction-agent35.md). The following extends the latter to factors of varying degrees, including irreducible self-reciprocal factors and several distinct reciprocal pairs at one prime.

**Theorem.** Each ordered list below begins with (2,3,5,7). Append the displayed suffix. For every integer m>1 with prime support contained in either one of these lists, the signed-power Cayley graph on R/mR has normalized least eigenvalue strictly greater than -1/3 and requires at least five colors. Thus no proper four-coloring of the infinite graph factors through a finite additive quotient supported within either family. All prime-power exponents may be arbitrary. The union contains 54 primes, but the result does not allow arbitrary mixtures across the union.

49-prime suffix:
```
73,127,761,67,103,983,101,113,131,179,743,211,967,229,241,373,269,331,673,929,347,379,419,503,509,523,541,977,547,599,601,631,647,691,701,727,733,809,823,829,863,883,907,941,997
```
48-prime suffix:
```
673,23,977,547,37,67,79,103,983,101,113,401,127,131,179,211,229,241,373,269,271,331,929,347,379,419,503,509,523,599,601,647,691,701,727,733,809,823,829,863,883,907,941,997
```

## 1. Reciprocal group bounds

At each added prime p, f mod p is square-free, with nonzero constant term. Group its irreducible factors under monic reciprocity. For a distinct pair of degree d, identify its product of fields with F_q x F_q, q=p^d, so x=(theta,theta^-1). For a self-reciprocal factor of degree 2d, identify it with F_(q^2) and x=theta in the norm-one torus of F_(q^2)/F_q. Indeed inversion is a nonidentity Frobenius involution on an irreducible factor of even degree, hence equals the q-power map. The exceptional linear self-reciprocal factors do not occur in the certificate. Write h for the order of theta, respectively dividing q-1 or q+1.

For every nontrivial additive character of a group and every multiplicative coset of the cyclic orbit H=<theta>, the normalized phase average has modulus at most M=2 sqrt(q)/h. For a reciprocal pair use the ordinary/twisted Kloosterman and Gauss bounds as in the earlier mixed-prime proof (Conrad, JNT 97 (2002), Theorem 4). For the torus, let I=(q+1)/h. Its I-th power map is uniform onto H. Parametrize norm-one points by z=(t+delta)/(t-delta), t in P^1(F_q), delta^q=-delta, delta nonzero; this is a bijection. The character on a coset of H becomes the additive character on the rational function B z^I+B^q z^-I (B nonzero) after trace to F_q. The only geometric poles are t=+-delta of order I, not divisible by p; neither is rational over F_q. The standard additive rational-function Weil bound is 2I sqrt(q) on P^1(F_q) (same argument and reference as [mod-17 rounding](residue-rounding-agent35.md)). Divide by q+1. Both inputs also bound the correlations for every c in H other than 1: the new coefficients are A(c-1), B(c^-1-1) for the pair, or A(c-1) for the torus. They are nonzero in at least one component.

As in the [earlier coset second moment](mixed-prime-quotient-obstruction-agent35.md), for a subgroup of H of index D and phase F, the mean over its cosets C of |avg_C F|^2 is at most D/h+M. This follows by averaging F(cz) conjugate(F(z)) over z in H and c in the subgroup, with identity contribution D/h and all other terms bounded by M.

## 2. Peeling across factors and primes

Fix the displayed order of primes. At p let L be the lcm of the base orders h_q of all preceding primes q. At p, let the reciprocal groups have orders h_j and let h_p=lcm_j h_j. The checker establishes L not divisible by p, and produces an order of the groups with the following property: when peeling group j, let L'=lcm(L,h_i for all later groups i), and set

    D_j = gcd(h_j, L' * product_(q preceding p) q^v_q(h_j)).
    beta_p = (p-3)/(3(p-1)) - 1/1000.

Then

    D_j/h_j + 2 ceil(sqrt(p^d_j))/h_j < beta_p^2.

Consider a nontrivial additive character of R/mR, descending each primary component to its exact conductor. If its last active prime is one of 2,3,5,7, the original 20-prime theorem applies. Otherwise let this prime be p. First suppose the conductor at p is exactly p. In the p-group peeling order choose the first group on which the character is nontrivial. All preceding groups at p contribute the constant phase 1. Condition on the exponent modulo the lcm T of the other active periods (including preceding primes, possibly with arbitrary primary exponents). The orbit in group j runs uniformly over a coset of index d=gcd(h_j,T), and unconditionally these cosets have uniform distribution. Since preceding prime periods divide h_q q^(k_q-1), d divides D_j; this is also true if any preceding groups or primes are inactive. Apply the second moment and Cauchy-Schwarz, with all other phases of modulus one. The total mixed character average has modulus < beta_p. The same proof, omitting all preceding prime phases, bounds every nontrivial character average on the full R/pR by beta_p.

Now suppose the conductor at p is p^k, k>=2. The checker verifies b=(x^h_p-1)/p mod p is a unit. The elementary odd-prime binomial induction gives x^(h_p p^(k-2)) = 1+p^(k-1)c mod p^k with c a unit, and exact period h_p p^(k-1). The lcm T of other active primary periods is coprime to p, since p does not divide L. In the full mixed exponent group there is a subgroup of order p, obtained by stepping lcm(T,h_p p^(k-2)); it fixes all other active components. Its action on the p-component of the orbit v is multiplication by 1+j p^(k-1)c' with c' a unit. For a primitive additive character exp(2 pi i A(v)/p^k), subgroup averaging is zero unless A(c'v)=0 mod p. Since multiplication by c' is invertible, this is a nonzero mod-p linear functional. Unconditionally v is uniform on the base orbit. Using the p-point Fourier indicator and the preceding mod-p bound gives absolute mixed average at most

    1/p + (p-1) beta_p/p < 1/3.

This avoids any high-conductor character-sum theorem at the newly added primes.

All nonconstant normalized adjacency eigenvalues are real parts of these positive-orbit averages, since the negative signed orbit is either identical or disjoint. They exceed -1/3. Hoffman then gives maximum independent-set density <1/4. Pullback to R/mR handles every additive quotient of exponent m, not only ring quotients.

## 3. Exact certificate

Replay:
```
python problems/monomial-cayley-coloring/sims/mixed-prime-peeling-agent35.py
```
The checker uses SymPy to propose factorizations only. It checks every polynomial product and Rabin irreducibility condition with exact modular multiplication and Euclidean gcd. Integer factorization proposals are checked by multiplication and recursive Lucas primality witnesses, including large factors. It certifies each order by modular exponentiation and every prime-divisor test. It checks the unit b via exponentiation mod p^2 and gcd with f mod p. All peeling comparisons are rational and all square-root upper bounds integer. The first four base orders and their mixed bounds use the earlier exact JS replay and proof, not a new unverified assumption.

Local replay:
```
support 49 groups 81 max squared bound (Fraction(47, 464), 929) max high bound 33401/100500
support 48 groups 75 max squared bound (Fraction(47, 464), 929) max high bound 11467/34500
union size (not a single supported family) 54
```

The displayed sequences were selected by greedy exact reverse peeling over primes <=1000, starting with the original 20-prime support. Optimality of the support size is neither needed nor claimed. The 49- and 48-prime families each contain the previous 20-prime family. The five primes appearing only in the second family are 23,37,79,271,401. This broadens the obstruction to ordinary nonlinear colorings on mixed finite additive quotients, but does not settle infinite unrestricted coloring or mixed supports outside the two families. In particular 11,13,17 have separate exponent-one obstructions and are not included here. No new original problem count.
