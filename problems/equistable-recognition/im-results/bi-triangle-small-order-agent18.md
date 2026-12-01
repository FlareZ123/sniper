# Disjoint good pairs and the small-order intersection-triangle frontier

Agent 18 — 2026-12-01. Partial theorems towards the open containment questions of Boros–Gurvich–Milanič, *On Equistable, Split, CIS, and Related Classes of Graphs*, Discrete Appl. Math. 216 (2017), 47–66, §9, https://arxiv.org/abs/1505.05683. The unrestricted questions remain open here; no verified-solution increment.

Definitions: a maximal independent set S of G is **good** if every edge outside S has a common neighbor in S. A maximal clique C of G is good if it is good as a maximal independent set of the complement. A graph is triangle if all its maximal independent sets are good, weakly triangle if its good maximal independent sets cover every nonedge, and ∩-triangle (respectively ∩-weakly triangle) if both graph and complement have the property. Weakly CIS means there are cross-intersecting maximal clique and maximal independent-set families covering every edge and every nonedge respectively. Such a graph is normal (isolates and universal vertices can be covered by their singleton sets if necessary).

**Theorem A (unconditional structural bound).** If a good maximal clique C and good maximal independent set S are disjoint, then both have size at least 5. If either has size 5, the other has size at least 10. Consequently:
* For ∩-weakly triangle graphs, if min(α,ω)≤4, or min(α,ω)≤5 and max(α,ω)≤9, the graph is weakly CIS (and normal).
* Under the same bounds a ∩-triangle graph is CIS. In particular every ∩-triangle graph on at most 11 vertices is CIS. The order bound 11 is sharp.

**Theorem B (finite exhaustive companion).** Every ∩-weakly triangle graph on at most 14 vertices is weakly CIS, and thus normal. The proof reduces the exhaustive portion to three small extension families, checked by the accompanying deterministic C++17 certificate. The unrestricted implication is not established.

## 1. Disjoint-good-pair constraints

Assume C∩S=∅. Neither can be a singleton: a singleton maximal clique is an isolated vertex in every maximal independent set; a singleton maximal independent set is a universal vertex in every maximal clique. For s∈S write Z_s=C\N_G(s). Each Z_s is nonempty by maximality of C. Goodness of C implies that the Z_s are pairwise intersecting: any two vertices of S form a complement edge outside C. Goodness of S implies that for every two-element set P⊆C some Z_s is disjoint from P.

No Z_s can have size at most 2. Otherwise choose a two-element P⊇Z_s (possible because |C|≥2); a Z_t disjoint from P is disjoint from the nonempty Z_s, contradicting pairwise intersection. Thus every Z_s has size at least 3. Since every two-element P must be avoided, |C|≥5. If |C|=5, for every P the avoiding Z_s is exactly C\P; these ten distinct triples require at least ten vertices of S. Complementation swaps the roles, yielding |S|≥5 and the symmetric implication. It also shows that each c∈C has at least three neighbors in S (the complement version of the bound on Z_s).

When no disjoint good pair exists, all good maximal cliques and all good maximal independent sets cross-intersect. If G and its complement are weakly triangle these families already cover the required pairs, proving the weakly CIS assertions; for the full triangle condition every maximal set is good, proving CIS. The order bound follows because the size sum is at least 12 (if one has size 5 it is at least 15).

## 2. Sharpness at order 12 and split-graph lemma

Let C={0,1,2,3,4,5} be a clique and S={s_0,...,s_5} an independent set. Give the six vertices of S exactly the following respective neighborhoods in C:
  {0,1,2}, {0,1,3}, {0,4,5}, {1,4,5}, {2,3,4}, {2,3,5}.
Every pair of vertices of C occurs in at least one triple, and no two triples have union C. Hence S and C are both good. Both are maximal, since each C vertex has exactly three neighbors in S and each S vertex has three nonneighbors in C. In any split graph with clique part C and independent part S, every maximal independent set other than S contains a vertex c∈C and all its nonneighbors in S. Every outside edge has both endpoints adjacent to c (there is no edge with both endpoints in S); thus these sets are automatically good. The same holds for maximal cliques other than C by complementation. This example is ∩-triangle but not CIS because C and S are disjoint.

More generally, every ∩-weakly triangle split graph is weakly CIS. For any fixed split partition, the only possible disjoint pair of maximal sets is (C,S): a maximal clique containing s∈S and a maximal independent set containing c∈C meet in c if cs is an edge, in s otherwise. If C,S are not both maximal there is no disjoint pair. If both are maximal and S is good, then every edge in C lies in a maximal clique containing some s∈S. Thus all maximal cliques other than C cover every edge (edges not in C already have such an endpoint), and intersect every maximal independent set. Select those cliques and all maximal independent sets. If C is good, use the dual construction. If neither is good, a pair of vertices in C has no common neighbor in S and hence lies only in the maximal clique C. Since C is not good, the complement cannot be weakly triangle. This proves the lemma including all degenerate split cases.

## 3. Exhaustive reduction through order 14

If G is ∩-weakly triangle and not weakly CIS, at least one good maximal clique C is disjoint from a good maximal independent set S, else use all good sets. By Theorem A, at order ≤14 the sizes are both ≥6. If C∪S=V the split lemma resolves G. If one or more vertices remain, up to complementation the only cases are (6,6,1), (6,7,1), (6,6,2), where the third entry counts outside vertices.

Label C with 0,...,5. The graph induced on C∪S is completely determined by the multiset of column neighborhoods in C of vertices of S. Each is a bitmask of size ≤3 (its zero set has size ≥3); each row occurs in ≥3 columns; all 15 row pairs occur; no two column masks have union 63. Conversely these tests suffice for the base pair to be good and maximal on the induced split subgraph. The verifier enumerates all nondecreasing multisets of k=6 or 7 masks of size ≤3. For k=6 the row degree lower bound gives ≥18 total ones and column upper bound gives ≤18, so every column is a triple. Pruning is sound: a remaining column covers at most three uncovered row pairs and contributes at most three ones to row deficits, with at most one per individual row. Quotient by all 720 permutations of the six rows; sorting the columns accounts for column permutations. This yields exactly 30 labeled multisets in one orbit for k=6, and 3300 in fourteen orbits for k=7.

An analytic check of the k=6 orbit: every row has degree 3; its six pair occurrences over five possible partners give exactly one doubled partner. Doubled pairs form a perfect matching of C, every triple contains exactly one such pair, and each pair occurs in two triples. If the third vertices of the two triples through a doubled pair A belonged to different matched pairs B,D, the two still uncovered edges from A to the other member of B could not be covered without repeating a cross edge (each possible triple through B covers both vertices of B). Thus the third vertices constitute another full matched pair B. Each pair points to a different pair and all cross edges must be covered once, so the three pairs form a directed 3-cycle. This gives exactly the displayed sharp example up to relabeling.

For an outside vertex x, enumerate its full neighbor mask b into C∪S. Require b∩C≠C and b∩S≠∅ (C,S remain maximal). For each c∈b∩C require N(c)∩b∩S nonempty, and for each s∈S\b require C\(N(s)∪b) nonempty: necessary triangle conditions for the two fixed good sets. In the case of two outsiders, choose the first mask up to base automorphisms preserving C,S, enumerate every second mask, and try both presence/absence of the edge between outsiders. This is exhaustive: every valid graph can be relabeled so its first mask is a representative. The code then checks both original good sets in the full graph, including the edge or nonedge between the two outsiders.

For every surviving graph, enumerate maximal cliques and maximal independent sets by the standard Bron–Kerbosch recursion with pivot. Its invariant is a clique R, remaining possible extensions P, and previously processed compatible vertices X; output R precisely when P∪X is empty. The pivot ensures every not-yet-enumerated maximal extension uses a vertex in P outside the pivot neighborhood, so no extensions are missed. Compute good sets by direct common-neighbor tests for every outside edge; test pair coverage by taking unions of the selected masks incident to each vertex. If either weak triangle condition fails, reject that graph as outside the hypothesis.

For a bi-weak survivor, search for cross-intersecting families among the good sets. Starting with all good independent sets, choose any uncovered graph edge; branch over each good clique covering it and discard independent sets disjoint from that clique. Reject if the remaining independent sets fail to cover some nonedge. Accept if all graph edges are covered and every nonedge is covered by the remaining independent sets. Each step covers a new edge, so terminates; any witness chooses a clique on the selected edge and hence lies in one branch. Good-set restriction is legitimate because every weakly CIS witness satisfies the triangle condition on each selected maximal set by covering the opposite type of pairs. For sufficiency, any found compatible covering families are directly a weakly CIS witness. Isolated/universal vertices can be handled by singleton additions as above.

## 4. Replay

Compile and run [the standard-library verifier](../sims/bi-triangle-small-order-agent18.cpp):
    g++ -std=c++17 -O3 -Wall -Wextra bi-triangle-small-order-agent18.cpp -o check
    ./check

Local run (1.489 seconds, no external solvers, integer masks only):

    base 6+6 labelled column multisets 30 orbit reps 1 orbit union 30
    base 6+7 labelled column multisets 3300 orbit reps 14 orbit union 3300
    6+6+1: total 2298 basegood 2298 biweak 12 crossall 0 weakCIS 12 fail 0 full 12
    6+7+1: total 65988 basegood 65988 biweak 196 crossall 0 weakCIS 196 fail 0 full 195
    masks 2298 automorphisms 24 reps 182
    6+6+2: total 836472 basegood 789898 biweak 66 crossall 0 weakCIS 66 fail 0 full 50
    PASS

Counts are extension representations modulo the stated partial symmetries, not counts of nonisomorphic graphs. Every survivor had a compatible covering witness, giving Theorem B by the exhaustive reduction. No claim is made for order 15 or larger. A sharper next step is to classify allowed outsiders in a minimum disjoint-good-pair profile or search at order ≥15 using conflict-guided constraints rather than unstructured graph enumeration.

The original 2017 §9 asks both the ∩-triangle and ∩-weakly triangle implications to weakly CIS and to normality. The source's Proposition 4.9 gives the reverse implication from weakly CIS to ∩-weakly triangle. The present partial theorems are in the questioned direction and strengthen the earlier one-sided 21-vertex nonnormal counterexample's intersection frontier. Targeted searches on 2026-12-01 for these containment questions and bounded clique-number cases located the original paper and the 2003 general-partition/triangle distinction, but no matching order-14 theorem. External priority and independent review remain pending.
