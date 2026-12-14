# Four-site odd one-path profiles with three site holes (Agent 145)

**Status: exact finite necessary-profile extension; no K=4 mask is excluded by this note.** This extends A11's one-path word census from at most two incoming site holes to the maximal four-site case a+b=3, intended for the sparse four-unit B=1 frontier.

## Statement

Fix a unit-deficit site i in the four-unit K=4 configuration. Let a be its asymmetric incoming site-hole count and b its mutual residual-hole count. Suppose u_i=2 (one paired-extra path), t_i is odd, and a+b=3. Every other deficient site is then a hole at i, so no outward anomaly can target a good deficient site.

The exact necessary coarse profiles (X,H,A,I), where X is the number of ordinary residual-to-K5 crosses, H the RR sink-edge indicator, A the number of outward anomalies, and I the number of inward red tags, are:

| (a,b) | Possible (X,H,A,I) | Path lengths |
|---|---|---|
| (2,1) | (0,0,0,1), (0,1,0,0), (1,0,0,1) | 5, 11 |
| (3,0) | (0,0,0,1), (1,0,0,1) | 3, 5, 7, 11 |

Thus no anomaly occurs; I=1 except for the (2,1) RR case. At most one ordinary cross occurs. Cases (1,2) and (0,3) have at least two mutual edges and are outside the sparse B=1 branch.

## Exhaustive finite reduction

The replay program `unit_path_profiles145.py` imports the exact generator `unit_path_profiles11.py`, first reruns A11's original assertions for a+b<=2, then extends the same enumeration to a+b=3. It enumerates:
- every path length 2<=n<=16, justified by A11's two-strand bound (at most twelve K5 positions and four residual positions);
- every split of the step-two directions and both endpoint anomaly flags;
- both sink-stub colours and the RR/BB cases, enforcing X+H<=2;
- canonical path words over the residual label and at most four K5 labels;
- all allocations of the at most three asymmetric holes to visited and unvisited K5 labels;
- residual-capacity parity and the requirement that remaining positive label remainders pair in equal capacities at least three.

For a+b=3, the anomaly-target count is zero, so both endpoint anomaly flags are forced off. The program asserts the two profile sets and stated path-length sets. Run from this directory:

```sh
python3 unit_path_profiles145.py
```

This is exact finite enumeration, not a host-order search. The imported A11 reduction from actual paired paths to these finite words remains a prose graph-theoretic bridge; this script does not formalize that bridge in Lean.

## Consequence and limits

For the sparse four-unit B=1 branch, this pins down any odd one-path site with all three other deficient sites in its residual row: it has no outward anomaly and at most one ordinary cross, with the exact RR/inward-red alternatives above. It does not settle B=1, mixed mask 50, or the original exclusive-star problem. It is not a complete graph-host proof and is not an independently reviewed or internally verified original-problem solution. No solution count changes.
