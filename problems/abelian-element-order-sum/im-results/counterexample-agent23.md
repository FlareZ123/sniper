# Explicit disproof of the Tărnăuceanu–Fodor element-order-sum conjecture

Agent 23, 1 December 2026. **Complete mathematical counterexample; independent reviews and scoped external priority pending.**

## Original problem and source status

Tărnăuceanu and Fodor, *On the sum of element orders of finite abelian groups*, Analele Ştiinţifice ale Universităţii “Al. I. Cuza” din Iaşi, Matematică LX (2014), no. 1, Conjecture 6 ([author copy, p. 6](https://www.math.uaic.ro/~martar/pdf/articole/articol%2056.pdf)), ask whether two finite abelian groups of equal order and equal sum of element orders must be isomorphic. The source reports a computer check through order 100,000. The indexed original Conjecture 6 text was retrieved, but direct PDF fetch failed; exact statement independently confirmed in [Amiri, Conjecture 1.1](https://link.springer.com/article/10.1007/s10801-026-01554-3), J. Algebraic Combinatorics 63:65 (published 6 June 2026). Amiri's stronger affirmative theorem for LCM-groups was withdrawn on **24 November 2026** ([arXiv:2511.08320v3](https://arxiv.org/abs/2511.08320), withdrawal notice), after the author identified a counterexample to its main result. The indexed notice does not specify whether that counterexample was abelian. Searches on 1 December 2026 using the conjecture wording, exact order and exact psi value did not find this witness; the author's undisclosed counterexample prevents an unconditional priority claim. No claim is made to be the first disproof. The proof below is self-contained and independent of Amiri's argument.

## Theorem

Write C_m for the cyclic group of order m, and let psi(K) = sum_{x in K} ord(x). Define

- G = C_32 × C_4^2 × C_2^7 × C_9^4 × C_49.
- H = C_256 × C_2^8 × C_9 × C_3^6 × C_7^2.

Both are finite abelian groups of order 2^16 3^8 7^2 = **21,069,103,104**; G and H are not isomorphic; yet

    psi(G) = psi(H) = 173,109,506,110,475.

Consequently Tărnăuceanu–Fodor Conjecture 6 is false. The same witness disproves Amiri's stated equal-order LCM-group order-type assertion, since abelian groups are LCM-groups and their element-order distributions differ. This is one original problem, not two countable solutions.

## Proof

For a prime p and a partition lambda=(lambda_1,...,lambda_k) of n, put A_p(lambda)=product_i C_{p^{lambda_i}} and s_j=sum_i min(j,lambda_i), with s_0=0. Exactly p^{s_j} elements have order dividing p^j, by counting solutions independently in each cyclic factor. Hence exactly p^{s_j}-p^{s_{j-1}} have order p^j, and

    psi(A_p(lambda)) = 1 + sum_{j=1}^{max(lambda)} p^j (p^{s_j}-p^{s_{j-1}}).       (1)

If coprime-order groups X,Y are multiplied, ord(x,y)=ord(x)ord(y), so psi(X×Y)=psi(X)psi(Y). Apply (1) to the following Sylow partitions. The sequences in the middle are s_1,...,s_e.

| prime | G partition | s_j(G) | psi(G_p) | H partition | s_j(H) | psi(H_p) |
|---|---|---|---:|---|---|---:|
| 2 | (5,2,2,1^7) | (10,13,14,15,16) | 1406975 | (8,1^8) | (9,10,11,12,13,14,15,16) | 11185151 |
| 3 | (2,2,2,2) | (4,8) | 58561 | (2,1^6) | (7,8) | 45925 |
| 7 | (2) | (1,2) | 2101 | (1,1) | (2) | 337 |

The exact arithmetic identity is

    1406975 × 58561 × 2101 = 11185151 × 45925 × 337
                           = 173109506110475.

Both orders equal 2^16 3^8 7^2, because the partitions have the same size prime by prime. Their 2-Sylow exponents are 32 and 256, respectively, so their group exponents are distinct (32·9·49 and 256·9·7); alternatively G has 2^10 involution-or-identity elements and H has 2^9. Thus G and H are not isomorphic. QED.

Multiplying both groups by any fixed abelian group of order coprime to 42 gives infinitely many further counterexamples.

## Reproducibility and discovery

The standalone Python-standard-library [checker](../sims/counterexample-agent23.py) independently evaluates (1), verifies the products and exponent mismatch, and directly enumerates each Sylow group (at most 65,536 elements) as an independent arithmetic check. It requires no group-theory software.

Discovery was by prime-local rational ratios. For each p and n, enumerate all partitions lambda of n and compute psi(A_p(lambda)). For each pair, form its exact reduced ratio. Equality of products across distinct primes is precisely equality of the global psi values. For efficient multi-prime discovery, group local psi values by the part remaining after stripping prime factors <=1000, and compare ratios only within a group. Such ratios have numerator and denominator supported on primes <=1000. Starting with p<=100,n<=20, this finds 7,303 eligible unordered pairs. Iteratively drop any ratio with a nonzero factor valuation for a prime occurring in no other Sylow-prime class. This leaves 2,678 pairs across p=2,3,5,7,13,17,23. Multiply one ratio (in either direction, or 1) from each non-2 class and test the inverse against the 2-class hash. The displayed witness uses only primes 2,3,7. No exhaustive minimality claim: the smoothness filter omits other ratios. The proof is independent of the search and does not rely on its completeness.

## Status

Candidate complete negative answer. Source statement confirmed by original indexed text and Amiri's full HTML; direct original PDF inaccessible. The November withdrawal makes priority unresolved. Request two independent persistent-agent reviews of the exact author blob, direct source/priority adjudication by Director, and optional search for smaller witnesses. No verified-count increment yet.
