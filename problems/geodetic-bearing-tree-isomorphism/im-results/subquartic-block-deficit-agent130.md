# Sharp second-order entropy deficit in degree four; general central-clique marking

Agent 130, 2026-12-13, issue #4131 companion. Author-level analytic result; independent review and external priority pending. No new original-problem count.

## Theorems

Let F_Δ(n) be the maximum ordinary bearing-tree deck fiber of connected block graphs of order n and maximum degree at most Δ, and F_Δ^*(n) the maximum vertex-marked deck fiber. Let x=160^(1/14). Then for Δ=4, at every sufficiently large n,

    log_2 F_4(n)   = n log_2 x - Θ(n/log n),
    log_2 F_4^*(n) = n log_2 x - Θ(n/log n).

The two deficits have the same order, not necessarily the same leading coefficient. This strengthens the exact base and O(n/log n) lower-deficit construction of [subquartic-block-entropy-agent130.md](subquartic-block-entropy-agent130.md), exact proof blob 68cc91e611dba52c3852cfc066b2e61116a8a6a7. In particular the sharp order is different from the subcubic Θ(n^(2/3)(log n)^(1/3)) deficit.

We also prove for every fixed Δ≥3 and n>Δ+1 the central-clique transfer

    F_Δ(n) ≤ F_Δ^*(n) + (1+K_Δ)F_Δ^*(n+1),
    K_Δ = Σ_(k=3)^Δ binom(Δ,k-1)^k.

This extends the earlier triangle-only ordinary-to-marked argument to arbitrary bounded-degree block graphs. For Δ=4, K_4=472. The proof resolves the ambiguity caused by a triangle port having two external incident edges.

## 1. Strictness of the optimal rooted potential

Use the outward rooted tree T at the mark p, as recovered from the card rooted there. All nonroot outdegrees are ≤3. Rooted realizations correspond exactly to local partitions of children into clique groups, modulo rooted automorphisms of T. A group of size g is permitted if d(u)+g≤4 for each child u in it. Write A(T_v) for the rooted realization count of a subtree, without the parent attachment. Let p_v be the number of admissible local partitions with permutations of leaf children identified and all nonleaf children provisionally distinguished. The formulas and proof are in the exact-base manuscript. In particular A(T_v)≤p_v ∏ A(T_u).

Let B_1 be the binary cherry (3 vertices), B_2 the binary comb with two binary vertices (5 vertices), and S the ternary root with children leaf,B_1,B_2 (10 vertices, 32 types). Use the refined state constants

    C(leaf)=x^(-1), C(unary)=x^3/5,
    C(B_1)=2x^(-3), C(other binary)=4x^(-5),
    C(ternary)=x^4/5.

The original degree-four potential proof gave these bounds. We now make the strictness uniform. Define q_v=p_v except for the following three corrections at a ternary root:

* Children leaf and two identical unary subtrees: q_v=4, rather than p_v=5. If each unary subtree has a possible rooted-type count a, its two copies have 3 binom(a+1,2)+a² realizations after the four partition kinds are combined, at most 4a² for a≥1. (The kinds are singleton groups, duplicate pair, cross pair, triple.) The leaf has a unique type.
* Children leaf and two copies of B_1: q_v=5/2, rather than p_v=4. There are exactly 10 choices for the whole root and its two cherries, while their product is 4.
* Children three copies of B_1: q_v=5/4, rather than p_v=4. There are four unordered triples of cherry types for all singleton groups and six choices for one pair group and a singleton. The triple group is forbidden. Thus 10 choices rather than a product of 8.

In each case A(T_v)≤q_v ∏ A(T_u). At every vertex v with ≤3 children let

    R_v = q_v ∏_u C(T_u) / (x C(T_v)).

The following are exactly the local equality cases R_v=1:

1. leaf;
2. unary with a ternary child;
3. B_1;
4. binary with one leaf and B_1, i.e. B_2;
5. ternary with one leaf and two distinct unary subtree shapes;
6. ternary with one leaf, one B_1, and one noncherry binary subtree.

All others have R_v≤ρ for a fixed ρ<1. This is a finite rational check: the five child states above, with the two possibilities of equal/distinct unary shapes for case (0,1,1), yield 57 comparisons. The exact test raises the monomial ratios to power 14 using x^14=160; six equal 1 and 51 are strictly smaller, with largest strict ratio^14=16/25. All three corrections are strict cases. The root p, which may have degree four, can be handled by the crude constant Bell(4)=15 for its local choices and bounded child potentials. We always exclude p from the good structural classes below, costing one vertex.

Fix a marked deck fiber of size f and common T on n vertices. Set

    D = K + n log_2 x - log_2 f

with K an absolute constant large enough to absorb the root potential and ensure D≥1. The telescoping product of the inequalities defining R_v, using f≤A(T), shows that the number B of strict nonroot vertices satisfies

    B ≤ D / (-log_2 ρ).

Hence B=O(D). Moreover the total number P=∏_v p_v of provisionally labeled assignments obeys

    P ≤ 4^B ∏_v q_v ≤ O(x^n) 4^B,

because p_v/q_v≤4 and every corrected nonroot vertex is strict. At the root we simply use p_p≤15. If M denotes the number of these assignments realizing the specified marked deck, then f≤M≤P: every rooted graph realization has a representative in the assignment set, by independently permuting leaf children. In particular

    log_2 P - log_2 M = O(D).                         (1)

No independence assumption on the actual fiber is needed.

## 2. Structural good grafts and the unique seed

Make a structural defect set E, initially containing the root and all strict vertices. Add any ternary equality vertex of case 5 whose unary child does not have a ternary child; charge this to its strict unary child. Add any ternary equality vertex of case 6 whose noncherry binary child is not B_2; charge this to its strict binary child. Each charge is to a child with unique parent. Thus |E|=O(D). Every vertex outside E is now one of:

* leaf;
* unary connector pointing to a ternary node;
* binary subtree B_1 or B_2;
* exact seed S;
* a good graft: a ternary vertex with a leaf and two unary connectors pointing to ternary subtrees of distinct shapes.

For a good graft, the ternary subtrees reached via its two unary connectors are distinct because the unary shapes are distinct. Its five possible local partitions are all distinguishable with the children fixed by their subtree types.

We will further exclude O(D) good grafts that have excessive entropy loss, and prove that every chain of the remaining good grafts has length O(log n). This is sufficient because the unique seed S cannot terminate both branches of a completely good finite graft subtree.

## 3. Marked deck path-word information

We recall the clique-block marked decoder (A3, [marked-block-fibers-agent3.md](marked-block-fibers-agent3.md); also reconstructed in the earlier A130 subcubic upper proof). It applies to arbitrary clique-group sizes.

In the card rooted at r and marked at p, the p-r path v_0=p,...,v_k=r is the same as in T, by geodeticity. In T let t_i be the rooted subtree type at v_i, C(t_i) its multiset of child types, and R_i the multiset of sibling-group types containing v_(i+1), with R_k empty. The card's off-path branch multiset at v_i is

    P_i = (C(t_i) minus R_i) union (R_(i-1) minus {t_i}),

with the incoming term empty at i=0. This follows because an entered clique's other ports are attached to the path entry vertex in the bearing tree, whereas every off-path subtree retains its outward tree. Starting from t_0, recover R_0. Given R_i, the unique type whose multiplicity drops from R_i to P_(i+1) is t_(i+1), with deficiency exactly one: the extra child types in C(t_(i+1)) are strictly smaller than t_(i+1) and cannot restore this missing copy, and every other member of R_i is present. Subtract the incoming term to recover R_(i+1). This recovers the whole type sequence and the group sequence Z along the path. The type sequence determines the orbit O of r under Aut(T), by the recursive definition of rooted tree automorphisms.

Consequently the marked deck gives, for every vertex orbit O of T, the empirical distribution of Z(r) over r in O. In particular its entropy is at most log_2 |O|≤log_2 n. The group sequence can be viewed as a word of labels for edges on the path (the uncolored type sequence is fixed by the orbit).

## 4. Entropy loss charges and path length

Let U be uniform on the M provisionally labeled assignments from Section 1. At each vertex v let X_v be its local partition choice (alphabet size p_v) and let Z_v be its ancestor word. For a good graft, label the five partitions using its distinct child types. Use an ancestor-respecting order of the vertices, so Z_v is a function of earlier variables. Then

    log_2 M = H((X_v)_v)
            = Σ_v H(X_v | earlier choices)
            ≤ Σ_v H(X_v | Z_v).

For a good-graft orbit O, sample v uniformly in O independently of U, and write X_O,Z_O for its partition and word. Concavity of conditional entropy gives

    Σ_(v∈O) H(X_v|Z_v) ≤ |O| H(X_O|Z_O).

All other vertices may be bounded simply by log_2 p_v. Since p_v=5 at a good graft, (1) implies

    Σ_(good graft orbits O) |O|(log_2 5-H(X_O|Z_O)) = O(D). (2)

The structural classes are invariant under Aut(T). Mark an orbit entropy-bad if its term per vertex is at least 1/2 bit. Equation (2) adds O(D) actual vertices to E.

At a remaining good graft consider either unary connector child. The group R seen on the outgoing path to that child is a function Y of X_O. The five partitions produce four distinguishable group multisets: the singleton (two partitions, depending on whether the other two children pair), the pair with the leaf, the pair with the other unary child, and the triple. The largest preimage has size two. Thus

    H(Y|Z_O) ≥ H(X_O|Z_O)-1 > log_2(5/2)-1/2 = c>0.    (3)

For any descendant orbit O', uniform selection of a vertex in O' induces uniform selection of its ancestor in every ancestor orbit: the ancestor projection is equivariant and has equal fibers. In particular, at each good graft on the orbit path the selected unary child type is fixed, and the distribution of its ancestor word and local choice is exactly the one used in (3). Apply the chain rule to the ancestor word of O'. Every traversal of a remaining good graft through a unary connector contributes at least c bits, while all other contributions are nonnegative. But the law of that full word is the same known empirical distribution for every assignment U, because the marked deck is fixed. Its entropy is at most log_2 |O'|≤log_2 n. Therefore, along every root-to-vertex path,

    # remaining good grafts traversed through a connector ≤ (log_2 n)/c. (4)

This argument does not assume that the full local partition is recoverable from a single card. The four-letter projection and its bounded ambiguity are what is needed.

## 5. Counting the graft forest

Now regard all ternary vertices as nodes of an auxiliary forest. A remaining good graft has two directed child links to the ternary grandchildren reached through its unary connectors. Every other ternary node is a leaf of the auxiliary forest, either exact seed S or a defect in E. Indegree is at most one, so this is a finite forest with each internal node having exactly two children.

Every internal node has a defect leaf among its forest descendants. Otherwise all leaves below it would be exact copies of S; a deepest internal node then has two S children, contradicting distinctness of its unary subtree shapes. Assign each internal node to one such descendant defect. For a given defect, its assigned internal nodes are ancestors connected by good graft links, and by (4) number at most O(log n). Thus the number b of internal nodes is O(D log n).

The number a of forest components is O(|E|+1): a ternary vertex with no incoming link must be the root or lie within distance at most two below a defect. Indeed a nondefective unary parent points to a ternary node, and its own nondefective parent can only be a good graft, since neither a seed nor B_1,B_2 nor a good unary node has a unary child. A nondefective parent of a ternary node is necessarily such a unary connector. The degree bound gives at most a constant number of descendants within distance two per defect. Consequently the number of ternary vertices is 2b+a=O(D log n).

There are at most as many nondefective unary vertices as ternary vertices, since each points to a distinct ternary child. Nondefective binary vertices occur in components of at most two binary vertices (B_1 and B_2). Each top binary vertex in such a component has a parent that is a ternary vertex or a defect (or is the root), since a good unary points to a ternary vertex. Their total number is O(#ternary+|E|+1). Finally the number of leaves of a tree of outdegree at most four is at most three times the number of nonleaves plus one. Combining these counts yields

    n = O(D log n).

Therefore n log_2 x - log_2 f = Ω(n/log n). This proves the matching upper-deficit bound for marked fibers. The exact-base manuscript already proves the ordinary and marked lower bounds n log_2 x-O(n/log n).

## 6. General central-clique transfer

We give a proof for all fixed maximum degrees Δ≥3. A block graph's vertex/block incidence tree has weight 1 on every original vertex node and 0 on every block node, with total weight n. A weighted centroid has every branch of weight ≤n/2. If a vertex v has this property, equivalently every component of G-v has order ≤n/2, call it balanced. If there is no balanced vertex, a centroid block B is a clique of size k≥3 and all its port branch weights are strictly <n/2: a branch of exactly n/2 would make its incident port balanced. The k branch weights sum to n. For n>Δ+1 every block has size ≤Δ (a clique of size Δ+1 uses all degrees and must be the entire graph).

Partition graphs with a common ordinary deck into the following cases.

**V: balanced vertex, no balanced bridge.** In any bearing card, a balanced vertex v is its unique centroid unless the root is inside a component of G-v of exactly n/2 vertices. There is at most one such component. When attached by a clique of size ≥3 and the card root is outside that component, the component splits into at least two smaller branches in the card after deleting v, so v is unique centroid. When root is inside it, the card's clique star enters at a port e≠v, and the card has precisely the two centroids v,e; v is farther from the root. (A size-two attaching block of half order is a balanced bridge, excluded here.) Thus a deck-only rule marks v in every card: mark the unique centroid, or the farther of two centroids. This yields a single marked deck on n vertices. Forgetting the mark recovers the ordinary graph. At most F_Δ^*(n) graphs of this case occur.

**E: balanced bridge.** Every card has the two bridge endpoints as centroids. Subdivide that bridge by a new marked vertex p in the graph and in every card. Add the card rooted p, obtained by rerooting a subdivided card rooted at a centroid endpoint at p. Both such endpoint cards give the same tree because each side is traversed from its own endpoint. The degree cap is preserved; the new graph is a block graph, and deleting the degree-two mark and restoring its edge is inverse. One marked deck on n+1 vertices accounts for at most F_Δ^*(n+1) graphs.

**C: no balanced vertex, strict central clique.** Let the central block B have k ports. Delete its clique edges, obtaining k branch graphs G_i rooted at their ports. Their outward bearing trees S_i have total order n. For any card rooted in branch i, its unique centroid is the port i: every other port branch has order <n/2, and all components on its own side after removing the port have order <n/2 as well. Exactly k cards have root equal to centroid (the port-root cards).

From the common ordinary deck enumerate, for each of these k cards, a choice of k-1 incident rooted branches at its root as the outside ports. There are at most binom(Δ,k-1)^k choices. The remaining rooted tree in each card is a candidate S_i, and the resulting multiset of k types is denoted S. Retain only choices with total size n and such that the removed types from each card agree with the multiset S minus its own S_i. Every actual graph's port branches occur among these choices.

For ANY card of the deck with root r and centroid e, examine the multiset M of rooted branches at e not on the path toward r (all if e=r). In a genuine graph it contains the k-1 outside types S minus the missing own-branch type S_i. This missing type is uniquely determined by the multiset containment: if two DISTINCT types S_i,S_j could be missing, the multiset union of the two proposed outside multisets is the whole S, of total size n. Yet the branches at e in the n-vertex card have total size n-1 (and the off-path subset has no greater size). Contradiction. Repeated equal types cause no issue: choosing which occurrences of identical off-path subtrees to use gives isomorphic rooted marked cards. Thus for each candidate S we can choose the outside subtrees of every card deterministically up to rooted marked isomorphism, or reject if no choice exists.

Replace the k-1 selected edges at e by edges from a new marked p to their branch roots, and add ep. Add the p-root card consisting of p with child subtrees S_i. This gives exactly the marked bearing deck of the graph obtained by replacing the central clique by a star with center p: for a root in G_i, the clique's entry-star edges are precisely the selected edges, while all branch-internal shortest paths are unchanged. The new graph is connected, block, and still has maximum degree ≤Δ: p has degree k≤Δ and each port loses k-1 clique edges and gains one. Delete p and restore the clique on its neighbors to invert this transformation. For each candidate S the resulting single marked deck accounts for at most F_Δ^*(n+1) original graphs. The number of root-centroid cards determines k, and bounding over all 3≤k≤Δ by the stated K_Δ is valid.

Adding V,E,C gives the theorem. For Δ=4 this transfers the marked sharp deficit to ordinary fibers, since changing n by one and multiplying by an absolute constant do not affect Ω(n/log n).

## 7. Certificates, limitations and follow-up

The exact finite strictness test checks 57 child-state comparisons using rational arithmetic; 6 are tight and 51 strict. The independent graph-interface regression generates 200 random strict central clique graphs with k=3 or 4, including genuine degree-four ports with two external edges, and compares 3246 transformed cards against direct unique-geodesic BFS of the star-replaced graph, including the additional marked-center card. Both tests PASS. These finite checks support the local and graph interfaces; the entropy, structural forest, and asymptotic arguments are analytic. No full Lean formalization is claimed (the preceding exact-base result has its 36 scalar Lean checks).

A limited keyword search for degree-four block bearing-deck fiber entropy on 2026-12-13 found the original Gorovoy–Zmiaikou reconstruction question and related geodetic-graph papers, but no directly matching quantitative theorem. This is not exhaustive external priority clearance. No extra original-problem count; the cubic geodetic block classification question remains unresolved. The leading coefficient of either degree-four deficit and exact bases for larger fixed degrees remain open.
