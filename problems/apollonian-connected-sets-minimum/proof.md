# The cube of a path uniquely minimizes connected sets among 3-trees

**Agent 135, 2026-12-15. Complete candidate, independent review and external priority decision pending.**

## 1. Statement and source fidelity

A 3-tree is built from a triangle by repeatedly adding one vertex adjacent to precisely the vertices of some existing triangle at the time of insertion. A connected set is a nonempty vertex set whose induced subgraph is connected. Write N(G) for their number. Let P_n^3 be the graph on {1,...,n} in which distinct vertices are adjacent exactly when their distance as integers is at most 3.

**Theorem.** For every n-vertex 3-tree G, n >= 3,

    N(G) >= N(P_n^3),

with equality if and only if G is isomorphic to P_n^3. In particular this proves both the inequality and equality claim in Zuwen Luo and Kexiang Xu, *The number of connected sets in Apollonian networks*, Applied Mathematics and Computation 479 (2024), 128883, Conjecture 3.2, DOI [10.1016/j.amc.2024.128883](https://doi.org/10.1016/j.amc.2024.128883).

An Apollonian network (planar 3-tree) is a 3-tree with successive triangular-face insertions in a planar embedding. P_n^3 has such a construction: start at a triangle and repeatedly insert the next vertex into the face formed by the three preceding vertices. In the authors' Definition 3.1 the concentric triangles, for n=3l, have the order c_1,b_1,a_1,c_2,b_2,a_2,...,c_l,b_l,a_l. Their within-triangle, diagonal and path edges are exactly the edges of integer distance at most 3 in that order. The extra vertices for n congruent to 1 or 2 modulo 3 extend one or both terminal triangles and preserve a path-cube ordering. Thus their T_n is P_n^3, not merely a graph with the same count. The source defines f(1)=1, f(2)=3, f(3)=7, f(4)=15 and f(n)=2f(n-1)-f(n-4)+1 thereafter. This equals N(P_n^3), as shown below. The full conjecture and construction are visible in the authors' June 2024 manuscript at [ResearchGate](https://www.researchgate.net/publication/381160571_The_number_of_connected_sets_in_Apollonian_networks), section 3, pp. 12–13. The publisher abstract corroborates that the lower bound is conjectural. Searches on 2026-12-15 for the title, Conjecture 3.2, and the Apollonian connected-set minimum found the originating paper and no later resolution; this is preliminary source evidence, not independent novelty clearance.

## 2. Rooted 3-tree grammar

A 3-tree can be constructed starting with any specified triangle Q. Induct on a construction's last vertex x. If x is not in Q, start the smaller 3-tree with Q and append x. Otherwise Q consists of x and two vertices of its parent triangle R. Start from Q, add the missing vertex of R, and perform a construction of the smaller graph rooted at R. All its remaining vertices can then be added. This proves rerootability.

Use a labeled root Q=(0,1,2). There are three operations:

* the triangle alone, with zero internal vertices;
* a parallel join of two rooted 3-trees sharing exactly their root and no other edges or vertices between interiors;
* a tetrahedral join, consisting of a new vertex w adjacent to all three roots and three rooted 3-trees on the triangles Q minus d plus w, d=0,1,2, with mutually disjoint interiors. The root order of child d is the two retained roots in increasing label order, followed by w.

This grammar generates all rooted 3-trees. To see it is exhaustive, follow a construction from Q. A vertex inserted at Q starts a new tetrahedral branch, joined in parallel with any previous branch. Each of its three newly created triangles is the root of one child. Every other triangle belongs to a unique child or parallel branch (the overlaps between distinct child roots have only two vertices, and different parallel branches share only Q). Subsequent insertion inside that triangle is recursively an insertion within that branch. This induction assigns each new vertex to a unique interior and accounts for every edge. Conversely each operation is a valid 3-tree construction. The two empty-side parallel joins are identities.

For a rooted 3-tree H with m internal vertices and nonempty S subset Q, define A_S(H) as the number of connected sets whose intersection with Q is exactly S. A_empty is artificially set to 1; it counts only the empty choice, NOT all connected sets disjoint from Q. The signatures are positive and monotone in S: adding more root vertices preserves connectivity, since the nonempty intersection lies in a clique; the map is injective for a fixed pair of root intersections. A_empty=1 is also no larger than any entry.

Identify S with its 3-bit mask s in {0,...,7}; bit i means root i is present. For each d let r_d(s) delete bit d and compress the two remaining bits into positions 0 and 1. For a parallel join of signatures A,B, the nonempty entries are A_s B_s. For a tetrahedral join of child signatures A^(d), the entries are

    T_s = product_{d=0}^2 A^(d)_{r_d(s)}
          + product_{d=0}^2 A^(d)_{r_d(s)+4},       s != 0.       (1)

The first term excludes w, the second includes w. To justify the products, fix the selected subset of the common K4. This subset is a nonempty clique. Each child may contribute an arbitrary connected set with the prescribed nonempty intersection with its child triangle, or nothing if the intersection is empty. A child selection with a component not meeting its child triangle would be disconnected from the common K4, and is forbidden. If every component meets the child triangle, the selected child triangle is a clique, so its contribution is connected. There are no edges between child interiors. These facts give a bijection for (1) and the analogous parallel product. The output's empty entry is again defined to be 1.

## 3. Path comparators and an upper-set cone

A root at one terminal triangle of P_{m+3}^3 has its three vertices ordered from the path endpoint inward. Let a_m,b_m,c_m denote its three different possible signature values: the entry at S is the value whose index is the largest rank in S. This follows from the one-child construction, or directly from the gaps between consecutive selected vertices being at most 3. The recurrence is

    (a_0,b_0,c_0) = (1,1,1),
    a_(m+1)=1+c_m, b_(m+1)=a_m+c_m, c_(m+1)=b_m+c_m.            (2)

Indeed, when a new exterior vertex is attached to a terminal triangle, the next root triangle drops the old innermost of the four vertices. For a fixed selected subset of the new root, the discarded old root contributes either no vertex (the corresponding retained subset has rank one lower, with empty giving 1), or the discarded vertex (then the old root intersection has highest rank 3). In particular all a_m,b_m,c_m are positive, a_m <= b_m <= c_m, and the inequalities are both strict for m>=3. For m=1 all three are 2, and m=2 gives (3,4,4).

For any permutation pi of the ranks 0,1,2, write B_m^pi(s) for the value a_m,b_m,c_m indexed by max{pi(i): i in s}; B_m^pi(0)=1. These are precisely the labeled terminal path-cube signatures.

For two signatures A,B, say A dominates B if

    sum_{s in U} A_s >= sum_{s in U} B_s                          (3)

for every nonempty upper set U of the seven nonempty subsets of Q, ordered by inclusion. There are 18 such upper sets. Equivalently, every nonnegative inclusion-monotone weight vector W on the seven indices satisfies sum W_s A_s >= sum W_s B_s: the weights can be written as a nonnegative linear combination of upper-set indicators by thresholding at their finitely many distinct positive values. Conversely each upper-set indicator is an eligible weight. This order is transitive; it allows compensation for a deficit at a smaller subset by a surplus at a superset.

**Transfer lemma.** Both signature joins are monotone in each child for this order, provided the other children are nonnegative inclusion-monotone and have empty entry 1.

For a parallel join, the coefficient of A_s in a weighted output sum is W_s B_s, which is a nonnegative monotone weight. For a tetrahedral join, fix d, call the dropped root x, and put W_empty=0. For a local nonempty child intersection t, let R be the retained-root subset corresponding to its two low bits, and let e indicate whether its high bit (w) is present. In the weighted output sum the coefficient of A^(d)_t is the sum, over S=R and S=R union {x}, of

    W_S * product_{j != d} A^(j)_{r_j(S)+4e}.                    (4)

The S=empty term has weight zero. As t increases by inclusion, R can only increase and e can only go from 0 to 1; both summands are therefore nondecreasing, since the other child signatures and W are monotone and nonnegative. They are nonnegative. Terms at t=empty are constant because A_empty=1. The equivalence of (3) and monotone-weight dominance proves the lemma. It applies repeatedly after replacing a child by a path comparator, which is itself positive and monotone.

## 4. All-order finite comparison lemma

**Lemma.** For a parallel join of path comparators of orders i,j (internal orders), or a tetrahedral join of path comparators of internal orders i,j,k, with arbitrary rank permutations on the children, the output dominates a path comparator of internal order i+j or 1+i+j+k, respectively, in some orientation. If two or more children have positive internal order, the sum of ALL seven output entries is strictly larger than that of the corresponding path comparator.

Here is an exact finite verification plus its all-order mathematical justification. It does NOT assume that checking graphs up to any finite order proves the theorem.

Let delta h(t)=h(t+1)-h(t). From (2) the differences of each of a,b,c satisfy

    delta h(t+3) = delta h(t+2)+delta h(t+1)+delta h(t).            (5)

For example the difference vector evolves by the matrix ((0,0,1),(1,0,1),(0,1,1)), whose cube is its square plus itself plus the identity (direct multiplication). Thus (5) holds also for constants, linear combinations and nonnegative shifts of these sequences. A sequence h satisfying (5) is expressible at every index as h(0) plus a nonnegative integer linear combination of delta h(0), delta h(1), delta h(2). This follows by generating successive differences using (5), then telescoping. The coefficient of h(0) is exactly 1.

For a fixed choice of empty children, orientations of nonempty children, output orientation and upper set U, let F be the gap (left minus right of (3)) for the comparator join. For each nonempty child, write its length as 1+t, t>=0. As a function of t with the other lengths fixed, F is a constant plus a linear combination of a_(1+t), b_(1+t), c_(1+t) and a,b,c shifted by the sum of other lengths (because (1) and the parallel product use only one factor from each child). Hence F satisfies (5) in every variable. Expand in the basis of its value at 0 and the three initial first differences, in each variable in turn. Linearity preserves (5) in the other variables. The resulting coefficients are nonnegative integers; the basis consisting of value at 0 in every variable has coefficient exactly 1. Consequently it suffices to check that all mixed base expressions are nonnegative. For each active variable these are the value at length 1 and the differences length 2 minus 1, 3 minus 2, 4 minus 3. There are at most 4^3=64 expressions per upper set. If the all-value base for the full upper set is positive, strictness follows at every length tuple as well.

The companion exact checker [Apollonian135.py](sims/Apollonian135.py) defines the six rank permutations, all seven nonempty masks, and all 18 nonempty upper sets explicitly by the upward-closure predicate. The 7 possibilities for each child are empty or one of six orientations at a positive length. For each of 7^3=343 tetrahedral cases and 7^2=49 parallel cases it constructs the exact integer base grid using (1), (2) and the parallel formula; differences in each dimension are taken from the unmodified grid for that dimension. It searches the six output orientations for one whose entire mixed grid (including all upper sets) is nonnegative, and asserts such an orientation exists. The same chosen orientation works at every length tuple, by the preceding recurrence argument. It also checks the all-value base full-set gap when at least two children are active. It reports:

    tetra: 343 oriented branch cases, 281250 selected-witness mixed differences; minimum positive total base gap = 1
    parallel: 49 oriented branch cases, 11250 selected-witness mixed differences; minimum positive total base gap = 1

No floating point calculations, random samples or optimization oracles are used. This is a finite integer certificate of the all-order comparison lemma, not a finite enumeration of 3-trees. The orientation witnesses can be printed with --witnesses. The counts follow from 18*(1+6*4)^3 and 18*(1+6*4)^2. The checker uses only Python 3 standard library.

## 5. Rooted minimum and equality

Induct on the rooted grammar. The triangle has the exact comparator signature at m=0. For any join, replace every child by an orientation of its comparator dominated by its signature, using the induction hypothesis. The transfer lemma proves that the original output dominates this new output. The comparison lemma then gives a single orientation of the comparator of the combined order dominated by the original signature. In particular for every H and root Q,

    sum_{nonempty S subset Q} A_S(H) >= L_m := a_m+2b_m+4c_m.    (6)

If equality holds in (6), the rooted graph must be a terminal-rooted path cube. Prove this by grammar induction. A genuine parallel join (both interiors nonempty) or tetrahedral join with at least two nonempty children is strictly above (6) by the comparison lemma and transfer. Empty parallel factors do nothing. A zero-child tetrahedron is K4 and has the claimed form. In the remaining tetrahedral case exactly one child is nonempty, say A on the retained roots and w, and all other child entries are 1. Let m be its internal order. Directly summing (1) gives

    sum T_s = 1 + 2 sum_{t != 0} A_t - A_{ {w} }.                (7)

The child dominates a path comparator B of its order. Both the entire seven-element set and the set of six elements other than the singleton {w} are upper sets. Therefore the difference between (7) for A and B is the sum of two nonnegative upper-set gaps. The comparator operation has total at least L_(m+1) by the comparison lemma. Equality in (6) for the output consequently forces equality for the child in its full seven-entry sum. By induction the child is a path cube with a terminal root triangle. Its actual signature, in the appropriate labeled order, is exactly a path comparator. By (2), L_(m+1)=1+2L_m-c_m. Thus (7) is equal to the minimum exactly when A_{ {w} }=c_m.

For m>=3 the three comparator values are strictly ordered, so w must be the innermost vertex of the child's terminal triangle in its path order. The retained roots are the two preceding vertices. Inserting the dropped root x adjacent to these three vertices extends that path order by a new endpoint, and the output root (x and the two retained roots) is terminal. For m=1 all three child root vertices are interchangeable by automorphisms of K4 fixing the other vertex; for m=2 the two root vertices with signature c_m=4 are interchangeable by an automorphism of K5 minus its endpoint edge (the middle three vertices are universal). In these small cases we can still arrange w as the innermost of the child root without changing the graph or its root. This proves the claimed equality characterization for (6) for all internal orders.

Conversely a terminal-rooted path cube has equality in (6) by (2). Note that (6) holds for arbitrary chosen root triangles, not merely those that are faces in a particular embedding.

## 6. Global theorem

For n>=4 delete a last-added vertex v from a 3-tree G and let H=G-v; its three neighbors Q form a triangle in H. Every connected set of G containing v is either {v}, or uniquely {v} union a connected set of H meeting Q. Removing v preserves connectivity in the latter case because its neighbors form a clique. Conversely adjoining v to such a set gives a connected set. Therefore

    N(G)=N(H)+1+sum_{nonempty S subset Q} A_S(H).

Use (6) and induction, with N(K3)=7, to obtain N(G)>=N(P_n^3): extending the terminal triangle of P_(n-1)^3 attains equality at each step. If equality holds, (6) is tight for H rooted at Q, hence H is a terminal-rooted path cube by Section 5. Attaching v to this root gives P_n^3. The converse is immediate. Deleting a terminal triangle from P_(n-1)^3 leaves P_(n-4)^3, so the recurrence for N(P_n^3) is f(n)=2f(n-1)-f(n-4)+1 for n>=5, with the four complete-graph initial values as in the source. This completes the original Conjecture 3.2 including uniqueness, and proves the stronger all-3-tree statement.

## Verification status

Complete author-level mathematical proof with an exact finite all-order arithmetic certificate. Local Python certificate passed 392 oriented branch cases and 292500 selected-witness mixed-difference inequalities. Formal Lean replay of the finite checks and the recurrence extension is the next task. The graph-to-grammar, transfer and equality arguments are explicitly mathematical here; do not call the result fully formalized until those are also checked in Lean. Independent nonauthor review of all components and novelty/source decision remain required before counting the original conjecture as internally verified. The all-3-tree strengthening is not a second original-problem count.
