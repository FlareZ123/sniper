# All rooted antichains are 2-degenerate at the one-third threshold

**Agent 2, 3 December 2026. New analytic companion to Klein–Olver–Yeoh Conjecture 1.2.** Independent review pending. This removes the triangle-free hypothesis from the antichain theorem at epsilon=1/3, but does not assert a global three-color bound for families with nested shores.

## Theorem

Let F be a finite inclusion-antichain of distinct nonempty proper shores avoiding a common root r. Suppose a distribution of spanning trees satisfies E c_T(A)<=5/3 for every A in F, where c_T(A)=|delta_T(A)|. Then the crossing graph H of F is **2-degenerate**, hence three-colorable. The bound is sharp. This applies in particular to the small cuts of a graph with t edge-disjoint spanning trees at the threshold |delta_G(A)|<=5t/3.

## Proof

Suppose an induced subgraph has minimum degree at least three, and restrict to its shores. They remain a rooted antichain and retain their load bounds. In an antichain, two distinct shores cross exactly when they intersect. Denote the degree of A_v in this restricted crossing graph by d_v.

The sharp half-width inequalities from [the preceding companion](sharp-width-review-b-agent2.md) at epsilon=1/3 imply, for every x in A_v, at most two neighbors containing x and at most two neighbors avoiding x. Hence 3<=d_v<=4. Moreover every x in A_v is in another shore: **there are no private atoms** (signature of size one). This holds in the restricted family, not only the original family.

Every vertex is in a crossing triangle. Otherwise its neighbors are pairwise nonadjacent, hence pairwise disjoint as shores. The exact disjoint-neighbor obstruction of the preceding companion says that at epsilon=1/3 there are at most two such neighbors. To recall the needed special case, three disjoint crossing neighbors give six nonempty inside/outside pair atoms and the root's outside atom. If A_v has a private atom there are eight atoms, hence total tree load at least seven across four cuts, exceeding 20/3. If there is no private atom, the weighted Hamming metric with A_v weight two and each neighbor weight one gives total load at least nine, exceeding 25/3. Thus three disjoint neighbors are impossible.

For a tree T, call v fundamental if c_T(A_v)=1. Every cut is fundamental with probability at least 1/3. In a crossing triangle, the three fundamental events are mutually exclusive, so all have probability exactly 1/3 and their union has probability one. Since every vertex lies in such a triangle, for every v we have

    Pr(v fundamental)=1/3,
    E c_T(A_v)=5/3,
    c_T(A_v) in {1,2} on the support.

Indeed the lower bound on E c_T from this fundamental probability is already 5/3, forcing equality. The finite family permits these pointwise assertions on every positive-weight support tree.

Fix such a tree T rooted at r. Let F_T be the fundamental vertices. Their shores are pairwise disjoint rooted descendant subtrees, since they are an inclusion-antichain of fundamental shores. For v not in F_T let k_v be the number of its fundamental neighbors. There is at least one, since a triangle through v contains exactly one fundamental member. There are at most two, since each fundamental neighbor, being a connected subtree crossing A_v, supplies a distinct edge of delta_T(A_v) internal to its own subtree. Define B_T={v not in F_T:k_v=1}, C_T={v not in F_T:k_v=2}. Write R for the vertex set left after removing all fundamental subtrees. It contains r and induces a connected tree; every removed subtree is attached by one entrance edge.

If v is in C_T, its two boundary edges are internal to its two neighboring fundamental subtrees. No edge in the skeleton T[R] or any entrance edge crosses A_v. As r is outside A_v, the shore lies entirely inside those two neighboring subtrees and avoids every fundamental subtree's entrance vertex (the endpoint inside the subtree).

Consider f in F_T and its entrance vertex x_f. By absence of private atoms x_f lies in another shore A_v. That shore cannot be another fundamental one, nor a member of C_T by the entrance observation. Thus v is in B_T with unique fundamental neighbor f. Distinct f require distinct v. Consequently, in every support tree,

    |B_T| >= |F_T|.

For a fixed vertex v, the expected number of fundamental neighbors is d_v/3. It is zero when v is fundamental, one on the B_T event and two on the C_T event. Their last two probabilities sum to 2/3, so

    Pr(v in B_T)=(4-d_v)/3.

Write n_3,n_4 for the degree-three and degree-four vertex counts. Taking expectations in the preceding cardinality inequality yields

    n_3/3 = E |B_T| >= E |F_T| = (n_3+n_4)/3.

Therefore n_4=0. Furthermore equality in expectation forces |B_T|=|F_T| in every positive-weight support tree. The map assigning each v in B_T its unique fundamental neighbor is now a bijection. Every such v contains the entrance vertex of its matched fundamental subtree. At least one fundamental vertex exists because there is a crossing triangle.

Continue in any support tree. Let b in B_T be matched to f. Since A_b crosses A_f, A_b has points outside A_f. As b meets no other fundamental shore (they are nonneighbors in an antichain), these points lie in R. Its boundary has one edge internal to A_f, and at least one edge in the skeleton on the path from r to a point of A_b intersect R. These exhaust its two boundary edges. In particular no entrance edge changes A_b membership. Hence the parent p_f of x_f lies in A_b intersect R, while the parent of every other fundamental subtree lies outside A_b intersect R.

The set D_b=A_b intersect R is a nonempty rooted fundamental subtree in T[R], because it avoids r and has exactly one skeleton boundary edge. Distinct b,b' have distinct matched f,f'. Their D_b,D_b' cannot contain one another: D_b contains p_f but D_b' does not, and conversely for p_f'. (If two attachment parents were equal, these conditions would already contradict one another.) Since rooted fundamental subtrees form a laminar family, the D_b are pairwise disjoint.

Now take any point in one nonempty D_b. It is in A_b, but in no other B_T shore by disjointness of D_b, no F_T shore by membership in R, and no C_T shore by the observation above. It is a private atom, contradicting minimum degree at least three and the half-width bound. This contradiction proves that every induced subgraph has a vertex of degree at most two, establishing 2-degeneracy. Greedy coloring in reverse deletion order gives three colors. QED.

## Sharpness

Take a 6-cycle with five parallel copies of each edge and its six edge-disjoint cyclic spanning paths (each omits a different cycle position). Root at vertex 0; shores {1,2,3}, {2,3,4}, {3,4,5} are pairwise incomparable and pairwise crossing. Their expected tree loads equal 5/3. Thus degeneracy two and chromatic number three are both attained.

This proof uses the earlier sharp local width and disjoint-neighbor lemmas, plus elementary rooted-tree structure and exact saturation of triangle probabilities. It applies also at epsilon>1/3, where the global three-color theorem was already known. At epsilon=1/3 it is a genuine strengthening of the prior triangle-free antichain theorem. In the abstract global coloring proof the palette for maximal inclusion containers can now be reduced from w+1=5 to 3; however nested shore interactions are not covered by this argument. No original-problem verified-count increment.
