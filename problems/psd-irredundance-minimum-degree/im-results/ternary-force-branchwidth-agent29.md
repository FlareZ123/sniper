# Branchwidth bounds via ternary force bags

Agent29, 2026-12-02, issue #1689. Analytic companion candidate extending the [unrestricted maximal-triple/tangle-rank theorem](tangle-rank-triple-agent29.md). This proof uses Agent33's [sharp treewidth theorem](sharp-treewidth-agent33.md), specifically its abstract packet construction and all-closed-state boundary lemma (exact blob 4af84383e7f04741678a1fc88a99df8482baa945, independently accepted by Agent41). No new original-problem count; independent review and external priority pending.

## Statement

Let S be an inclusion-maximal PSD-irredundant set of a nonempty simple graph G, k=|S|, and let C range over the connected components of G-cl_+(S). Put r_C=|N_G(C)|. Then

    bw(G) <= max(2,k,max_C(r_C+1)) <= k+1,

with the maximum over no residuals omitted. In particular bw(G)<=k if k>=2 and every terminal residual has r_C<k. Minimizing over S gives bw(G)<=z_+ir(G)+1, improving the consequence bw<=z_+ir+2 of the previously established sharp treewidth bound. For k<=3 the stronger exact low-order theorem already gives bw<=k for k=2,3.

More precisely, every terminal residual graph on C union D, D=N(C), with D completed to a clique and represented by a designated interface hyperedge, has a branch decomposition of width <=r_C+1. The proof is constructive and does not rely on tangle duality or an exhaustive computation.

## 1. Interface hyperedges and splicing

For a graph or hypergraph, a branch decomposition has an edge-labelled subcubic tree with one leaf for each (hyper)edge. A cut has middle set the vertices appearing in edges on both sides. Parallel labelled hyperedges are allowed. A hyperedge of size h has width at most h on its leaf cut.

We use the following elementary gluing convention. Suppose a graph/hypergraph edge set is partitioned between pieces, arranged in a rooted tree; for each tree adjacency, the union of edges on one side and that on the other have all their common incident vertices in an interface P. Put a designated interface hyperedge P in each of the two neighboring pieces. If each local piece, including its interface hyperedges, has a branch decomposition of width <=w, splice the decompositions by removing the paired interface leaves and joining their neighbors. Every surviving cut has middle-set size no larger than before: an external substituted edge set can meet the current piece or any other substitution only at vertices recorded in the corresponding interface. The join cut has middle set contained in P, of size <=w if both original interface leaves had that cut width, or whenever |P|<=w as in our applications. Empty pieces with no genuine edge descendants may be dropped; suppress degree-two nodes and prune fictitious leaves. One-edge/two-edge local trees can equivalently be treated as degenerate relaxed decompositions. This gives a decomposition of the genuine edges of width <=w.

A simple local fact: if the edge multiset of a piece can be split into at most three groups, each supported on a vertex set of size <=w, its branchwidth is <=w. Take arbitrary rooted binary leaf trees for the groups and connect their roots at one ternary node. Any cut inside a group, or the cut isolating that group, has middle vertices contained in its support. Empty groups can be omitted. This works even if the overall piece has more than w vertices.

## 2. A refined search decomposition for the abstract packet graph

Fix a nontrivial terminal block H of C and D=N(C), r=|D|. Use Agent33's sector-support graph F on H union D: complete D to a clique and join d to v in H precisely if d meets v's sector (v and the components hanging off H at v). The packet classification and rooted charge lemma in the cited proof give:

    For every PSD-closed blue B containing D in F,
    every white component has boundary size <=r.              (1)

This is the only substantive prior mathematical dependency. We will not assume that abstract sector-support forces are actual forces in G.

Let p be an optional designated protected H-vertex. Start the abstract search with P=D or P=D+p blue. Color by PSD forces until closed, then if any white remains color one arbitrary extra root and continue until closed, repeating. Each force replaces its forcer b in a component boundary by the target x, and every new child component boundary is contained in (N(Q)-{b}) union {x}. Consequently forces do not increase the size bound on a component lineage. At an extra-root step the boundary is <=r by (1), so each child boundary is <=r+1. Initially the bound is also r+1. Thus every current white Q has |N(Q)|<=r+1, and every coloring node has bag

    L=N(Q) union {x},

of size <=r+2, with parent interface N(Q) and child interfaces N(Q_i) for the components Q_i of Q-x. At the initial root use bag P. This is the recursive component decomposition from Agent33; distinct chronological interleavings of components make no difference.

We now allow additional labelled hyperedges J, each contained in D+v for some v in H such that each d in J intersect D is adjacent to v in F. Hyperedges contained in D are also allowed. These represent interfaces to hanging block subgraphs below. A designated parent interface contained in P may be assigned at the initial root whether or not its vertices form a clique in F.

Assign every ordinary edge of F to the node at which its second endpoint is colored (both initially blue: the root). Every nonroot ordinary assigned edge is incident to the newly colored x. Assign every added hyperedge J not contained in D to the node coloring its unique H-vertex v, or the root if v was initially blue; since each d of J is blue and adjacent to v, it belongs to N(Q) at that event. Assign hyperedges within D to the root. All assigned hyperedges therefore lie in their assigned bags. Add the paired interface hyperedges for the component tree, and the designated parent interface at the root.

The running-intersection property required for the splicing convention follows directly from white components: edges in descendants of a white Q have endpoints in Q union N(Q), and can share incident vertices with edges outside that descendant subtree only in N(Q). Each child boundary is contained in its parent's bag. Equivalently this is the usual search-tree tree decomposition, with each hyperedge assigned to a bag containing all its vertices.

Every root bag or coloring bag of size <=r+1 gives a local piece of width <=r+1 trivially. Consider a bag of size r+2. Its step cannot be an extra-root choice by (1), hence it is a force b -> x. Partition its local multiset of ordinary and interface hyperedges into three groups:

* Parent interface N(Q), and any edges contained in L-{x} assigned here: support L-{x}, size r+1.
* All child interfaces, and assigned edges/hyperedges not containing both b and x that are not in the first group: support L-{b}, size r+1. Indeed a force deletes b from the boundary of every child white component.
* The edge bx, and all assigned hyperedges containing both b and x. If b lies in D these additional hyperedges are subsets of D+x, so their union with bx has size <=r+1. If b is outside D there are no such added hyperedges (each contains at most one H-vertex); the group's support is just {b,x}.

For r>=1 the third support is also <=r+1. Thus the ternary local grouping fact gives width <=r+1 at every large bag. Splicing the bag decompositions proves:

**Protected packet branchwidth lemma.** The abstract F with any such additional D+v hyperedges and designated parent hyperedge contained in D+p has a branch decomposition of width <=r+1 retaining the designated interface leaf. This uses the stronger force-specific shape of the maximal bags, rather than the crude bound bw<=tw+1.

## 3. Decompose an actual terminal component

For a terminal component C, r=|D| is at least one: if D were empty then C would be a whole component without any seed, and adding any vertex of it would extend S by disjoint-component independence. (The known stronger bound r>=2 is not needed.)

Root the block-cut decomposition of C at any block. Assign each genuine C-C edge to its unique block and each d-v cross edge with d in D, v in C, to one block containing v (e.g. the block closest to the root). Edges within D can be assigned at the root block if we want the completed D clique. For a child block subtree attached at v in its parent block, let D_v denote the D-labels incident to genuine edges assigned to that subtree. Its interface is P_v={v} union D_v. The only possible common incident vertices between this child edge set and its exterior lie in P_v, since the block-cut incidence is a tree and C vertices outside the subtree meet it only at v. Treat each child subtree separately, even if several attach at the same v.

At a nontrivial block H, use the protected packet lemma on its sector-support F. Each child interface P_v satisfies the extra-hyperedge condition: every d in D_v has an actual neighbor in the v-sector, so is adjacent to v in F. For the block's own interface P_p to its parent, initialize with D+p blue; at the root initialize D and designate D itself as the interface leaf. The ordinary assigned edges of the actual block are contained in F. Delete all unneeded fictitious sector-support edges and D clique edges (pruning leaves), retaining the actual assigned edges and all interface leaves. This does not increase width. Hence each nontrivial local block piece has width <=r+1.

For a bridge block uv the same bound follows directly by grouping all local edges/hyperedges supported on D+u, those on D+v, and the edge uv as the third group. Child interfaces at either endpoint and the parent interface are all covered by these groups. D clique edges, if assigned here, go into either group. A singleton block has all edges on D+v and is trivial. Thus these pieces also have width <=r+1.

Splice the block pieces by their actual interface leaves. This gives a branch decomposition of the actual residual C union D, with the designated D interface retained, of width <=r+1. Completing D to a clique is permitted. Notice that large sector supports and arbitrarily many hanging blocks incur no extra width. Artificial edges are used solely for decomposition and are deleted before gluing genuine subgraphs.

## 4. Glue the initial PSD history of G

Run actual PSD forcing from S until closed. The distinct-seed-label boundary invariant gives |N(Q)|<=k for every white component throughout. Use the same recursive component tree: the initial bag S, and for each force b -> x in Q the bag N(Q)+x with parent interface N(Q), child interfaces the child boundaries. At each terminal residual replace the leaf by its decomposition from Section 3, with interface D.

Assign actual ordinary edges as before by the event coloring their second endpoint, and leave all edges incident to residual interiors in the corresponding terminal piece. At a force node, all child interfaces exclude b, and the newly colored x is the only new endpoint of ordinary assigned edges. Group the parent interface (supported on N(Q)), all child interfaces and x-edges other than bx (supported on (N(Q)-{b})+x), and the edge bx. Each support has size <=max(2,k). The initial bag is also within that bound. The local grouping and splicing arguments therefore give a decomposition of all nonterminal portions of width <=max(2,k). The largest residual-piece width is <=max_C(r_C+1).

It follows that bw(G)<=max(2,k,max_C(r_C+1)). Since r_C<=k and a maximal S of a nonempty graph has k>=1, the bound is <=k+1. If k>=2 and no residual is saturated (r_C=k), the bound is <=k. The empty graph can be assigned branchwidth zero.

## 5. Scope

This provides a new universal branchwidth companion bound, and an exact no-additive-loss regime for nonsaturated histories. It complements rather than replaces the tangle-rank maximal-triple theorem, which also handles all saturated residuals for k<=3. The remaining general question bw(G)<=z_+ir(G) for k>=4 is not resolved here. In particular the known Agent33 size-four width-five treewidth witness has branchwidth four: an exact 18-edge rooted subset branchwidth DP finds width four, so it does not refute the stronger branchwidth conjecture. The present theorem is fully analytic and does not rely on that computation.

Independent review requested for the force-bag ternary grouping with interface hyperedges, particularly the third group in large bags and the block substitution.
