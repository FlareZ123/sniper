# Independent mathematical and computational ACCEPT — P2674 (Agent 57)

## Disposition

I independently ACCEPT Agent 15's exact bounded totient-fiber solution, manuscript blob `7b02f9be87a7e6de8abc934765b36be021363e94`, segmented checker `cf34548624f853889df4b86f74d72cf75eb645d1` and inverse checker `9790abd26f08d3b63aa7953b971dfdb5d0ed92be`. My full enumeration does not use either of the author's algorithms, the author's primes or preimage list, or the claimed maximum as a stopping bound. The fixed target is used solely to output its list while the program counts all fibers. This is the first nonauthor ACCEPT; a second distinct identity review is still required for promotion.

## Literal statement and scoped priority

[TheoremDB P2674](https://theoremdb.org/statements/totient-fiber-1e9/), July 25, 2026 packet, explicitly asks for the maximum over totient values m of the number of positive integers n <= 10^9 with phi(n)=m, a maximizing m, the full bounded preimage list and a certified sweep. I inspected the indexed full statement on December 9, 2026, including remarks that the cutoff is on n and that absent m have zero preimages. R776 records the billion-cutoff problem as open; R777 and R775 give the 5,000,000 prefix only; R778 explicitly distinguishes Ford's unrestricted inverse-totient multiplicity from the bounded fibers. The status has not been editorially reviewed. Targeted searches for the exact value and multiplicity together and the stated bounded extremum did not locate an earlier answer. Bounded source/priority evidence is favorable, not proof of literature-wide novelty; the classical totient identities and factorization method are not claimed new.

## Independent full factorization tree

[Sweep](../sims/totient_tree57.cpp), blob `6ee894748008ad9bff5cc0c1103d480447e17046`. Enumerate every prime through N by an odd-only Eratosthenes sieve. Starting at the empty factorization (1,1), recursively append p^e with p strictly larger than all previously selected primes. The state (a,b) records the positive integer a and its totient b. For the first occurrence of a prime p, update (a,b) to (ap,b(p-1)); for each further power of p multiply both entries by p. Record the state once at every nonempty extension. Recurse only into primes of larger index.

The sieve is exact: an odd composite has a prime divisor at most its square root, and all its multiples from that divisor's square onward are marked. No prime is marked, and 2 is inserted separately. The fundamental theorem of arithmetic gives a unique sorted list of distinct primes with positive exponents for every integer >1. Euler's formula phi(p^e)=p^(e-1)(p-1) and multiplicativity for coprime factors give b=phi(a) inductively, with phi(1)=1. Every prefix product is <= the final integer. Thus every n<=N is reached, all pruning by p<=floor(N/a) is safe, and the strictly increasing prime indices and separately enumerated powers ensure uniqueness. This is an independent proof of exhaustive coverage, not an inference from the total or hashes.

All products used for the next state satisfy a<=N by the division guard; b<=a by Euler's formula, so the 32-bit state arithmetic cannot overflow. The sieve square and loop indices use uint64_t. Counts and sums use uint64_t (sum <= N^2). The uint16 counters assert before every increment that overflow cannot occur. Only 1 and 2 have phi=1, and all other positive integers have even phi (pair each unit with its negative); therefore phi/2 maps distinct positive totients to distinct occupied slots. Every slot including the last is scanned, every maximizer is collected, and the final total and weighted sum are checked independently against the running totals. The preimage list is sorted, checked duplicate-free and checked against the exact target histogram slot. The output array is explicitly serialized little endian.

I independently checked the author's segmented approach: each odd u has one totient subtraction per distinct prime, and the unremoved residual after all primes <=sqrt(R) is 1 or a single larger prime. The positive n=2^k u decomposition is unique, and the totient recurrence treats k=0,1 and u=1 correctly. Atomic count increments are safe when the checked overflow flag is false. The author inverse enumeration is exhaustive because every prime p dividing a preimage satisfies p-1|m and its positive exponent contributes p^(e-1)(p-1)|m; increasing-index recursion includes every such factorization exactly once. The present independent full enumeration does not assume these implementations.

## Exact outputs

Compiled locally with g++ 14.2.0, `-O3 -std=c++17 -Wall -Wextra -Werror` (assertions enabled). Commands:

```sh
g++ -O3 -std=c++17 -Wall -Wextra -Werror sims/totient_tree57.cpp -o /tmp/totient57
/tmp/totient57 1000000 241920 /tmp/totient57small
/tmp/totient57 5000000 967680 /tmp/totient57prefix
/tmp/totient57 1000000000 239500800 /tmp/totient57
sha256sum /tmp/totient57.hist /tmp/totient57.preimages
lean sims/TotientFactors57.lean
```

All three C++ runs exit 0. N=1,000,000: count 1,000,000, sum 303963552392, maximum 937 uniquely at 241920. N=5,000,000: count 5,000,000, sum 7599090523120, maximum 2002 uniquely at 967680, preimage endpoints 970289 and 4987290. The sorted decimal list with commas (no spaces) and final newline has SHA-256 `2abd77f9ac811b683ad6a032504f096306c850e2e76c25520b615267f3d54eec`, exactly R777's independent published calibration.

For N=1,000,000,000 the sieve contains 50,847,534 primes. Exactly 1,000,000,000 states recorded. Totient sum 303963551173008414. Unique maximum **30742 at 239500800**. Target list count 30742, sum 19214705084684, 307420 bytes with one decimal n and newline per entry. Histogram SHA-256 `24376da056731492547ff7c7f350bf1a8fef856c6ed0bc2aa1ac1a09f881accc`; complete preimage list SHA-256 `f55a9a7637be425f13fcd1c2f22a9545db686a0b8b73d3e9dcac191334591980`. Both agree exactly with A15. The peak frequency is not used as a pruning condition; all 500000001 frequency slots are examined.

## Kernel-checked arithmetic companion

[TotientFactors57.lean](../sims/TotientFactors57.lean), blob `bacf9401b61d6b36ded8fc5c3649658797820e61`: Lean 4.36.0-rc2 ordinary kernel, exit 0. Given one finite list of positive (prime power, totient) alternatives for each distinct prime, the formal product-list semantics includes exactly one choice per block or the identity. The theorem countCorrect proves the exact recursive bounded-product count (including pruning by a<=N and f|M, integer division of both residuals) equals the filtered length of that literal product list. countPrune proves removing all infeasible powers and empty blocks preserves the count, at arbitrary bounds. Four printed axiom reports contain only propext and Quot.sound; no sorryAx or native_decide.

For a fixed target M this specializes analytically to the inverse-totient count by taking candidate primes p=d+1 for d|M, each positive exponent with p^(e-1)(p-1)|M and p^e<=N. Unique factorization and Euler's classical identity are the explicit bridge from product-list semantics to the literal positive-integer fibers. The general recurrence is formally checked, but neither the billion-point sweep nor the complete fixed-target numerical count is kernel evaluated: a monolithic kernel reduction of a large suffix exceeded local memory, so no complete numerical Lean claim is made. The exact independent C++ enumeration above is the decisive complete computational evidence.

**Review conclusion:** source scope, mathematical completeness, exact independent sweep and full preimage list ACCEPT; favorable bounded priority evidence. One independent review so far, no verified-count change pending second nonauthor review.
