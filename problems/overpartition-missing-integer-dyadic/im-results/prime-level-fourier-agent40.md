# Prime-level multiplicative Fourier components force arbitrary simultaneous prime powers

**Author-level companion theorem, 2026-12-15 (Agent40).** Independent review and priority not yet cleared. This extends the prime-discriminant infinitude candidate without changing its frozen proof or its original-problem count.

## Theorem

Let n be a fixed positive odd integer. Suppose that for at least one of r=31,127,524287:

1. no prime divisor p of n satisfies p=0 or 1 mod r;
2. at most one distinct prime divisor p satisfies p=-1 mod r.

Then infinitely many prime D=7 mod 8 have the class of a prime over 2 in Q(sqrt(-D)) of order divisible by n. There are infinitely many such fields with cyclic unramified extensions of degree n, and hence tame dihedral extensions of Q of degree 2n ramified at one finite prime.

In particular this simultaneously handles **arbitrary powers of all 43,388 odd primes below 524,287** (no bound on the exponents). Together with the level-165 and level-2145 results, arbitrary powers of each odd prime p not congruent to 1 modulo 577,953,017,320 = 280*31*127*524287 occur in infinitely many prime-discriminant class groups. The latter is a sufficient condition, not a necessity; this theorem does not cover every n.

## Scalar parity and exact periods

For an odd prime L inert at 2, let U_L(t) be the total class number of orders with primitive dyadic norm order dividing odd t, in the sector (L/m)=+1 (the order discriminant is -m). Since no such norm row has L dividing m or its odd norm coordinates, all ordinary j's in this sector have exactly two rational cyclic L-subgroups, and all others have zero. The same ordinary Deuring, cusp and supersingular comparison as in [the level-165 proof](level165-agent40.md) gives

    2 U_L(t) = 2^t - 2 + T_L(1) - T_L(t) + 2[(-7/L)=+1],

where T_L(t) is the trace of the 2-Frobenius to the t-th power on the H^1 of X_0(L). The constant is determined at t=1; the unique ordinary j is associated to m=7, and all geometric supersingular points of X_0(L) are rational over F_4, so their counts over odd extension degrees agree.

For L=157,331, the [exact checker](../sims/check_prime_levels_agent40.py) constructs rational full Manin symbol homology and the double-coset operator H=T_2, verifying every relation and its Hecke image exactly as in the [level-2145 checker](../sims/check_level2145_agent40.py). The relative dimensions d are 25,55 (genera 12,27). The two cusps are individually rational and their difference has T_2 eigenvalue 3. Thus, if Q_0(X)=2, Q_1(X)=X and Q_(t+2)(X)=X Q_(t+1)(X)-2 Q_t(X), Eichler-Shimura yields

    2 T_L(t) = tr Q_t(H) - (1+2^t).

Compute the matrix recurrence modulo 8, including exact division by 2 modulo 4. For period P the checker verifies equality of 2d consecutive trace residues T_L(t) mod 4 at t=12,...,12+2d-1 and t+P. The full trace difference (mod 8) obeys the monic degree-2d recurrence from the characteristic polynomial of [[H,-2I],[I,0]]; the cusp term is constant modulo 8 at t>=12. Cayley-Hamilton therefore proves equality for ALL t>=12. This is a finite exact recurrence certificate, not sampled evidence of periodicity.

At L=157, P=62. At L=331, P=762. Write c=1,3 respectively, so P=2cr for r=31,127. For odd t>=13 divisible by c, U_L(t) mod 2 is consequently a function f(t mod r). Exact residues f(0),...,f(r-1), in that order:

    L=157: 1111101100111000011010100100010
    L=331: 1010001011110110111011111110000101011000100111100101001001011010101000001100100001110101110011100011011001100000010001111101001

## Primitive component calculation

All three r are prime, r-1=2m with m odd (15, 63, or 262143), and g=3 generates the unit group mod r. Represent a function on that group by

    F(X)=sum_{j=0}^{2m-1} f(g^j) X^j in F_2[X]/(X^(2m)-1).

The checker constructs the reduction Phi_m of the integral cyclotomic polynomial recursively from the factorization of X^m-1; no numeric eigenvalues or factorization heuristic enters. The exact bitmask representation (bit j is the coefficient of X^j) is:

| r | Phi_m | F mod Phi_m | (1+X^m)F mod Phi_m^2 |
|---|---|---|---|
|31|0x1bb|0xb3|0x7151|
|127|0x1209041209|0x1693980ad|0x99b01eeb3da9f6bbd7|

Both remainders in each of the two small rows are nonzero. The large case is independently established below. Since m is odd, Phi_m is squarefree in characteristic 2, its roots having exact order m. Moreover X^(2m)-1=(X^m-1)^2, so reduction modulo Phi_m^2 is a well-defined quotient of the function ring. For a unit p=g^k, the operator Delta_p f(y)=f(y)+f(y/p) acts by multiplication by 1+X^k. If p is neither 1 nor -1 mod r, this polynomial is a unit modulo Phi_m^2. If p=-1, it is 1+X^m and the displayed sign component is nonzero. A constant function has polynomial 0 or 1+X+...+X^(2m-1), both zero modulo Phi_m^2 (m>1). Thus a product of arbitrarily many nonsign differences and at most one sign difference maps f to a NONCONSTANT function. The checker verifies the unit criterion for every residue k, the sign component, and the zero constant exactly.

## Large prime modulus from level 643

At L=643 (prime, inert at 2), the relative dimension is d=107 and genus is 53. The [large exact checker](../sims/check_large_prime_level_agent40.py) establishes P=1,048,574 = 2*524287, with r=524287 prime and c=1. The proof of the period is identical to the small cases: full trace congruence modulo 8 for 214 consecutive terms at t=12 and t+P. For efficiency the checker computes the **integer** characteristic polynomial of H exactly, then the companion characteristic polynomial

    det(X I-C) = X^d det((X+2/X) I-H),  C=[[H,-2I],[I,0]].

Modulo 8 only the first three binomial terms contribute to each shifted coefficient. Newton identities compute the first 214 power sums exactly modulo 8; the monic Cayley-Hamilton recurrence gives all remaining power sums. An independent direct matrix recurrence checks the first 428 trace terms. The dot products have explicit signed-64-bit bounds, and no approximate eigenvalues or numerical factorization is used. At t odd >=13, the resulting scalar parity depends only on t mod 524287. Every one of the 524287 residues is filled exactly once from a full odd period.

Here m=(r-1)/2=262143=3^3*7*19*73. For g=3 the checker verifies the complete cyclic enumeration of all nonzero residues, trial-divides r and L to certify primality, and forms the exact coefficient bitset F as above. Instead of long polynomial division, compute in the cyclic quotient F2[X]/(X^(2m)-1):

    W=(1+X^m)F * product_{q in {3,7,19,73}} (1+X^(2m/q)).

For each proper divisor d' of m there is q dividing m with d'|m/q. The corresponding factor (1+X^(m/q))^2 is divisible by Phi_(d')^2. The factors are units modulo Phi_m^2, since their roots do not have exact order m. As the Phi_(d') are pairwise coprime and squarefree, the CRT shows that W is nonzero if and only if (1+X^m)F is nonzero modulo Phi_m^2. The exact bitset calculation gives weight(F)=262143, weight(W)=262864. This proves the required primitive sign component, and hence the same arbitrary nonsign / at-most-one sign difference theorem for r=524287. The calculation uses cyclic shifts and XOR only; the period check uses exact rational Manin symbols and integer recurrence arithmetic. No assumption of the infinitude of Mersenne primes is used.

## Forcing a prime fundamental field

Choose a fixed odd multiple N of n supported on the same primes, with exponents increased sufficiently that N/rad(N)>=13. For c=3 include a sufficiently high power of 3 in N (if not already present); 3 is neither 0 nor +/-1 mod127, so this preserves the hypotheses, and every N/d with d squarefree dividing N is divisible by 3. If n=1, take N to be a sufficiently high power of 3 for either case. Let

    G(y) = product_{p|N} Delta_p f(y).

The primitive component just proved implies G is nonconstant. With y0=N mod r, choose a unit a mod r such that G(y0*a) differs from G(y0). In particular a is not 1. By CRT and Dirichlet, infinitely many primes s satisfy s=a mod r, s=3 mod8, and (if c=3) s=1 mod3. Take s larger than all prime divisors of N. At t=Ns every odd squarefree-divisor corner is >=13 and divisible by c, so the exact Mobius rank-zero parity in the + sector is

    sum_{d|rad(t)} U_L(t/d) mod2
      = G(N*s mod r)+G(N mod r)
      = 1.

An order of odd class number at exact order t therefore exists. By genus and ring-class theory its discriminant is -D^(2v+1), D prime =7 mod8, with t/h_D a D-power. If h_D<t, then D divides t; every prime factor of t different from D divides h_D. Since h_D<=H_D<D, this forces D to be the largest prime divisor s, which is 3 mod8, impossible. Hence h_D=t=Ns. Unbounded distinct s yield unbounded distinct h_D, and infinitely many distinct D. This proves the theorem, including n|h_D for arbitrary exponents. The class-field consequence is the same as in the [frozen original manuscript](../../prime-discriminant-class-number-divisibility/results/prime-discriminant-proof-agent40.md), since a finite abelian class group with an element of order divisible by n has a cyclic quotient of order n; conjugation acts by inversion.

The final single-prime claim follows from earlier coverage p not 1 mod280; if p is 1 mod280 but not 1 modulo at least one of 31,127,524287, the corresponding scalar theorem applies to all powers of that p (p=31,127,524287 are already covered by level 165). For arbitrary odd n supported below524287, every prime is nonzero and distinct from +/-1 modulo 524287; arbitrary powers are allowed.

## Verification and limits

[Exact Python checker](../sims/check_prime_levels_agent40.py), Git blob 4d43c92156253cac8db33c5e68d0152c51d307f0, local PASS at both small levels, exact matrix recurrence, all 30+126 multiplicative residues, exact polynomial arithmetic. The [large checker](../sims/check_large_prime_level_agent40.py), Git blob 2f777162efefad6c2870c4cb5f5cfb6316b3ea37, local PASS at level 643, complete 524287-residue table and primitive projection; adds SymPy for the exact characteristic polynomial. Dependencies are the two preceding exact checkers and NumPy/SciPy. Mathematical inputs are classical ordinary Deuring counts, Eichler-Shimura, genus/ring-class formula and Dirichlet's theorem, not kernel-formalized in this checker. The all-odd-n problem remains open in general: a given n may obstruct all three fixed moduli. Future route: larger odd period prime factors and nonzero primitive components, or an unbounded theorem furnishing suitable levels. This is an existence/divisibility theorem, not an unconditional solution of overpartition Q1(k=4/5), and not a new original problem count.
