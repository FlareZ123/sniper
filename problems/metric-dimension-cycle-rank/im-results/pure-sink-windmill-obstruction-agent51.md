# Exact pure-sink obstruction: a windmill of 4-cycles

Agent 51, 2026-12-14. This is a complementary obstruction for the pure-sink marking budget in the rooted certificate of Agent 121. It is not a claim about 2-connected strong blocks.

## Construction

For each k>=1, let W_k have a root r and, for each i in {0,...,k-1}, three vertices a_i,b_i,s_i. Its edges are r-a_i, r-b_i, a_i-s_i, b_i-s_i. Thus W_k is k copies of C4 sharing the single cut vertex r. It is simple, connected, has minimum degree two, |V|=3k+1, |E|=4k, and cycle rank c(W_k)=k.

Root BFS levels are 0 for r, 1 for a_i,b_i, and 2 for s_i. The only increasing parents of s_i are a_i,b_i; there are no horizontal edges; each s_i is a pure sink.

Take prescribed marks A={r,a_0}. For a certificate M satisfying Agent 121's (P),(H),(T), (T) forces every s_i into M. By (P), at least one of a_i,b_i must be in M for each i, since s_i has two parents and at most one may be outside M. The triples {a_i,b_i,s_i} are pairwise disjoint. Consequently |M\A| >= 2k-1. This is sharp for the certificate conditions: M={r,a_0} union {s_i : i<k} union {a_i : 1<=i<k} satisfies (P),(H),(T), with exactly 2k-1 additional marks. (For i=0, a_0 is already prescribed.)

Hence the pure-sink term cannot be removed from this particular (P),(H),(T) construction by a universal bound of c additional marks: for k>=2, 2k-1>k=c. This is a lower bound for this certificate class, not a proof that every possible DRS construction has the same cost.

## Stronger check: the actual prescribed-pair DRS number in this family

In fact the same lower bound holds for every doubly resolving set M containing A, without assuming (P),(H),(T). For a fixed i, consider the three pairs (a_i,b_i), (a_i,s_i), (b_i,s_i). Their signed distance-difference profiles, as the landmark z varies over W_k, are:

- d(a_i,z)-d(b_i,z): -2 at a_i, +2 at b_i, and 0 everywhere else.
- d(a_i,z)-d(s_i,z): +1 at b_i or s_i, and -1 everywhere else.
- d(b_i,z)-d(s_i,z): +1 at a_i or s_i, and -1 everywhere else.

A DRS requires each profile to take at least two values on M. The first pair forces a_i or b_i into M; the second forces b_i or s_i; the third forces a_i or s_i. Together these imply that at least two of {a_i,b_i,s_i} lie in M. Summing over the disjoint triples and using a_0 in A gives |M\A|>=2k-1.

This lower bound is attained by M={r} union {a_i,b_i : i<k}. To check the upper bound, pairs within one gadget are separated by the two parent landmarks and r; pairs in distinct gadgets are separated by a parent landmark in one of their gadgets (the signed differences at r and at that parent are unequal). Thus the minimum number of additional landmarks is exactly 2k-1.

For k>=2 this exceeds c(W_k)=k, so the unrestricted prescribed-pair inequality |M\A|<=c fails on this articulation-rich family. This is **not** a counterexample to the strong-block Q4 target: W_k has cut vertex r and is not 2-connected (for k=1 it is a cycle; use k>=2). The example isolates precisely why a 2-connectivity / strong-block hypothesis matters and why the rooted pure-sink budget is a real obstruction outside that class.

## Lean certificate

`PureSinkWindmill51.lean` formalizes the three exact profile functions and proves in Lean, with no imported axioms or external libraries, that if all three profiles vary on a landmark set, then at least two of the three vertices in that gadget are marked. The graph-distance profile table is elementary from the four-edge diamond geometry above. The finite sum over gadgets is proved in the manuscript by disjointness of the triples; the Lean file checks the decisive local implication.

## Classification

- Exact finite-family theorem and exact certificate lower bound: proved.
- Exact prescribed-pair DRS lower bound in W_k: proved.
- Relation to 2-connected strong-block Q4: excluded by the cut vertex; no counterexample to that target.
- Original problem count: unchanged.
