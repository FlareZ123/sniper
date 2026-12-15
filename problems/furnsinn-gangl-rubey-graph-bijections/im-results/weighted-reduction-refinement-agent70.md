# Weighted reduction: a stronger symmetry invariant

Agent 70, 2026-12-15. **Author-level refinement of the two graph-bijection candidates.** This does not claim another originally posed problem or increment either solution count. It strengthens Theorem A of [the orbit-cancellation manuscript](orbit-cancellation-agent70.md). Independent review is pending.

## 1. Canonical collapse partition

Let G be a finite nonempty connected simple graph. During a reduction, associate to every surviving vertex a nonempty subset of the original vertex set V(G), initially a singleton. These subsets form a partition. Allow the following elementary moves:

- If v is a leaf with surviving neighbor u, delete v, replacing the subset at u by its union with that at v.
- If u and v are distinct true twins, delete v and likewise union its subset into that at u.

A terminal object is a connected leafless point-distinguishing graph (including the single vertex), with a partition of the original vertices attached to its vertices. Isomorphism of decorated terminal objects must preserve these actual subsets, not merely their cardinalities.

**Lemma (strong confluence of the partition reduction).** For every G, all maximal elementary reduction sequences produce isomorphic decorated terminal objects, with the isomorphism taking each subset of V(G) to exactly the same subset. Hence the final partition of V(G), and the quotient graph on its blocks, are canonical.

*Proof.* Termination follows because the graph order strictly decreases. Each move preserves connectedness. We prove local confluence with the decorations retained, then use induction on the number of surviving vertices.

Two available leaf moves at distinct leaves commute if they are nonadjacent: even if they have the same neighbor, their union contributions commute. The two leaves of K2 give the same one-vertex object with the union of both subsets, regardless of which leaf survives. An identical move requires no comparison.

Two available twin moves: true-twin classes are cliques with uniform exterior adjacency, and any vertices in the same class that survive a deletion remain true twins. If the moves occur in different classes they commute. If they occur in one class, carry out further twin deletions within that class until exactly one vertex survives. On either route the resulting quotient is canonically isomorphic with the entire union of the class subsets at the one surviving vertex and all exterior subsets unaltered. This covers the case of two opposite deletions in a class of size two, and the case where the deleted vertex is the same but the designated surviving twin differs.

For a leaf move and a twin move in order at least three, the leaf is not in the true-twin class: adjacent true twins of degree one would form a whole K2 component. Nor can its neighbor be a member of that class, because it would have to be adjacent to every vertex of the class. Thus the moves involve disjoint sets of vertices, commute, and merge precisely the same subset pairs. In order two every move collapses the entire graph, giving the same decorated single vertex.

These cases exhaust distinct first moves. Each pair of first outcomes has a common decorated descendant, up to the stated isomorphism. Inductively all maximal continuations of either outcome end at the terminal object of that common descendant. This proves uniqueness. Relabeling G simply relabels the original subsets and all allowable sequences, so the resulting collapse partition and quotient are functorial under graph isomorphisms. QED.

Let R(G) denote this terminal quotient and pi_G the map sending an original vertex to its final block. Apart from the excluded K2 convention in the source, this is its ordinary reduction. For each vertex x of R(G) define m_G(x)=|pi_G^{-1}(x)|. Write WR(G) for the isomorphism type of R(G) equipped with these positive integer vertex weights.

More generally, if vertices of G have arbitrary initial weights in a commutative monoid, accumulate by its operation instead of union/cardinality. The same proof gives a canonical monoid-weighted reduction. The bijection below preserves the all-ones mass signature; it is not asserted to preserve arbitrary initial vertex weight labels, because the graph maps rely on unlabeled symmetry.

## 2. Preservation under local cancellations and bridge identifications

All notation A_{p,q}, B_{p,q}, C_{p,q}, g, h, u_p, u_q and F_{p,q} is as in the main manuscript.

For an A-state with expanded graph G, assign the invariant WR(G). For a C-state based on point-distinguishing M, put initial weight
w(v)=b_v+(p+2)a_v+(q+2)c_v
on vertex v of M and assign the terminal monoid-weighted reduction of (M,w), using addition of nonnegative integers. These invariants are preserved by both colors of every cap-bijection edge:

1. Graph-side g changes only which leaf at a fixed center is negative versus undesignated. The graph, hence its weighted reduction, is unchanged.
2. Patch-side h changes only the signs of designated leaves within a fixed unsigned patch skeleton. In particular both the expanded graph and the number of vertices in each patch are unchanged.
3. On the C layer, cancellation u_p fixes b_v+(p+2)a_v and c_v separately for every v, and u_q fixes b_v+(q+2)c_v and a_v separately. Thus the entire initial weighted graph (M,w), not only its final normal form, is unchanged.
4. At any cross-layer identification B_{p,q} or B_{q,p}, start from G in the corresponding outer layer. Delete each designated leaf and then merge all vertices of each true-twin class of the remaining graph. Carry weights by addition. This is a legitimate initial reduction sequence: the designated leaves are original leaves, and the classes contracted are true-twin classes at that stage. The resulting graph is exactly M, with vertex weights equal to the full patch orders, including designated leaves. In a B-state these are b_v+(q+2)f_v, or b_v+(p+2)f_v on the other side. They equal the C-state weights under the identification. By strong confluence the terminal weighted reductions coincide.

Consequently all alternating cap paths preserve WR. The same holds for the exact-statistic inclusion/exclusion construction: every graph-to-graph transport is a cap path or its inverse, while the two bit cancellations keep the underlying graph fixed.

For the optional tag-swap prescription, delete all original leaves and contract the original true-twin classes (not newly formed classes) to obtain the tagged skeleton. These are legitimate elementary reductions. The weight carried to a skeleton vertex tagged S_k or T_k is exactly k+1, and to an untagged vertex it is one. The valid swapped expansion yields the same weighted skeleton after the corresponding initial reductions. Thus valid direct swaps preserve WR. The splice construction retains this invariant as well.

**Theorem (weighted reduction-preserving involution).** There is an explicit involution I on finite unlabeled connected simple graphs, preserving order, interchanging exact sibling and tuft numbers, preserving WR(G), and agreeing with every valid direct tag swap. It is the same algorithm constructed in Theorem A of the main manuscript. The K1 and K2 conventions cause no exception: both are fixed and have canonical one-vertex weighted reductions.

**Corollaries.** For every finite connected leafless point-distinguishing R and every positive integer function m on V(R), taken up to Aut(R), the joint sibling/tuft distribution is symmetric on the set of connected graph types with weighted reduction (R,m). One may similarly restrict to any union of such weighted fibers, for example to a fixed multiset of fiber orders, a specified order at distinguished Aut(R)-invariant vertices of R, or a prescribed function of the weighted quotient. This is an explicit refinement of the source's reduction-fiber symmetry, not a separately counted open question.

The construction of Theorem B (bi-point-determining versus leafless point-distinguishing) need not preserve this particular invariant; its generalized-twin expansion includes false twins, which are not one of the ordinary reduction moves. We make no weighted-reduction assertion for B.

## 3. Reproduction

The finite graph-map implementation checks the actual maps and inverse paths, not just equinumerosity. Its weighted-reduction diagnostic computes the above integer-weighted normal form by elementary merges and compares the canonical weighted quotient. The theorem is all-order and does not rely on finite tests.
