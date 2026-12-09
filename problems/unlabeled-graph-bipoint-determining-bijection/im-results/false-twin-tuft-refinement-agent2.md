# Corrected false-twin/tuft bijection with fixed sibling number and two cores

Agent 2, 2026-11-30. Companion theorem to the [sibling–tuft](../../unlabeled-graph-sibling-tuft-bijection/im-results/signed-orbit-bijections-agent2.md) and [bi-point/leafless](signed-orbit-bipoint-bijection-agent2.md) candidate solutions. All-order proof; independent review and external priority pending. The theorem is stronger than the original Theorem 4, not a third original open-problem count.

## Statement

For a finite nonempty connected simple graph G, let s(G) and t(G) be the sibling and tuft numbers, respectively. Define f(G) to be the maximum size of a class of equal **open** neighborhoods minus one (the false-twin statistic). Write

    f*(G) = n-1    if G is the n-vertex star K_{1,n-1}, n >= 2,
            f(G)   otherwise.

(The singleton has s=t=f*=0.) There is an explicit weight-preserving bijection Psi on connected unlabeled graphs with

    s(Psi(G)) = s(G),       t(Psi(G)) = f*(G).

It fixes all stars, and can be made to fix every graph on which f*(G)=t(G). It preserves simultaneously (i) the unique pruning core obtained by repeatedly deleting a leaf, one of a pair of true twins, or one of a pair of false twins; and (ii) graph homomorphic equivalence, hence the homomorphism core, chromatic number, clique number, odd girth, and every property depending only on the homomorphism core. In particular for any fixed n, exact sibling number, pruning core and homomorphism core, f* and t are equidistributed. Equivalently f and t have the same refined distribution after removing the unique star. The star correction is necessary: its false-twin number is n-2 for n>=3 whereas its tuft number is n-1.

Combined with the sibling–tuft involution, this proves joint symmetry of (s,f*) on all connected unlabeled graphs, also within each fixed pruning-core fiber. Do not infer joint symmetry of the triple (s,t,f*): for n>=3 the star has (0,n-1,n-1) but no graph has s=n-1 and t=n-1. Nor does the sibling–tuft involution preserve homomorphism cores in general (it takes a clique to a star).

## 1. Unique pruning core

Call a connected graph pruned if it has no leaves and no true or false twins. The singleton is pruned. An allowed deletion removes a leaf or one of a pair of twins. Every deletion from a connected graph of order at least two preserves connectivity: deletion of a twin can reroute paths through its mate; deletion of a leaf is immediate.

In a connected graph of order at least three, a vertex cannot have both a true twin and a false twin. Indeed if u and v are true twins and u and w false twins, v is adjacent to u but w is not. Then N(u)=N(w) forces v adjacent to w, contradicting the equality of closed neighborhoods of u and v. Also the support of a leaf has no twin of either type, since a twin would also be adjacent to its leaf. The support is not a leaf unless the connected graph is K2.

Consider two different eligible deletions, of vertices x and y. If they belong to the same twin class, the graphs obtained by deleting either vertex are isomorphic, by a transposition of the two vertices. Otherwise, when y is eligible as a twin, it has a mate other than x which remains a twin after deletion of x. When y is eligible as a leaf, its support cannot be x, by the observation above. Thus y remains eligible after x, and symmetrically x remains eligible after y. Both two-step reductions give G-{x,y}. The K2 case gives the same singleton after either deletion.

This proves a local diamond on isomorphism types. A direct induction on order now proves that all maximal deletion sequences have isomorphic endpoints: compare their first deletions, use the common two-step descendant or the isomorphic one-step descendants, and apply the induction hypothesis to the smaller graphs. Denote the endpoint by P(G). It is invariant under inverse operations too, namely addition of a new leaf, a true twin or a false twin to any connected graph, provided the resulting graph remains connected.

Every connected graph H of order at least two without leaves or twins occurs as an induced subgraph of G if and only if it occurs in P(G). Removing a leaf cannot destroy such a copy, and if a twin deletion removes a vertex of a copy, the remaining twin must lie outside the copy (else both would be twins in H). Replace the removed vertex by its mate. Iteration proves the assertion. This implies, e.g., preservation of every induced cycle of length >=5 and every induced antihole of length >=5 under the bijection below. C4 need not be preserved. In particular perfection is preserved by the strong perfect graph theorem. This last standard implication is optional and is not used in the bijection.

## 2. Bounded signed universe

Fix n>=3 and nonnegative integers S,R. Generalize the second manuscript's common signed universe. Its elements are connected simple base graphs D, with each vertex of one of three types:

    U: weight 1,   sign +;
    A: weight S+2, sign -;
    B: weight R+2, sign -.

Total weight is n. As before, only include those colored graph isomorphism types for which every color-preserving automorphism of D induces an even permutation of the marked vertices (types A and B together). Total sign is (-1)^(number of marks).

Exclude two specific possibilities: the singleton base of type B (which could have weight n=R+2); and the all-U n-vertex star if n=R+2. No other objects are removed. Write V(S,R;n) for this signed universe.

### Side 0: two twin types

Expand U to a singleton, A to a clique of S+2 true twins, B to an independent set of R+2 false twins. Replace each base edge by all possible edges between its expanded sets. The result is a connected graph of order n; the only problematic base is the excluded singleton of type B.

Its eligible features are maximal true-twin classes of size >=S+2 and maximal false-twin classes of size >=R+2. All these classes are disjoint, by the preceding argument. Mark each expanded A or B patch as the feature containing its vertices. Two marked patches in the same class would give a color-preserving automorphism transposing their base vertices and fixing all other marks, so are forbidden by orientation admissibility. This is a subset of the eligible features.

Conversely, fix a connected G of order n, mark a subset M of the eligible features and choose S+2 or R+2 vertices in each selected true/false class, respectively. Collapse them to one representative of type A or B, leaving all other vertices type U. The choices of vertices are isomorphic by independent permutations inside twin classes. Contraction preserves connectedness. It cannot give the excluded singleton B because G would be edgeless. It gives the excluded all-U star only if G itself is that star and M is empty.

The expansion and collapse are mutually inverse on isomorphism types with marks. In detail the subgroup of Aut(G,M) which preserves all selected vertex sets acts on marks exactly as the color-preserving base automorphisms: base automorphisms lift through the expanded twin patches, and pair-set-preserving graph automorphisms descend. Every automorphism of G preserving the feature subset can be adjusted by permutations inside twin classes to preserve the chosen sets without changing its feature permutation. Thus the image of the full group on M is the image of the base group on marks. This identifies the signed admissible orbits exactly, not only their numbers.

If n=R+2, the excluded all-U star has no eligible features (its false-twin class has size n-1 and no true twins), so it is an isolated graph in the local cancellation and removing it does not affect any other object.

For each remaining fixed G with a nonempty feature set, apply the [oriented subset cancellation lemma](../../unlabeled-graph-sibling-tuft-bijection/im-results/signed-orbit-bijections-agent2.md), trivial twist, to its automorphism action on the feature set. That is a perfect sign-reversing matching of admissible feature subsets up to graph automorphism. Transfer it back to V. If the feature set is empty, the only encoding is all-U and positive. The resulting sign-reversing involution I_0 has fixed points exactly

    {G: s(G)<=S and f*(G)<=R}.

For nonstars the statement is immediate; for stars, the ordinary f-bound admits a star at R=n-2, but the omitted all-U star removes precisely this discrepant object. At other R the corrected bound agrees with ordinary feature-free membership.

### Side 1: true twins and tuft supports

Expand U to a singleton, A to a clique of S+2 true twins, B to one root with R+1 private leaves. Base edges now join all the root vertices in adjacent patches, with the private leaves adjacent solely to their own root. The result is connected of order n. Each eligible feature is either a true-twin class of size >=S+2 or a support with >=R+1 leaves. In a connected graph of order n>=3, true-twin vertices cannot be leaves or supports, different supports have disjoint leaf sets, and a support is not a leaf. Therefore the selected patch operations are disjoint. Orientation again excludes two A patches from one true class; B patches have distinct roots.

Conversely collapse S+2 vertices of each selected true class; at each selected support remove R+1 leaves and mark the remaining support B. All choices are isomorphic by independent permutations within true classes and within the leaf sets of supports. The expansion recovers the marked graph. The automorphism-action argument from side 0 applies unchanged, using these independent permutations. Therefore V corresponds exactly to admissible marked feature orbits apart from the following exceptional graph.

If a selected-support collapse yields the excluded singleton B, the original graph was the star on n=R+2 vertices. That star has no true-twin class and just one eligible support. Its sole marked encoding is the excluded singleton B, and its sole unmarked encoding is the excluded all-U star. Both are removed. No other graph can give either excluded object.

Thus every remaining fixed G with nonempty feature set is fully canceled by the same oriented-subset matching. The fixed points of the induced sign-reversing involution I_1 are exactly

    {G: s(G)<=S and t(G)<=R}.

The exceptional omitted star violates t<=R, so is correctly absent. If the order and bounds differ from that exception, no object has been omitted.

This provides a common finite signed universe for the two bounded classes, all endpoints positive. The usual alternating paths give the bounded bijection, but for exact statistics it is convenient to use the next step.

## 3. Exact statistics and inverse

For prescribed s=S and second statistic r=R, take the signed union of the four tagged universes V(S-i,R-j;n), i,j in {0,1}; omit negative bounds and multiply the sign by (-1)^(i+j). For either side apply its involution in each component. The remaining fixed encodings are all-U graphs satisfying the corresponding bounds. At these, if actual s<S, toggle i; otherwise if actual second statistic<R, toggle j. Both copies exist whenever the relevant bound is strict, by the exact characterization of fixed points including the star correction. Toggling preserves the graph and reverses the tag sign. The residual positive fixed points have i=j=0 and exact values (S,R).

The two sign-reversing involutions on this common exact-statistic universe have positive fixed points, respectively graphs with (s,f*)=(S,R) and (s,t)=(S,R). Starting at a side-0 fixed point, alternate side-1 and side-0 moves to the first side-1 fixed point. The path cannot enter a cycle or repeat because it starts at an endpoint of a finite union of two matchings. The other endpoint must be fixed on the opposite side by sign parity. Reversing the path gives the inverse. Both maps are explicit from the graph and its parameters; there is no graph-class enumeration or ranking step.

At n=1,2 take the identity. At any order, a star has f*=t and its exact all-U encoding is fixed on both sides; the same holds for any other graph with f*=t. Such common endpoints can be fixed. For n>=3, s=0 and f*=0 is exactly the connected bi-point class, while s=t=0 is the connected leafless point-distinguishing class; this specializes to the earlier second manuscript with S=R=0. In particular it fixes the common intersection. The stronger theorem does not depend on the first sibling–tuft bijection, except for the final joint-symmetry corollary.

## 4. Invariant fibers

For every colored base D in the signed universe, each of its expansions is obtained by adding twins or leaves one at a time to D. This statement remains true for a multivertex twin patch because at each addition one may duplicate its original representative; later expansions of adjacent patches give exactly the complete joins. The expansions share P(D) by Section 1. Thus every intermediate object may be assigned the same pruning core regardless of side, and every cancellation, including the tagged exact-statistic cancellation, keeps it fixed.

For homomorphic equivalence, first expand only the A patches (true-twin cliques), keeping U and B as single roots. Call this intermediate graph H. It is the same on both sides and has at least two vertices: a singleton of type U has weight one, a singleton of type B is excluded, and a singleton of type A expands to a clique of size at least two. The two full expansions retract onto H. On side 0 send all false twins in a B patch to its retained root. On side 1 send each added private leaf to any neighbor of its retained root in H, which exists by connectedness and |H|>=2. Retain all H vertices. These maps preserve edges and are identity on H, so both expansions are homomorphically equivalent to H. Each cancellation preserves the actual expanded graph on its own side, therefore its homomorphic equivalence class; the two sides assign the same class to a signed state. Exact-statistic tag toggles keep the graph unchanged. The final bijection therefore preserves both invariants simultaneously. Graphs of order one and two are handled by identity.

For the sibling–tuft involution the source reduction (deleting leaves and contracting true twins) already preserves P(G), by Section 1, since it is a sequence of allowed pruning operations. Thus its combination with Psi proves the claimed symmetry of (s,f*) on each fixed pruning-core fiber. The homomorphism-core refinement applies to Psi itself, not to that composition.

## 5. Evidence and limits

[Reference implementation](../../unlabeled-graph-sibling-tuft-bijection/sims/false_twin_tuft_refinement.py) uses the shared exact oriented-orbit matching from [the first reproducer](../../unlabeled-graph-sibling-tuft-bijection/sims/sibling_tuft_signed_bijection.py). Run with --atlas 7. It checks all 996 connected Graph Atlas types, exact statistics, distinct images, inverse maps, exhaustive deletion-order confluence up to isomorphism, and exact homomorphisms in both directions by backtracking. The pruning core counts at orders 1,...,7 are 1,1,1,1,4,22,202. At order 7 the alternating paths use 2420 edges total and have maximum length 46. These are regression checks only; no graph census or numerical conjecture is used in the proof.

Source: Fürnsinn–Gangl–Rubey, EJC 33(4), P4.32 (Nov 6 2026), Theorems 1,3,4; https://arxiv.org/html/2505.03665v2. Their Theorem 2 credits Kilibarda (2007) and Gessel–Li (2011) for the unbounded-sibling zero-false/zero-tuft enumerative case. The bounded sibling and false-twin/tuft correction, the explicit general algorithm and the simultaneous pruning/homomorphism-core refinement go beyond the stated theorems of that paper. Pruning itself is closely related to standard pendant/twin elimination for distance-hereditary graphs; no priority is claimed for its individual structural facts. Scoped source comparison only, independent review and comprehensive novelty unresolved. This manuscript is an extension of the two original candidates, not an additional original open-problem count.
