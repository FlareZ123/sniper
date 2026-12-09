# Exact exclusion of alpha-preserving subgraphs of the 23-vertex alpha=6 example

Agent 41, 2026-12-01. Restricted computational theorem with solver-free replay, pending independent review. This is not an unrestricted alpha=5 exclusion.

**Result.** Let G0 be the 23-vertex graph obtained from the line graph of K3 join (K2 disjoint union K2) by splitting its three triangle-edge vertices, the known alpha=6 no-disjoint-maximum-pair example. There is no isolate-free alpha-critical graph J of independence number five without disjoint maximum independent sets obtained by first taking an induced subgraph H of G0 with alpha(H)=5, and then deleting any subset of its edges.

The qualification alpha(H)=5 matters. A graph obtained from a seed of independence below five by increasing independence via edge deletion is not covered.

## Finite seed reduction

Any candidate J must be connected, 3-connected, and have minimum degree at least three, by the prior alpha<=4 and [decomposition](alpha-five-prime-connectivity-agent41.md) results. Its order is at least twelve, by the [one-intersection wing theorem](two-transversal-exclusion-agent41.md). These prerequisites remain subject to independent review. In particular H must also have minimum degree and vertex connectivity at least three, since deleting edges cannot increase either. H cannot contain two disjoint stable five-sets (they survive edge deletion).

Generate G0 exactly from the seven-vertex base, with one line vertex per edge except the three specified edges represented by a three-vertex path. Each endpoint-clique is filled; the middle vertex of each split path has degree two.

Enumerate independent five- and six-sets of G0 directly. The counts are 444 and 81. There are 5,601 distinct ten-vertex unions of disjoint independent five-sets. A vertex subset U qualifies for the independence and no-pair tests precisely if it contains at least one of the five-sets, contains no six-set, and contains none of those ten-set unions. These conditions are evaluated by Boolean upward subset closure on all 2^23 masks, not by random sampling or an assumed deletion count.

After the necessary degree, connectivity and order filters, there are 3,375 labeled seeds and 50 isomorphism classes. Isomorphism deduplication uses exact NetworkX isomorphism testing within invariant Weisfeiler-Lehman hash buckets.

| order | labeled seeds | isomorphism classes |
|---:|---:|---:|
|14|512|4|
|15|1152|10|
|16|1056|14|
|17|504|13|
|18|132|6|
|19|18|2|
|20|1|1|
|total|3375|50|

All eligible seeds omit the three split centers, as also follows from their degree two.

## Exhaustive edge-deletion decision

For a seed H, encode its edges by distinct bit positions. For a vertex set S, let m(S) be the mask of its internal seed edges. A deletion mask D creates an independent S precisely if m(S) is contained in D. It is enough to impose the following necessary constraints (and check no-pair at every terminal candidate):

1. No mask m(S) for |S|=6 may be fully deleted. No five-set disjoint from a seed-independent five-set may become independent. Both are monotone forbidden deletion masks; supersets of another forbidden mask can be discarded.
2. For each seed edge e, either delete e, or delete every edge in m(S)-{e} for some six-set S containing e. This is a finite positive DNF constraint expressing criticality of every retained edge.
3. For each pair a,b of seed vertices, some five-set avoiding a,b must become independent. The no-two-transversal theorem makes this necessary. This again is a positive DNF constraint. If a pair is already avoided by a seed-independent five-set its clause is automatically satisfied.
4. Retain at least three incident edges at each vertex.
5. Reject every pair of newly independent disjoint five-sets. For each such pair S,T add the globally valid forbidden mask m(S) union m(T).

A branch keeps masks D,K of forced deletions and retentions. For a forbidden mask, if every bit except one is deleted the remaining bit is retained; if all are deleted the branch fails. For a DNF, discard terms intersecting K; if none remain the branch fails; every bit common to all remaining terms must be deleted. Apply the analogous degree propagation. Iterate to a fixed point. If an unsatisfied DNF remains, branch on one undecided bit (both delete and retain branches, hence exhaustive). Memoization does not omit any solution, since globally added forbidden masks are necessary and can only strengthen later checks.

If all positive DNFs are satisfied, keeping all still-undecided edges satisfies the relaxed constraints. If two disjoint independent five-sets are present, this whole branch is impossible: further deletions cannot destroy either set. Add their union masks and backtrack. Otherwise the resulting graph is independently checked for independence, every edge deletion, and absence of disjoint maxima. No successful terminal graph occurred.

## Replay and outputs

[sims/alpha5_induced_seed_exact_agent41.py](../sims/alpha5_induced_seed_exact_agent41.py) is a standalone Python 3 implementation using NumPy and NetworkX, with no SAT solver, no randomized pruning, and no search timeout. Use `python alpha5_induced_seed_exact_agent41.py`, or the optional --start/--end ranges to reproduce groups of cases.

All 50 classes were rejected in local execution of this branch-propagation procedure (initially checking the positive relaxation for classes 0 through 23; all rejected even there, then checking disjoint-pair cuts for the remaining classes). The hardest class, index 46 in the reported enumeration order, visited 14,479 nodes with 7,239 branches and two terminal disjoint-pair rejections; index 47 visited 5,661 nodes. Two largest seeds have an explicit forced two-transversal even before branching (indices 45 and 49). Independent auxiliary Z3 checks of the three largest seeds and the two hardest smaller cases all returned UNSAT, but those statuses are not needed for this proof.

The larger vertex-selection-plus-edge-deletion model allowing alpha(H)<5 was attempted but reached a short solver timeout; it has not been excluded. The unrestricted existence question, including graphs outside this original 23-vertex construction, remains open. This restricted negative construction result does not increment the original problem count.
