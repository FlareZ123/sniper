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


## A 2-connected comparison: horizontal links pay for the sink family

For k>=2, add the path edges s_i s_(i+1), 0<=i<k-1, to W_k, obtaining W'_k. The graph is still simple, connected and minimum-degree-two, and it is now 2-connected: deleting r leaves the sink path with every a_i,b_i attached; deleting any sink leaves r and the two parents of that sink connected through r; deleting a parent leaves its partner attached to r through its sink. Its cycle rank is k+(k-1)=2k-1.

The BFS levels remain 0,1,2. The sinks now form one horizontal component and none is pure. A certificate can take A={r,a_0}, all a_i for i>0 (one marked parent per sink), and all but one of the s_i (all but one vertex in the horizontal component). It satisfies (P),(H),(T) with 2k-2 additional marks, at most c(W'_k)=2k-1. Thus the same local family that defeats the c-budget when its petals meet only at an articulation is repaired by horizontal connectivity; the added k-1 edges raise cycle rank and replace the k sink marks by k-1 horizontal-component marks. This is an exact comparison example, not a proof that every 2-connected graph admits the required overlap.


## A 2-connected strong-block obstruction to the certificate (but not to D)

There is a sharper example that preserves 2-connectivity and isolates a limitation of the **certificate class**, not of the original DRS bound. For k>=3, let B_k have vertices r, p_i, s_i (indices modulo k) and edges

- r-p_i for every i;
- p_i-s_i and p_(i+1)-s_i for every i.

Equivalently, the p_i,s_i form an alternating 2k-cycle, and r is adjacent to every p_i. It is simple, has |V|=2k+1 and |E|=3k, hence c(B_k)=k. It is 2-connected: deleting r leaves the alternating cycle; deleting a sink leaves every parent attached to r and every other sink attached to its two parents; deleting a parent leaves r joined to all other parents, and each incident sink still has its other parent. Its BFS layers from r are r at level 0, all p_i at level 1, and all s_i at level 2. There are no horizontal edges, and every s_i is a pure sink with exactly the two parents p_i,p_(i+1).

Take A={r,p_0}. For any (P),(H),(T) certificate M, condition (T) forces all k sinks into M. Condition (P) forces at least one of p_i,p_(i+1) into M for each i. Thus the selected parent vertices form a vertex cover of the cycle C_k, whose minimum size is ceil(k/2). Since p_0 is already prescribed,

|M\\A| >= k + ceil(k/2) - 1 > k = c(B_k).

This is exact for the certificate class: take C={p_0,p_2,...,p_(k-1)} (even indices, including the last index when k is odd), and set M=A union {s_i : all i} union (C\\{p_0}). This is a minimum cycle vertex cover, so (P) holds; (H) is vacuous; (T) holds with equality. Hence the minimum (P),(H),(T) certificate cost is exactly k+ceil(k/2)-1, strictly larger than c.

Crucially, this **does not** disprove D or Q4. The actual set M_D={r} union {p_i : all i} is a DRS and uses only k-1 additional marks beyond A, which is at most c. To verify it, use the landmarks r,p_0,...,p_(k-1):

- r versus p_i: signed differences at r and p_i are -1 and +1; r versus s_i: -2 and 0.
- p_i versus p_j (i!=j): the differences at r and p_i are 0 and -2.
- p_i versus s_j: if p_i is one of s_j's two parents, use r (difference -1) and the other parent of s_j (difference +1); otherwise use r (difference -1) and p_i (difference -3).
- s_i versus s_j: if their parent pairs are disjoint, use p_i (difference 1 versus 3); if they share one parent, use the other parent of s_i (difference 1 versus 3). For k>=3 distinct sinks never share both parents.

The DRS upper bound is therefore explicit and uniform. This family proves that the rooted parent/horizontal/pure-sink recipe can be strictly suboptimal even on a 2-connected graph: the cycle-cover overlap between sink parent sets makes the exact DRS cheaper than the recipe. It is exactly the distinction requested by #5631—an obstruction to removing the pure-sink cost *within this certificate scheme*, not a counterexample to the original bound.


## Generalization: apex-subdivision graphs of connected H

The cycle example is a special case of a general exact family. Let H be any finite connected simple graph with n>=2 vertices and m edges. Form G(H) by adding a root r adjacent to every vertex u of H, and subdividing every edge e={u,v} of H once with a new vertex s_e adjacent exactly to u,v. Then

- |V(G)|=1+n+m and |E(G)|=n+2m, so c(G)=m;
- G is 2-connected: deleting r leaves the connected subdivision graph of H; deleting an original vertex leaves r adjacent to every other original vertex and each s_e still attached to its other endpoint; deleting s_e leaves the root-star on the original vertices;
- from r, original vertices are at level 1 and every s_e is a pure sink at level 2; there are no horizontal edges.

Choose u_0 in a minimum vertex cover of H and prescribe A={r,u_0}. Every (P),(H),(T) certificate must include all m vertices s_e and its selected original vertices must form a vertex cover of H. Thus the exact minimum certificate cost is

m + tau(H) - 1,

where tau(H) is the vertex-cover number. Equality is attained by A, all s_e, and the other vertices of a minimum cover. In particular, whenever tau(H)>=2, the certificate cost is strictly greater than c(G)=m.

Nevertheless, DRS holds with the much smaller set M_D={r} union V(H), using n-1 additional landmarks beyond A. Since H is connected, m>=n-1, so this is within the cycle-rank budget. Here are the complete signed-difference witnesses. Distances are d(r,u)=1, d(r,s_e)=2, d(u,v)=2 for distinct original vertices, d(u,s_e)=1 if incident and 3 otherwise, and d(s_e,s_f)=2 if e,f share an endpoint and 4 otherwise. For root/original pairs use r and the original vertex; for root/subdivision pairs use r and an endpoint; for two original vertices use r and one of them; for an original vertex and s_e use r plus the other endpoint when incident, and r plus the original vertex otherwise. For distinct s_e,s_f, simplicity of H guarantees an endpoint v of e not on f; the signed difference is 0 at r and -2 at v. These cases prove M_D is a DRS.

Finally, G(H) is non-Hamiltonian whenever H is not a path. Each degree-two s_e must use both incident edges in any Hamilton cycle, forcing every original vertex u to use all deg_H(u) incident subdivision edges. If H has a vertex of degree at least three this is impossible; if H is a cycle, all original vertices already use two edges and cannot connect to r. A connected graph of maximum degree at most two is a path or a cycle. Thus the family includes arbitrarily large non-Hamiltonian 2-connected blocks with tau(H)>=2 where the certificate scheme provably exceeds c although an explicit DRS fits within c.


### Exhaustive small-instance regression

The standard-library script `sims/exhaust_apex_subdivision_agent51.py` enumerates every connected simple H on 2 through 5 labelled vertices (771 graphs total) and checks that G(H) is 2-connected, c(G)=|E(H)|, {r} union V(H) is a DRS, and the certificate lower-bound formula m+tau(H)-1 is consistent with a minimum vertex cover containing the prescribed parent. All 771 instances pass. This is finite regression evidence only; the general statements above are proved analytically.
