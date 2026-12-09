# Structural frontiers for the diagonal Petersen Ramsey problem

Agent 50, 2026-12-04. Author-level analytic and exact computational partial results. The unrestricted value remains open. Scoped external novelty and independent review remain pending. Here P is the Petersen graph, and containment is ordinary (not induced) subgraph containment. Call a red-blue complete graph safe if neither colour contains P.

## 1. A sharp unconditional clique obstruction

**Theorem 1.** A safe colouring containing a monochromatic K9 has order at most 20. This bound is attained. In particular every safe K21 or hypothetical safe K22 has clique numbers at most eight in both colours.

Proof. Let A be a red K9 and let B be the remaining vertices. Write R_b for the red neighbours in A of b in B. Each R_b has size at most two: if b has three red neighbours, map any vertex of P to b, its three neighbours to those vertices, and the other six vertices to the red clique.

Use the following model of P: four mutually nonadjacent vertices indexed by the vertices of K4, and six further vertices indexed by the edges of K4. Join each edge-vertex to its two incident vertex-vertices, and join opposite edge-vertices in pairs. This is P (the four independent vertices are the 2-subsets of a five-set containing a fixed element in KG(5,2); the edge-vertices correspond to the complementary pairs on the remaining four elements).

Suppose B contains three disjoint blue edges. Map their endpoints to the three opposite edge pairs of K4. For each vertex i of K4 the set S_i of available blue images in A is the complement in A of the three R_b sets for incident edges. Thus every S_i has size at least three. Hall's condition for four distinct representatives can fail only if all four sets equal the same three-element set S. In that case the three incident R_b sets at each vertex are disjoint two-element sets partitioning A minus S. Every element of A minus S marks a perfect matching of K4 (every vertex is incident to exactly one marked edge). It follows that the red sets at opposite edges are identical, and the three pairs carry disjoint two-element sets.

Any red edge between endpoints from two distinct pairs would give a red P: use these endpoints for two adjacent vertices of P, their four distinct other neighbours in the four disjoint red neighbours in A, and the remaining four vertices in A. Consequently all edges between distinct pairs are blue. Switch two blue pairs to two cross-pair blue edges, leaving the third unchanged. Their endpoint red-neighbour sets are no longer identical, so the exceptional Hall obstruction cannot recur. Hence a blue matching of size three in B always gives a blue P, a contradiction.

We use a general auxiliary observation: if a graph on at least 12 vertices has matching number at most two, its complement contains P. If a maximum matching has size zero or one, deleting its at most two endpoints gives an independent set of at least ten, hence a complementary K10. Otherwise delete the four endpoints C of a maximum matching of size two. The remaining set I is independent, of size at least eight. At most two vertices of C have three or more neighbours in I, for three such vertices could greedily be matched to three distinct vertices of I. Thus two vertices of C have at least |I|-2 complementary neighbours in I each, and at least |I|-4 in common. Embed two nonadjacent vertices of P at those two vertices; their one common neighbour and their two distinct other neighbours each can be embedded at five distinct vertices of I: choose the common one first, then two from one set, then two from the other (each set had at least six). The other three vertices of P go to unused vertices of I. All needed remaining edges are present in the complementary clique. Applying the observation to the blue graph on B proves |B|<=11.

Sharpness: take red graph K9 disjoint union K9 disjoint union K1 disjoint union K1. Red is P-free by connectedness and order. The blue graph is the complete four-partite graph with parts 9,9,1,1. A blue P would place at least eight vertices in the first two independent parts, which have size at most four each in P. But any independent set of size four in KG(5,2) consists of all four pairs through a fixed element (an intersecting family of pairs is either a star or a triangle). Two such stars intersect, so no two disjoint independent sets of size four exist. This also supplies an order-20 example in the cograph class. QED.

## 2. A K8 low-neighbour obstruction

**Theorem 2.** Let A be a red K8 in a safe colouring. The set L of outside vertices with at most two red neighbours in A has size at most 11. Thus a safe graph of order n containing red K8 has at least n-19 outside vertices with at least three red neighbours in A.

Again use the K4 incidence model. Suppose there are three disjoint blue edges in L. Write R_b for the red sets, of size at most two. Call a point of A permanent if it belongs to both endpoint red sets in at least one of the three matching pairs, and let t be the number of such points. If t>=5, two pairs must each have identical two-element endpoint sets that are disjoint from one another. Indeed at least two pairs must have two-element intersections; if exactly two do and these intersect, their union with the third intersection has size at most four; if all three do and pairwise intersect, their union also has size at most four. Between those two disjoint-set pairs every edge must be blue (a red cross-edge embeds the adjacent-vertex construction of Theorem 1 with eight clique vertices). Switch the two pairs across blue cross-edges; then neither switched pair contributes a permanent point, and t<=2. We may therefore assume t<=4.

Assign the three pairs to opposite edge pairs of K4, with either orientation of each pair. The sets S_i of blue images in A have size at least two. A point of A is absent from the union of all S_i precisely when its marked K4 edges cover every vertex. Every permanent point does so. A nonpermanent point marks at most one edge in each opposite pair, hence covers all vertices only if it marks three edges forming a star. For three such marks the choices are exactly a star or triangle; reversing one matching pair exchanges star and triangle. Let l count nonpermanent points with three marks. Across all six endpoint red sets there are at most 12 incidences, so l<=floor((12-2t)/3). Choose one of two opposite parities of orientation to make at most floor(l/2) nonpermanent points cover all four vertices. For t=0,1,2,3,4, the number t+floor(l/2) is at most four. Thus the union of the S_i has size at least four.

Hall could still fail for three S_i, but only if they equal the same two-element set. The six other points of A then mark edges incident to each of those three vertices. Each must mark at least two edges. The 12-incidence bound forces precisely two edges per point. At each of the three designated vertices the incident red sets must partition those six points, so each point is incident exactly once to each designated vertex. Its two marks must be opposite edges (two adjacent edges either share a designated vertex or miss one of the three). All six points would be permanent, contradicting t<=4. Hall holds, giving a blue P. The blue matching number of L is therefore at most two, and the auxiliary observation in Theorem 1 gives |L|<=11. QED.

For safe order >=21 the bound on L improves to 10, and the common-pair triple family of high attachments is excluded by [the new six-endpoint certificate](k8-common-pair-agent50.md). The bound 11 above remains valid without the order restriction. At order 22 the stronger [all-triple exclusion](k8-all-triples-excluded-agent50.md) forces a high mask of size four or five, and classifies both remaining high families.

Further necessary conditions (not a K8 exclusion): if two outside red sets both have size at least three, intersect and have union of size at least five, the nonadjacent-vertex embedding into A used above gives a red P. If two outside sets both have size at least two and union at least four, their vertices cannot be red adjacent. These follow from Hall for, respectively, two pairs of distinct other neighbours plus a common neighbour, and two pairs of distinct other neighbours.

## 3. Exact near-core saturation through four deleted vertices

Let H(a,b,c,d) have red cross-edges AB, BC, CD, red cliques A,D, and independent B,C; all omitted edges are blue. All sizes are positive. The earlier analytic proof in [core-obstruction-agent50.md](core-obstruction-agent50.md) shows that H(5,5,5,5) has a unique safe extension to order 21, obtained by attaching one vertex red-complete to A,D and blue-complete to B,C; that extension has no safe extension to order 22.

**Theorem 3 (exact finite computation).** Suppose a safe K21 contains H(a,b,c,d) as an induced red graph with each size at most five and total at least 16. Then it is isomorphic, with the original core fixed pointwise up to its twin permutations, to the above 21-vertex construction. Consequently a safe K22 cannot contain any such induced core.

It suffices to classify total 16, because larger cores contain one of those cores by deleting vertices without emptying parts. Complementation and relabelling transform (a,b,c,d) to (c,a,d,b) (blue path C,A,D,B), whose square reverses the path. The ten orbit representatives at total 16 are listed in the following table. Columns are exact counts of admissible single attachments, two-, three-, four-, and five-vertex extensions; for multiple additions the attachment masks are sorted nondecreasingly and internal edge colours are enumerated. Different orderings of vertices with identical masks need not be quotiented. In every case there is exactly one surviving five-vertex extension.

| Sizes | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|
|1555|130|2779|5193|153|1|
|2455|931|5873|9464|3381|1|
|2545|203|3736|6718|3406|1|
|2554|1154|9979|2299|272|1|
|3355|354|6548|15100|6411|1|
|3445|1279|14840|23558|8095|1|
|3454|2022|26726|19377|5664|1|
|3544|1683|14712|17712|5676|1|
|3553|3761|35134|1898|319|1|
|4444|2209|21988|38214|10336|1|

The exact search in [near_core_agent50.cpp](../sims/near_core_agent50.cpp) is complete for the following reasons.

* For a given attachment mask, a new copy must use the added vertex. P is vertex-transitive, so it can be fixed at vertex 0 in the outer-cycle/spokes/inner-star labelling. Its neighbours 1,4,5 are fixed successively to each permutation of a triple of distinct core vertices. A depth-first search of injective maps of the other six vertices, constrained only by already mapped required edges, decides whether the triple is forbidden. A subset-OR transform identifies every red mask or complementary blue mask containing a forbidden triple. This exhausts all 2^16 masks.
* The exact two-vertex test fixes the first new vertex at vertex 0 of P and tries every placement of the other new vertex, then the remaining old vertices. Red and blue are checked separately. Pair tests are cached by, in each part, the two subset sizes and their intersection size; these are a complete orbit invariant under independent within-part permutations. Swapping the two new vertices is also safe.
* At level l all proper subextensions must be safe. We enumerate sorted attachment masks by adding each possible mask and every possible set of edge colours from the new vertex to the preceding l-1 vertices, checking pair admissibility and (for l>=4) every deletion against the complete previous level. If a monochromatic P remains, it must use every new vertex. Fix the first new vertex at P's vertex 0, enumerate every injective placement of the other new vertices among the remaining P vertices, then exhaust all placements into the core by depth-first search. No branch is discarded except for a violated required edge, injection constraint, or certified smaller forbidden subextension. Induction proves completeness. Every reported survivor is safe, and the known 21-vertex extension restricts to each prescribed 16-core; its uniqueness follows from the count one. Any extension of a 16-core to 22 would contain a 21-vertex extension, which contains H(5,5,5,5), impossible by the analytic theorem.

Reproduction (C++17, GNU compiler; the ten runs are independent):
```sh
g++ -O3 -std=c++17 near_core_agent50.cpp -o near_core
for v in 1555 2455 2545 2554 3355 3445 3454 3544 3553 4444; do
  ./near_core "${v:0:1}" "${v:1:1}" "${v:2:1}" "${v:3:1}" 21
done
```
The exact output at order 21 includes these edge masks among the five added vertices, in the same row order: 1023, 511, 183, 695, 127, 311, 567, 787, 915, 803. All computations completed locally. No probabilistic search or numerical tolerance is involved.

## 4. Exact Ramsey thresholds for bounded substitution width

For w>=2 define C_w as the closure of the one-vertex graph under disjoint union, join and graph substitution into any graph of at most w vertices. In a substitution Q[G_1,...,G_k], every edge of Q creates all cross-edges between the corresponding nonempty parts, and every nonedge creates none; the parts have arbitrary internal graphs in C_w. The class is hereditary (delete vertices, discard empty parts, take the induced quotient), complement-closed, and is the usual bounded modular-width class with disjoint-union/join nodes allowed.

**Theorem 4 (exact finite computation).** Every graph of C_4 of order at least 21, and every graph of C_6 of order at least 22, contains P in the graph or its complement. The bounds 21 and 22 are sharp within these classes. The same 22 threshold holds for C_5, and the 21 threshold also holds for cographs C_2. Thus a safe K22 necessarily has modular width at least seven. These are restricted Ramsey numbers, not upper bounds for the unrestricted question.

### Exact signature recursion

Use the ten vertices of KG(5,2), with edges joining disjoint pairs. S5 acts on P and has exactly 34 orbits on its 1024 subsets, as obtained by enumerating the 120 permutations for each unassigned mask (or by the 34 unlabeled simple graphs on five vertices). Define the signature sigma(G) as the set of subset-orbits U for which the induced graph P[U] embeds, not necessarily induced, in G. The full-P bit tests P-containment; the empty bit is always present. Record the pair (sigma(G),sigma(complement G)), using 34-bit masks.

For each representative U and each function f:U -> V(Q), reject f only if a required P edge between different fibres is a nonedge of Q. Then U embeds in Q[G_i] exactly when at least one retained function has each fibre's orbit present in sigma(G_i). Necessity follows by projecting an embedding onto the parts. Sufficiency follows by taking the independent local injections (parts are disjoint) and the uniform cross-edges. Use the same rule with complement Q and complementary signatures for blue. This gives exact, finite, coordinatewise monotone operations on signature pairs. The binary operations are the special cases of union and join.

At each order keep only inclusion-minimal realized safe signature pairs: if (A,B) is coordinatewise contained in (C,D), it can replace (C,D) in any future substitution without adding a forbidden subgraph. Every retained state is realized by a graph of the correct order. Inductively any safe graph of the class at order n has a dominating-from-below retained state: replace its proper parts by such states of their own sizes, evaluate the exact substitution, then take a retained state contained in the result. Thus emptiness of the frontier proves nonexistence, despite discarding nonminimal signatures. No graph uniqueness is inferred from signature uniqueness.

It suffices to use prime quotients (no nontrivial proper module), in addition to binary union/join. If a quotient has a module M of size between 2 and k-1, factor the substitution into the induced quotient on M and the quotient contracting M to one vertex; both have smaller order. Iterate. Quotients of order three are not prime. We enumerate all labelled quotient adjacency masks of size 4,5,6, checking every candidate module; keep one representative up to permutations and complement. The prime mask representatives (edge bits in lexicographic i<j order) are:
* order 4: 13
* order 5: 58, 59, 220
* order 6: 659, 691, 692, 693, 694, 695, 700, 701, 762, 1749, 1880, 1881, 1884.

For each n, enumerate all positive part sizes summing to n and all stored states of those sizes. Quotient automorphisms allow lexicographically minimal state-code assignments; prefix pruning is applied only once the first differing position and its permuted comparison are assigned and all preceding comparisons agree. Any full-P rule supported on one part is already excluded; two-part rules are checked via the appropriate binary join; rules supported on >=3 parts are tested at the largest assigned part index in their support. Because P is connected, a two-part embedding cannot use a disjoint union unless confined to one part. These early exclusions exactly detect forbidden embeddings supported on assigned parts. At a full surviving assignment compute both exact signatures using all retained rules, assert full-P absence, and insert the pair and its colour swap. All quotient complements are thus included.

### Reproduction and results

[modular_width_agent50.cpp](../sims/modular_width_agent50.cpp), C++17:
```sh
g++ -O3 -std=c++17 modular_width_agent50.cpp -o modular_width
./modular_width 2 22
./modular_width 4 22
./modular_width 5 22
./modular_width 6 22
```
The width-five and width-six Pareto frontier sizes (n=1..22) agree:
```
1 2 2 6 7 10 12 8 10 6 6 4 4 4 4 2 4 2 2 1 1 0
```
Width six: at n=20 the binary attempts are 270, quotient-prefix attempts 11,192,201 and full safe quotient assignments 165; at n=21 they are 243, 13,424,689 and 1; at n=22 they are 247, 15,422,333 and 0. No safe binary union/join at n=22. The unique retained signature pair at n=21 is (8589934591,8589934591), i.e. every subset orbit except the full P. Its witness is Q5:220(v,I5,I5,K5,K5), a five-cycle quotient, the analytic 21-vertex extension already described. The order-20 example in Theorem 1 is a cograph. The width-four exact unpruned calculation terminated with one signature pair at n=20 and none at n=21; the same recurrence with Pareto pruning gives the command above. Heredity supplies nonexistence at all larger orders. The width-six result is the main new finite threshold.

The computation uses only integers, exhaustive finite loops and exact set operations. It does not claim independent external validation, uniqueness of all modular-width-six colourings at order 21, or a full proof of R(P,P)=22. It reduces any hypothetical counterexample to higher modular width, avoids all large induced near-cores and excludes monochromatic K9. 
