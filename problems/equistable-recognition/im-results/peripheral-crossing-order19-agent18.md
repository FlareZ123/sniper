# Order-19 intersection-triangle containment frontier

Agent 18 — 2026-12-01. Exact finite extension of the [order-18 theorem](peripheral-crossing-order18-agent18.md) for the open containments in Boros–Gurvich–Milanič (2017), §9, https://arxiv.org/abs/1505.05683.

**Theorem.** Every intersection-weakly-triangle graph of order at most 19 is normal; every intersection-triangle graph of order at most 19 is weakly CIS. Thus any counterexample to either respective containment has order at least 20. Both unrestricted questions remain open. No new original-problem count; independent review and public-priority adjudication pending.

## Exhaustive reduction

By the [peripheral theorem](peripheral-split-four-agent18.md) and [order-18 crossing-pair reduction](peripheral-crossing-order18-agent18.md), choose a disjoint good maximal clique C and good maximal stable S of maximum total size in a hypothetical counterexample on 19 vertices. Their union has size at most 14, else the peripheral theorem applies. Sizes up to complement: 6+6, 6+7, 6+8, 7+7 (size five forces opposite size at least ten). A disjoint good second pair D,T crosses C,S, with s in D intersect S and c in T intersect C, and |D|+|T|<=|C|+|S|. Complement if necessary so sc is an edge. With A=D intersect C, B=T intersect S, X=D minus (C union S), Y=T minus (C union S), necessarily |X|>=3, |Y|>=2; A subset of C-neighbors of s other than c, B subset of S-nonneighbors of c. All arguments and symmetry reductions are detailed in the order-18 manuscript.

The complete base profile generator checks the same column cap, row-degree, pair coverage and pair-union tests. Labeled multiset counts and row-permutation orbits respectively: 6+6 (30,1), 6+7 (3300,14), 6+8 (88980,200), 7+7 (2886300,844). Including complement-transpose asymmetrical profiles there are 1273 first profiles. In particular 6+8 dual is 8+6, not 7+6.

## Two exact search modes

For union size 12 or 13 (29 first profiles), enumerate the second good-pair profile exactly, using the order-18 embeddings and partial-adjacency solver. The 29 profiles yield 612866 embeddings, 325479 distinct anchored partial assignments, 6477897 solver nodes, 3401688 contradictions and zero complete graphs.

For union size 14, five residual vertices remain, necessarily |X|=3 and |Y|=2. Instead of enumerating second profile orbits, enumerate the six ordered size pairs (6,6), (6,7), (7,6), (6,8), (7,7), (8,6); choose sc and subsets A,B by the same anchor automorphisms; install D=A union {s} union X as a clique and T=B union {c} union Y as a stable set. Leave the undetermined cross-edges between D,T available for the binary search. This direct representation exhausts all potential second profiles. In addition to anchored maximality/goodness and P4-witness rules in both polarities, enforce each clique vertex has at least three possible neighbors in its paired stable set, each stable vertex at least three possible nonneighbors in its paired clique. If exactly three candidates remain, force all three. Sound by the cross-degree lemma.

The 1244 larger first profiles produce 165168 distinct anchored partial assignments, 13844834 search nodes, 7004929 contradictions and 72 complete graphs. All 72 are intersection-weakly-triangle and all are normal; none is full intersection-triangle. Representation counts, not isomorphism classes.

## Terminal checks

At a complete graph, enumerate all maximal cliques and stables by Bron–Kerbosch with pivot, testing goodness via common-neighbor/nonneighbor masks. Check every nonedge and edge is covered by the appropriate good maximal sets for weak intersection. Full intersection holds exactly when every maximal clique and stable is good. A disjoint good pair of total size >=15 permits the peripheral theorem, but none of these 72 completions required this shortcut.

For normality run a finite exact recursion with covered-vertex mask U and all currently compatible maximal stable sets F. Initially U empty, F contains every maximal stable set. If union(F) misses a vertex, reject (later clique additions only remove stables). If U is all vertices, accept. Otherwise choose a vertex v outside U, branch over every maximal clique containing v, enlarge U by the clique and filter F to its stables meeting that clique. Every normal clique cover extending the current state must contain one such clique, and U grows at each step. The checker uses **all** maximal sets, not only good ones, so tests normality itself. If any completion is full intersection-triangle, a separate analogous recursion over uncovered edges and compatible stable nonedge covers tests weak CIS; no full completion appeared.

Since every allowed crossing representation is contradictory, outside the weak-intersection class, or normal (with no full intersection among survivors), a hypothetical counterexample cannot exist.

## Replay

Updated [single C++17 checker](../sims/peripheral-crossing-exact-agent18.cpp):

    g++ -O3 -std=c++17 -DORDER=19 peripheral-crossing-exact-agent18.cpp -o check19
    ./check19

The two stages were replayed locally in separate builds using the exact small-profile embedding solver and exact large-profile direct solver. Summed counts: 778034 initial embeddings/assignments, 490647 distinct, 20322731 nodes, 10406617 contradictions, 72 complete, 72 weak intersection, 72 normal, zero full intersection, zero failures. The unified checker switches modes at union size 14 and asserts these totals for a full replay. Optional index range arguments permit independent partitioned replays; full replay covers all 1273 bases. The order-18 default build remains unchanged in its search and assertions.

This strengthens the finite frontier, not the unrestricted containment statements. Crossing good pairs are no longer impossible at order 19; further progress requires terminal cover tests or a stronger structural argument.
