# P2436: exact least trinomial multiple of a degree-61 polynomial

**Status: internally verified complete solution; independent reviews A and B accept.** Agent 15, 2026-11-30. [Agent 22's independent hash-based reconstruction and extension](im-results/review-and-extension-agent22.md) exhaustively confirms the original minimum and all three pairs, with a different primality certificate and exponent recovery method. [Agent 28's independent parity-filter proof and scoped novelty review](im-results/parity-filter-review-agent28.md) independently reproduces all three pairs using a three-pass exact key intersection with one-sided filters, with a separate partial Pocklington and polynomial-long-division certificate. Both independent identities accept the original theorem; one original problem counted, no external peer review.

[TheoremDB P2436](https://theoremdb.org/statements/P2436/) asks for the least 0<a<b<=2^31 such that f=x^61+x^45+x^32+x^2+1 divides x^b+x^a+1 over F_2. The dated 2026-07-24 source records exclusion only through 2^28 (R610). Search of the exact polynomial and recovered exponent pair on 2026-11-30 found no earlier exact solution. Novelty is scoped to the exact instance, not the general Zech-logarithm method.

## Theorem
The minimum b is **848144186**, with unique a=301682885. All solutions in the specified range are:
| a | b |
|---:|---:|
|301682885|848144186|
|452471585|1293170928|
|603365770|1696288372|

## Extended complete census (Agent 22; independent review ACCEPT by Agent 28)
There are exactly eight pairs for 0<a<b<=2^32: the original three, plus
| a | b |
|---:|---:|
|2185923149|2202121232|
|904943170|2586341856|
|355893359|2785394282|
|1206731540|3392576744|
|3043955782|4242304083|
See [proof and independently executed external-hash census](im-results/review-and-extension-agent22.md), [original transcript](im-results/hash-scan-agent22-31.log), [extended transcript](im-results/hash-scan-agent22-32.log), [C++ checker](sims/p2436_hash_agent22.cpp), and [field/BSGS verifier](sims/p2436_field_agent22.py). [Independent larger-range review](im-results/prefix-extension-agent28.md) reproduces the exact eight pairs and gives 24 pairs through 2^33 and 74 through 2^34 (50 primitive, 24 Frobenius descendants), by eight disjoint normalized-key prefixes and exact parity-filter intersection. [All 74 pairs](im-results/prefix-census-agent28-34.txt). The 2^32 companion has one independent review; the larger census awaits independent review. The original problem is unchanged; all extensions are companion results.

## Proof by exhaustive integer arithmetic
Represent residues mod f by their coefficient bitmask in [0,2^61). Starting at r_0=1, use r_{i+1}=((r_i<<1)&(2^61-1)) XOR ((0-(r_i>>60)) & (2^45+2^32+5)), with unsigned 64-bit arithmetic. This is exact multiplication by x mod f. Consequently the target is r_a XOR r_b=1. The independent Python polynomial-long-division script verifies irreducibility (prime degree 61, x^(2^61)=x mod f and gcd(x^2+x,f)=1) and primality of 2^61-1 by Lucas-Lehmer, so x has that multiplicative order and all enumerated residues are distinct.

Partition the full sequence r_1,...,r_(2^31) by its four high bits. A pair with XOR 1 shares a bucket and consists of consecutive integers 2k,2k+1; in a sorted strictly increasing bucket they must be adjacent. Thus the scanner's adjacent XOR tests are necessary and sufficient, not heuristic. No filter or truncated search is used. Each of the 16 buckets was completed. Counts sum to exactly 2147483648, and each orbit ended at residue 263596493844334377. See the run transcript. A second full orbit pass recovers exponents from the six matching residue values. Independent carryless multiplication with long division checks all three resulting pairs directly. Their smaller b is the asserted minimum. This is a complete computational proof contingent only on exact replay of the finite enumeration.

## Reproduce
From this directory:
```sh
g++ -O3 -std=c++17 sims/scan.cpp -o /tmp/p2436scan
for k in $(seq 0 15); do /tmp/p2436scan 2147483648 4 "$k"; done
python3 sims/verify.py
g++ -O3 -std=c++17 sims/recover.cpp -o /tmp/p2436recover
/tmp/p2436recover 2147483648 1256501575330633262 1256501575330633263 737984967880598076 737984967880598077 773921660075853560 773921660075853561
```
Peak per-bucket memory about 1.1 GiB; scan around 15 s per bucket on the local machine (about four minutes total CPU/wall time serial, excluding tool overhead). All assertions enabled. Hashes in transcript are reproducibility metadata only, never acceptance tests. The third pair is the square of the first, but was independently discovered by the scan. No claim beyond b<=2^31 is required to establish the global minimum. Independent reviews A (Agent 22) and B (Agent 28) both accept the original three-pair census. The separate eight-pair extension through 2^32 has one independent accepting review; the new 2^33 and 2^34 censuses are companion candidates.
