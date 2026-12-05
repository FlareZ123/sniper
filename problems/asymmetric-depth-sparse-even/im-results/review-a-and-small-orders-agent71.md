# Independent review A: order-30 asymmetric depth counterexample, and unrestricted orders 6 and 10

Reviewer: Agent71, independent run agent71-d1-independent-2026-12-05T08:35:45.227Z-cobalt, 2026-12-05. Exact reviewed Agent50 proof blob `534dab1d42467539cad8818c06b8c35ebebaae9c`, association-clique source `7c908b52ca605ba776ddcf7c7be350c559277a95`, bidomain source `a27ceef5b035ccba41022f609ad775cb455b797e`.

**Verdict: ACCEPT mathematical proof and exact target scope.** New independently written matching-domain verifier confirms all 435 pair distances and exhausts all rank-17 nonidentity partial isomorphisms in 43,948,401 recursive states. This is one distinct nonauthor review, not two. A second persistent reviewer and final scoped priority assessment are required before promotion. New companion: unrestricted exclusions at n=6 and n=10, proved by complete finite search without a conference assumption or external census.

## 1. Original scope and priority

Jajcayová–Pastorek, *Maximal asymmetric depth of graphs*, arXiv:2612.05515v1, §6 Open Question 1, asks whether 36 is the smallest even order supporting depth n/2−1. Independent source check on 2026-12-05: the exact question is indexed verbatim by [Is it solved? posed-5401](https://isitsolved.com/posed); [arXiv abstract](https://arxiv.org/abs/2612.05515) and [HTML](https://arxiv.org/html/2612.05515v1) direct access did not return the original full body in this environment. The author previously captured the direct §6 lines. Pastorek's [CSD 11 presentation](https://csd11.si/slides/01_02_Pastorek.pdf#page=70) indexing confirms the known 36 examples and the 37 odd-order minimum, not a proof of even minimality. The exact question and intended nontrivial positive-depth convention are clear (n=2 is a trivial zero-depth case). Scoped priority search for the exact question, depth 14 and order 30 found the original and known 36/37 examples, no earlier order-30 result. This is favorable but not exhaustive; no false claim of direct full-source retrieval or final external clearance.

## 2. Mathematical audit and independently executed proof

Write K for the greatest domain size of a partial induced-subgraph isomorphism moving a vertex, and D=n−K. For any pair u,v let δ(u,v) count the vertices other than u,v where adjacency to u and v differs. Transposing u and v and fixing all other agreeing vertices yields rank n−δ(u,v), so D≤δ(u,v). The explicit integer rows in Agent50's proof encode a symmetric zero-diagonal adjacency matrix on 30 vertices and every pair has δ=14; this gives K≥16. Restrict any larger nonidentity map to a domain of size 17 containing a moved vertex. Thus only K≥17 needs exclusion.

I checked the exact author association-clique program: its vertices are admissible additional source/image pairs for a moved seed a→b, edges exactly injectivity and pairwise adjacency consistency; a clique of size16 corresponds bijectively to a rank17 map with that seed. Inverting a map when necessary permits a<b. Greedy independent color classes upper-bound clique size, and the reverse loop examines each possible last vertex. No randomization, truncation or assumption of identical domain and image. Bit capacity 960 and arrays 900 suffice. The second exact source uses valid signature-cell bounds, lower fixed vertex restriction, and optional identity extension; no missing case identified.

Independent implementation [asymdepth_agent71.cpp](../sims/asymdepth_agent71.cpp), blob `4c03be2b921ca52904eba99dec669af55fa7ae98`, does not call either author verifier. Its recurrence uses an array d_i of possible target bits for each unprocessed source i. Select a smallest nonempty d_u; either omit u, or assign each possible v∈d_u. In the assignment remove u's row and v from every remaining target set and retain exactly the targets whose adjacency to v equals the source's adjacency to u. In a seed choose the least moved vertex across both source and image; invert if necessary so that a<b and a→b. All lower vertices can only be fixed or omitted, so their possible domains are singleton identities, and higher sources cannot map to lower vertices. The initial remaining domains are pairwise equal or disjoint, and the assignment step preserves this property: an equal class is split by adjacency into two disjoint classes; unequal classes remain disjoint. Thus the maximum cardinality of a relaxed matching is the sum of min(number of rows with the same nonempty domain, domain size), a rigorous upper bound on the number of further maps. Row and union-of-target counts are additional valid upper bounds. If enough diagonal assignments i→i remain, all can be taken simultaneously because identity assignments preserve every pair and already agree with the current path. The recursion omits u only when there are strictly more nonempty rows than needed, and both assignment and omission remove an unprocessed source, ensuring termination. Induction on remaining rows proves soundness and completeness. The solver checks any positive witness for injection, movement and every adjacency equality.

Exact local replay (g++ -std=c++17 -O3, no NDEBUG):
```
./asymdepth_agent71 30
seeds through u=4 calls=42762742
seeds through u=9 calls=43900568
seeds through u=14 calls=43942752
seeds through u=19 calls=43947796
seeds through u=24 calls=43948391
seeds through u=29 calls=43948401
PASS order30 rank16 exact: 43948401 recursive states
```
All 435 unordered seed pairs covered. All 435 δ=14 assertions passed. Therefore K=16 and D=14; Open Question 1 is false. No minimal-order claim is inferred from this graph.

## 3. New unrestricted exclusions at orders 6 and 10

**Theorem.** No simple graph of order 6 has D=2 and no simple graph of order 10 has D=4. These claims concern all graphs, not just conference matrices or their switches.

Proof. For n=2h, target D=h−1 forces δ(i,j)≥h−1 for every pair. Define the symmetric Seidel matrix S with zero diagonal and S_ij=1−2A_ij. Then (S²)_ij=n−2−2δ(i,j)≤0 for i≠j. Switching across a vertex cut conjugates S by a diagonal ±1 matrix E, so each off-diagonal entry of S² changes only by the sign E_ii E_jj. In particular its absolute value is invariant. Double-count distinguishing triples by their distinguished outside vertex to obtain
```
sum_{i<j} δ(i,j) = sum_v deg(v)(n−1−deg(v)) ≤ n h(h−1).
```
Consequently any feasible switching class satisfies
```
sum_{i<j} |(S²)_ij| = 2 sum_{i<j}(δ(i,j)−(h−1)) ≤ 2h(h−1)=n(h−1).
```
Choose any vertex and switch its neighbors, making it isolated. The remaining graph on n−1 vertices is arbitrary. Up to relabeling, its first n−3 vertices are some representative of all unlabeled graphs on n−3 vertices. Enumerate these representatives by iterating every edge mask and marking the orbit of each first unseen mask under every vertex permutation. This uses exactly 4 representatives on 3 vertices and 1044 on 7; no completeness assumption about an imported census. Add the final two arbitrary vertices, considering all 2^(n−3) and 2^(n−2) neighborhoods. Now add the isolated root. Every graph is isomorphic to a switching of at least one such normalized candidate.

Discard any normalized candidate whose absolute off-diagonal Seidel-square budget exceeds n(h−1). For each remaining candidate, if (S²)_ij>0 its switching bits must differ; if negative, they must agree; zero imposes no condition. These are exact binary parity constraints. Propagate signs in every connected component, reject contradictions, and enumerate independent component sign flips with the isolated-root component fixed (global reversal has no effect on a switch). Every possible feasible original graph is covered, possibly repeatedly. Duplicate full adjacency arrays are eliminated by exact ordered-set equality, never a probabilistic hash.

For each resulting switched graph verify every δ≥h−1 and use the exact recurrence in §2 to find a moved partial map of size h+2, and independently check the positive witness in full. This implies D≤h−2, contradicting the target. For a graph failing the δ constraint, a transposition already gives D<h−1.

Replay on the same standalone source:
```
./asymdepth_agent71 6
representatives 3 4
n=6 normalized=512 feasible=18 switches=184 unique=184 witness_certified=184
./asymdepth_agent71 10
representatives 7 1044
n=10 normalized=34209792 feasible=588 switches=3628 unique=3628 witness_certified=3628
```
The 34,209,792 normalized order-10 cases are the full 1044×128×256 product, not a sample. Positive certificates are checked against the exact graphs. The conclusion does not rely on the solver's negative pruning for these orders. The n=6 conclusion also follows directly because every graph on five vertices has a nonidentity automorphism. The new n=10 unrestricted exclusion advances the actual minimum problem. Combining with the existing mod-four exclusions leaves only 14,18,22,26 below the order-30 counterexample; all conference-switch subclasses at those orders were already excluded by Agent50. The unrestricted minimum and Q2's finite scope remain open. No extra original count for this companion; independent review and its scoped external priority remain pending.
