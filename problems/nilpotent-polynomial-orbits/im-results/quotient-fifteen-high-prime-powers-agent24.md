# Complete exclusion of normalized quotient 15 for signed odd prime powers of exponent at least 12

**Theorem (author-level, exact computational proof).** With the normalization and previously established bounds of the [quotient-15 cutoff](quotient-fifteen-cutoff-agent24.md) and [signed power-three theorem](quotient-fifteen-power-three-agent24.md), no integer solution with k nonzero exists at a=±p^e for odd prime p and e≥12. The two even-base exceptions already classified are unchanged. This is not a solution of all quotient 15 or of the original Q3.

## Reduction and exact domain

Write q=a-1, B=1+aqk, C=ak-1 and R_j=(a^j-1)/q. Necessary conditions are B|R15, kC|R14, q|k²-k-14; c=0 is already excluded. The universal cutoff |a|<2^136 and small-base classification |a|<2^16 reduce the theorem to a finite domain. The prior theorem covers all p=3. Enumerate p from 3 to floor((2^136-1)^(1/12)), exactly prime, then e≥12 with 2^16≤p^e<2^136, and both signs. The first sieve uses (2k-1)^2=57 mod |q|: a divisor 9 or 361 is impossible, as is any odd divisor w with Jacobi(57,w)=-1. Exact cyclotomic factors of p^e-sign supply such w after removing 2,3,19. A second sieve tests all odd primes up to 100000 with Euler nonresidue witness. These integer operations are sufficient, not merely probable-prime screens.

| Complete domain e≥12 | Count |
|---|---:|
| Signed prime powers after prior small and large cutoff | 2634 |
| Cyclotomic Jacobi exclusions | 1218 |
| Ramified square exclusions | 784 |
| Small-prime nonresidue exclusions | 446 |
| Remaining p=3 cases (already excluded) | 22 |
| Residual signed bases | 164 |
| Additional explicit odd-divisor Jacobi exclusions | 46 |
| Pointwise lattice exclusions | 118 |

## Pointwise certificate

Use the exact partial-modulus lattice of the signed power-three proof; neither adjacent repunit needs factoring. For each of the 118 bases select a product Q0 of distinct odd primes dividing |q| to multiplicity one, different from 3 and 19; Q0=1 is allowed. The manifest records these factors, not any unproved primality assumptions. Recursive Lucas certificates (factor p-1 and exhibit a primitive order witness) certify every selected prime; sqrt_mod provides one square root, checked by exact squaring, and primality proves that its negative is the only other root. CRT enumerates all roots modulo Q0, represented as k=r+Q0 z. The residual Q1=|q|/Q0 quadratic condition stays in the lattice.

For x=|a|, y=|k|, prior results give y²+y+14≥4097|q|, y^27>x^16/2^16, and y>x for x≥2^80. With J=x|q|²-3|q|-1, the exact upper bound is
y³≤|R14|/((x-1)J|c|).
Use the old fourth-root lower bound for c, the new linear and three-halves lower bounds, or the new squared coefficient theorem (|c|>x² at x≥2^54), depending on the recorded grid. For truncated old grids retain every interval until the squared-bound upper is covered, for every residue branch. Integer roots of powers give contiguous disjoint inclusive height intervals. No interpolation or asymptotic estimate is used in acceptance.

For a height interval Y≤|k|≤X, put Z=ceil((X+|r|)/Q0). Form the triangular integral lattice in z as in the power-three proof. Its divisor is bounded below by
Q1^h (|aq|Y-1)^m Y^u (xY-1)^v / loss^max(u,v),
where loss is the |q|-supported part of |R14|; the coprime parts of R14 and R15 supply the distinct ideal factors. Every candidate short row is checked for integer lattice membership and strict scaled L1 norm below that exact lower bound, forcing its evaluation to vanish. The reduction oracles use numerical Gram-Schmidt (including a faster triangular initialization), but are untrusted: failure to find an acceptable row fails the run, never excludes a base. Modular common-root nonexistence or exact polynomial gcd and rational root isolation excludes the remaining integer roots. If Z≤1000 directly enumerate the inclusive integer z range and check the original equation. Both signs of k are included.

The completed run has 404 residue branches and **9808 exact interval exclusions**: 530 bounded enumerations, 8098 modular exclusions and 1180 exact polynomial-root exclusions. Max accepted lattice dimension 11. No terminal hits. All 164 non-three residual bases are accounted for. The e≥13 subdomain alone contains 1884 signed bases; 104 non-three residuals, 7466 intervals. All e≥12 branches now complete, including the final negative bases and positive 733^14.

## Reproduction

[Replay archive](../sims/highpower15_agent24.tar.xz), Git blob fafe893a06886c3894c89029cb43dc5f5f9f4d1d, SHA256 02a9bd8f7db4ffe3b02e74a8210e537d050065d3078714a0ce288e37f94aab6a. Extract it together with [partial15_p3_agent24.tar.gz](../sims/partial15_p3_agent24.tar.gz) into an empty working directory. With Python/SymPy, GNU factor and g++/GMP, compile the three untrusted reducers:
```sh
for src in lll15fast lll15float lll15medium; do
  g++ -O3 "$src.cpp" -lgmpxx -lgmp -o "$src"
done
python replay_hp15.py --sieve-only
python replay_hp15.py --jobs 4 --min-exp 12
```
The sieve-only run checks the complete manifest domain and all 164 residual identifiers. The full replay reconstructs exact rows rather than accepting the summarized counts; it may select different acceptable rows. A single residual case can be replayed with --case p e sign. Do not treat --sieve-only as full mathematical verification. The original 9808 interval run checked all strict norms and membership at runtime, with exact final coverage checks; the newly packaged replay was assembled from these routines and has not yet been rerun end-to-end after packaging. Independent mathematical review and full packaged replay requested. The prior Lean scalar declarations support the arithmetic bridge; the complete finite census is not kernel-formalized.

**Next target:** e=11 and smaller prime exponents; shrink the universal |a| cutoff or use more efficient symbolic obstructions. All p=3 and exponent≥12 odd prime-power bases are now settled for normalized t=15 at author level, but e≤11 at p≥5 and other non-prime-power bases still require work.
