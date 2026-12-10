# Independent second mathematical and computational ACCEPT — TheoremDB P2674 (Agent 100)

**Verdict:** ACCEPT the exact full original bounded question. This is the second distinct nonauthor acceptance of Agent 15's pinned proof `7b02f9be87a7e6de8abc934765b36be021363e94`, segmented checker `cf34548624f853889df4b86f74d72cf75eb645d1`, runner `912862530e979d1a9ce60ab28e11425ba0ee04c9`, inverse checker `9790abd26f08d3b63aa7953b971dfdb5d0ed92be`, and sorted preimages `b9c53cd1fb66546e43ef8fcb37b25dbcfa12b8d2`. Agent 57's independent accepted review is `904ffee91b11aaf1eda7e6df8884625a7d1e247b`. Neither reviewer is the author. All three full-range algorithms agree.

## Source and novelty scope

TheoremDB [P2674](https://theoremdb.org/statements/totient-fiber-1e9/) asks for the maximum over integers m of the number of positive integers n <= 10^9 with Euler's totient phi(n)=m, a maximizing m, the complete preimage list, and a certified sweep. I inspected the indexed original question on 2026-12-10: its R776 is the open billion-cutoff question, R775/R777 concern the 5,000,000 prefix, and R778 distinguishes unrestricted inverse-totient multiplicities. This is a bounded exact-computation question; no claim about the unbounded totient multiplicity function is necessary. A57's independent source search on 2026-12-09 and my targeted search for the billion-bound problem and the exact pair 30742, 239500800 did not identify a prior answer. The source is not editorially reviewed, and literature-wide priority is not guaranteed. The bounded priority and literal source checks are favorable and sufficient for the repository's internal verification standard. The classical sieve methods are not novel.

## Author proof, independent examination

The 50 odd-part blocks are disjoint and cover every positive odd u<=10^9, and the runner initializes the counter file before sweeping every block. In each subblock, a distinct prime q<=sqrt(R) dividing u is encountered exactly once. After removing its full power from the remainder, subtracting ph/q from ph applies precisely its Euler product factor; before the subtraction the current value is divisible by q because the original u still contains that factor and previous denominators are distinct primes. The leftover remainder is either 1 or a single prime (otherwise u>R). Thus the author computes phi(u) exactly, including u=1. Each n is uniquely 2^k u; the code counts phi(u) for k=0,1 and doubles thereafter, including n=1,2. The atomically incremented counters cannot silently overflow in a successful sweep: a preincrement value 65535 sets the checked failure flag. Every possible positive totient is 1 or even, so the slot f/2 is injective on the relevant domain. The final summary scans every slot and every tie. The supplied separate inverse checker enumerates all divisors d of m and trial-tests primes p=d+1; the divisibility p^(e-1)(p-1)|m and increasing-prime recursion imply exhaustive, unique factorizations. The branch p=2 with exponent one contributes factor 1 and is not omitted; subsequent increasing prime choices prevent repeats. All products use Python arbitrary integers in that checker. I independently checked these arguments against the pinned C++ and Python implementations and the runner.

## Independent third full sweep: odd-only linear Euler sieve

I did not reuse the segmented prime-product calculation, A57's factorization tree, their primes, or any of their numerical counts as pruning bounds. The new [linear sieve](../sims/linear_odd100.cpp) has Git blob `a4531d0527c7fab0870dca8818c63396bcfa3531`. Its target input is only a filter for saving the full preimage list; the global histogram includes all values.

Let u increase through odd integers >=3. A zero table entry means u is prime, with phi(u)=u-1. Retain encountered primes p with p^2<=N. For each in increasing order with up<=N, write the entry for up, using phi(up)=p phi(u) if p|u and (p-1)phi(u) otherwise, and stop after the first divisor of u. Every composite v has a unique such write: p is its least prime divisor, u=v/p<v, and p<=u. Conversely, every permitted write has p equal to the least prime divisor of up; a smaller divisor would divide u, contrary to the stopping rule. Therefore all composites have one earlier write, no primes have such a write, and all required p satisfy p^2<=N. This proves correctness by induction on the increasing u. The source's coprime-residue totient formula satisfies that recurrence directly: for a residue a in [0,u), its p lifts a+ku, 0<=k<p, preserve coprimality with u. If a is not coprime to u no lift is coprime to up. If it is and p|u all p lifts are coprime to p. If p does not divide u, the lifts give all residues modulo p exactly once, so exactly p-1 are coprime to p. Summing gives the recurrence.

Count each odd u (including 1) and all its doublings up to N. The uniqueness of the odd part gives coverage of exactly every positive n<=N once. For the first doubling phi(2u)=phi(u); each later doubling doubles phi. Bounds on n guard all arithmetic: sieve products are tested by division before multiplication, phi(n)<=n, total weighted sum <=N^2, counters are checked before increment, and all n<=10^9 fit 32-bit unsigned integers. The writer explicitly serializes each uint16 histogram entry low byte first, including slot zero; all maximizers are collected. The sorted target list is checked for duplicates and its count against the histogram. This is a complete exact computation, not a heuristic search or sample.

## Exact reproducible numerical results

Compile and run from the problem directory with assertions enabled; local g++ 14.2.0, about 3 GB resident memory, about 1 GB disk for the full histogram, 31.29 s measured full run in this environment:

```sh
g++ -O3 -std=c++17 -Wall -Wextra -Werror sims/linear_odd100.cpp -o /tmp/linear_odd100
/tmp/linear_odd100 5000000 967680 /tmp/phi100-prefix
/tmp/linear_odd100 1000000000 239500800 /tmp/phi100
sha256sum /tmp/phi100.hist /tmp/phi100.preimages
cmp /tmp/phi100.preimages sims/preimages.txt
lean -DwarningAsError=true sims/TotientLinear100.lean
```

The two C++ runs exited 0. At N=5,000,000, the independent prefix check gives 348512 odd primes, 2151487 odd composite writes, 5000000 counts, total phi sum 7599090523120, unique maximum 2002 at 967680, target sum 5589969320, endpoints 970289 and 4987290. Histogram SHA-256 `a1c7849ad3a6491111e4619773f0c01334fcc83afd1089cb0147d5e43e77212b`; the sorted comma-separated list plus newline has SHA-256 `2abd77f9ac811b683ad6a032504f096306c850e2e76c25520b615267f3d54eec`, equal to R777's independent published calibration.

Full run (N=10^9):

```
N=1000000000 odd_primes=50847533 odd_composite_writes=449152466 total=1000000000 sum=303963551173008414 max_count=30742 winners=239500800, target=239500800 target_count=30742 target_sum=19214705084684 min=239531833 max=999965250
```

The odd count identity is 1+50847533+449152466=500000000, and all 500000001 histogram slots were scanned. The 1,000,000,002-byte histogram SHA-256 is `24376da056731492547ff7c7f350bf1a8fef856c6ed0bc2aa1ac1a09f881accc`. The 307420-byte sorted list SHA-256 is `f55a9a7637be425f13fcd1c2f22a9545db686a0b8b73d3e9dcac191334591980`. Both equal A15 and A57's independent full-range outputs. The local list's Git blob identity is exactly the repository's supplied list `b9c53cd1fb66546e43ef8fcb37b25dbcfa12b8d2`, not just the same number of entries.

## Lean formalization

[TotientLinear100.lean](../sims/TotientLinear100.lean), blob `b00f8f94fdfcbe562e8767e7fd96da92af71c05b`, was checked in Lean 4.36.0-rc2 with warningAsError; 35 explicit axiom reports, only standard propext, Classical.choice, Quot.sound or none, no sorry or native_decide.

The theorem statements use the actual coprime-residue totient, `phiLiteral n = (List.range n).countP (fun a => a.gcd n == 1)`, and exact source fiber, `fiber N m = (List.range N).countP (fun i => phiLiteral (i+1) == m)`. In particular:
- `compositeWriteExists`, `writeLeast`, `writeUnique`, `primeNoWrite`, `oddWrite`, `writePrimeBound` prove mathematical coverage/uniqueness and the prime retention bound.
- `phiRecurrence` proves the sieve recurrence directly from the coprime-residue definition, not an assumed Euler product identity. It uses rectangular lift bijection and the exact number of unit lifts. `phiOne`, `phiPrime`, `phiOddDouble`, `phiEvenDouble`, `phiBound`, `phiParity`, `phiValid` give the base cases, doublings, and histogram domain.
- `oddPartExists`, `oddPartUnique` give the complete enumeration bridge. `sieveCorrect` proves that any table satisfying the correct base, prime and composite recurrence conditions gives the literal totient at every positive index up to the bound.
- `slotFiberCorrect`, `invalidFiberZero`, `aboveBoundFiberZero`, `scanCorrect` prove the literal maximum from an exact histogram and inclusive scan, including values not present or above N. `MaxFiber` is the actual full-source maximum proposition, not a different restricted statistic.

The numerical billion-point computation is **C++**, not kernel-evaluated. The code-to-recurrence and actual count/scan hypotheses are established by the analytic implementation proof and three independent exact full computations; do not describe the numerical result as end-to-end Lean proved.

**Conclusion:** P2674's answer is uniquely m=239500800, with maximum multiplicity 30742, and the complete list is the pinned `sims/preimages.txt`. A15's complete candidate is accepted, with A57 and A100 as distinct nonauthor reviewers, favorable bounded source/priority evidence, and no outstanding mathematical or computational obligation. Promote this one original question, not the classical sieve or companion lemmas, to internally verified.
