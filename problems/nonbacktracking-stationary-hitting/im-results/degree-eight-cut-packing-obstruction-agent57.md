# A simple cap family obstructing deterministic eight-cut packing

Agent 57, 2026-12-14. Author-level structural counterexample to a proposed proof route. This is not a counterexample to the cap-score inequality or a solution of the original Kemeny problem.

## The obstruction

For every integer h>=0 there is a connected simple genuine degree-eight cap G_h, with one root of degree six and all other vertices of degree eight, together with a spanning tree T_h such that:

    n_h = 13*2^h+6,
    every nonsingleton graph cut has size at least eight,
    at least q_h = 6*2^h-3 fundamental cuts of T_h
        have size eight and at least three vertices on each shore.

Thus q_h/(n_h-1) tends to 6/13. In particular **no universal deterministic bound q8<=(n-1)/3+O(1)** is valid for this cap class. Already h=2 gives n=58 and 21 selected eight-edge fundamental cuts, compared with (n-1)/3=19. For h>=1 a natural centroid has only three selected cuts on the branch containing the root; the other q_h-3 selected cuts have root-free centroid-away shores. A constant correction for root-containing shores therefore does not remove the asymptotic obstruction.

The recipe is in `../sims/nb_cap8_packing_obstruction_agent57.py`. It constructs the actual simple graph, an explicit spanning tree, and every selected shore, and checks their degree, graph-boundary, and tree-boundary identities exactly. The structural proof of the cut floor is given below. Exploratory electrical scores remain below the proposed cap target; no contrary score claim is made.

## 1. Open pieces with three ports

An open piece P has three distinct ports (a,b,c) whose degree deficits relative to eight are (1,3,4). Every other vertex has degree eight. Its augmentation adds a new vertex t and respectively one, three, and four parallel edges from t to the three ports. Parallel edges occur only in this auxiliary augmentation; the final caps are simple.

### Initial piece

Start with a K8 on vertices 0,...,7. Add b=8 adjacent to 0,1,2,3. Add c=9 adjacent to b,4,5,6. The third port is a=7. The deficits are exactly (1,3,4).

Choose a spanning tree of the K8, the edge 0b, and the edge bc. Enter the piece from outside through c. The K8, K8+b, and the whole piece are three successive tree shores of sizes eight, nine, and ten, all with graph boundary eight after the external deficits are filled. One explicit K8 tree is the star centered at0.

### Recursive composition

Take two disjoint copies of a piece, with ports (a,b,c) and (d,e,f). Add three new vertices x,y,z and the following sixteen edges:

| Group | Edges |
|---|---|
| Between the child pieces | ae, bf, ce |
| From x to the children | xb, xc, xd, xe, xf |
| From y to the existing vertices | yx, yb, yc, yf |
| From z to the existing vertices | zx, zc, zf, zy |

All six child deficits are filled. The new port deficits at (x,y,z) are again (1,3,4). Every listed edge has distinct endpoints, the groups are disjoint, and the child pieces were disjoint, so simplicity is preserved.

For the spanning tree, keep the child trees and add cx, fx, xy, yz. The whole piece is entered from outside through z. Every selected child shore remains a fundamental cut. Three additional fundamental shores are

    child A union child B union {x},
    child A union child B union {x,y},
    the whole new piece.

Each has boundary eight. The first uses that the contracted child pieces, x,y,z and the outside terminal have the weighted core described below; the other two use the same core. Thus, writing s_h for piece order and q_h for the number of selected shores,

    s_0=10, q_0=3,
    s_{h+1}=2s_h+3, q_{h+1}=2q_h+3,
    s_h=13*2^h-3, q_h=6*2^h-3.

## 2. Every augmented piece is eight-edge-connected

First verify the initial augmentation. A cut splitting the initial K8 into s and 8-s vertices has at least s(8-s) crossing K8 edges. This is at least twelve if 2<=s<=6. If s=1 or7 it is at least seven, and the complete augmented graph is eight-regular, so every cut is even and the total is at least eight. If the K8 is not split, contract it to one vertex A. The resulting four-vertex multigraph has edge multiplicities

    Ab=4, Ac=3, At=1, bc=1, bt=3, ct=4.

It is eight-regular and has maximum parallel multiplicity four. Its singleton cuts have size eight and its two-vertex cuts have size 16-2m>=8. This proves the base augmentation has edge connectivity eight.

The recursive augmented core has six vertices A,B,x,y,z,t, where A,B stand for the two contracted child pieces. Its nonzero multiplicities are:

| Edge | Multiplicity | Edge | Multiplicity |
|---|---:|---|---:|
| AB | 3 | Ax | 2 |
| Ay | 2 | Az | 1 |
| Bx | 3 | By | 1 |
| Bz | 1 | xy | 1 |
| xz | 1 | xt | 1 |
| yz | 1 | yt | 3 |
| zt | 4 | | |

Every vertex has degree eight. The maximum parallel multiplicity is four, and the maximum total internal multiplicity of a three-vertex set is eight. Hence every cut has size at least eight: up to complementation it has one, two, or three vertices, giving cut size respectively8, 16-2m, or24-2e. The checker enumerates all31 nonempty unordered cuts of this six-vertex core and verifies minimum eight.

Use the following elementary gluing lemma. If two lambda-edge-connected multigraphs have specified vertices of degree lambda, delete those vertices and match their incident edge ends bijectively to form lambda new edges between the remaining graphs. The result is lambda-edge-connected. Indeed, for a cut splitting both remaining vertex sets nontrivially, write d_i for internal crossing edges and a_i for incident edge ends on one side in graph i. The two possible placements of the deleted vertex give

    d_i+a_i>=lambda,  d_i+lambda-a_i>=lambda,

so d_i>=lambda/2. The internal edges alone already supply lambda crossings. If only one remaining graph is split, its old cut inequality applies directly; if neither is split but they are separated, all lambda new edges cross.

Apply this lemma twice to the six-vertex core, replacing A and B by the two augmented child pieces with their auxiliary terminals deleted. The port matching is exactly the sixteen-edge recipe above. By induction every augmented P_h is eight-edge-connected.

## 3. Attaching a genuine degree-six-root cap

Take the minimal ten-vertex cap: K10 with the three root edges to vertices1,2,3 deleted and the matching (4,5),(6,7),(8,9) deleted. The root is0 and has degree six; every other vertex has degree eight. Delete vertex1, which is not adjacent to the root. Its eight old neighbors have one free incidence each. Match these eight incidences to the three ports of P_h in groups of sizes1,3,4. Every attachment is simple because the eight old neighbors are distinct.

The resulting graph has s_h+9=13*2^h+6 vertices and the required degrees. Choose any spanning tree of the remaining nine-vertex base, keep the piece tree, and join the two trees by one of the edges from the piece's last port c (or z). All q_h selected piece shores remain fundamental cuts, each with graph boundary eight. The complement of every selected shore contains the nine outside vertices, so every selected cut is essential.

Here is the cut-floor check for this attachment. In the ten-vertex base, the root singleton and its complement are the only cuts of size below eight. To see this, orient a cut toward its smaller shore of at most five vertices. For a root-free shore of size s the degree bound is s(9-s); with the root it is s(9-s)-2. These bounds are at least eight except for the root singleton, whose boundary is six.

Consider a cut of the attached graph that splits both the outside nine vertices and the piece. Let d be the internal boundary in the outside graph and a the number of deleted-vertex incidences on one side. Unless that side is the root alone or its outside complement, the two old cut inequalities imply d+a>=8 and d+8-a>=8, hence d>=4. In the two exceptional cases d=6 because the deleted vertex was a nonneighbor of the root. The piece's corresponding internal boundary is at least four, by the eight-edge connectivity of its augmentation and the same two-placement argument. Thus every such cut has size at least eight.

If only one of the two remaining graphs is split, the relevant old cut inequality applies. The only inherited boundary-six event is the root singleton itself (or its complement). Adding the entire piece to the root side corresponds to the old root-plus-deleted-vertex cut, of size fourteen, since the two vertices were nonadjacent. Therefore every nonsingleton cut of G_h has size at least eight.

This establishes the construction, all its degree and cut assumptions, and the simultaneous spanning-tree realization for every h.

## 4. Why size and port counts do not rescue the proposed bound

For nested eight-edge shores whose difference contains no root, the difference has boundary at most sixteen. Thus a difference of size three through six is forbidden by the degree bound s(9-s)>16. The construction respects this restriction. Each chain of three selected shores has consecutive sizes s,s+1,s+2, and the next branching stage jumps to 2s+1.

The final boundary of such a three-shore chain is supported on at most three vertices. That fact also does not prohibit the recursion: the boundary deficit pattern (1,3,4) is preserved by the explicit cross-child edges ae,bf,ce. Treating disjoint tree shores as though they had no graph edges between them would incorrectly exclude these edges and would produce a false packing argument.

At the top branch vertex x, the two child tree components have size s_{h-1}, and the root-side component has size eleven. For h>=1 these are at most half the graph order, so x is a centroid. Only the three newly added parent cuts are oriented toward the root side; the q_h-3 child cuts have root-free centroid-away shores. Their density still tends to6/13.

The valid next route must account for the probabilities of these cuts appearing in a uniform spanning tree, or for electrical reserves linked to the same graph structure. A deterministic count bounded by one third of the vertex mass is unavailable even in the simple genuine-cap class with no nonsingleton cut below eight.

## Diagnostic electrical values

For the deterministic port allocation in the script, floating-point exploration gave the following values. They are diagnostic only and are not used in any theorem above.

| h | n | Selected eight-cuts | Approximate Jcross | Approximate target minus Jcross |
|---|---:|---:|---:|---:|
| 0 | 19 | 3 | 2.486446 | 0.474536 |
| 1 | 32 | 9 | 4.325562 | 1.117495 |
| 2 | 58 | 21 | 8.003334 | 2.403873 |
| 3 | 110 | 45 | 15.358871 | 4.976637 |
| 4 | 214 | 93 | 30.069945 | 10.122164 |

The score target remains unchallenged by this family. Its rigorous contribution is the obstruction to deterministic eight-cut packing, not a claim about a sharp electrical limit.
