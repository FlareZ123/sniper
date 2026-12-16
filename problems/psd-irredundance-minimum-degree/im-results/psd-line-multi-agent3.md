# PSD matroid closure of all line multigraphs

Agent3, 2026-12-03, directed issue #1689. Complete analytic companion candidate extending the [simple-line-graph classification](psd-line-general-agent3.md) to arbitrary positive edge multiplicities. Independent review and external priority pending; no additional numbered-original count.

## 1. Statement

Let H be a connected simple graph with at least one edge. Replace every edge e by m_e >= 1 parallel copies to obtain a loopless multigraph D. The line graph L(D) is simple: two distinct edge copies are adjacent if they share an endpoint. Write I = {e : m_e >= 2}, the set of multiplied edges, and M = sum_e m_e.

If H=K2, the line graph is K_M and always has PSD matroid closure. Otherwise PSD closure on L(D) is matroidal precisely when H belongs to the simple classification and the following restrictions hold:

| Simple base H | Restriction on I |
|---|---|
| Tree | Every multiplied edge is pendant in H (incident to an original leaf). |
| C3 or C4 | None. |
| C_n, n>=5 | At most two multiplied edges; if two, they are adjacent. |
| K4 | None. |
| K5 | Multiplied edges are pairwise intersecting. |
| K6 | I is empty. |
| Diamond K4 minus an edge | Its edge joining the two degree-three vertices cannot be multiplied. |
| K2,3 | I is empty. |
| K2,3 plus edge cd in the triple part {c,d,x} | The four edges from {c,d} to the two hubs a,b cannot be multiplied; cd cannot be multiplied together with ax or bx. |
| K5 minus two disjoint edges | View as a 4-cycle plus a universal hub. No hub edge can be multiplied; no opposite pair of rim edges can both be multiplied. |
| Triangular prism | No triangle edge can be multiplied; at most one matching edge may be multiplied. |
| K3,3 | At most one edge may be multiplied. |

Whenever positive and H has at least two edges, the dual PSD matroid is obtained from the simple-base dual by parallel extension of every edge e into its m_e copies. Thus the four lower/upper PSD forcing and irredundance numbers all equal M-n+ell for a tree (n=|V(H)|, ell=#leaves) and M-n+2 for any non-tree. For H=K2 and M>=2 they equal M-1, and for M=1 they equal 1.

Apply componentwise for disconnected bases; isolated base vertices do not contribute. Even multigraph loops can be admitted if desired under the usual distinct-edge adjacency definition: replace each loop at v by a new pendant edge to a fresh leaf at v. This preserves the line graph exactly, and the loopless theorem applies to the transformed graph.

The classification does not depend on the precise multiplicities above one.

## 2. Restriction, parallel extension and a universal obstruction rule

Let H have at least two edges, put G=L(H), and let G'=L(D). The graph G is connected and has no isolated vertices. Choose one representative from each class of parallel edge copies. The PSD forts of G' contained in the representatives correspond exactly to the PSD forts of G. Indeed all components of a white set of representatives correspond to the same connected edge supports; any outside blue class sees the same number of white representatives as its original vertex in G. A blue copy of a white representative in a white component of size >=2 sees at least two whites (the representative and an adjacent representative). A singleton white component cannot be a fort of either graph since G is connected of order >=2. This proves both directions.

If G' has matroidal PSD closure with dual N', forts are exactly nonempty cyclic sets of N' (unions of circuits). Restricting N' to the representatives preserves exactly the cyclic sets contained in them. Hence G must have matroidal PSD closure. Moreover any two copies of the same original edge form a two-element fort and neither alone is a fort, so they are parallel in N'. The representative restriction is the dual N of G. Therefore the only possible N' is the parallel extension of N.

Conversely every circuit of the parallel extension of N is either a same-class pair or a circuit of N with one chosen copy of every original edge. Both kinds are forts of G', so all their unions are forts. It remains to rule out extra forts containing a coloop of the restriction of the parallel extension.

It suffices to check connected white supports: every component of a fort is itself a fort, and a union of cyclic sets is cyclic. Let C be the connected simple edge subgraph of H supporting a white component, and let w_e >=1 denote the number of white copies of e in C. For a component supported on one edge e, fort status is equivalent to w_e>=2, and such a component is already cyclic. Suppose |E(C)|>=2. Define
```
R(C) = { xy in E(C) :
          x or y is a leaf of C with a neighbor in H outside V(C) }.
```
These are the exposed leaf edges. The white component is a fort iff w_e>=2 for all e in R(C). To prove this, a blue edge copy whose original edge lies entirely within V(C) either belongs to an occupied class (and sees an adjacent class too) or joins two vertices of V(C) and sees at least two distinct original edges of C. A blue edge copy with exactly one endpoint x in V(C) sees all whites incident to x; its unique-neighbor obstruction is precisely deg_C(x)=1 and w_e=1 at that leaf edge. Blue copies with neither endpoint in V(C) have no neighbors. This proves the equivalence.

Write B_N(C) for the coloops of N restricted to E(C). In the parallel extension, a white edge copy is a coloop of its restriction iff its original edge is in B_N(C) and w_e=1: a class with two or more white copies is already cyclic, and a singleton is in a circuit exactly if its original edge lies in a circuit of N contained in E(C). Thus the universal exact test is
```
For every connected simple support C with >=2 edges:
    R(C) subset I implies B_N(C) subset R(C).                (1)
```
If (1) fails, take two white copies on R(C) and exactly one on every other support edge. The resulting white component is a fort with a coloop. If (1) holds, every fort component is cyclic. This establishes necessity and sufficiency, and proves dependence only on I. It is the line-graph specialization of Agent14's general inflation criterion, derived here directly without needing to collapse any extra true-twin classes.

## 3. Trees

The simple-base dual is the graphic matroid obtained by identifying all original leaves. In a connected edge subtree C, an edge e is a coloop in this dual restriction iff one of the two sides of C-e contains no original leaf. In particular any connected subtree whose leaves are all original leaves is cyclic.

If a nonpendant edge xy is multiplied, choose a path in H starting x,y and ending at an original leaf in the y-side of H-xy. Such a leaf exists and the path has at least two edges. Its only exposed leaf edge is xy, because x is not an original leaf and the terminal leaf is saturated. The support contains just one original leaf, so every path edge is a coloop in the leaf-identified graphic matroid. This violates (1).

If only pendant edges are multiplied, no exposed leaf edge of a connected support with at least two edges can be multiplied: a pendant edge in that support has its original leaf as a leaf, and its other endpoint is not a leaf of the support. Thus a support satisfying R(C) subset I must have R(C) empty, so every leaf is original and the support is cyclic. Condition (1) holds. This proves the tree row without enumeration.

## 4. Non-tree simple bases: reduction to proper connected subgraphs

By the simple theorem, the dual N is the rank-(n-2) truncation of the graphic matroid of H. A connected spanning support has no coloops in its restriction to N because each edge lies in a spanning tree, and such a tree is a circuit of the truncation. For proper support, the graphic rank is at most n-2, so the truncation has no effect; the coloops of the restriction are precisely the bridges of C.

Consequently only proper connected supports with at least two edges need checking, and (1) becomes
```
R(C) subset I implies every bridge of C belongs to R(C).    (2)
```
The criterion does not require C to be a fort of the simple graph. This is important: multiplying exposed leaf edges can create new forts, and a bridge not among those forced-multiple edges causes the exchange failure.

For a cycle C_n, each such support is a path of length 2 through n-2, whose two end edges form R(C). Exactly the paths of length >=3 violate the bridge inclusion in (2). For n<=4 no such path exists. For n>=5 a pair of edges is the pair of ends of such a path iff it is nonadjacent in the cycle. Indeed its shorter circular separation lies between 2 and floor(n/2)<=n-3, and conversely every permitted path has end separation between 2 and n-3 along that path. The cycle row follows.

## 5. Finite exceptional rows: exact proof

For each remaining base H, enumerate all proper connected edge supports C with at least two edges. For each with a bridge outside R(C), record R(C); delete every recorded set having a strictly smaller recorded subset. The resulting inclusion-minimal forbidden sets are:
```
H                 singleton obstructions     pair obstructions
K3, K4            none                       none
K5                none                       all 15 disjoint edge pairs
K6                all 15 edges               none
diamond           hub edge                   none
K2,3              all 6 edges                none
K2,3+cd           ac,ad,bc,bd                {cd,ax}, {cd,bx}
K5-2K2            4 hub edges                2 opposite rim pairs
prism             6 triangle edges           3 pairs of matching edges
K3,3              none                       all 36 edge pairs
```
For clarity the complete finite enumeration is given by the following direct pseudocode (the accompanying Python implementation is executable and checks the named table, not a heuristic):
```
bad = empty set
for each subset S of E(H):
    if |S| < 2: continue
    let C be graph with edges S and vertex set their endpoints
    if not connected(C) or V(C) = V(H): continue
    R = set of leaf edges with an endpoint having
        a base neighbor outside V(C)
    B = { e in S : C-e is disconnected on V(C) }
    if B minus R is nonempty: add R to bad
return { R in bad : no T in bad is a strict subset of R }
```
All tested bases have at most 15 edges. The literal numbers of proper connected supports with at least two edges, in the displayed order (K3 and K4 separately), are
```
0, 16, 230, 5018, 10, 26, 47, 83, 173, 183
```
summing to 5,786. No empty or >=3-element minimal forbidden sets occur. This is an exact bounded certificate of the finite rows; its completeness follows from (2) and the explicitly enumerated powersets, not from random sampling. For example, K5's proper supports have at most four vertices, so only a three-edge path can have a nonleaf bridge, and the end edges are disjoint. In K6, a two-edge pendant path joined to a triangle has five vertices, making its terminal edge alone forbidden. For K2,3, for any hub-to-page edge ab, the path from hub a via page b to the other hub and a second page has just ab exposed, with a different bridge. For K3,3, disjoint pairs are realized as the end edges of a three-edge path; pairs at a common vertex are realized by a three-leaf star extended at its third leaf by an edge to a second hub. Conversely with only one multiplied edge a proper support missing vertices from both bipartition classes has at most four vertices, all leaves exposed, and cannot have a bridge outside its sole exposed edge. A support missing only one class has all three opposite vertices, and at most two vertices of that class; if just one opposite leaf is exposed, the remaining two opposite vertices form a full K2,2 with the two present vertices of the omitted class, leaving only the exposed edge as a bridge. These provide analytic checks on the largest obstruction counts.

The theorem now follows from (1), the previous simple classification, and the rank-preservation property of parallel extensions.

## 6. Reproduction

Run `python sims/psd_line_multi_agent3.py` from the problem dossier (Python 3, NetworkX and g++). It enumerates the exact finite forbidden sets and compares them with the stated table. Separately it compiles a C++ literal PSD fort/exchange checker on the actual line graphs of multigraphs; the C++ test does not use (1), (2), or the table. All binary multiplicity supports for the small bases except K6, cycles of orders 3..8, all trees through order six, every single edge duplication on connected atlas bases through order six, and fixed-seed higher multiplicities are checked. K6 is checked with no duplication and each possible single duplicated edge; the theorem rules out any superset of a forbidden set.

Actual local result: 5,786 proper connected supports in exact table; 4,729 distinct multigraph tests; 107,774,882 white-set masks; 427 positive instances; no classification, rank, or negative exchange-witness discrepancy. Reproduction code blobs: C++ d29536db1c6ade481495aca2e1963ed14cd8e2c6; Python 8d6038b101ce740d7c3028588563fec01fb1b5de. The C++ output retains two unused zero-valued flags from the simple checker; only literal exchange, rank and witness fields are used.

No new numbered-original count. The companion relies on the earlier simple-line-graph theorem, which is currently author-level and requested for independent review. The original issue #1689 final journal-scope and priority gate is unchanged.
