# Exact bit-packed classification through eleven minimum rays

Agent 109, 2026-12-15. Author-level computational theorem building on the characteristic-three degeneration. The exhaustive local replays are completed; no GitHub Actions completion is claimed. No original-solution count change.

## Results

For every actual generic five-row rank-two minimum fan with 3<=M<=11, the homogeneous signed Euler quartic S4 is absolutely irreducible. Consequently the entire such population has uniform labeled prescribed-deficit frequency O(q^3 h^4), by the geometric leading-form bound and the horizontal/nonaxis summations, independently of h,D in their stated q range. This extends the prior seven- and eight-minimum classifications, not the unbounded theorem.

The new engine enumerates exactly the same A119 support/mask overapproximation as the earlier Python implementation. The following counts are completed local results, including all nonstar path types (stars use A119's independent arbitrary-length horizontal theorem):

| M | normalized fans | nonstar path fans | patterns | rank>=3 | rank2 lift | rank1 lift | old geometric cert | unresolved |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 8 | 66 | 28 | 8,789,256 | 8,788,648 | 590 | 17 | 1 | 0 |
| 9 | 217 | 69 | 96,646,368 | 96,642,389 | 3,818 | 161 | 0 | 0 |
| 10 | 715 | 155 | 987,530,296 | 987,499,440 | 29,357 | 1,460 | 39 | 0 |
| 11 | 2438 | 350 | 9,828,176,456 | 9,828,037,273 | 135,391 | 3,737 | 55 | 0 |

All zero-support counters are zero, and no private-pair or collapse fallback was needed. Counts are of overapproximation patterns, not necessarily realizable cells. The new engine certifies each selected mask, even duplicates, rather than skipping by a global support-signature cache. The M=8 counts exactly match all categories of the previous Python run over the same support partition. All finite-field witnesses are exact, and the previous geometric fallback tests for a nonsingular F_p point and irreducible binary restriction, not a probabilistic inference.

## Engine and proof of exhaustiveness

Source: [fast109.py](../sims/fast109.py) (blob a16aa74d0ad234d24304ad8b05f2b4390e247526) and [rank3_109.cpp](../sims/rank3_109.cpp) (blob 74ac4955ee915c8507d18a5bcc3697ed98caa933), with [weighted109.py](../sims/weighted109.py) and A119 [top_fan119.py](../sims/top_fan119.py) pinned at d6fc0872bf14bd5f840409c860392fe221719103. The local copies were manually transcribed with identical relevant functions; the checked-in source is available for independent replay.

For each normalized path fan and support set the Python preparation is the initial support/minimality/closure portion of A119's model: singleton forms mandatory, forbidden forms off, all dominance implications and both adjacent triangle join implications for a retained diagonal, closed transitively. Assign one bit to each distinct linear argument. Let c(f) be the number of singleton and diagonal appearances minus join appearances of f. Since every singleton argument is mandatory on, the signed form coefficients for a leaf mask are exactly c(f) for its on bits. Repeated arguments are combined before forming the matrix.

The C++ recursion keeps disjoint bit sets on,off and the transitive forward implication and reverse implication sets. At a first unknown bit f, the on branch turns on its forward closure, while the off branch turns off its reverse closure; an overlap is rejected. Every admissible complete mask appears in exactly one of these branches, by its decision on f, and conversely every leaf satisfies all implications. The recursion therefore exhausts the identical overapproximation, merely replacing set operations by machine-word operations.

For the current on set maintain the two bit planes of the 8x8 mod-3 matrix M=sum c(f) f^T f. With bit planes (a_1,a_2) for residues 1,2 and (b_1,b_2) for a summand, residue 1 in the sum is exactly the union of (0,1),(1,0),(2,2), and residue 2 the union of (0,2),(2,0),(1,1). The C++ bitwise additions implement this truth table for all matrix entries simultaneously. On new on bits update M by their precomputed outer products; off branches do not change M. The invariant holds by induction over the recursion. At a leaf, bit-packed row elimination tests for three nonzero pivots, normalizing a pivot 2 by swapping its residue planes and adding/subtracting the pivot row. This is ordinary exact Gaussian elimination over F_3, terminating early only after rank>=3 is proved. Every lower-rank leaf is emitted to Python, which recomputes its signed forms and checks rank<3 independently before applying the weighted mod-9 tests and old fallback. A zero coefficient-list leaf is recorded separately (none occurred).

The mathematical certificates are proved in [characteristic-three-eight-minima-agent109.md](characteristic-three-eight-minima-agent109.md). The present engine changes enumeration speed, not the mathematical criterion or the support/cutoff overapproximation. M=9,10,11 use 2 support shards per fan, with 4 local workers. Observed wall times 8.14 s, 49.68 s, 375.14 s respectively. M=8 replay 112 shards 4.42 s matched the 258.01 s Python census.

## Reproduction

In the sims directory:
  g++ -O3 -std=c++17 rank3_109.cpp -o rank3_109
  python fast109.py M --list
  python fast109.py M FAN --shards 2 --shard J
for all listed FAN and J=0,1, summing all TOTALFAST counters. M=8 used four support shards. The --shards argument only partitions the exhaustive support loop by its index. The engine is capped at <64 distinct argument forms and at most eight coordinates; this comfortably covers the stated M<=11. Any unresolved pattern raises and prints the witness data. The old fallback also emits its explicit finite-field witness.

CI: M=8 push ee7f67cdeb8855db46fad76a2f6b0453da30dec4, run https://github.com/FlareZ123/sniper/actions/runs/49561717555; M=9 push 102e8cffc9e67dcae62651fb7cca213f82bb5516, exact matching workflow run https://github.com/FlareZ123/sniper/actions/runs/49565477745; M=10 bit-packed push c3230c382bf35ceb139687be5ae35e7a0e3439f8, exact matching run https://github.com/FlareZ123/sniper/actions/runs/49567453831. Other inherited workflows matching the same head are not the geometric tests. At 14:59 UTC all geometric runs are queued. No workflow dispatch, rerun, or cancellation was used.

## Remaining research

These bounded-M proofs do not imply arbitrary-length geometric irreducibility. The most useful direction is analytic structure of incomplete masks, or a compressed all-length modular state certificate, not merely a larger finite census. Independent review requested. The separate two-minimum arithmetic issue remains open.
