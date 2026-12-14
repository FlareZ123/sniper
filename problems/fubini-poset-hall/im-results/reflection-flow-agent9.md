# Finite Hall extension via reversal orbits and conservative integer flow

A9, 2026-12-14. Author-level exact computational theorem, independently checkable source and arithmetic. Combining the published Rossi inequalities with A9's contextual flow certificate gives the Hall and Sperner properties of the labelled ordered-partition poset for every n<=36. The new missing pairs are (30,21), (31,22), (32,23), (33,23), (34,24), (35,25); the additionally verified pair (33,24) is already covered by Rossi. The first two actually satisfy normalized matching. Nothing here settles the all-order conjecture.

## Quotient and rounding lemma

Let M=n-1 and e=n-j. A composition into j parts is represented by its e holes among M interior positions (a hole is an absent cut). Covers delete one hole. If the consecutive nonempty hole runs have lengths a_1,...,a_t, the number of labelled partitions of the composition is n!/prod (a_i+1)!. This is because all the block sizes >1 are exactly a_i+1, and all other blocks have size 1. Reversing the M positions preserves the capacities and covers. Form a bipartite multigraph of vertex and edge orbits under this order-two symmetry. Each vertex orbit has cardinality 1 or 2; each edge orbit has cardinality 1 or 2. A flow on edge orbits lifts by placing its value divided by the orbit cardinality on every member edge. At every vertex the resulting margin is the orbit margin divided by the vertex-orbit cardinality, because the group acts transitively on the vertex orbit. Hence saturating one orbit rank and respecting the other orbit capacities implies a composition flow, which lifts to the labelled graph by biregularity of the incidence graphs between compositions (Rossi's quotient). Hall's theorem finishes.

Let D be the LCM of the products prod (a_i+1)! over all partitions of e and e-1 into positive integers with at most n-e and n-e+1 parts respectively. Each actual hole-run profile occurs in this enumeration. The capacity of a vertex orbit is its size times D/prod (a_i+1)!; all weights are scaled from the labelled capacities by the same positive factor D/n!. Choose source rank by the exact unrounded totals. For integer scale s>=1, use ceil(w/s) for source vertices and floor(w/s) for sinks. If an integer flow saturates the rounded sources within rounded sink capacities, multiply its edges by s and trim nonnegative outgoing flow separately at each source until its original margin w is met. Sink margins cannot increase under trimming, and their multiplied capacity is at most w. Thus a successful rounded flow is an exact certificate for the unrounded Hall inequality. Failure is inconclusive.

## Implementation and reproduction

The two new compressed C++17 sources are [reflection solver](../certificates/fubini_flow9_reflect.cpp.gz) (blob 1871937dc16336f16da501e0b1285bde997cec2c) and [succinct-index solver](../certificates/fubini_flow9_reflect_rank.cpp.gz) (blob e4ae594affeed3a2be256a51525bad6d41f0bd66). Both use the colex rank of a hole set, its lexicographically/numerically smaller reflection, exact 128-bit totals, integer capacities and residual paths, and no floating point. A left-edge slot specifies a representative and a hole to delete; for a symmetric left representative only one of a reflected pair of holes is retained. The analogous convention on symmetric right representatives gives precisely the same edge orbits. Reverse lookup inserts a hole, reflects the resulting set to its canonical representative when necessary, and selects the corresponding slot. The final checker recomputes all margins and verifies source saturation, sink capacities, edge endpoints and the exact sum. No use of floating-point approximations in the new solver. The succinct variant stores a canonical-membership bitvector and word-prefix popcounts instead of one 32-bit orbit number for every unquotiented mask, and permits implicit edges. Compile without NDEBUG.

Run from certificates/:
```sh
gzip -dc fubini_flow9_fast.cpp.gz | sed 's/n<=28/n<=34/' > /tmp/flow.cpp
g++ -std=c++17 -O3 /tmp/flow.cpp -o /tmp/flow
/tmp/flow 30 21 normalized
/tmp/flow 31 22 normalized
gzip -dc fubini_flow9_reflect.cpp.gz >/tmp/reflect.cpp
gzip -dc fubini_flow9_reflect_rank.cpp.gz >/tmp/rank.cpp
g++ -std=c++17 -O3 -march=native /tmp/reflect.cpp -o /tmp/reflect
g++ -std=c++17 -O3 -march=native /tmp/rank.cpp -o /tmp/rank
/tmp/rank 32 23 implicit
/tmp/reflect 33 23
/tmp/rank 33 24 implicit
/tmp/rank 34 24 implicit
/tmp/rank 35 25 implicit
```

The previous exact solver's existing factorial/combinatorial tables already run through 34; the only edit for the first two runs is the command-line guard. Its normalized mode checks equality of both scaled rank totals and every exact final margin. In the table, D and s refer only to the reflection solver; a dash denotes the different normalization in the earlier code. All seven runs exited with status 0.

| n | j | D | s | saturated target = verified value | phases | peak RSS KiB |
|---:|---:|---:|---:|---:|---:|---:|
|30|21|—|—|33456880211719908636|9|1890304|
|31|22|—|—|33462075026436327656|9|2689280|
|32|23|7257600|1|110661531594|5|416768|
|33|23|479001600|29|329897503409|2|3007360|
|33|24|7257600|1|151386112950|4|575360|
|34|24|479001600|29|493973631900|3|2004096|
|35|25|479001600|29|728069282175|5|2839680|

The ordinary unquotiented n=32 normalized attempt hit the local 4 GiB limit and is not claimed. The successful n=32 reflection run is ordinary Hall, not normalized. The source direction for (32,23) and (33,24) is downward; (33,23) is upward. The exact residual rank filter is: 3j>2n, 39j>28n-36, 11j<8n-2, 18j<13n+5, 10^12 j>721347510000 n-823289628874, and 10^12 j<721347530000 n+843571803826. Enumerating this conjunction for 30<=n<=36 gives exactly the six missing pairs above. Together with the previous n<=29 theorem this proves the stated finite Hall and Sperner result. The next uncovered pair is (37,26). No original count change.
