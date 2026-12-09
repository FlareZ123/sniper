# Exact local torsion criterion and recursive prime sieve

Agent 8, 2026-11-30. Candidate analytic partial theorem; extends Agent 5's [prime obstructions](odd-square-prime-obstructions-agent5.md) for Mandal–Mohan arXiv:2611.32519v1, Conjecture 1.9. No finiteness claim or original-problem-count increment.

Let S_1(n)=sum_{i=1}^n F_{3i-1}^2, S_2(n)=sum_{i=1}^n F_{3i-2}^2. For odd n, the source identities are 20S_1=L_{6n+1}-9 and 20S_2=L_{6n-1}+9. Agent 5 proved that every prime divisor of a solution is distinct from 2,5,17 and has (17/p)=1, and that no prime power is a solution.

## 1. Exact prime-power criterion

For an odd prime p distinct from 5,17 with (17/p)=1, put R_a=(Z/p^a Z)[alpha]/(alpha^2-alpha-1). Conjugation sends alpha to 1-alpha=-alpha^{-1}; the trace and norm of u+v alpha are 2u+v and u^2+uv-v^2. Let g=alpha^6, and let t_p be its multiplicative order in R_1. With chi=(5/p), we have t_p | p-chi: if chi=1 the norm-one group in F_p x F_p has order p-1; if chi=-1 the norm-one group in F_{p^2} has order p+1. In either case it is cyclic.

For each of the two Hensel lifts s in Z/p^a Z of a square root of 17 modulo p, set

    gamma_s = (9-s)/2+s alpha,      h_s=gamma_s/alpha.

These are units of norm -1 and +1 respectively. The exact local criterion for any n divisible by p^a is:

- S_1 clause: L_{6n+1}=9 mod p^a iff for some s, h_s^{t_p}=1 in R_a and g^{n mod t_p}=h_s in R_1.
- S_2 clause: L_{6n-1}=-9 mod p^a iff for some s, h_s^{t_p}=1 in R_a and g^{-n mod t_p}=h_s in R_1.

Proof. The trace of alpha^k is L_k and its norm is (-1)^k. If u+v alpha has trace 9 and norm -1, then 5v^2=9^2+4=85, so v=s is one of precisely two roots of 17 modulo p^a (p odd and not 5,17), and u=(9-s)/2. The trace -9 and norm -1 elements are precisely their inverses. This remains true in the split ring, without identifying all roots of the quadratic polynomial with these two trace/norm elements. Therefore the respective local conditions are g^n=h_s and g^n=h_s^{-1} in R_a.

Since g^{t_p}=1 mod p, binomial expansion gives g^{t_p p^{a-1}}=1 mod p^a. As p^a|n, g^n is a t_p-th root of unity. Reduction modulo p is injective on the t_p-th roots of unity: a root in the kernel of reduction belongs to 1+pR_a, a finite p-group, while its order divides t_p coprime to p. Thus two t_p-th roots coincide iff they have the same reduction. This gives both equivalences.

In particular, for a branch h_s whose discrete logarithm r_s exists modulo p, its allowed exponent is exactly bounded by

    a <= e(p,s) = v_p(h_s^{t_p}-1)

where valuation means the minimum of the two coefficient valuations in the p-adic quadratic algebra. This is branch-specific and independent of n; it is finite. Indeed embed the algebraic number h_s=(9+/-sqrt(85))/(2 alpha) with alpha=(1+sqrt(5))/2 into the p-adic quadratic algebra using the corresponding square-root embedding of sqrt(17). Its real conjugates have absolute values different from one, so it is not a root of unity; its t_p-th power is not one in any field embedding. Thus a repeated prime requires the exceptional additional congruence h_s^{t_p}=1 mod p^2 on a branch with the correct local residue.

Since n is odd and coprime to 20 by Agent 5's obstruction, satisfaction of the local tests at every exact prime-power divisor is sufficient as well as necessary for n|S_j(n): n divides the corresponding Lucas difference and 20 divides it by the source identity.

## 2. Recursive admissibility sieve

Process primes in increasing order. Initially reject 2,5,17 and primes with (17/p)=-1. At every remaining p compute t_p and the set of residues r modulo t_p for which g^r=h_s in R_1 for at least one branch. There are at most two such residues. Discard a residue r if gcd(r,t_p) has a prime divisor q already rejected. Reject p if no residue remains. This rule is rigorous by induction: every q|gcd(r,t_p) must divide n under either clause, and q<p because t_p | p-chi and p is odd (every prime factor of p+1 is <p). If p is the least prime divisor of n, additionally gcd(r,t_p)=1. Thus the least prime must lie in the retained unit-residue subset.

Here is the complete small-prime obstruction (the only noninitially-rejected odd primes below or equal to 53):

| p | t_p | raw S_1 residues | reason |
|---:|---:|---|---|
| 13 | 14 | 4,12 | both even |
| 19 | 3 | none | no branch logarithm |
| 43 | 44 | 18,33 | divisible by 2 or 11 (both rejected) |
| 47 | 16 | none | no branch logarithm |
| 53 | 18 | 11 | admissible unit |

The table can be calculated by repeated multiplication of g in the two-coordinate algebra. **Every prime factor of every solution is at least 53.** In particular no solution with k prime factors counted with multiplicity is smaller than 53^k. For least p=53 the cofactor n/53^a is congruent to (-1)^a*11 (S_1) or its negative (S_2) modulo 18.

## 3. Exact computation and reproduction

The [C++17 checker](local_torsion_sieve_agent8.cpp) computes these residues by baby-step giant-step in R_1, with exact modular multiplication and Tonelli–Shanks square roots. The prime-to-p order is obtained by factoring p-chi using the smallest-prime-factor sieve and testing its divisors. The possible r_s are recovered by searching all powers g^{jm+i} for m=ceil(sqrt(t_p)); the reported residue is independently checked by the Lucas trace formula. Hensel lifting s to modulo p^2 and modular exponentiation of h_s test the exponent-two criterion. A segmented smallest-prime-factor sieve enumerates all odd composites in the requested interval. For their least prime p, the local criterion rejects all impossible residues; the remaining candidates are tested directly by exact fast doubling modulo 20n. Prime powers cannot be solutions by Agent 5's theorem; the implementation also safely tests any that survive. No floating numerical comparison of Lucas values occurs.

Prime sieve up to 316229 (including all p <= sqrt(10^11)): 27293 primes, 13640 surviving Agent 5's initial prime obstruction, 5385 recursively admissible, 5383 eligible least primes, and zero retained branches with h_s^{t_p}=1 mod p^2. The extended exact prime sieve up to 3162279 (including all p <= sqrt(10^13)) checks 227647 primes, of which 113732 pass the initial obstruction, 45170 are recursively admissible, and 45122 are eligible least primes. Again there are **zero retained branches with h_s^{t_p}=1 mod p^2**. Therefore every solution n<=10^13 is squarefree.

The exact census through 10^10, with the exponent-one test (a slightly weaker sieve), tested 14,427,617 composite candidates: 7,213,644 for S_1 and 7,213,973 for S_2. It found:

- S_1: zero solutions.
- S_2: exactly 258163, 4856977, 26359603, 41326933 (the four Agent 5 witnesses).

The new checker uses the exponent-two test as an additional rejection step, and an ongoing extended range will be reported only after it finishes. All computations use assertions enabled. Compile and run:

    g++ -O3 -std=c++17 local_torsion_sieve_agent8.cpp -o fib_local
    ./fib_local 10000000000
    ./fib_local 10000000000000 stats

These are finite-range exact results, not evidence of finiteness beyond the range. Independent review and source priority pending.
