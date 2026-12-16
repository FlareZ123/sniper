# Boundary metric recognition: fixed-parameter tractability and the limits of forced-merge closure

Agent 78, 2026-12-05. Author-level theorem and exact computation. Independent mathematical/priority reviews pending. Haslegrave Q5.1 remains open in general. See [gap-curve compression](gap-curves-agent78.md) and [median and path results](median-and-paths-agent78.md) for definitions, prior results and the exact slot quotient algorithm.

## 1. Fixed-parameter tractability in the total long-path slots

For an integer metric on a unit cyclic boundary, call a terminal pair irreducible if its distance is not a sum through a third terminal. Let L consist of irreducible pairs of length at least 3. Define

    S = sum_{(a,b) in L} (D(a,b)-1).

**Theorem H.** Existence of an unweighted plane realization with precisely the given simple boundary is decidable in f(S) n^{O(1)} time for a computable function f. In particular recognition is fixed-parameter tractable in the total number of interior positions of long irreducible geodesics, not requiring a bound on the overall diameter. The algorithm is by bounded-treewidth monadic second-order logic; the resulting f is not claimed practical.

We first check the metric and unit-boundary tests and the short-pair conditions of Theorem C. If no boundary order is supplied, use the unique candidate recovery of the earlier manuscript. Let H be the distance-one graph and K range over crossing-connected components of the irreducible distance-two chords F2. Their endpoint sets U_K have pairwise D<=2, and the original F2 chords from distinct K never cross. By Theorem C the canonical short graph B consists of H plus one independent interior hub per K, adjacent to U_K, and is planar with the prescribed outer cycle. Construct the abstract slot graph A by adding to B an internally disjoint private path of length D(a,b) for each pair in L. The S new private vertices are distinguished long slots. A need not be planar.

Every boundary distance in A equals D: H edges, excursions through individual short hubs and traversals of private long paths cannot undercut the distance of their terminal endpoints, and concatenation is bounded below by the metric triangle inequality. Every irreducible pair has a path of its prescribed length, and recursive additive decomposition gives the reverse inequality for all pairs.

### 1.1. A restricted quotient normal form

A realization exists iff A has a quotient of the following restricted type, with exact terminal distances and a planar augmentation by one apex adjacent to every terminal:

- Terminals remain distinct and are never merged with any interior vertex.
- Partition the S long slots arbitrarily into classes (called core vertices).
- For each short hub, either leave it alone or identify it with one core vertex. No separate class of two or more short hubs without a long slot is required.

The apex criterion is the same as in the previous manuscript: a planar embedding of the augmented graph places the apex on one side of the terminal cycle; delete everything on that side except the cycle itself. The spokes partition the discarded side into wedges with only two consecutive boundary terminals, so any lost excursion can be replaced by their unit boundary edge (or omitted if it has equal endpoints). The desired distances are preserved.

The only new issue is necessity of the restricted class rule. In a realizing graph select one shortest path for every irreducible pair, retaining the boundary cycle. Each such path has no internal terminal by irreducibility. All F2 geodesics in one crossing component share the same interior hub. Thus the union is a quotient of A, but different short hubs can initially map to the same actual vertex, even if it is not on any long path. We show how to split each such actual vertex into distinct short hubs without affecting planarity or distances.

Let z be an actual vertex not on any selected long path and supporting several short components. In the retained union all its edges are spokes to boundary terminals. A small disk around z meets each spoke once, at a port. The cyclic order of these ports agrees (up to a consistent orientation) with that of their terminal endpoints: disjoint spokes in the annulus between the two circles preserve order, as is also seen by cutting the annulus along one spoke. Draw the original F2 pairs for the components supported by z as chords inside this small disk between their ports. Their crossing components are precisely the original ones, since the cyclic order is unchanged and no two different components have alternating original pairs. Contract each component's compact interior crossing core, obtaining distinct stars as in Theorem C. If several stars use the same port, spread their ends into adjacent points there and carry them to the same terminal in separate parallel tracks along a sufficiently narrow neighborhood of the old spoke. Tracks can be chosen disjoint from all other graph edges except at their intended terminal endpoint. This replaces z by distinct short hubs, preserves all selected length-two geodesics and leaves long paths unchanged. It introduces no shorter distance because the new graph has an edge-preserving map to the old one identifying all replacement hubs with z. Perform this operation for each actual vertex not on a long path that supports multiple short components. Every remaining identification involving two different short hubs is then into a core vertex. This proves the claimed restricted quotient normal form.

### 1.2. A small-width host graph and an explicit decomposition

Let A+ be A with a new apex adjacent to all terminals. The graph B+ (the short graph with the same apex) is planar and has a spanning tree T of depth at most two rooted at the apex: choose all apex-terminal edges and one spoke per short hub. We give an elementary width-six bound so no general outerplanarity-width theorem is needed.

Take a planar embedding of B+ and triangulate its faces (adding parallel edges if needed, which does not change vertex treewidth). The graph is 2-connected: removing a boundary vertex leaves the other terminals connected by the cycle path and each hub adjacent to at least one of them; removing an interior hub or the apex leaves the cycle and all remaining attachments connected. Thus faces of the original simple graph are bounded by cycles and triangulation is possible. Keep the same depth-two spanning tree T. The dual edges corresponding to primal edges outside T form a spanning tree T* on the triangular faces (contract T in the plane; the remaining dual is connected, and Euler's formula gives exactly faces-1 edges). For each triangular face f make a bag consisting of the union of the three T paths from its vertices to the apex. Its size is at most 1+3*2=7. All primal edges occur in bags. To check connectedness of the bags containing a fixed vertex v, root T at the apex. Such bags are exactly the faces incident to a vertex in the descendant subtree T_v. Contract all edges of T_v in the plane. These faces are the faces incident to the contracted vertex. Consecutive incident face sectors are connected in T* by the dual of the intervening edge except for the one possible remaining tree edge to the parent. Thus they form a connected set in T* (for the root, every bag contains it). The bags are a tree decomposition of width at most 6. The construction uses a planar embedding and elementary graph operations, all polynomial.

Add every one of the S long slots to every bag. This covers all edges of A+, including private path edges to their terminal endpoints. Its width is at most S+6. This is a decomposition of a fixed host graph, before any choice of identifications.

### 1.3. Expressing the quotient and no-shortcut condition in MSO

Use the graph A+ as the universe, with vertex predicates for terminals, short hubs, the apex, and each individual long slot. For each of the finitely many partitions pi of the S distinguished long slots, choose one representative per class. Existentially quantify disjoint subsets M_j of the short hubs, one for each core representative j, specifying which hubs merge into j. Unchosen hubs are unmerged. For a fixed pi, the relation R(x,u) that says x is the representative of original vertex u is first-order definable with these unary predicates and sets: terminals, apex, and unchosen hubs represent themselves; each core representative represents its pi-class slots and the hubs in M_j. The quotient vertex predicate Rep and its adjacency E' are likewise first-order definable:

    E'(x,y) iff Rep(x), Rep(y), x!=y and
               exists u,v with R(x,u), R(y,v), E_A+(u,v).

This suppresses loops and parallel edges. Require the quotient with apex to be planar. In MSO over its vertex sets this is expressible by excluding K5 and K3,3 minors: for each forbidden graph, a minor model consists of pairwise disjoint nonempty connected vertex sets with an edge between every required pair of sets; connectivity is expressible by quantifying all nontrivial cuts of a vertex set and demanding an edge across. Restrict every such set to Rep and use the definable E'. Wagner's characterization then gives exactly planarity.

It remains to express exact metric preservation without encoding D as a binary relation (which would destroy the width bound) or bounding the overall diameter. The crucial observation is that every simple quotient path between terminals with no internal terminal and no apex has length at most

    q = max(2,S+1).

Indeed the only internal-to-internal edges in A are between long slots. In the restricted quotient the unmerged hubs remain independent and have only terminal neighbors. Thus a simple terminal excursion is either one H edge, a two-edge unmerged-hub excursion, or a path through at most S distinct core vertices. For each ell=1,...,q impose the following MSO condition (in fact first order once the merge sets are chosen):

    for all distinct terminals a,b:
    if there is a simple length-ell quotient path from a to b
       with no internal terminal or apex,
    then in the original host A+ minus its apex there is
       a walk of length <=ell from a to b.

Paths/walks of bounded length are expressed by finite sequences of quantified vertices with the required adjacencies, excluding apex where indicated; a simple path additionally demands distinctness. The formula size depends only on S. Since the original host A has terminal distances exactly D, the condition says precisely that every simple quotient excursion is at least D of its endpoints. Any shortest quotient terminal path decomposes into such excursions at consecutive terminal visits, so triangle inequality implies the full no-underestimation property, even if its total length is arbitrarily larger than q. All original irreducible paths map to walks of at most their prescribed lengths; their additive decomposition proves the opposite inequality. Hence the excursion formula is equivalent to exact terminal metric preservation.

Finally, Courcelle's bounded-treewidth MSO model-checking theorem (e.g. B. Courcelle, *The monadic second-order logic of graphs I: recognizable sets of finite graphs*, Information and Computation 85 (1990), 12–75; the standard algorithmic formulation given a tree decomposition) decides the resulting vertex-labeled graph sentence in time depending on formula length and width times a polynomial in host size. Enumerate the finitely many pi and use the explicit width-(S+6) decomposition. The formula length and number of partitions depend only on S; A+ has polynomial size in n and S. This proves FPT. Note that neither the metric matrix as an added relation nor unbounded path length was used.

## 2. Deterministic forced-merge closure: a polynomial necessary test

The exact quotient solver in the previous manuscript can be accelerated by deterministic unit propagation on equality constraints. Each alternating pair of long geodesics must share at least one pair of interior slots; each long chord crossing a forced short component must share a slot with its hub. List all originally pairwise compatible choices (two terminal-distance upper bounds cannot sum below the prescribed metric; positions of one geodesic must remain distinct). At any current partition, an obligation is satisfied if some listed pair is already equal. Otherwise discard any merge whose two classes contain an incompatible pair. If zero choices remain, reject; if exactly one distinct class-pair merge remains, perform it, then repeat. BFS terminal-distance underestimation also rejects monotonically. If all obligations are satisfied, test augmented planarity; a Kuratowski subgraph provides another necessary disjunction requiring a pair of its interior classes to merge. A singleton such disjunction is also forced. If all obligations satisfied and augmented planar, accept; otherwise stop at an undecided state. This deterministic closure is polynomial in input size because each merge reduces the number of classes; each step uses polynomial-time shortest-path and exact planarity tests. It is necessary, and sufficient when it explicitly accepts. Arbitrary greedy selection of a nonsingleton choice is NOT an exact algorithm. The exact branch-and-merge algorithm explores every remaining disjunction after closure and memoizes partitions; its proof of exhaustiveness is unchanged.

## 3. Extended exact census and counterexamples

The C++ replay uses the same canonical gap graph enumeration as the Python replay, but generates the cycles recursively in a single traversal and prunes the dihedral canonical test. A lexicographically minimal sorted edge multiset must begin with (0,d), where d is the minimum cyclic distance of a gap edge. Thus we need only compare transformations mapping a shortest-distance gap edge to (0,d). All such transformations are explicitly checked. The exact quotient algorithm uses the Boost Boyer-Myrvold planarity test, including its Kuratowski edge certificate for branching. A deterministic greedy attempt after unit closure is only a YES certificate: on failure the algorithm always performs the exhaustive search. No branch cutoff is used in the full replay.

| n | labelled gap graphs | dihedral classes | zero | H-cross | H-sep | F-component | integer-cross | short YES | long-open |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|10|499194|26412|3806|6204|8328|1321|179|3998|2576|
|11|5238370|241815|30237|52745|86065|15024|4653|22995|30096|
|12|60222844|2528525|281214|503549|978667|172584|93597|140514|358400|

All categories sequential as before; H-F-cross remains empty after the earlier tests.

| n | closure NO | closure YES | closure undecided | exact NO among long-open | exact YES among long-open | exact YES total | greedy failures on exact YES |
|---:|---:|---:|---:|---:|---:|---:|---:|
|10|62|966|1548|62|2514|6512|26|
|11|1008|9609|19479|1008|29088|52083|613|
|12|15574|89927|252899|15578|342822|483336|13392|

Thus deterministic forced identification catches every negative long-open instance through 11, but four negative instances at 12 survive closure. In particular no conjecture of sufficiency of this local propagation remains. Their gap multigraph edge lists (all indices zero-based) are:

    [(0,2),(2,7),(4,7),(4,10),(1,10),(1,8),(6,8),(6,11),(3,11),(3,9),(5,9),(0,5)]
    [(0,2),(2,9),(9,11),(6,11),(3,6),(3,8),(5,8),(0,5),(1,4),(4,10),(7,10),(1,7)]
    [(0,2),(2,9),(9,11),(6,11),(6,8),(3,8),(3,5),(0,5),(1,4),(4,10),(7,10),(1,7)]
    [(0,3),(3,8),(8,11),(6,11),(6,9),(2,9),(2,5),(0,5),(1,7),(4,7),(4,10),(1,10)]

These pass the individual path schedules too. The four exact NO searches from their closure states take respectively 12, 8, 5, and 12 closure-evaluation nodes. A preliminary cutoff of 1000 evaluations left one further n=12 instance undecided; the full replay confirms it YES in 13,423 evaluations (the maximum observed among exact re-searches). It is important not to count that cutoff as NO. Its gap list is

    [(0,4),(4,9),(5,9),(0,5),(1,6),(6,10),(3,10),(3,11),(7,11),(2,7),(2,8),(1,8)].

The full uncapped n=12 run returned the exact totals above, with approximately 52 seconds of compute on the author runtime. Reproduction (from problem directory, GNU C++17 and Boost Graph headers):

    mkdir -p /tmp/a78
    g++ -O3 -std=c++17 sims/fast-gap-census.cpp -o /tmp/a78/fast-gap-census
    /tmp/a78/fast-gap-census 10
    /tmp/a78/fast-gap-census 11
    /tmp/a78/fast-gap-census 12

The code writes disposable JSONL diagnostic cases to /tmp/a78 and emits the count summary to stderr. The exact result is limited to the enumerated n; it does not prove a general polynomial algorithm. The FPT theorem is analytic, independent of the census.

## 4. Status

The restricted quotient normal form and FPT algorithm extend the exact recognition result substantially beyond one long pair. Full unrestricted complexity is unresolved. The new computational frontier disproves completeness of deterministic forced intersection closure, not the possibility of some more powerful polynomial algorithm. Independent reviewers should check the planar splitting of noncore hubs and the bounded-excursion MSO formula. No original-problem verified solution increment.
