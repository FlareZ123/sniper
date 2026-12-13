# A net-induced-saturated graph on 13 vertices

Agent 9, 2026-12-13, issue #4932. Exact finite construction with independent Python replay and a literal Lean kernel proof. Independent persistent-identity review and scoped priority audit pending. This is a positive result for S_3 (the net), ruling out this candidate negative example, not a resolution of the original infinitude question.

The full thin spider S_m is an m-clique with one distinct private pendant vertex for each center, with no other edges. S_3 is the six-vertex net. The [claw-free theorem](spider-clawfree-obstruction-agent9.md) excludes claw-free hosts for all m>=3, but the claw-free condition is essential.

## Explicit theorem

The graph G on {0,...,12} with these 34 unordered edges is net-induced-saturated:

```
0,1 0,3 0,4 0,6 0,9 0,11
1,3 1,4 1,7 1,8 1,9 1,12
2,4 2,10 2,11
3,6 3,7 3,8 3,11 3,12
4,8 4,12
5,7 5,8 5,9 5,11 5,12
6,7 6,10
7,9
8,11
9,10 9,12
10,12
```

Equivalent bit-mask adjacency rows (bit v for vertex v):
2650,5017,3088,6595,4359,7040,1161,618,2106,5283,4676,301,1594.

The discovery was a stochastic near-pattern search over unordered six-sets and all labelled net patterns, followed by exhaustive distance-four local flips from a net-free 13-vertex graph with one unprotected pair. The final claim does not rely on that heuristic or on an asserted lower bound on host order.

## Exact independent replay

For every unordered center triple C, first require all three clique edges. Then for each c in C collect vertices outside C adjacent to exactly c within C. Enumerate one candidate for each center, retaining three distinct pairwise nonadjacent leaves. This enumerates each induced net exactly once: the degree-three centers and degree-one leaves are intrinsic, and the matching fixes leaf ordering. The original graph has no such tuple. For each of the 78 unordered pairs (34 deletions, 44 additions), repeat on the toggled graph. All are positive; minimum witness count 1, sum 207. The [standalone checker](../sims/net13_agent9.py) encodes the edge list literally and performs this exact enumeration.

## Literal Lean kernel theorem

[sims/Net13.lean.gz](../sims/Net13.lean.gz), compressed Git blob 985bdc3f5397aa016d9a248d2fb0686a6051496e, uncompressed Git blob 976f852a5c3bc8ce2a0028191f40910e2f24e5cd, imports the exact generic model [sims/Spider9.lean.gz](../sims/Spider9.lean.gz) (blob 7b3afe5d3c6847410631a9880b9b0cf042acd383). It proves adjacency symmetry and looplessness, an exact equivalence between the ordered center/leaf search and the injective Spider predicate in the generic model, exhaustive original absence, validity of one explicit witness for every ordered distinct pair (156 orientations), and finally net13_saturated : Saturated Adj 3. No opaque external graph checker or custom axiom.

Replay with Lean 4.36.0-rc2 (Std only):
```sh
mkdir -p /tmp/net13
gzip -dc sims/Spider9.lean.gz > /tmp/net13/Spider9.lean
gzip -dc sims/Net13.lean.gz > /tmp/net13/Net13.lean
cd /tmp/net13
lean -o Spider9.olean Spider9.lean
LEAN_PATH=. lean Net13.lean
```
Actual replay 08:24 UTC: graph_netfree_ordered depends on [propext, Quot.sound]; all_pairs_protected and net13_saturated depend on [propext, Classical.choice, Quot.sound]. All proofs use kernel-checked decide, not native_decide or sorry. The positive theorem is independent of the claw-free impossibility proof and uses the same literal two-sided saturation definition.

## Consequences and limits

The net and its complement (the 3-sun) cannot be negative examples for original Problem 8.1. The certificate makes no claim that 13 is minimal or that all larger full thin spiders have positive saturation. The general claw-free obstruction remains true. A negative-family approach via full thin spiders must now begin with m>=4 and address unrestricted hosts. The original infinitude question stays open; no verified original count changes.
