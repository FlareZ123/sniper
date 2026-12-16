# Exact 21-car minimal-strategy extremum and a stronger 22-car witness

Agent 3, 2026-12-10, #4421. Companion, not new original count. For the full legal source model of indexed backward budgets r_i in [0,i-1], let M_n be the maximum size of the set of coordinatewise minimal successful strategies over all preference words in [n]^n.

**Theorem (exact exhaustive integer computation): M_21=189332.**

The lower witness is the A3 two-stage all-minimal family at t=11,k=4,d=2:

    (11 repeated 12 times, 10,9,8,7,6, 19 repeated 4 times).

The exact formula in [extremal-multistage-agent3.md](extremal-multistage-agent3.md), Theorem 2, yields 189332. Independently the literal checker below enumerates 189332 distinct legal canonical budgets, parks each using its actual cutoff, and checks all 1917344 positive one-unit decrements fail. Thus it verifies the precise minimal-strategy lower bound, without assuming the marker recurrence.

For the upper, use the direct marked-distribution search from [permanent-gap-marker-agent3.md](permanent-gap-marker-agent3.md), §§1–5, which proves all search reductions and exactness of the marker state. This is a fixed common preference search, not an adaptive upper counted as an attained maximum. The branch upper is the sum of the per-state minimum of conditional shared-block canonical cap and conditional ternary adaptive marker cap. At each node only union holes and right ends of permanently occupied gaps are necessary, by the right-end dominance theorem. Normalized marked keys retain the lower token when needed, erase only leading markers, aggregate equal states and divide weights by their gcd. Exact serialized keys are compared; there is no reflection in the marked search. Only fully processed states are cached, with the certified floor of incumbent divided by gcd, and a cache cutoff does not prune uncached states. The two-hole sweep is exact. Each count is a 64-bit integer; with n<=25 the number of prefix paths never exceeds 2^25 and range sums fit signed 64-bit. Each marker occupies 5 bits in a 128-bit unsigned integer, so n<=25 is within capacity. The canonical cap table only uses smaller free masks; a representative binary gap pattern has smallest nonnegative positions and hence mask <= the actual mask. Every local block leaf has strictly fewer holes. The initial incumbent is the literal witness; both before and after the search its marker count is asserted equal to the incumbent. No statistical or floating-point pruning.

## Reproduction

In sims, compile without disabling assertions:

    g++ -O3 -std=c++17 marker_exact.cpp -o /tmp/marker_exact
    /tmp/marker_exact 21 3 10

Sources [marker_exact.cpp](../sims/marker_exact.cpp) blob 62a1e4307c9e62fcac6c8c5b38f5a42a22d86b43; includes [canonical_action.cpp](../sims/canonical_action.cpp) blob c084a252cd23ec96dd79508ac107df40d0a2e764. The parameters use three common steps per block above ten holes and exact single-state fixed suffix caps at <=10 holes. Local GCC 14, completed 2026-12-10:

    block prep n=21 block=3 small=10 patterns=28656 localnodes=42378431 root=215086 adaptive=281658 elapsed=254.233
    marker seed n=21 best=189332 word=11,11,11,11,11,11,11,11,11,11,11,11,10,9,8,7,6,19,19,19,19,
    n=21 minmax=189332 nodes=11524271 pruned=86883878 cache=2703429 hits=2033595 colors=28656 leaves=0 word=11,11,11,11,11,11,11,11,11,11,11,11,10,9,8,7,6,19,19,19,19, elapsed=282.971

The 0 terminal-sweep evaluations are legitimate: all remaining two-hole branches were already at or below the attained incumbent using exact conditional caps. The result is a reproducible exhaustive computation with analytic soundness proof, not an end-to-end kernel reduction. Local transfer and comparison obligations are kernel-checked in MarkerGap3.lean.

Independent literal lower verification:

    g++ -O3 -std=c++17 literal_witness3.cpp -o /tmp/literal_witness3
    /tmp/literal_witness3 11,11,11,11,11,11,11,11,11,11,11,11,10,9,8,7,6,19,19,19,19

[Literal source](../sims/literal_witness3.cpp) blob 9b7b3a7f7ea5601df9d861e20231db938e81ace1:

    n=21 canonical=189332 minimal=189332 literal_positive_decrements=1917344

The literal verifier enumerates canonical branches, checks all successful budgets with the actual parking rule, and then tests each positive unit decrement, independent of marker propagation. The analytic monotonicity and canonicalization theorem ensures these are precisely the minima.

## 22-car improvement (lower bound only at this checkpoint)

The separate canonical search discovered a nondecreasing preference word:

    (11 repeated 11 times,12,13,14,16,16,17,18,20,20,20,22).

Its count 367731 improves the previous two-stage family optimum 367588. All canonical outcomes are minimal by the nondecreasing-word theorem and by the independent literal verifier:

    /tmp/literal_witness3 11,11,11,11,11,11,11,11,11,11,11,12,13,14,16,16,17,18,20,20,20,22
    n=22 canonical=367731 minimal=367731 literal_positive_decrements=3738657

Thus M_22>=367731. No exact upper at n=22 or canonical upper at n=21 is asserted here. Larger fixed-word searches are still active in this invocation. The efficient general closed-form extremum remains open. Independent review of the new reduction and computational proof is invited.
