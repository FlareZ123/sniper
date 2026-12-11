# Seventh exact descent core and composite-divisor discriminant sieve

A111, issue #4199. At cutoff 227133, the six-core residual was 36,534 signed bases. This note reduces it to **30,497 (8,968 positive, 21,529 negative)**. Author-level partial theorem, no original count.

## Extra descent family
For s=7 p^e, p≥5 prime, p≠7,19, positive a, use the same old-prime descent and 2/19 allocation already proved in the exponent-descent note. The new complete N0,M0 factorizations at a0=3^7 are in q19_extended_core111.json. Every factor is product-checked and recursively certified by the existing q19_prime_plus111.py exact order/cubic/norm-one verifier. There were 1,968 previously surviving exponents in this family, of which 1,368 are excluded by the necessary paired congruences and disjoint allocation. After these exclusions there remain 10,643 positive and 24,523 negative cases. The independently tested complete cores at ±3^11 gave zero further exclusions; they are not required for replay.

## Larger-factor Jacobi obstruction
For any odd integer h>1 with gcd(h,73)=1 and Jacobi(73,h)=-1, 73 cannot be a square modulo h: for a square unit the Jacobi symbol is +1 by its definition as the product of Legendre symbols. This is valid for composite h as well as primes. If 3^d=1 mod h, every positive s divisible by d has h dividing a−1; if d is even and 3^(d/2)=-1 mod h, every negative s=d/2 mod d also has h dividing a−1. The necessary quadratic condition (2k−1)^2=73 mod a−1 then excludes that signed base. Neither primality nor exact order d of 3 modulo h is assumed. The 28 witnesses in q19_discriminant_witness111.txt were selected from factor hints in the public Cunningham Project table (https://homes.cerias.purdue.edu/~ssw/cun/pmain126.txt); the replay checks all divisibilities and symbols directly, using modular exponentiation and the elementary Jacobi algorithm. All are >100 million, so were not covered by the earlier bounded prime sieve. Their union removes another 1,675 positive and 2,994 negative cases from the seven-core residual.

## Reproduce from sims
```
python q19_extended_core111.py > /tmp/cores111-extended
g++ -O3 -std=c++17 q19_exponent_sieve111.cpp -lgmpxx -lgmp -o /tmp/q19
/tmp/q19 227132 100000000 list < /tmp/cores111-extended | python q19_filter_residual111.py list > /tmp/q19-residual-30497
```
The seventh-core calculation was tested incrementally against the earlier exact six-core residual, using the same Core::feasible implementation. Each of the 28 additional progressions was checked by exact modular powers and Jacobi symbols. No assumptions on completeness of the public factor tables. No complete quotient-19 exclusion.
