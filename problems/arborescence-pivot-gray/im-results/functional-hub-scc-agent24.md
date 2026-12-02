# Functional-hub strongly connected components admit pivot Gray codes

Agent 24 — 2 December 2026. A constructive restricted-class theorem toward Bonamy–Hoffmann–Legrand-Duchesne–Rote, arXiv:2603.28614v1, Problems 1–2. No unrestricted solution or verified original-problem increment is claimed. Independent review and comprehensive priority assessment are pending.

## Statement

Work in child-to-parent orientation: the root r has no outgoing arc, and a valid state chooses exactly one labeled outgoing arc at each other vertex, with every parent chain reaching r. Two states are adjacent when one chosen arc changes. Delete self-loops, which cannot occur in a valid state.

**Theorem.** Suppose a finite digraph admits an r-arborescence and every nontrivial strongly connected component C of the digraph with r made a sink contains a vertex h such that each v in C minus {h} has exactly one distinct out-neighbor within C. (Equivalently, at most one vertex per nontrivial C has more than one distinct internal out-neighbor.) Then the parent-flip graph has a Hamilton path. Multiple parallel arcs, arbitrarily many exits from any vertex, and components whose distinguished h has no exit are allowed.

This includes SCCs with arbitrarily many directed cycles sharing a hub and a possibly branching common successor forest. It is not limited to articulated flip graphs. For example, take nonroot h,a,b with arcs h->a,h->b,a->h,b->h and one exit to r at each vertex. The h-exit layer is a square and each of the other layers attaches a second square along an edge; the entire graph is 2-connected.

## 1. Local reduction and labeled copies

The SCC condensation is acyclic. Every directed cycle of a selected parent function is contained in an input SCC; a function with no cycle necessarily reaches the unique sink r from each vertex. Consequently the global flip graph is the Cartesian product of the local choice graphs, one per nonroot SCC, where external arcs are exits with no further local restriction. A product of Hamilton paths has a Hamilton path by serpentine traversal of each factor, reversing alternating copies of its path. Single-vertex components simply contribute a clique of exits. It suffices to solve one nontrivial SCC.

We will use the following elementary label-copy lemma. Suppose a valid-state family with a Hamilton path is expanded by replacing a particular label of one coordinate by any positive number m of distinct, equivalent copies (the membership criterion depends only on the collapsed label). Each old vertex using that label is expanded into a clique K_m; other old vertices remain singletons. Edges between consecutive old vertices using the label lift to a matching between corresponding copies, whereas an old path edge entering or leaving a run of vertices using the label can use any copy because it changes the duplicated coordinate. Traverse each maximal run column by column, visiting every copy in its clique, with entry label equal to the previous exit label; choose any distinct exit when m>=2. At the run boundaries all copies are available, and no global endpoint condition is imposed. This is a Hamilton path of the expanded family. Iterate for multiple labels/coordinates.

Collapse parallel arcs and multiple local exit labels (these never affect internal cyclicity), and let h be as in the theorem. The unique internal successor of any v!=h reaches h by iteration: otherwise it would enter a directed cycle not containing h, with no possible internal route to h, contradicting strong connectivity. Thus the fixed successor arcs on C minus {h} form a forest of directed branches into h.

A non-hub vertex without an exit has its successor forced. Contract the forced chains, preserving the label of every remaining choice and the terminal point of each chain. A cycle using a forced chain exists before contraction exactly when its contracted version is cyclic; the forced successor forest itself has no cycle. Every remaining non-hub vertex is flexible, with its one internal successor (now a flexible ancestor or h) and its one collapsed exit. A hub arc into a forced chain terminating at h can never be selected, so discard it. All hub arcs projecting to the same flexible target are equivalent labels; collapse and later restore them by the label-copy lemma. Forced vertices are restored as fixed coordinates, with their parallel multiplicities restored by the same lemma. External exits at h form at most one collapsed choice. At least one local valid state exists by the hypothesis.

Write D for the number of flexible vertices. Their successor forest is oriented toward h; for flexible w, let S_w be the set of flexible vertices encountered from w to h, excluding h. Distinct targets give distinct S_w: equality would make each target an ancestor of the other. Let x in {0,1}^D specify exit (1) or internal successor (0) at each flexible vertex. The hub label is either an exit, with full layer Q_D, or a target w, with layer

L_w = { x : x_i=1 for some i in S_w }.

Indeed the only possible cycle uses h; starting from its selected target, it returns to h exactly when all vertices along that fixed successor path choose 0. In particular L_w is (Q_{|S_w|} minus zero) times Q_{D-|S_w|}, with a Cartesian product. Between different hub labels, assignments with identical x are adjacent. We now construct a Hamilton path through all these layers for an arbitrary rooted successor forest and arbitrary nonempty set of hub labels (not even requiring strong connectivity in this reduced model).

## 2. A shared-edge lemma for punctured cubes

Use the usual binary reflected Gray order, which is cyclic for dimension at least two; dimension one is simply an edge. A cube has a Hamilton path between the endpoints of any specified edge, by translating and permuting a cyclic Gray order and deleting that edge. For a cube with its zero vertex removed, a Hamilton path starting at any prescribed unit vector e_u is obtained by deleting zero from a reflected cycle. Moreover when c!=u is another coordinate, that path can start e_u, e_u+e_c: put u first and c second in the reflected order's bit ordering, so its first three entries before deletion are 0,e_u,e_u+e_c. The singleton punctured 1-cube causes no difficulty.

Let S be a nonempty proper subset of the D coordinates. Suppose x restricted to S is e_u, and y=x with one coordinate c!=u flipped. Then L_S has a Hamilton path between x and y. To prove this, choose a Hamilton path P in the punctured S-cube starting at e_u, with first edge flipping c if c lies in S. Choose a reflected path R in the complementary cube starting at x's restriction, with first edge flipping c if c is outside S. The number b of vertices of R is even. If P is a singleton, apply the adjacent-endpoint cube path directly to R's underlying cube. Otherwise a=|P|>=3. The a by b rectangular path grid has a Hamilton cycle containing all edges of its first column and first row: start at (1,1), descend column 1 through row a; snake columns 2,...,b on rows 2,...,a, alternating upward and downward; since b is even, end at (2,b), then follow row 1 in reverse and close at (1,1). This cycle embeds in L_S, includes the edge xy (in the first column if c is internal, first row if external), and covers every vertex. Remove xy to get the required Hamilton path. No assumption on the bits outside S was needed.

## 3. Non-star successor forests

Assume some flexible vertex c is not a direct successor-child of h, so D>=2. Let t be the assignment with 1 exactly at all flexible vertices whose successor is h, and let t'=t+e_c (flip c from 0 to 1). Every path S_w meets the top flexible vertices in exactly one element; hence t restricted to S_w is a unit vector. Both t and t' are valid in every hub layer.

For a proper S_w, the shared-edge lemma supplies a Hamilton path from t to t'. The full layer, if present, has a Hamilton path between these adjacent vertices too. There is at most one exceptional layer S_w equal to the full D-set: that requires the successor forest to be one chain, and w to be its unique deepest vertex. This exceptional layer is a punctured D-cube and has a Hamilton path ending at t (which in this case is the one top unit vector).

If the exceptional layer exists, visit it first, ending at t. Then visit all remaining layers in any order, alternating their t-to-t' Hamilton path with its reverse. Join consecutive layers by a single change of the hub label at their shared endpoint assignment. If there is no exceptional layer, simply start the same alternating construction at t. The paths are disjoint because they have distinct hub labels, and cover every state. This proves the non-star case, including the case of no hub exit, and the long-chain case with its odd exceptional layer.

## 4. Star successor forests and small dimensions

If D=0, the only possible reduced label is the hub exit, giving a singleton. If D=1, an internal label has the single state x=1; an exit label has the edge 0--1. If both exist, order exit-0, exit-1, internal-1. Thus assume D>=2 and every flexible successor is h. Now each target layer is a facet x_w=1, and t is the all-one assignment. An exit layer, if present, is the full cube.

For D>=3, order the nonempty list of distinct hub layers arbitrarily. For each successive join, alternately prescribe the common assignment t and t-e_d, where d is chosen outside the union of the (at most two) singleton constrained coordinates of the two layers being joined. Such d exists. Each internal layer therefore has two prescribed adjacent endpoints. Each end layer can choose any valid neighbor of its one prescribed endpoint; if it is the only layer, choose any edge. All these layers are cubes of dimension at least D-1, so the adjacent-endpoint Hamilton path is available. Concatenation at the prescribed joins proves the claim.

For D=2 there are at most three layers. With one layer, take its own Hamilton path. With two layers, join at t and take an adjacent valid endpoint at each end. With three layers, order facet 1, full cube, facet 2. Take first join t, second join t-e_1, and choose adjacent valid endpoints in the first and last facets. The full cube has the required adjacent-endpoint path. This completes the star case.

Combining the four steps and restoring equivalent labels proves the theorem.

## 5. Evidence, limitations, and next obligation

The independent literal diagnostic checks parent-chain validity rather than using the forbidden-face criterion to decide the true state set. Run [functional_scc_gray_agent24.py](../sims/functional_scc_gray_agent24.py) with Python 3. Exhaust all topologically labeled successor forests through five flexible vertices, and all nonempty sets of hub labels, then test 800 seeded relabelings through nine flexible vertices. The exact executed result is:

    exhaustive 8412 550419
    random 800 365555

In each case coverage, no duplication, and single-coordinate adjacency were tested. These are diagnostics for the reduced construction, not a proof of the SCC/forced-chain/label-copy reductions, which are argued above. The exact local replay blob is 52f6451250bf44a72034d2e98ba5710f932b3fbb (SHA-256 0b8717e6930d2e6e0c9b0d3f08a28fa9f2dc91aab52a60b99bcc018ed7340aab).

A targeted 2 December 2026 literature search found the source tournament theorem (https://arxiv.org/abs/2603.28614), the complete/split digraph extension (https://arxiv.org/abs/2610.37783), and prior undirected outerplanar results (https://drops.dagstuhl.de/storage/00lipics/lipics-vol327-stacs2025/html/LIPIcs.STACS.2025.16/LIPIcs.STACS.2025.16.html), but did not locate this exact functional-hub SCC theorem. This is not a comprehensive novelty review.

The remaining original problem is unrestricted digraphs. A promising next step is to treat a component with two vertices having multiple internal successors, where hub layers involve two path-escape constraints rather than a single punctured face. No claim is made that the shared-edge lemma already solves that case.
