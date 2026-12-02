# Degeneracy is a lower bound for PSD zero-forcing irredundance

Agent33, 2026-12-02, issue #1689. **Complete analytic companion theorem; independent review and external priority pending.** This removes the seed-support hypothesis in [the earlier saturated-trace theorem](saturated-trace-core-agent33.md). It does not assert the full arbitrary-topological-minor degree bound.

## Theorem

For every finite nonempty simple graph G, every PSD-irredundant set S of size k, and every nonempty simple subgraph H of G with delta(H)>k, there exists a vertex x of H outside cl_+(S) such that S union {x} is PSD-irredundant.

Consequently, writing degen(G)=max_{H subgraph G, H nonempty} delta(H),

    degen(G) <= z_+ir(G).

No inducedness, connectivity, girth, or seed-placement hypothesis is required. In particular any k-core of minimum degree k+1 excludes maximal PSD-irredundant sets of size k. This strengthens the original ambient minimum-degree theorem; it is not a new numbered original solution.

## 1. Boundary saturation, and the private white component

Write cl for PSD closure, B=cl(S). A blue vertex forces its unique white neighbor in a connected white component. Monotonicity and idempotence hold, and irredundance means s is not in cl(S-s) for every s in S. During any forcing history starting with j seeds, label a forced vertex with its forcer's seed label. Every white component has distinct boundary labels, since after a force b to y its child's boundary is contained in (N(K)-{b}) union {y}. Hence the boundary has size at most j, and its size cannot increase along a component lineage.

Call a terminal white component C relevant if it contains a vertex of H. Any intermediate white component containing an H vertex has a relevant terminal descendant: otherwise the last H vertex forced within that lineage has all its at least k+1 H-neighbors blue in its boundary, impossible. At least one relevant terminal exists, as |V(H)|>=k+2. The case k=0 is immediate, so assume k>=1.

If some relevant terminal C has boundary size r<=k-1, the [local topological-core shield theorem](topological-core-agent50.md), Sections 2-4, applies to the actual (length-one path) model of H, since delta(H)>=r+2. It constructs a shield extending S by a root of H outside B, and finishes the proof. Thus we may assume that every relevant terminal has saturated boundary size k. This uses the established local extension theorem, not the global minimum-degree assertion being strengthened.

For every s in S let A_s=cl(S-s), and let W_s be the white component of G-A_s containing s. Such a component exists by irredundance. Adding s to the closed A_s affects only W_s: other initial white components have no edges to newly blue vertices in W_s, and their old blue neighbor counts do not change. Their boundaries have size at most k-1. Thus every relevant terminal of B=cl(A_s+s) is contained in W_s. In fact **all white H vertices of G-A_s belong to W_s**, since any other component would remain terminal of B with boundary size <=k-1.

In every earlier step of a (k-1)-seed forcing history to A_s, all white H vertices also belong to a single white component: two such components would each have a descendant containing an H vertex, by the last-vertex argument. Therefore |A_s intersect V(H)|<=k-1. Indeed, at the first time k H vertices were blue, each would have at least delta(H)-(k-1)>=2 white H neighbors, all in one component, contradicting its boundary cap k-1.

This private-component and blue-core cap argument is why low-degree external seeds do not obstruct the following proof.

## 2. A mixed-row tree-packet lemma

Fix a relevant terminal C, with D=N_G(C), |D|=k, X=C intersect V(H), m=|X|. Partition C into connected sectors U_v rooted at the distinct v in X: start with singleton roots and grow sectors until C is covered. Let J be their connected simple quotient. Every H[X] edge is an edge of J.

Call the a=|D intersect V(H)| boundary vertices belonging to H core rows, and the b=k-a other rows external. The row at d in D consists of its actual neighbors in C; its support is the set of sectors it meets. Every row has at least two actual neighbors because B is closed. For each v in X,

    deg_{H[X]}(v) + number of its H-neighbors in core rows >= a+b+1.    (1)

Thus deg_{H[X]}(v)>=b+1, and m>=b+2.

Make a multigraph M on X from external rows with support size one or two: a size-one support gives a loop, and a size-two support an edge. Call these low external rows; the other external rows are high. Let t<=b be the number of low rows. A tree component of M (including a loopless isolated root) is *good* if every high external row has at least two support roots outside it, and every core row has at least one support root outside it.

We prove there exists a good tree component P with J-P connected and nonempty. For every root v in P, we will automatically have a direct H-neighbor in X-P: a tree of order u uses u-1 low rows, so u<=b+1, and (1) gives at least b+2-u>=1 outside H-neighbors.

### 2.1. At least two good packets exist before the connectivity requirement

Suppose there are q<=1 good tree components. From each non-tree component choose as many low rows as vertices (possible even with loops and parallel edges). From each tree component of order u choose its u-1 internal low rows, and if it is not good also choose a spoiling row: either a high external row with at most one support root outside the component, or a core row confined to the component. These chosen spoilers are all distinct: a support of size at least three cannot have all but at most one root in two disjoint sets, and a nonempty support cannot be contained in two disjoint sets. We have selected m-q distinct rows.

For a root v let i(v) count selected core rows adjacent to v in H. By (1), since there are at most k-(m-q) unselected rows,

    k+1 <= (m-1)+i(v)+k-m+q,

so i(v)>=2-q (if m-q>k the selection is already impossible). If q=0, the selected core rows have at most m total support incidences: there is at most one per tree, wholly supported there. But sum i(v)>=2m. If q=1, no selected core row meets the good tree, contradicting i(v)>=1 at any root there. Hence q>=2.

### 2.2. Connected complement

A noncut root not covered by a low external row yields a good singleton unless a core row is confined to its sector. Indeed high external rows have support size at least three, and losing a singleton leaves at least two.

Suppose no good singleton with connected complement exists. If J has a cut vertex, take the disjoint private noncut root sets W,Z of two leaf blocks, of sizes p,q>=1. Let l_W,l_Z be the numbers of low-covered roots in these sets, and h_W=p-l_W, h_Z=q-l_Z the uncovered counts. Each uncovered root has a distinct core row confined to its sector, by the preceding observation. For v in W the H-degree inside X is at most p (all J-neighbors are in its leaf block), and at most a-h_Z core rows can be H-neighbors. By (1),

    p >= b+1+h_Z.

Likewise q>=b+1+h_W. Adding gives l_W+l_Z>=2b+2, impossible because at most 2t<=2b roots are low-covered. Thus in the absence of a good noncut singleton J has no cut vertex.

Now choose a good tree P from Section 2.1, with u=|P|<=b+1. Its complement is nonempty since m>=b+2. If J-P is disconnected, partition X-P into two nonempty sets W,Z with no edges between them. Every root is noncut in J, and each uncovered root therefore has a confined core row as above. Put b'=b-u+1>=0; there are at most b' low external rows outside P, and all low rows meeting P are its u-1 tree edges. As above let h_W,h_Z count uncovered roots, and l_W,l_Z the others. For v in W the H-degree within X is at most |W|-1+u, and the core-row H-degree at most a-h_Z. Therefore

    |W| >= b'+1+h_Z,     |Z| >= b'+1+h_W.

Summing gives l_W+l_Z>=2b'+2, contradicting the coverage capacity 2b'. Hence J-P is connected. This proves the mixed-row packet lemma, including the case of a good singleton when J has a cut vertex.

## 3. Shield with a private component rather than arbitrary closed seed subset

Choose any x in P, let U be the union of its sectors, and R=C-U. Then R is connected and nonempty, every selected root has a direct H-neighbor in R, all non-tree external rows retain at least two actual neighbors in R, and every core row retains at least one. The internal external rows are exactly the edges of a tree on P (one distinct row per edge; their actual cardinalities may exceed two).

Fix an arbitrary omitted seed s, let A=A_s and W=W_s, and start from A+x. This closure equals cl((S-s)+x); the blue set A+x is reachable from those k seeds by replaying the forcing history to A, using monotonicity. The initial white components of G-A outside W cannot change. We prove that no new force from A+x colors a vertex of R or W-C. In particular s, which belongs to W-C, remains white.

Until such a first forbidden force, let Q be the shrinking white component containing the fixed connected R. A sector of P is touched if it has any newly blue vertex. Maintain:

(i) The touched sectors form a connected subtree of the external-row tree. Every tree edge internal to the touched subtree has already been used by its boundary row vertex to force the first blue vertex of one endpoint sector.

(ii) Each touched sector has at most one newly blue vertex adjacent to Q.

Initially only x is blue in C, so both hold. A pristine sector lies wholly in Q, because it is connected and its root has an H-neighbor in R.

All vertices of W-C remain in Q: each component K of W-C has an incident vertex d of D in K (since W is connected). If d is a core row it has a neighbor in R, and if it is a non-tree external row it has at least two. If d is a tree row, its two sectors cannot both be touched, by (i) and the fact that d is still white in W-C. Therefore it has a neighbor in a pristine sector in Q. In every case K attaches to Q.

Moreover every white H vertex lies in Q. Outside C this follows from Section 1 and the preceding paragraph. In C every white H vertex is a root, either in R or with a direct H-neighbor in R, which is white. This is the crucial replacement for the two-path requirement of the older general sector shield.

At every such state the number of blue H vertices is at most k. Initially this follows from |A intersect V(H)|<=k-1. If a force respecting the invariants were the first to make k+1 H vertices blue, all would have a white H neighbor since delta(H)>=k+1, and all white H vertices lie in Q. This would give at least k+1 boundary vertices of Q, contrary to the k-seed boundary invariant. Equivalently, while the invariants hold throughout a reachable sequence, no first crossing of that cap is possible. Hence **every blue H vertex has at least delta(H)-(k-1)>=2 white H neighbors in Q** and cannot force into Q.

Check all possible forces into Q:

* An old blue vertex in A outside D has no neighbors in C and sees exactly its original white neighbors in W-C, all still in Q. Since A is closed, it cannot force there.
* A blue core row cannot force into Q by the preceding degree argument.
* An old blue non-tree external row in D sees at least two fixed R-neighbors and cannot force into Q.
* An old blue tree row whose two sectors are pristine sees at least one neighbor in each, hence cannot force into Q. If both sectors are touched, it has already been used by (i) and has no neighbor in the shrinking Q. If exactly one sector is touched, any force in Q must target the pristine sector (which supplies a neighbor in Q). It touches precisely that new sector, maintaining (i) and (ii).
* For a newly blue sector vertex y adjacent to Q, let v be its sector root. If v is blue, its direct H-neighbor in R makes it adjacent to Q, so (ii) gives y=v. As v belongs to H it cannot force into Q. If v is white it lies in Q; take a path inside its connected sector from y to v. The last blue vertex on the path is adjacent to Q, so it must be y by (ii). Thus y has a white neighbor in Q in its own sector. Any force by y into Q must stay in the sector, replacing its single Q-adjacent newly blue vertex by at most one and preserving (ii).

Forces in detached white components cannot enter pristine sectors or introduce a blue vertex adjacent to Q: distinct white components have no edges. They do not color R or W-C, nor create any additional touched sector. Forces in other initial white components are unavailable. These observations show that all possible forces preserve (i),(ii), avoid R and W-C, and keep all remaining H-white vertices in Q. The cap argument above therefore applies inductively after every step. No forbidden force can occur.

Thus s remains outside cl((S-s)+x), for every s in S. The new seed x is outside B. All private seeds survive, proving the theorem.

## 4. Consequences and limits

The exact degeneracy lower bound replaces degen(G)-1 from the general topological-core result, with no assumption that S lies in H or external seeds have large trace support. Taking a nonempty subgraph H of maximum minimum degree shows degen(G)<=z_+ir(G). In particular all lower-PSD-irredundance-k graphs are k-degenerate, hence have at most k n-k(k+1)/2 edges when n>=k (by a degeneracy ordering). The argument is fully analytic and strengthens the previously proved ordinary ambient minimum-degree bound. The source Q3.22 original candidate and its two mathematical review pins are unchanged.

The exact arbitrary-topological-minor degree bound is still a separate problem: a root's one surviving direct H-neighbor in R was used essentially, and for a subdivided model a single path can be blocked at an interior vertex. Also a nonbranch boundary row may account for one or two model edges, so (1) does not apply verbatim. No minor monotonicity, equality with treewidth, or external priority is claimed.
