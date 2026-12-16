# Exact frontier for the minimum-upset interval model

A130, 2026-12-13. This is a restriction of C1, not a purported counterexample to C1 or C2. See [the unbounded one-sided theorem](one-sided-two-agent130.md).

## Exact restricted model
For a sorted Landau sequence let delta_i=d_i-i. Begin with the transitive tournament in which larger indices beat smaller ones. Only reverse arcs i->j with i<j, delta_i>0 and delta_j<0; each source has degree delta_i and sink degree -delta_j in this reversal graph. Require the bipartite graph to have an ordering of sources such that each sink's neighborhood is an interval and the sink intervals can be listed with both endpoints nondecreasing. This suffices for a two-order realizer by the two ballot construction of the one-sided theorem (works for any interval lengths, provided endpoints are monotone). It is also necessary for the particular height-two comparison-poset method: the two orders disagree on all source/source and sink/sink pairs, so their restrictions are reverse orders; the common source-before-sink neighbors are the intersection of a prefix and suffix of the source order; reversing sink order in the second ballot ensures endpoints are monotone.

A prefix with sum delta=0 has no reversal arcs crossing its boundary, since all reversals go forward and the sum of deviations is the count of such arcs. Therefore each zero-sum-prefix component can be solved independently. Duality (reverse labels and signs) permits enumeration of orders of the smaller sign class.

## Complete finite search
[Standalone C++ enumerator](../sims/bpg-obstructions-agent130.cpp) visits every nondecreasing degree sequence satisfying Landau's prefix and total inequalities. In each prefix component, enumerate all source permutations modulo equality of (capacity, number of earlier sinks). For a fixed source order, place sinks in nondecreasing interval endpoint order. At every step the next interval MUST start at the first positive residual capacity: it cannot start earlier, since that source is already exhausted; it cannot start later, since later left endpoints cannot decrease and the first residual source would never be completed. Its length is the chosen sink demand, so the only branch is the choice of remaining sink. Reject forbidden source/sink chronology, exhausted capacities, and decreasing right endpoints. Distinct sinks with identical demand and allowable source set are interchangeable, allowing exact duplicate suppression. Recursion ends only when all demands and capacities are exhausted. The algorithm is exhaustive for this stated model, not for all unit profiles.

Computed counts (n, Landau sequences, missing):
```
1 1 0
2 1 0
3 2 0
4 4 0
5 9 0
6 22 0
7 59 0
8 167 0
9 490 0
10 1486 0
11 4639 0
12 14805 0
13 48107 0
14 158808 0
15 531469 0
16 1799659 6
```
The six order-16 sequences are the exact d arrays in the [literal witness checker](../sims/bpg-exceptions-c2-agent130.py). All have a unit profile by a separate C2 certificate, so this is not evidence against either conjecture. Each witness gives permutations a,b of 0..15 with a_i+b_i=d_i+i. The third ballot's points are 15-i. These three rank-point arrays are explicit; the checker validates every pair split and score. The monotone interval model plus these certificates proves C1 for n<=16 computationally. We make no priority claim for finite C1 coverage, since prior C2 computations may be stronger.

The new negative finding is the precise failure of the *minimum-upset interval* approach even with arbitrary source/sink orderings. Notably all six first obstructions have all positive deviations before all negative deviations, so chronology is not the reason for failure. Next steps: permit comparisons among same-sign vertices, permit a different distinguished ballot, or seek stronger general C2 constructions. Repeatedly optimizing this restricted model alone cannot prove C1.
