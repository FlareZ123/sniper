# Rightmost-neighborhood block decomposition

**Status:** established structural lemma from the supplied grounded-L representation; algorithmic consequence still open. This is not a 3-coloring algorithm or a hardness proof.

## Representation and statement

Use the top-grounded convention: every vertical leg ends on a common horizontal line of height (H). A shape is described by ((x_i,h_i,z_i)), with (x_i<z_i) and (h_i<H); its vertical segment is at (x_i), from (h_i) to (H), and its horizontal segment runs right from (x_i) to (z_i) at height (h_i). After putting anchors in strictly increasing order, for (i<j),
[
ijin E(G) quadLongleftrightarrowquad x_j<z_i 	ext{and} h_j<h_i.
]

Let (v) be the rightmost anchor. Its neighborhood is
[
N(v)={i<v:z_i>x_v, h_i>h_v}.
]
Every two members of (N(v)) have overlapping horizontal spans at (x_v), so the induced graph on (N(v)) is exactly the inversion graph of their bend-height sequence: for (i<j) in (N(v)), (ijin E) iff (h_i>h_j).

If (G) is 3-colorable, (N(v)) is triangle-free (a triangle in (N(v)), together with (v), is a (K_4)). Equivalently, the height sequence on (N(v)) has no decreasing subsequence of length three. It therefore has an explicit 2-coloring: give (i) color 2 iff there is an earlier member of (N(v)) with greater height, and color 1 otherwise. For an inversion edge (i<j), (j) has such a predecessor (namely (i)); (i) cannot have one, since that would create a decreasing triple ending at (j).

## Ordered component structure

Consider the connected components (C_1,ldots,C_s) of this inversion graph, ordered by their anchor positions.

1. **Each component is a contiguous block in anchor order.** If a component had vertices on both sides of a vertex (k) from another component, a path inside the first component would contain an inversion edge (p<q) crossing the cut at (k). Since (k) has no edge to either endpoint, non-adjacency gives (h_p<h_k<h_q), contradicting the inversion edge (h_p>h_q).
2. **Component heights are ordered.** If (iin C_a), (jin C_b), and (a<b), then (i<j). There is no edge between components, hence (h_i<h_j). Thus every height in an earlier component is below every height in a later component.

## Interval-neighborhood theorem

For any vertex (w\ne v) outside (N(v)), the set
[
I(w)={ain{1,ldots,s}:N(w)\cap C_a\ne\varnothing}
]
is an interval of component indices (possibly empty).

More strongly, if (a<b) and (w) has a neighbor in both (C_a) and (C_b), then (w) is adjacent to **every vertex** of every intermediate component (C_t), (a<t<b).

Proof of the stronger statement: choose (u\in C_a), (q\in C_b) adjacent to (w), and (p\in C_t). By the block and height ordering, (x_u<x_p<x_q) and (h_u<h_p<h_q). If (x_w<x_p), use the edge (wq): it gives (z_w>x_q>x_p) and (h_w>h_q>h_p), hence (wp\in E). If (x_p<x_w), use (uw): it gives (z_u>x_w) (also (z_p>x_v>x_w)) and (h_u>h_w); since (h_p>h_u), the edge (pw\in E). General position excludes equal anchor coordinates. The Lean lemma `middle_vertex_is_adjacent` formalizes this geometric middle-vertex step.

Consequently, the incidence graph between outside vertices and the neighborhood components is an **interval bigraph**: each outside vertex sees a consecutive interval of components, and is complete to all components strictly between its first and last touched components.

### Adjacent outside vertices cannot skip an intermediate component together

There is a stronger constraint on the outside graph. If (w,w'\notin N[v]) are adjacent, then (I(w)\cup I(w')) is itself an interval. Equivalently, if the two vertices touch components on opposite sides of (C_t), then **every vertex of (C_t) is adjacent to at least one of (w,w')**. The proof fixes neighbors (u,q) in the two endpoint components and an arbitrary (p\in C_t), so (x_u<x_p<x_q) and (h_u<h_p<h_q). Split according to the order of (x_p) relative to (x_w,x_{w'}), and according to which endpoint component is touched by which outside vertex; the edge (ww') supplies the remaining reach/height inequality. The two order cases are formalized by Lean lemmas `adjacent_outside_interval_left_first` and `adjacent_outside_interval_right_first`.

This is stronger than individual convexity: an edge in the outside graph cannot connect two vertices whose component intervals leave a gap between them. The intervals may be disjoint, including in either order, but then they must be consecutive. The disjoint-interval 5-cycle example below shows that they need not overlap.

## A coupling example (not a new gadget)

The component orientations cannot be treated as independent. For example, take five shapes with common top (H=12), in anchor order
[
a=(0,8,7),\quad b=(2,7,7),\quad u_1=(4,3,10),\quad u_2=(6,4,10),\quad v=(8,0,10),
]
where each triple is ((x,h,z)). The rightmost neighborhood is (N(v)=\{u_1,u_2\}), and its two components are singletons because (h_{u_1}<h_{u_2}). The outside vertices (a,b) are adjacent to each other and to both (u_1,u_2), while (v) is adjacent to both (u_1,u_2). Thus (a,b) use two distinct colors, forcing (u_1,u_2) to use the same third color. This is the already-known diamond equality motif, included only to show that the convex interface can impose genuine cross-component constraints; it is not claimed as a new gadget.

## Why this may matter for 3-coloring

In any 3-coloring, each nonempty connected component (C_a) of (G[N(v)]) uses exactly two colors, with its bipartition unique up to swapping. The interval-bigraphed interface is therefore much more structured than arbitrary access to independent active ports: an outside vertex cannot see two separated neighborhood components while missing an intermediate one.

This suggests a recursive dynamic program whose state records the two-color orientation of neighborhood components and the colors of outside vertices at the interval boundary. It does **not** yet give a polynomial algorithm: the orientation constraints from overlapping intervals and edges in (G-N[v]) have not been reduced to a tractable CSP. In particular, do not claim that the component orientations are independent or that the remaining graph is automatically 2-list-colorable.

## Exact extension CSP at the rightmost neighborhood

Fix (A) as the color of (v), and call the other two colors (B,C). For each component (C_i), choose a bipartition (P_i,Q_i) (for a singleton, take (P_i=C_i,Q_i=\varnothing)). An orientation bit (o_i\in\{0,1\}) records whether (P_i) receives (B) or (C); (Q_i) receives the opposite color.

For an outside vertex (w), let (S_i(w)\subseteq\{P_i,Q_i\}) record which sides contain neighbors of (w).

- If (S_i(w)=\{P_i,Q_i\}) for some (i), then (w) is forced to color (A).
- If (w) chooses (B) or (C), encode that choice by (b_w\in\{0,1\}), with (0=B), (1=C). If (S_i(w)=\{P_i\}), then (o_i=1-b_w); if (S_i(w)=\{Q_i\}), then (o_i=b_w). Thus a non-(A) choice imposes parity equations between (b_w) and every touched component orientation.
- If (w) chooses (A), it imposes no orientation equation. If it has at least one neighbor in (N(v)), its possible colors after orientations are fixed are therefore at most (\{A,B\}) or (\{A,C\}).
- An edge between two outside vertices forbids them both choosing (A); if both choose non-(A), their (B/C) bits must differ.

The component-neighbor sets are intervals, so these parity equations have interval scopes. Vertices with no neighbor in (N(v)) retain all three colors and form the smaller grounded-L subproblem; vertices with a neighbor in (N(v)) are the boundary variables above. This is an exact characterization of the extension constraints, not yet a tractability result. The remaining challenge is to combine the interval-scoped orientation equations with the outside-vertex edge constraints and the recursive three-color subproblem.

## Linear-time extension test for a fixed residual coloring

Let (H=G-N[v]), and suppose a proper 3-coloring (phi) of (H) is already fixed. Choose (A) as the proposed color of (v), and call the other colors (B,C). For each boundary vertex (w\in Bnd:=N_G(N(v))\setminus N[v]), its status and bit are now fixed by (phi): it is inactive if (phi(w)=A), otherwise active with its known (B/C) bit. An active vertex that sees both sides of some (C_i) immediately rejects. Every other active vertex imposes a definite orientation value on each component it touches. The coloring (phi) extends to all of (G) if and only if these orientation demands agree component-by-component.

Necessity follows because an active (w) must differ from every side it touches. Sufficiency follows by assigning each component its demanded orientation (choose either orientation if it has no active boundary neighbor), coloring (v) with (A), and retaining (phi) on (H). There are no edges from (v) or (N(v)) to the residual vertices outside the boundary, and all boundary-to-(N(v)) edges are respected by construction. Thus extension of a **fixed** residual coloring is decidable in linear time in the interface size, using parity union-find (or simply checking the demanded bit for each component). This does not solve the full problem: finding a residual coloring compatible with the demands remains the hard step.

The helper `sims/signed_parity_dsu_agent7.py` checks the more general fixed-inactive-set parity system; with inactive statuses and active (B/C) bits taken from (phi), it serves as an extension oracle.

## Signed vertex-cover/parity formulation

After fixing a coloring of the residual vertices with no neighbor in (N(v)), each boundary vertex (w) has one of three statuses: **inactive** (color (A)), **active** (color (B) or (C)), or forced inactive if it sees both sides of some (C_i). Let (b_w=0) for (B), (1) for (C), and let (o_i) be the component orientation above.

- An inactive set (I) must be independent in the boundary graph (G[B]), because adjacent vertices cannot both receive (A). Equivalently, the active set (B\setminus I) is a vertex cover of (G[B]).
- Every forced-inactive vertex must lie in (I); if two such vertices are adjacent, the extension is impossible.
- For each active (w) and each touched component (C_i), the parity equation is (b_w\oplus o_i=1-s_i(w)), where (s_i(w)=0) denotes the (P_i)-side and (s_i(w)=1) the (Q_i)-side.
- For every edge (ww'\in E(G[B])) with both endpoints active, (b_w\oplus b_{w'}=1).
- A fixed coloring of the residual vertices contributes unary restrictions on each boundary vertex's status and/or bit.

For a chosen inactive set, all remaining conditions are a system of XOR equations on the signed incidence graph whose vertices are active boundary vertices and component-orientation variables. Such a system is consistent exactly when every cycle has even total parity. The unresolved combinatorial core is therefore: choose an independent inactive set (equivalently, an active vertex cover containing all forced-active neighbors) so that the resulting signed parity graph is balanced, subject to the convex interval incidence and residual unary restrictions. This is a sharper target for either a polynomial algorithm or a hardness reduction; no complexity classification is claimed.

## Verification and novelty status

- `sims/NeighborhoodBlocksAgent7.lean` checks the rank-based 2-coloring of triangle-free inversion graphs, the geometric middle-vertex implication, and the Boolean parity labels for active boundary vertices using Lean 4.36.0-rc2.
- `sims/verify_neighborhood_blocks_agent7.py` exhaustively checks the block, height-order, interval-neighborhood, and intermediate-completeness properties on all 533,416 generic integer-threshold representations with 2–6 anchors. This is finite regression evidence, not a proof of the general theorem.
- The fact that a vertical-line neighborhood is a permutation graph is standard in grounded-L work; the contribution here is the ordered-component/interval-incidence consequence and its proposed use as an elimination interface. A full literature novelty check remains outstanding.
- The theorem assumes a proper, generic representation (distinct anchor, endpoint, and bend-height coordinates, no tangencies or collinear overlaps). For a finite proper representation, an arbitrarily small perturbation can separate coincident coordinates while preserving its strict intersection/non-intersection relations.

## Next proof obligation

Determine whether the interval-bigraphed neighborhood interface admits a polynomial-size state space for 3-coloring, or construct a grounded-L counterexample showing that the orientations encode an NP-hard CSP. Start with the exact extension constraints for a single component and test whether the interval incidence structure forces a 2-SAT formulation.
