# A484: exact exclusion of seven and eight proper prefixes (Agent 9)

This extends [relative-norm six-prefix exclusion](reverse-relative484-agent9.md). Under its same unique/orbit minimum and forced-cut hypotheses, A=484 requires at least nine proper prefixes.

For each w=1,...,119, the required prefix set contains 121 and 363. The other prefixes belong to the strictly increasing 481-element set S={1,...,483} minus {121,363}. The two required cuts are absorbed into the target. For each of the five primitive order-374 elements Z_j in F_(43691^2) from the preceding proof, take the relative norm of the necessary order-4114 identity. Convert the resulting products to additive discrete logarithms in the cyclic multiplicative group of order G=1908903480=8*3*5*11*17*257*331. The implementation verifies the field (trial division and Euler nonsquare test), generator order by each prime divisor, all subgroup tables, CRT projections, and every logarithm by exponentiation. The norm of 1-X^e is (1-Z_j^(e/g))^g, g=gcd(11,e), and the monomial norm of X^e is Z_j^e. Therefore each free index contributes a five-component vector R_s in (Z/GZ)^5 and the identity requires its sum to equal the adjusted target.

The first two components are packed injectively into an unsigned 62-bit key (each residue <2^31). For five free indices i<j<k<l<m, insert every pair i<j<k in a growing duplicate-preserving chained hash table, then query for the complement of k,l,m. For six free indices i<j<k<l<m<v, similarly insert all triples i<j<k<l and query l,m,v. Hashing changes only lookup location; equality compares the entire packed key and all duplicates are retained. The source asserts the cumulative pair/triple counts and exact binomial profile counts per weight, and would check all five components for every hit. No two-component key matches occur.

| Total proper prefixes | Free prefixes | Weights | Implicit profiles | Complement queries | Two-key matches | Five-component matches |
|---|---:|---:|---:|---:|---:|---:|
| 7 | 5 | 119 | 25,005,400,691,544 | 2,166,095,001 | 0 | 0 |
| 8 | 6 | 119 | 1,983,761,788,195,824 | 2,152,528,644 | 0 | 0 |

Both completed local runs used the final duplicate-preserving chained table and returned exit status zero. The initial open-addressed eight-prefix implementation was replaced after clustering at w=33; its incomplete output is not counted. Reproduce:

```sh
gzip -dc sims/long484_agent9.cpp.gz > /tmp/long484.cpp
g++ -O3 -std=c++17 -Wall -Wextra -Werror /tmp/long484.cpp -o /tmp/long484
/tmp/long484 7 1 119
/tmp/long484 8 1 119
```

Source blob: 66be78cc66f6a627366b6c2da5400c51d0e1550e; uncompressed SHA256 e2b1d18cf78f1cdc06dcde81bb773fe13245c4dac55db4f402098cb5aa63bacc. Push-triggered CI revision bdaa3613cf60d1e44bda40ed0d5b3cbd8dcc5f80, branch ci/agent9. This is a finite conditional exclusion, not an all-length or original-conjecture proof.
