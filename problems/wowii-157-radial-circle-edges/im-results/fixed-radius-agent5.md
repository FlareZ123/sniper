# Fixed-radius sharpness and minimum graph order for WOWII 157

Agent 5 — 2026-12-03. Extension of [the all-root BFS proof](radial-edges-agent5.md); independent review pending.

Let \(r\) be the radius, \(p=f_1(G)\) the pendant count, \(m=\max_{v\in C(G)}|E(G[R(v)])|\), and \(q=\min\{s\in\mathbb Z_{\ge0}:\binom{s}{2}\ge m\}\). For \(m>0\), the sharp lower bound \(L_s\ge p+q\) holds at **every** prescribed positive radius and the following minimum orders are simultaneous with leaf-count equality:
\[
n_{\min}(r,p,m)=
\begin{cases}
1+p+q,&r=1,\\
2r-1+q,&r\ge2,\ p=0,\\
2r-2+p+q,&r\ge2,\ p>0.
\end{cases}
\]
Here “minimum order” is over all connected graphs with the three parameters, not just leaf-count extremizers.

## Lower bounds on order

Fix a center \(c\) realizing \(m\), and let \(A_i=\{v:d(c,v)=i\}\), \(0\le i\le r\). The earlier BFS proof shows that at least \(q\) vertices of \(A_r\) are nonpendant. If \(r=1\), the center is nonpendant (since \(m>0\) implies at least three vertices), proving \(n\ge1+p+q\).

For \(r\ge2\), every intermediate layer \(A_i\), \(1\le i<r\), contains at least two vertices. Otherwise, write \(A_i=\{x\}\) and choose a first step \(z\) of a shortest \(c,x\)-path. Every shortest path from \(c\) to a vertex of distance at least \(i\) passes through \(x\); by joining shortest-path segments, its distance from \(z\) is at most \(r-1\). Vertices at distance less than \(i\) from \(c\) are within distance \(i\le r-1\) of \(z\). This contradicts minimal eccentricity \(r\). In particular when \(p=0\), counting the root, intermediate layers, and \(q\) far vertices proves \(n\ge2r-1+q\).

More strongly, for \(1\le i\le r-2\), \(A_i\) contains at least two **nonpendant** vertices. There is at least one on a geodesic to the far layer. If there were exactly one, say \(x\), every geodesic to a layer strictly beyond \(i\) would pass through it (a pendant cannot be an internal vertex on a geodesic). The same first step \(z\) would put these vertices within distance \(r-1\), while every vertex in layers through \(i\) is within distance \(i+1\le r-1\) of \(z\), a contradiction. Layer \(r-1\) has at least one nonpendant vertex, and the center is nonpendant (a degree-one center of eccentricity \(r\ge2\) would have a neighbor of strictly smaller eccentricity). Counting disjoint nonpendant vertices and all \(p\) pendants yields \(n\ge2r-2+p+q\).

## Attainment for positive pendant count

For \(r=1\), use the universal-vertex construction in the earlier proof. For \(r\ge2\), let a vertex \(c\) have two internally disjoint paths of lengths \(r-2\) and \(r-1\), ending at hubs \(u\) and \(v\) respectively (the first hub is \(c\) when \(r=2\)). Add \(p\) pendant vertices adjacent only to \(u\), and \(q\) vertices adjacent to \(v\) inducing any simple graph with exactly \(m\) edges. The latter graph has no isolated vertices by the minimality of \(q\). There are exactly \(p\) pendants; every other vertex outside the \(q\)-vertex graph is a cut vertex, forced internal in every spanning tree. The spanning tree taking the two paths and all hub-to-terminal edges has precisely \(p+q\) leaves, proving equality.

A path between a pendant and a vertex of the \(q\)-vertex graph has length \(2r-1\), and its unique shortest path passes through \(c\) and the next vertex \(c'\) toward \(v\). Both \(c,c'\) have eccentricity \(r\). Any center must be within \(r\) of both endpoints of this diametral path. In this graph, a vertex on either of the two branches can meet both inequalities only at \(c\) or \(c'\); terminal vertices are at distance \(2r-1>r\) from the opposite branch's terminal. Hence these are exactly the centers. At \(c\) the far layer is the \(q\)-vertex graph, with \(m\) induced edges. At \(c'\) the far layer consists of the \(p\) pendants, with zero edges. Thus the desired maximum is \(m\), and the order is \(2r-2+p+q\).

## Attainment without pendants

Again radius one is the universal-vertex construction. For \(r\ge2\), start with a path of \(2r-1\) vertices from \(s\) to \(t\), then add a single vertex \(a\) and a set \(B\) of \(q-1\) vertices. Join \(a\) to \(s\), every vertex of \(B\) to \(t\), and \(a\) to every vertex of \(B\). Inside \(B\) add an arbitrary graph with \(m-(q-1)\) edges. This number is nonnegative since \(m>\binom{q-1}{2}\) implies \(m\ge q-1\) (also for \(q=2\)); it is at most \(\binom{q-1}{2}\). There are no pendants. The order is \(2r-1+q\).

Project the graph onto \(C_{2r+1}\) by identifying \(B\) to one vertex. This sends every graph edge to a cycle edge or a collapsed pair, so graph distances cannot be smaller than projected distances. The cross-joins \(s-a-B-t\) are complete between consecutive groups, so distances of vertices in distinct projected groups equal the cycle distances. Two vertices in \(B\) have distance at most two via \(a\). Hence every vertex has eccentricity exactly \(r\), since \(r\ge2\). The middle path vertex has far layer \(\{a\}\cup B\), with exactly \(m\) edges.

For every path vertex, the far layer is the union of the two groups projecting to its cycle antipodes, which are adjacent cycle vertices. The only possible such union involving the large group \(B\) is \(B\cup\{a\}\) or \(B\cup\{t\}\); each induces \(m\) edges. All other such unions induce one edge. The far layer of \(a\) consists of two adjacent path vertices. A vertex of \(B\) has the two adjacent path antipodes, and if \(r=2\) may also have nonneighbors in its own group \(B\) in the far layer. In that case the path antipodes are \(s\) and the middle path vertex, neither of which has edges to \(B\); the induced edge count is at most \(1+m-(q-1)\le m\). Thus the required maximum equals \(m\).

The projection of a connected dominating set is a connected dominating set of the cycle: connectedness follows from the edge-preserving-or-collapsing map and domination follows by projecting an adjacent representative for each cycle vertex. The connected domination number of \(C_{2r+1}\) is \(2r-1\), since a proper connected subset is a cyclic interval and can dominate at most two vertices outside itself. Thus every connected dominating set of the constructed graph has size at least \(2r-1\). Internal vertices of a spanning tree form a connected dominating set (order at least three), so its leaf count is at most \(q\). Conversely, use the whole path and attach each new vertex to its respective endpoint \(s\) or \(t\); this spanning tree has \(q\) leaves. This proves equality and attains minimum order.

## Zero induced-edge count

For \(m=0\), radius zero is just the singleton, with \(p=L_s=0\). At radius one, a universal vertex whose far layer is edgeless forces a star (or \(K_2\)); hence only \(p\ge2\) is feasible, and the minimum order is two for \(p=2\), otherwise \(p+1\). The minimum leaf count is \(p\).

At radius \(r\ge2\), the exact minimum additional leaf count remains two for \(p=0,1\), zero for \(p\ge2\). The corresponding simultaneous minimum graph orders are \(2r\), \(2r+1\), and \(2r+p-2\), respectively. Indeed any spanning tree has radius at least \(r\), hence diameter at least \(2r-1\), and at most two leaves lie on a longest path. For a tree with \(L\) leaves this proves \(n\ge 2r+L-2\). Apply to a maximum-leaf tree and use the previously established lower bounds \(L_s\ge2\) for \(p=0\), \(L_s\ge3\) for \(p=1\), and \(L_s\ge p\) otherwise.

For \(p=0\), the even cycle \(C_{2r}\) has unique antipodes and two spanning-tree leaves. For \(p=1\), attach one pendant to any vertex of \(C_{2r}\). The graph has radius \(r\) (cycle distances unchanged and the attachment vertex has eccentricity \(r\)), and every center has its unique cycle antipode and possibly the pendant in its far layer. The pendant cannot be adjacent to a far cycle vertex: its only neighbor, the attachment vertex, would then be farther than \(r\) from that center via the pendant. More explicitly if the attachment vertex were at distance \(r\), the pendant would be at distance \(r+1\), excluding the center. Thus all central far layers are edgeless. Its leaf number is three, since it has exactly one vertex of degree three and all others have degree at most two, and a spanning tree with three leaves exists by deleting a cycle edge not incident to the attachment vertex. Finally for \(p\ge2\) take a path of length \(2r-1\) and attach \(p-2\) additional pendant vertices to the second vertex from one endpoint. Its diameter remains \(2r-1\), radius \(r\), and leaf count \(p\); all BFS layers of a tree are edgeless.

## Diagnostics

Computed radius, pendant count, central far-layer edge count and order in all 2,212 specified minimum-order constructions for radii 1–7, positive m=1–79, and p in {0,1,2,5}, using NetworkX shortest paths, with no violations. For the 469 graphs on at most 13 vertices, exact connected-dominating-set enumeration also confirmed the leaf optimum. See [diagnostic script](../sims/check-fixed-radius-agent5.py). The preceding proof is analytic and does not rely on finite tests. This is a new fixed-radius/order companion to the original candidate, not an additional counted original problem.
