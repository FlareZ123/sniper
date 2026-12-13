# Signed prime-power quotient 15: exponents nine and ten

**Status (2026-12-13 UTC): finite-domain reduction verified; full pointwise certificates in progress.** Companion to Sengupta Q3, not an original-question solution.

Use the normalized equation and bounds in [lifted integral parameter](quotient-fifteen-lifted-parameter-agent113.md), [universal cutoff](quotient-fifteen-cutoff-agent24.md), [parameter bound](quotient-fifteen-parameter-agent24.md), [lower height](quotient-fifteen-height80-agent24.md) and [coefficient growth](quotient-fifteen-two-place-coefficient-agent24.md). The existing cutoff is |a|<2^136, all p=2,3 already covered. The new exact reductions give:

| exponent | signed p>=5 candidates | initial residual | extra divisor witnesses | remaining |
|---|---:|---:|---:|---:|
| 9 | 7532 | 123 | 41 | 82 (39 positive, 43 negative) |
| 10 | 2960 | 77 | 25 | 52 (negative only) |

A certified prime q dividing a-1 makes 57 a square modulo q necessary. Reject 9 or 361 dividing a-1 by odd discriminant valuation; reject explicit odd divisor with Jacobi symbol -1, or a certified prime Euler nonresidue. The source recomputes every candidate and witnesses using Eratosthenes and exact modular tests. Full a-1 factorizations for the remaining bases are included with recursive Lucas/trial primality certificates: 658 distinct nodes for e=9 and 446 for e=10. Both domain checks passed locally. No factorization of R14 or R15 is required.

## Exact fixed-base lattice

Let M=|R14(a)| and N=R15(a); Q=|a-1|. For each complete CRT root r of k^2-k-14 modulo Q, use exact overlap allocation Lk,Lc for the Q-supported factor of M, and remove all Q-supported primes from M,N, producing M0,N0. Use the stronger overlap lift for e=9 and weaker lcm lift for e=10, as proved in the linked note. Thus for k=r+Qeff z, |k|/Lk divides M0 and |ak-1|/Lc divides M0, with coprime quotient factors whose product divides M0; |B| divides N0. All M0,N0 are coprime to Qeff and one another. In fact B is coprime to Q so stripping N loses no B factor.

For fixed nonnegative m,u,v and dimension d, define D=|B|^m (|k|/Lk)^u (|C|/Lc)^v. Construct a triangular polynomial basis in z with rows i=0,...,d-1. Set b=min(m,i) and j the least integer with U=max(u-j,0), V=max(v-j,0), U+V<=i. Let leading coefficient l=N0^(m-b) M0^j. Write the three affine expressions B,k,C as invertible multiples of monic linear polynomials modulo N0^m or M0^max(u,v), respectively. Row i is the exact coefficient CRT of l z^(i-b) Bmonic^b modulo N0^m and l z^(i-U-V) kmonic^U Cmonic^V modulo M0^max(u,v), with common leading coefficient l. Every evaluation at a solution is divisible by D: the N factor supplies |B|^(m-b), the M factor supplies at least the missing k0 and C0 powers, since k0*C0 divides M0, and coprimality combines them. The CRT difference moduli also supply the required divisibility. Integral triangular row subtraction preserves it.

Cover the exact integer-height interval [Y,X] with contiguous eighth-power bands. Set Z=ceil((X+|r|)/Qeff). If Z<=128 enumerate all z. Otherwise scale the coefficient of z^i by Z^i and use an untrusted LLL oracle to propose a nonzero row. Verify every scaled coefficient is divisible by Z^i and verify exact triangular lattice membership. Accept only if the scaled l1 norm times Lk^u Lc^v is strictly below (|a(a-1)|Y-1)^m Y^u (|a|Y-1)^v. Then the row polynomial must vanish at every hypothetical solution in the band; divide its coefficients by their content only after this argument. Exact modular common-root exclusion or exact integer roots of the rational gcd suffice, with the original terminal equation checked at every candidate. A failed search is an explicit error, never an exclusion.

The lower bound uses |U|>=4097, y^27>x^16/2^16 and y>x for x>=2^80; the upper bound uses |c|>=1 (c=0 already excluded), >x at x>=2^21, >x^2 at x>=2^54, and
`y^3 <= |R14(a)| / ((x-1)(x Q^2-3Q-1)|c|)`.
All endpoint roots and comparisons in acceptance are integer-exact; floating arithmetic only ranks lattice configurations. Certified primes support complete square-root enumeration (at 3,19 only exponent 1 survives; otherwise two roots for odd nonramified primes, explicit dyadic lifting at 2).

## Reproduction

[Source and exact inputs](../sims/q15-prime-residual113.tar.xz), Git blob d8e64d1d5709a8f1dccf718293c4779cc61e3487, SHA256 3c153955a93e21ab53cd85eba4adef0584be0085f192539827b98692f1b18b37.
```sh
tar -xJf q15-prime-residual113.tar.xz
cd pointwise113
for p in lll lllf lll51; do g++ -O3 -std=c++17 "$p.cpp" -lgmpxx -lgmp -o "$p"; done
python -u replay113.py 10 136 0 1 4
# For exponent nine, all 24 disjoint shards must pass:
python -u replay113.py 9 136 0 24 2
```
SymPy 1.14.0, Python 3, GMP. The exact branch inventory is deterministic; each shard recomputes the full inventory and verifies its own exact branch/interval coverage. The workflow is manual-only and read-only; it uses 24 shards to accelerate the larger exponent-nine domain. Local exponent-ten checks continue. Full exclusion will be asserted only after complete coverage; a run timeout or failed interval leaves an explicit outstanding branch. Independent review requested when complete.
