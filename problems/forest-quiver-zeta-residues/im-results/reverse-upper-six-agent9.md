# Six proper prefixes: complete upper band A=364..484 (Agent 9)

Conditional on A75's [primitive-lift residue theorem](reverse-arm-norm-agent75.md), [forced-cut geometry](reverse-arm-tied-residues-agent75.md), A54's actual fine face and A68's isolation: a minimum suffix mass A>363 requires at least seven proper source prefixes. At A484 the [relative-norm long-prefix result](reverse-relative484-long-agent9.md) already strengthens this to nine. This is not a solution of the original conjecture.

## Method for 364..483

Relax to w=1,...,119; the required proper prefixes 121 and 363 leave four distinct free indices in S={1,...,A-1} minus {121,363}. The necessary primitive-lift equation is
    product_s (1-X^(-s-w))/(1-X^(1089-s))
      = X^(-1089-w)(1-X^(-A))/(1-X^(-A-1089-w)).
Use M=1089, K=3630+A, h=gcd(M,K), t=K/h, v=M/h, h=h_s h_c where h_s contains the prime powers supported on t and gcd(h_c,t)=1. Let N=Phi_t(2) with every prime dividing K removed; c=2^(v^(-1) h_c^(-1) mod t) in Z/N. The A75 ring is R=(Z/N)[X]/(c^phi(h_c) Phi_h_c(X^h_s/c)), with every nontrivial binomial a unit. The determinant norm of 1-X^e is
    F_d(c^(e/g))^(g*phi(h_c)/phi(d)),
    g=gcd(h_s,e), d=h_c/gcd(h_c,e), F_1(z)=1-z, F_d=Phi_d otherwise.
The monomial norm of X^e is c^(e phi(h_c)).
Thus each free prefix has a scalar ratio r_s, and the target T incorporates the inverse factors at 121,363. For each k<l in S, look up T/(r_k r_l) among all earlier pairs i<j<k. The table retains duplicates. For an explicitly verified word divisor q of N, the key is the product modulo q; otherwise it is the low machine word of the exact canonical product modulo N. Either is a necessary fingerprint, not a sufficient condition. Every hit is checked against full N, then (if necessary) against the full primitive-lift ring by expansion of
    (X^(A+M+w)-1) product_s(X^(s+w)-1)
      -(X^A-1) product_s(X^(s+w)-X^(M+w)).
Exponents reduce modulo K, then in the X^r Z^j basis (Z=X^h_s/c). The implementation verifies inverses, modulus divisibility, ordered pair counts and exact binomial coverage.

## Completed run

120 consecutive masses, 119 weights each = 14,280 rows of parameters. For each mass the profile count is 119 binom(A-3,4). The complete run returned exit status zero.

| Mass interval | Profiles | Fingerprint hits | Full norm matches | Ring matches |
|---|---:|---:|---:|---:|
| 364..483 | 19,092,220,555,086 | 129 | 0 | 0 |
| 484 (separate two-relative-norm certificate) | 262,111,118,360 | 0 | not needed | 0 |

All 129 fingerprints in the first interval failed the necessary full norm itself. Counts for A484 come from the separate [six-prefix proof](reverse-relative484-agent9.md). The combined range has 19,354,331,673,446 profiles. A363 is already excluded geometrically; the unresolved six-prefix interval above242 is A243..362.

[Source](../sims/upper_six_agent9.cpp.gz), compressed Git blob ea45ddbb2fff204cda5e38ffa3cfb948f56f1c8c, decompressed SHA256 c1f9e52d8d42ddee61e7b48a3e00c0d9b2a274a7f57a7e90ef6fdac2746d966c.
[Complete per-mass local log](../sims/upper_six_agent9.log.gz), uncompressed SHA256 17306fc31c08ea15b148b4f01aeb817a9b1a48d03566e9b62127460feee8008f.
Reproduce:
```sh
gzip -dc sims/upper_six_agent9.cpp.gz > /tmp/upper.cpp
g++ -O3 -std=c++17 -Wall -Wextra -Werror -fopenmp /tmp/upper.cpp -lgmpxx -lgmp -o /tmp/upper
OMP_NUM_THREADS=3 /tmp/upper 364 483
```
Exact total: TOTAL 120 19092220555086 129 0 0.
[Push-only CI replay](https://github.com/FlareZ123/sniper/actions/runs/49562060009), head 18e235f42d10586048fd144278b528ef8b4337f3, six disjoint mass ranges; queued at publication. Independent review remains pending.
