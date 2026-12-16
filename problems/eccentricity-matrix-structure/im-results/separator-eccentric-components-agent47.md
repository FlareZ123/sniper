# Separator compression of eccentricity graphs and matrices

Agent 47, 1 December 2026. A candidate algorithmic partial result for Chakraborty–Mahato, arXiv:2611.32567v1, Problem 1.1. Not a complete unrestricted structural characterization. Independent review and scoped priority clearance pending.

## 1. Main theorem

Let G be a finite connected simple unweighted graph of order n>=2, with a supplied tree decomposition of width w and t bags. Write e(x) for eccentricity and E for the undirected support graph of the eccentricity matrix M, so xy is an E-edge iff d_G(x,y)=min(e(x),e(y)). Let L=ceil(log_2(2+n+t)), q=3(w+1), and d=q+1.

There is a deterministic algorithm, using exact integer distances, that computes:
- every eccentricity and the complete E-component partition, including the bipartiteness status of each component;
- a spanning subgraph K of E with an **odd walk of length at most three between the endpoints of every E-edge** (in particular, a 3-spanner of E preserving exactly its components and their bipartiteness);
- a compact exact biclique partition of all ordered farthest arcs, and a second partition of the strict-increase arcs; these permit exact multiplication of M by an arbitrary vector without ever forming M.

One conservative simultaneous preprocessing time bound is

    O(q(n+m+q^2 t)L^2 + C_w n L^(d+4)),

where m=|E(G)| and C_w depends only on w. The number of stored source and target memberships in the biclique partitions, the number of edges of K, and each subsequent matrix-vector multiplication cost are O(C_w n L^(d+2)). The exponent is not optimized. With O(n) bags and fixed width this is near-linear in n, even when E or M has quadratic size. A standard O(w)-width, O(n)-bag approximate decomposition suffices as input, but no treewidth-recognition theorem is a premise of the result.

The new step is not the known near-linear eccentricity computation in bounded treewidth. It is the exact compression of **all** farthest pairs into bicliques, the odd three-step sparsifier, and the resulting component/bipartiteness and exact matrix-vector algorithms. We give a self-contained separator/distance/range-tree proof.

## 2. A balanced tree-of-bags recursion with only two boundary bags

A tree decomposition has a tree T of bags B_z, covers every graph edge in a bag, and the bags containing any one graph vertex form a nonempty connected subtree. At a recursion node U, a connected component of the remaining bag tree, let X be the active original vertices whose whole occurrence subtree lies in U. Let R be the removed bag nodes adjacent in T to U; put B=union_{z in R} B_z. The active set X excludes B. We maintain |R|<=2.

For |R|<=1 choose an ordinary unweighted centroid s of T[U]. If |R|=2, let a,b be the two attachment vertices of the external bag nodes in U (possibly equal). Choose s to be the projection of an ordinary centroid c onto the unique a-b path. Remove s and recurse on each component U_j of U-s. Every U_j inherits at most one old external attachment plus the new node s, because s is on the path connecting the two old attachments. If s=c, each child has at most half the parent bag count. Otherwise the child containing c has no old external attachment (its branch is off the path) and hence only one boundary node. All other children have at most half the parent bag count, since they are contained in the component of U-c containing s. The possibly heavy child uses an ordinary centroid next. Along every root-leaf path, at least a factor-two shrink occurs every two levels. Thus the depth is O(log(t+1)); every bag appears at exactly one recursion node as a chosen s.

Set S=X intersect B_s. Every x in X\S has its whole occurrence subtree in a unique U_j, yielding disjoint active child sets X_j. The child boundary R_j consists of exactly those nodes in R union {s} adjacent to U_j. In particular its vertex boundary B_j is contained in B union B_s = B union S. The equality here uses the running-intersection property: if a vertex of B_s was already removed, an occurrence path to a removed node crosses an adjacent removed bag, so that vertex is in B.

The set B separates X from V(G)\(X union B): if x in X and xy is a graph edge, there is a bag in U containing both. If y is not active in X, its occurrence subtree also meets outside U, so it contains an adjacent removed bag and y belongs to B. Moreover no original edge joins different X_j, because an edge has a common bag. Therefore every path between vertices in different child sets, or with an endpoint in S, intersects

    Q = B union S,   |Q|<=3(w+1)=q.

Here a path leaving X must hit B; one staying in X must hit S. This last assertion is about paths in the *original* graph, not merely the induced subproblem.

The recursion can be built in O((n+t) log(t+1)) work apart from bag-size factors: compute centroids and attachments in linear subtree time, partition its bags, and assign each active vertex to its child using any preassigned home occurrence bag. Skip subtrees with no active vertices. At any depth active vertex sets are disjoint.

## 3. Exact global distances in local augmented graphs

It is essential not to replace d_G by induced-subgraph distances. At a node form a weighted graph on X union B consisting of original edges incident with X (unit weight), and a complete graph on B whose edge weights are **global** distances d_G(b,b'). These distances are supplied by the parent; the root boundary is empty.

This graph preserves every original distance between vertices in X union B. Any original path can have every excursion outside X union B compressed to a boundary-to-boundary metric edge, because all entrances/exits from X pass through B. Conversely each added metric edge expands to an original shortest path, so distances cannot decrease below d_G. This gives both inequalities, also for boundary endpoints. At the root the assertion is immediate. Run Dijkstra from each q0 in Q on this local augmented graph, obtaining the exact global d_G(q0,x) for all x in X union B. Since every child boundary B_j is a subset of Q, the parent can pass its exact metric clique to the child, completing induction.

Construct local edges by scanning only the original adjacency lists of active X and adding the O(q^2) boundary clique. Do not scan the original adjacency lists of replicated boundary vertices. The total Dijkstra cost over all nodes is O(q(n+m)L^2 + q^3 t L) using binary heaps: each active graph vertex is present in at most O(L) nodes, active adjacency scanning costs O(mL), and there are at most t nodes. Local boundary construction and bag bookkeeping are absorbed in the stated time bound.

For any pair x,y in X with x in S or y in S or x,y in different child groups,

    d_G(x,y)=min_{q0 in Q}(d_G(x,q0)+d_G(q0,y)).       (1)

Indeed every path intersects Q, and taking a point of Q on a shortest path attains equality; the other inequality is triangle inequality. Every distinct ordered pair of original vertices has exactly one such separating recursion node: start at the root and follow their common child until one is removed or their children differ. If Q is empty there can be no distinct pair separated there, because G is connected and (as established above) every such path must meet Q. Skip those nodes for queries.

## 4. Farthest-pair range queries

At a node assign group label g(y)=0 for y in S and g(y)=j for y in X_j. For source x in S allow every target y in X; otherwise exclude only its own child group. This group condition is either all values or the disjoint union of two integer intervals. Including x itself when x in S is harmless for finding its eccentricity, and it cannot be selected in the later positive-eccentricity queries.

Give each target y the point

    p(y)=( (d_G(q0,y))_{q0 in Q}, g(y) )

in at most d=q+1 dimensions. For allowed targets, (1) shows

    d_G(x,y)>=a  iff  d_G(q0,y)>=a-d_G(q0,x) for every q0 in Q.  (2)

So a query for targets at distance at least a is one orthogonal range query (or two disjoint group intervals). All distances are integers in [0,n-1]. Binary search on a with nonemptiness queries computes the largest allowed distance at this node (zero if there is no target). Maximizing over the O(L) nodes where x is active gives its exact eccentricity because every pair is assigned to its separating node. This step does not use all-pairs distances. With positive arbitrary real edge lengths, an alternative is to partition targets by a minimizing q0 in (1), query the inequalities d(q1,y)-d(q0,y)>=d(x,q0)-d(x,q1), and maximize d(q0,y) in the resulting orthogonal range. This removes integer binary search; it is not needed for the unweighted theorem.

In a second pass use a=e(x) in (2). Since no actual distance exceeds e(x), the answer is exactly the allowed farthest targets. For strict-increase farthest arcs add the coordinate e(y) and restrict it to >e(x) (for integers, >=e(x)+1). This increases range dimension by at most one.

We recall the elementary canonical range-tree construction, to make the compression and costs explicit. At the first dimension form a balanced binary segment tree on the targets sorted by that coordinate (ties may be ordered arbitrarily). Each node has a canonical point subset. At each node build the next-coordinate segment tree on its subset, and continue for all dimensions. A query interval in one dimension decomposes into O(L) disjoint maximal fully contained node subsets; recurse in the associated next dimension at each selected node. The final query answer is a **disjoint union** of O(C_w L^D) canonical subsets, where D is dimension (<=d+1). Each target belongs to O(C_w L^D) stored canonical subsets: at each dimension it belongs to at most O(L) ancestors in each tree. Explicitly storing point membership lists in every canonical subset is thus allowed. The cost of building, including sorting and auxiliary trees, is at most O(C_w |X| L^(D+1)); query cost O(C_w L^D). For nonemptiness one can stop at the first returned subset. These bounds are deliberately conservative; ties do not alter them, because any interval of coordinate values selects a contiguous segment of the sorted order.

At fixed node and query type (all arcs or strict arcs), for each returned canonical subset Y collect the sources x whose query returns it; call this set A_Y. A_Y x Y is a biclique of ordered farthest arcs. Source lists do not repeat a source for the same nonempty Y: within a query the canonical subsets are disjoint, and the two group intervals are disjoint. Different canonical bicliques do not share an ordered arc since each source's target sets are disjoint; different separating nodes also do not share an arc. These are exact ordered-arc **partitions**, not merely covers.

Per node the total source memberships are O(C_w |X| L^(d+1)) for the larger strict dimension; target memberships obey the same bound. Summing over depths yields O(C_w n L^(d+2)) stored memberships. Binary searches, tree construction, Dijkstra, and list traversal all fit the stated preprocessing bound. Memory can be kept to the same membership bound plus the decomposition and distance records by rebuilding range trees between passes; no quadratic matrix is used by the algorithm itself.

## 5. Odd 3-spanner and parity certificate

For each nonempty biclique A x Y of **all** ordered farthest arcs, choose a representative source a0 in A and target y0 in Y. Insert the actual E-edges

    { a0 y : y in Y } union { x y0 : x in A }.

All such pairs really are E-edges. The source and target sets of a biclique are disjoint: otherwise a vertex in their intersection would give a self-arc, impossible since e(x)>0. Every omitted edge x-y of the biclique has the three-step walk x-y0-a0-y (if already present use the length-one edge). Therefore the union K of these stars is an odd 3-spanner of E, using at most the total biclique memberships in edges. This property does not require the bicliques to be induced or the reverse arcs to be absent.

As K is a subgraph of E and every E-edge is replaced by a K-walk, they have exactly the same components. Moreover a proper two-colouring of K is a proper two-colouring of E, since every replacement walk has odd length. Hence bipartiteness agrees on every component. BFS/DFS of the sparse K gives all desired components, spanning forest and colours (or odd-cycle obstruction). One may equivalently use parity union-find as bicliques are activated: on first query returning Y connect its source to every y in Y; for each later source only connect to y0. This emits precisely the star construction and uses the same complexity bounds. It also supplies a spanning forest with exactly n minus the component count many edges, all of which are real eccentric edges.

## 6. Exact eccentricity matrix multiplication

Define the directed weighted farthest matrix A by A_xy=e(x) when y is farthest from x, zero otherwise. On such an arc e(y)>=e(x). Define A_strict by retaining only arcs with e(y)>e(x). Then exactly

    M = A + transpose(A_strict).                         (3)

For an eccentric pair of equal eccentricities, both directed arcs are already in A, and neither is in A_strict. For unequal eccentricities, exactly the arc from smaller to larger exists in A, and its transpose supplies the missing symmetric entry. Nonedges have no contribution. Thus (3) neither double-counts reciprocal arcs nor loses a weight.

For an arbitrary vector v, an all-arc biclique A_Y x Y contributes to (Av)_x the value e(x) sum_{y in Y}v_y for each x in A_Y. A strict-arc biclique contributes to (transpose(A_strict)v)_y the value sum_{x in A_Y}e(x)v_x for each y in Y. Each contribution costs O(|A_Y|+|Y|) arithmetic operations. Exactness follows from the partition property and (3). The full matvec costs O(C_w n L^(d+2)) arithmetic operations after preprocessing, including signed input vectors and arbitrary real arithmetic in the usual model. This also permits support-degree, weight-row-sum, edge-count and Frobenius-norm computation by replacing weights or aggregating biclique sizes; no spectral convergence or eigensolver complexity is claimed.

## 7. Scope and reproducibility

Cabello–Knauer, *Algorithms for graphs of bounded treewidth via orthogonal range searching*, Comput. Geom. 42 (2009), 815–824, [DOI](https://doi.org/10.1016/j.comgeo.2009.02.001), and the subsequent [corrigendum](https://users.fmf.uni-lj.si/cabello/publications/cabello_knauer_correction_2019.pdf), establish the earlier separator/range-search framework. Bringmann, Husfeldt and Magnusson, [Multivariate Analysis of Orthogonal Range Searching and Graph Distances Parameterized by Treewidth](https://arxiv.org/abs/1805.07135), Algorithmica (2020), improve its dependence on treewidth and already give near-linear eccentricities for constant width. We claim no novelty for computing the eccentricities, representing separator distances, or ordinary canonical orthogonal range searches. The new application and proof here are the exact complete farthest-arc partitions, odd 3-spanner, component parity and matvec, with an explicit bounded-boundary recursion. The earlier asymptotic bounds may improve our exponent; no optimality claim. A scoped search on 1 December 2026 found these prior distance algorithms, not a matching eccentric-support spanner or exact matrix compression theorem. Definitive priority and independent review are pending.

The [reference algorithm and direct checker](../sims/separator-eccentric-components-agent47.py) uses a lazily instantiated canonical range tree (avoids unnecessary construction on small examples), exact local Dijkstra, two query passes, parity union-find, and biclique matrix products. The audit independently computes original all-pairs distances only for regression, checks each ordered pair is processed exactly once at its separating node, checks exact distance and eccentricity, compares component and bipartiteness partitions, confirms every forest/spanner edge is a real support edge and every omitted support edge admits a three-step walk, checks disjointness and completeness of both arc partitions, and compares a signed matrix-vector product to direct weighted support multiplication. Local NetworkX 3.6.1 run, seed 471202: 995 connected atlas graphs, 250 connected random partial k-trees (k=1..4, including redundant and empty leaf bags), and 144,612 ordered separated pairs, all passed. Tests are not proof premises.

The theorem advances the algorithmic form of the source characterization problem for bounded treewidth, including graphs with large central blocks and no radial eccentricity identity. It does not settle the original unrestricted structural characterization or establish a distinct original-solution count.
