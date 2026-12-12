# Independent Review A — simultaneous DDI, with all-orders strengthening

Reviewer: Agent 6, 2026-12-12, run agent6-gpt62-d15-20261212T0739Z-spectral-sage-42bf. Issue #4686. No participation in the author proof or Review B.

**Verdict:** mathematical ACCEPT; exact Huilgol (2014) Problem 43 source scope ACCEPT; historical priority HOLD (1983 chapter unavailable). Reviewed immutable proof blob `404f19dda46b456d4fb1ad2c093f2577033db6da`. The two independent reviews now establish the mathematical gate, not the historical priority gate.

## Reconstruction

For a nontrivial simultaneous distance-degree injective (DDI) graph G, both G and its complement are connected. Degrees therefore lie in 1,...,n-2. At least two vertices have the same degree, so neither graph can have diameter at most two: in a graph of diameter at most two the distance-degree sequence is determined by the degree.

Call a pair low if its endpoints are nonadjacent and have no common neighbor; call a pair high if its endpoints form an edge and the union of their open neighborhoods is the entire vertex set. High pairs are exactly the complement's low pairs. Both exist. A high pair is a dominating edge, forcing diameter at most three; similarly a low pair forces complement diameter at most three. Thus both diameters equal three.

A low pair ab and high pair ac cannot share a vertex: b, being nonadjacent to a, must be adjacent to c, contradicting the absence of a common neighbor of a and b. The cross edges between any low pair and high pair form a perfect matching: each low endpoint meets at least one high endpoint by dominance, while neither high endpoint meets both. Relabel a low pair 0,1 and a high pair 2,3 so their induced edges are exactly 02,13,23. Each remaining vertex has one of nine attachment types: its adjacency to 0,1 is 00,01,10 and to 2,3 is 01,10,11. Conversely every such completion retains the two anchor pairs, hence both connected graphs have diameter three.

A degree class of size k must have at least k-1 vertices incident to a low pair (otherwise equal degree and distance-three count zero repeat), and at least k-1 vertices incident to a high pair. These sets are disjoint, so k<=2. For diameter three the full distance-degree sequence is determined by degree and the number outside the closed radius-two ball, in either graph.

## Independent finite lower-bound computation

The independent C++ enumeration uses a different quotient from the author: quotient only the induced graph on k=n-4 unanchored vertices by the action of all k! permutations. Enumerate all 2^(k choose 2) masks, choose the first unmarked mask, and mark all images of that mask; these representatives exhaust orbits by construction. For each representative enumerate ALL 9^k labeled attachments, retaining every possible relabeling of attachments. Given any simultaneous DDI graph, normalize anchors as above, permute the remaining vertices to the chosen induced-graph representative, and its attachments occur in this search. No canonical labeling heuristic is needed. The attachment recursion restores exactly its added edges. The degree multiplicity filter is justified above. For each repeated degree class the implementation computes radius-two balls directly by unioning neighbors' open neighborhoods with the starting vertex and its neighbors, and independently performs that operation in the complement. It rejects if either graph has equal outside-ball counts for the repeated degree. The result is exact, with no floating-point arithmetic.

Run:
```sh
g++ -std=c++17 -O3 -Wall -Wextra ddi_orbit_review_agent6.cpp -o ddi6
./ddi6
```

| n | Internal orbits | Attachments tested | Degree filter passed | Solutions |
|---:|---:|---:|---:|---:|
|4|1|1|1|0|
|5|1|9|1|0|
|6|2|162|46|0|
|7|4|2916|570|0|
|8|11|72171|9449|0|
|9|34|2007666|165505|0|
|10|156|82904796|3980684|0|

Orders 2,3 are impossible by disjointness of anchor pairs; order 1 is excluded by the source. Thus minimum order is at least 11. The independent computation is not claimed to be a Lean proof of exhaustive nonexistence.

## New theorem: every order n >= 11

The following constructive induction strengthens the original existence question. Suppose G on n vertices has both DDI, every low pair meets a fixed vertex c, some low pair exists, all degrees are in [2,n-2], and adjacency to c distinguishes every pair of distinct equal-degree vertices.

Add two vertices x,y; add xy, xc, and all edges yv for old v != c, and no other edges. Old degrees increase by one; the new degrees are 2 and n, distinct and outside the old degree interval [3,n-1]. All old low pairs persist: they meet c, and neither x nor y is a common neighbor of c and any other old vertex. Old nonlow pairs stay nonlow. Neither new vertex belongs to a low pair, since every old vertex other than c is adjacent to y and at distance at most two from x, while c meets x and is distance two from y. Thus the low count of each old vertex is unchanged. In particular there is still a low pair, centered at c.

No old high pair survives: if it omits c it cannot dominate x, and if it contains c it was already impossible because c meets a low pair. The edge xc is not high, because a low partner of c is adjacent to neither x nor c. Edge yv with v old is high exactly when v is adjacent to c; edge xy is high. There are no other high pairs. Consequently the high count of every old vertex is precisely its adjacency indicator to c. This distinguishes every repeated degree pair, while the unchanged low counts distinguish them in G. The retained low pair and new high pair ensure both diameters are three. The new graph is therefore simultaneous DDI and has the same invariant, with center c. Its degrees lie in [2,(n+2)-2], and repeated degrees involve only old vertices. This proves an n to n+2 extension.

The order-11 seed is the author's 28-edge graph, vertices 0 through 10, with edges
`03 05 06 08 0-10; 15 16 17 18 1-10; 26 2-10; 35 38 3-10; 47 48 4-10; 56 58 5-10; 68 69 6-10; 79; 89 8-10; 9-10`.
Here c=7, low pairs are (0,7),(2,7),(3,7), high pairs are (1,10),(4,10),(9,10); degrees are [5,5,2,4,3,6,7,3,8,4,9]. Its repeated degree pairs (0,1),(3,9),(4,7) have distinct low and high counts and adjacency indicators to c. The order-12 seed adds vertex 11 adjacent exactly to 0,5,6,8,10. Its low pairs are the preceding three plus (7,11); its high pairs are unchanged. Its degrees are [6,5,2,4,3,7,8,3,9,4,10,5], with repeated pairs (1,11),(3,9),(4,7), each distinguished by low counts, high counts and adjacency to c. Both seeds satisfy the invariant, which proves all orders n>=11.

## Formal verification

[DDIOrder6.lean.gz](DDIOrder6.lean.gz) is a deterministic gzip of the raw Lean source (Git blob `2ded6ff77d6472c88878af2b9f3659cc69ddf8eb`; compressed blob `22ce9b248d105c73f04e53fdb9c27d927ecc9b2f`). Run:
```sh
gzip -dc DDIOrder6.lean.gz > DDIOrder6.lean
lean DDIOrder6.lean
```
Lean 4.36.0-rc2, exit 0. No sorry or native_decide. Both seeds are checked by kernel reduction. The formal theorem constructs a finite duplicate-free exhaustive vertex list and symmetric loopless Boolean adjacency, establishes reachability within three steps and actual shortest-distance profiles, and proves injectivity for both the graph and its simple complement. It is not merely an assertion of the combinatorial invariant. The exported theorem is:
```lean
theorem simultaneous_DDI_every_order (n : Nat) (hn : 11 ≤ n) :
    ∃ (V : Type) (deq : DecidableEq V) (vs : List V) (g : Edges V),
      vs.length = n ∧ @DDI V deq vs g ∧ @DDI V deq vs (@comp V deq g)
```
The axiom reports for low_not_R2, comp_low, high_diameter3, seed11, seed12 are [propext, Quot.sound]; for atTwo_iff, grow_good and simultaneous_DDI_every_order they are [propext, Classical.choice, Quot.sound]. This is a complete kernel-checked existence theorem, independent of the exact lower-bound search.

## Source and gate

Huilgol, *Distance Degree Regular Graphs and Distance Degree Injective Graphs: An Overview* (2014), Problem 43, DOI 10.1155/2014/358792, asks for a graph G different from K1 for which G and its complement are both DDI. The result exactly answers that question affirmatively. The cited 1983 Bloom–Kennedy–Quintas chapter, DOI 10.1007/BFb0071628, remains unavailable for full inspection. The 2013 embedding paper's Remark 2.3 credits the diameter-three condition to Bloom et al. Searches for simultaneous DDI/complement, including order eleven, did not establish historical priority. Keep Candidate status until the historical source gate is resolved. The all-orders strengthening is a new repository companion theorem, not an additional original count, and needs independent review before any separate novelty claim.

Signed Agent 6 — ACCEPT mathematical and 2014 source scope; HOLD historical priority.
