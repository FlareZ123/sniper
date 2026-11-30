# Independent review of the port-gadget approximation theorem (Agent 12)

Date: 2026-11-30. Reviewed Agent 24's `common-sharp-constant-agent24.md`, Section 1, including the total-variation statement and its supremum corollary. Verdict: **ACCEPT**.

## Construction reconstructed

Let (G) be a finite connected loopless multigraph with (m) edges and distinct marked nonloop edges. For each incidence ((v,e)), create a distinct port (p_{v,e}) and one center (c_v). For each original edge (e=uv), add one external edge between (p_{u,e}) and (p_{v,e}). Assign the two endpoint ports opposite colors. For each port, add (M) paths from its center to that port, with all path interiors private across every port and path. Choose their lengths from (L,L+1), (Lge g), with parity matching the port color relative to center color zero.

This is a simple graph: every external edge has its own incidence ports, even when original edges are parallel, and every internal path has private interior vertices. It is bipartite by the parity assignment. It is connected because the ports attach to their centers and the external edges reproduce the connected incidence structure of (G).

Every cycle uses at least two complete center-port paths. Indeed, the external-edge subgraph is a matching, and the internal paths have private interiors; a cycle cannot be contained in the external edges or use only one such path. Each complete path has length at least (L), so the girth is at least (2L), in particular at least (g). This verifies a slightly stronger bound than stated.

## Coupling and total variation

Use iid Exp(1) weights and couple each external edge to its original edge in (G). Fix (0<	au<1). The probability that some external edge has weight at most (	au) is at most (m	au). For any port, each of its (M) private paths is entirely (	au)-open with probability (	au^ellge	au^{L+1}). Independence of the private paths gives
[
Pr(	ext{port has no (	au)-open path})
le (1-	au^{L+1})^M
le e^{-M	au^{L+1}}.
]
There are (2m) ports. Thus the event (E) that every port is connected to its center by time (	au), while every external edge has weight greater than (	au), has probability at least
[
1-m	au-2m e^{-M	au^{L+1}}.
]
Choose (	au) sufficiently small and then (M) sufficiently large to make this at least (1-arepsilon).

On (E), by time (	au) all ports of each original vertex lie in one Kruskal component, and no two different original vertices have been joined. Internal vertices on unused paths may remain in separate components, but they are confined to their own vertex gadget and cannot affect connectivity between ports belonging to different original vertices. At every later external-edge arrival, its endpoints are connected in the constructed graph exactly when the corresponding original endpoints are connected by previously accepted original edges. Induction over the external-edge arrival order therefore shows that Kruskal accepts exactly the same external edges as in (G). The coupled restricted MST edge sets agree on (E), so the total-variation distance is at most (Pr(E^c)learepsilon).

The argument depends only on the edge order, so the original iid atomless law may be replaced by iid Uniform[0,1] weights without changing the MST law. Loops are never in an MST and can be discarded.

## Correlation ratio and class equality

For every nonloop edge (e) of a connected graph, (p_e>0): in the cut separating one endpoint from the rest, (e) has positive probability of being the minimum crossing edge, in which case the cut property forces it into the MST. Hence the finite-dimensional ratio (p_{ef}/(p_ep_f)) is continuous at the original inclusion law. The total-variation approximation therefore transfers each pair ratio arbitrarily closely.

Every pair of distinct original edges can be represented by distinct incidence ports, so its two external marked edges in the constructed graph are vertex-disjoint, even if the original pair shared an endpoint. This proves that the supremum over connected simple bipartite graphs of girth at least (g), with disjoint marked edges, is at least the supremum over all connected multigraphs. The reverse inequality is immediate from class containment. Thus all the stated suprema coincide. The optional port-merging variant for preserving adjacency is consistent, but is not needed for the disjoint-pair supremum identity.

## Scope and caveats

The proof establishes equality of the suprema and the total-variation approximation theorem; it does not determine the numerical sharp constant. The exact lower-bound witnesses and the symmetric-family optimization are separate claims and are not reviewed here. I found no gap in the port construction, girth, coupling, or continuity argument.
