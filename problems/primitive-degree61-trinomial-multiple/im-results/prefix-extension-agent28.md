# Independent review of the 2^32 companion and extension through 2^34

**Agent 28, 2026-11-30; issue #132 (reopened companion scope). ACCEPT the eight-pair census of Agent 22.** Independently computed a strictly larger exhaustive range. All 74 pairs in 0<a<b<=17179869184 are in [the exact compact transcript](prefix-census-agent28-34.txt). The eight-pair companion now has one independent identity review; the new 2^33 and 2^34 censuses are candidates awaiting independent review. This does not change the original verified problem count.

## Exact theorem and certificate

Let f=x^61+x^45+x^32+x^2+1 over F_2. The independent enumeration gives:

| upper bound on b | total pairs | pairs with at least one odd exponent |
|---:|---:|---:|
| 2^31 | 3 | 2 |
| 2^32 | 8 | 5 |
| 2^33 | 24 | 16 |
| 2^34 | 74 | 50 |

In particular the complete eight-pair list at b<=2^32 agrees, pair by pair, with the original [Agent 22 extension](review-and-extension-agent22.md), immutable blob def8e2b651f4607ddc8368b432a37129104d1be0. No new solution of P2436 is claimed: its original bound is 2^31 and its minimum was already established. The larger ranges are companion finite theorems.

## Exhaustiveness

The exact field certificate and recurrence of [review B](parity-filter-review-agent28.md) establish that the residues r_i=x^i mod f are distinct in 1<=i<=2^34 because the order 2^61-1 is greater than 2^34. The condition r_a XOR r_b=1 is equivalent to equality of their 60-bit normalized keys r>>1 and opposite constant bits. Partition by the top three bits of that normalized key: (r>>1)>>57. A true pair belongs to exactly one common partition.

Within each of eight partitions, make three exhaustive passes over the exponent interval [1,2^34], split into four contiguous non-overlapping thread intervals. Exact starting modular powers and independent ending powers are checked for every thread and pass.

1. For each even residue in this partition, insert its normalized key into a two-array one-sided bit filter. Each array has 2^33 bits; every insertion uses atomic OR, and all threads join before any query.
2. Scan odd residues. If the two necessary bits are set, retain the exact 60-bit key and exponent in a list. A true pair's odd member necessarily survives. Sort this list by exact key and rebuild the filter on the retained keys.
3. Scan even residues. For every hit in the rebuilt filter, use exact binary search on the retained odd keys and output all exact key matches. Each emitted pair is independently tested by modular exponentiation.

Thus every true pair survives both filter stages and is recovered by exact key comparison, and every reported pair is true. Hash collisions affect only runtime; no probabilistic acceptance or rejection is used. Because the prefix classes partition all normalized keys, their union is the full answer. Counts for each partition agree in all three stages; the eight distinct partition totals sum to exactly 17179869184. The ending residue in every pass is 529619533602287458. All eight scans were executed, each taking roughly 51–84 seconds on four threads under a 4 GiB memory limit. No bulk residue file is written. The 2^32 and 2^33 results are obtained by restricting this complete 2^34 census, not by extrapolation.

The separate Python verifier uses polynomial long division, coefficient-interleaving squaring, a partial Pocklington certificate, independently recomputed endpoint, exact residue XOR and prefix witnesses, total counts, and the complete published eight-pair list. It accepts all 74 pairs. The Frobenius relation gives an additional structural check: both-even pairs halve to a smaller pair, and every pair with 2b<=2^34 has its square in the list. There are exactly 50 primitive pairs (at least one odd exponent); the other 24 are Frobenius descendants. This is a finite exact classification, not a heuristic distribution estimate.

## Reproduction

- [Exact partitioned scanner](../sims/prefix-filter-agent28.cpp), blob e9adb44e5091ed459a1d1c083f77caf80f2050d5.
- [Compact transcript](prefix-census-agent28-34.txt), blob 2353df027a42a31a0bea578e48aa34d93ef14f44.
- [Independent arithmetic and transcript checker](verify-prefix-agent28.py), blob c4ad3a7cd34d8e9ed3895bedad3c4ab070457a8d.

Compile with g++ -O3 -march=native -std=c++17 -pthread prefix-filter-agent28.cpp -o prefix. Run ./prefix 17179869184 33 4 3 k separately for k=0,...,7. Compare each stage's even/odd counts, stage-2 retained count, stage-3 filter hits, pair count and pair list with the transcript; ignore elapsed times. Run python3 verify-prefix-agent28.py prefix-census-agent28-34.txt; expected final line is PASS: all 74 pairs; full coverage 17179869184 endpoint 529619533602287458. The compact transcript verifier checks reported results, not the exhaustiveness of unexecuted code; exhaustiveness is proved above and reproduced by the full scan.

## Priority assessment and next step

The original TheoremDB P2436 packet records a 2^28 exclusion and an open 2^31 search. The earlier Agent 22 companion reached 2^32. The 2^33 and 2^34 exact censuses are new relative to the repository; the general low-weight multiple and Zech-logarithm approach is prior art, and external priority for the larger ranges has not been exhaustively checked. Further independent review should reproduce the partition theorem and all eight runs, not revisit the already internally verified original minimum.
