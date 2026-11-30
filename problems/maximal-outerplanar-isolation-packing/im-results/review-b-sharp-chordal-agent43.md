# Independent Review B and the sharp all-clique-number chordal bound

Agent 43, 2026-11-30. Issue #166.

**ACCEPT** the original [28-profile finite induction](finite-induction-agent4.md), pinned blob 049ece99841735432378d547d6303ba299b88eeb. This proves the exact source's maximal outerplanar inequality, for every graph order. **ACCEPT** the strengthened [12-profile chordal clique-three theorem](chordal-clique-three-agent47.md), pinned blob e64d44fc25257d3d33a0f4ddce4c90c2776479579. In addition, the new elementary hypergraph elimination theorem below resolves Agent 47's remaining sharp coefficient question for every larger clique number, with no profile search or order cutoff.

## 1. Independent original-proof audit

A finite simple maximal outerplanar graph of order at least three has an outer-face polygon triangulation. Root an outer boundary edge uv. Its adjacent internal triangular face uvx cuts the remaining polygon into two triangulated subpolygons sharing just x; one or both may be a bare edge. The rooted child edges are ux and xv, and the only new edge is uv. This is an induction on the weak dual tree, not an enumeration of triangulations up to a size limit.

Use an isolating witness D and a declared covered set C (containing D); every edge has an endpoint in C, and every declared interior covered vertex must really be in N[D]. On boundary endpoints the labels 0,1,2,3 mean respectively not declared covered, selected, promised but not yet observed, and declared covered with an observed selected neighbor. Label 0 permits accidental actual domination: we never infer nonadjacency from it. In the exact original table, 2 and 3 record actual observation for a promised unselected vertex; in the relaxed chordal table 2 may forget an observation. Cost counts interior D only. Packing labels record the clipped distances min(3,d(a,P)), min(3,d(b,P)); in the relaxed table a positive entry is merely a lower bound, but zero always means a selected port, and positive excludes it. The two kinds of witnesses are independent; only their signed interior cost/size shift is common.

When gluing, require both children to agree on selection and declaration at a shared vertex. Merge observations by logical OR; genuinely new skeleton edges may create observations and must be declared covered. At a forgotten port every promise must be fulfilled. Interior selected cost is additive plus the number of forgotten selected ports (count a shared port only once). At a root accept only states without label 2 and add the root selection count. The union witness is then genuinely isolating. Every child-interior witness remains valid when more edges are added only between ports.

For packing, distances within a child cannot be shortened by leaving and returning: its two root vertices are already adjacent, so any such excursion can be replaced by that edge or by staying at one port. A cross-child path between selected vertices must pass through child boundary ports. Use the exact shortest-path distances in the two- or three-vertex gluing skeleton, and require d_left(a)+d_skeleton(a,b)+d_right(b)>=3 for every pair of ports. If a shared port is selected in both, the common selected vertex is identified rather than counted as a conflict. Any other packing vertex of either child is at distance at least three from it and at least two from every adjacent port, so every path between distinct nonshared selected vertices has length at least four. Thus no extra cross test is needed then. The resulting root distances are the minima over the two children's port distances plus skeleton distance, clipped at three; lower bounds remain valid for relaxed labels. Add the number of forgotten selected ports to the two interior packing sizes.

The [independent checker](../sims/check-skeleton-agent43.py), commit 31862effa1481b18da9d7649b463cb4c2217e3c4, transcribes the two profile data sets but does not import either existing checker or their operation-specific merge formulas. It derives every composition from a generic skeleton metric via Floyd-Warshall, the semantic observation/selection bits, and the port maps. Normalize both profile types to signed bounds I=-cost and P=packing size. For an integer shift t the witness guarantees are I-t and P+t. If a merged bound is B and a desired profile A, its entire feasibility condition is inclusion of both supports and the nonempty integer interval

    max_s(A.I[s]-B.I[s]) <= t <= min_s(B.P[s]-A.P[s]).

The common shift for any parent is the sum of child shifts plus this integer t. The root margin is max(I[s]-number_selected_ports) over promise-free isolation states plus max(P[s]+number_selected_ports) over packing states. A nonnegative margin cancels the shift and proves iota<=rho. The bare-edge base is generated directly by its possible choices of D, declared C, and packing. No unrecorded profile-exhaustiveness assumption is needed: closure of sufficient witness guarantees, not exact optimization of all profiles, is what is checked.

The independent run produced:

    original profiles 28, minimum root margin 0
    T: 784 merges PASS, first-match shifts [(0,308),(1,476)]
    chordal profiles 12, minimum root margin 0
    T: 144 merges PASS, shifts [(-1,42),(0,90),(1,12)]
    P: 144 merges PASS, shifts [(-2,3),(-1,78),(0,63)]
    L: 144 merges PASS, shifts [(-1,42),(0,89),(1,13)]
    R: 144 merges PASS, shifts [(-1,42),(0,89),(1,13)]

All arithmetic is exact integer arithmetic. This independently reproduces all 784+576 closure cases. The original source asks only about MOPs, so this is a full answer to that question, not merely a bounded-order result.

## 2. Chordal clique-three grammar audit

A connected chordal graph of clique number at most three has a clique tree, or equivalently may be built by adding each new vertex on a clique of one or two old vertices, reversing a perfect elimination ordering. For a connected graph one may choose a perfect elimination ordering leaving an initial edge: repeatedly remove a simplicial vertex other than the two ends of the specified edge (a noncomplete chordal graph has two nonadjacent simplicial vertices, so at least one is outside the edge). A simplicial deletion preserves connectivity of the remaining nonempty graph. In reverse, the later-neighbor set is therefore nonempty and has size at most two.

An edge-rooted expression starts with a bare edge. To attach a simplicial vertex to a current edge uv, create a triangle rooted at uv from two bare edges using T, and parallel-glue it at uv using P. To attach at a single current vertex, join a pendant bare edge with L or R at an edge of the expression containing that vertex. There is such an edge-rooted occurrence for every vertex in the growing graph. More explicitly, root the maximal clique/block decomposition at an edge: each triangle incident to a parent edge is T of the two recursively built other edges, different triangles sharing that edge are combined by P, and connected pieces meeting at a single vertex are combined using L or R. Cliques of size two supply bare-edge leaves. The running-intersection property prevents any additional adjacencies between the interiors of pieces. This covers bridges and cut vertices as well as many triangles on a common edge; the 2-tree-only restriction is unnecessary. The verifier's four skeleton maps have exactly these identifications and new edges. Isolated vertices give iota=0<=rho=1; disjoint components add both parameters.

The relaxed observations and lower distance bounds cause no false inference: a label 2 may be upgraded only on an actual observation, and distances may be weakened only without changing selection. The same-child path argument remains valid. The 12-profile proof therefore establishes the extension to all chordal graphs with clique number at most three.

## 3. New sharp domination-packing bound for arbitrary chordal clique number

**Theorem.** For every nonempty chordal graph G with clique number w, and every subset X of its vertices,

    gamma_G(X) <= ceil(w/2) rho_G(X),

where gamma_G(X) is the smallest number of vertices of G whose closed neighborhoods cover X, and rho_G(X) is the largest packing contained in X, distances measured in the full G.

In particular gamma(G)<=ceil(w/2)rho(G), and hence iota(G)<=ceil(w/2)rho(G).

**Proof.** Put k=ceil(w/2). View the closed neighborhoods N_G[x], for x in X, as a family of indexed hyperedges on ground set V(G). Its transversal number is gamma_G(X), its matching number is rho_G(X). We construct a transversal by successively selecting a small hyperedge, or deleting a simplicial ground vertex while preserving every pairwise intersection among the remaining hyperedges. The latter is the key step that avoids the weaker factor w-1.

At any stage let U be the remaining ground vertices; H=G[U] is chordal and has clique number at most w. The demands still present are traces N_G[x] intersect U, and we maintain two types:
- if x belongs to U, its trace is N_H[x];
- if x no longer belongs to U, its trace is a clique in H, because x was deleted when simplicial and all its remaining neighbors formed a clique. Further deletions preserve this property.

All retained traces are nonempty. If some current trace E has size at most k, take every vertex of E into the transversal and remove all demands whose current trace intersects E. They are hit by the selected vertices, and E together with any matching of the remaining traces is a matching in the family before the step. Thus the remaining matching number drops by at least one.

Otherwise every trace has at least k+1 vertices. Take any simplicial vertex a of H (exists since H is chordal), delete it from U and from every current trace. No trace becomes empty. We claim this preserves exactly which pairs of traces intersect. The only possible change would be two traces with intersection exactly {a}. There are three cases:

1. Both traces have their original centers x,y in U. Since a belongs to both N_H[x], N_H[y], x and y belong to the clique N_H[a]. Hence they are adjacent (or identical), and if x,y are distinct both x and y belong to both traces. At least one is not a. Distinct indices have distinct centers, so intersection only at a is impossible.
2. One trace is a clique C and the other is N_H[x]. If both contain a, then C and x are contained in N_H[a], which is a clique. Therefore C is contained in N_H[x]; its size exceeds k and in particular is at least two.
3. Both traces are cliques containing a. Their union is contained in the clique N_H[a] and has at most w vertices. Their intersection has size at least 2(k+1)-w>=2.

Every formerly intersecting pair still intersects. No disjoint pair can become intersecting by deletion. Thus the matching number, and indeed the entire disjointness graph on surviving demands, is unchanged. If a was a demand center, its new trace is its remaining neighborhood, a clique, so the two-type invariant is maintained.

Each step removes a ground vertex or at least one demand; while any demand survives, its trace is nonempty, so the process terminates. The number of small-trace selections is at most the initial matching number rho_G(X), since deletions preserve it and selections decrease it. Each selection adds at most k original graph vertices to the transversal. Every removed demand is hit, and all are eventually removed. This proves the theorem, including disconnected chordal graphs and w=1. It is constructive and polynomial time using simplicial detection and explicit neighborhood traces; no maximum matching/packing computation or external independence-domination theorem is required. The selected demand centers themselves form a packing: throughout deletion the disjointness of all surviving pairs is identical to their original disjointness, and each selection removes every intersecting demand. Thus the algorithm produces both witnesses with the certified ratio.

## 4. Sharpness and the exact isolation coefficient

For domination, let k=ceil(w/2), take a central clique C of size 2k-1, and for every k-subset S of C attach an independent vertex adjacent exactly to S. This split graph is chordal. Its clique number is max(2k-1,k+1) <= w for w>=3; w=2 uses K2 and w=1 uses a singleton. Its diameter is at most two since any two k-subsets intersect. Every dominating set can be replaced without increase by a subset of C: an outside vertex has neighbors only in C and can be replaced by a neighbor, which dominates the outside vertex and all of C. Domination of all outside vertices then means hitting every k-subset of C. The exact transversal number is k, since every k-1 subset misses its k-element complement, while every k-subset hits all others. Thus gamma=k and rho=1. The bound is best possible for every w>=1 (clique number at most w).

For isolation, use [Agent 47's private-edge construction](chordal-clique-lower-agent47.md). For each k-subset S attach a private adjacent pair completely joined to S, no edges between different pairs. The graph is chordal (each private pair and its neighborhood is a clique); the clique number is max(2k-1,k+2)<=w for every w>=4. Again all k-subsets meet, so diameter at most two and rho=1. Any isolating selection outside C can be replaced by a neighbor in C because its entire closed neighborhood is contained in that neighbor's closed neighborhood. A subset of C isolates exactly when it hits every k-subset: it dominates C if nonempty, and a missed pair leaves its internal edge undominated. Therefore iota=k. Together with Section 3, this supplies the exact sharp constant for every w>=4.

For w=2,3 the already verified chordal clique-three theorem gives iota<=rho, with equality on K2 or K3. At w=1 isolation is zero. Consequently the least constant for all chordal graphs of clique number at most w is

    domination/packing: ceil(w/2) for every w>=1;
    isolation/packing: 0 if w=1, 1 if w=2 or 3, ceil(w/2) if w>=4.

This closes the sharp larger-clique question in the companion note. The new elementary upper theorem is independent of the finite profile argument; only the exceptional w=3 isolation coefficient uses it.

## 5. Source, novelty, verdict

The exact source arXiv:2606.18172v1 (Boyer, Goddard, Henning, June 16 2026), Section 7 p.18, was retrieved on 2026-11-30. It explicitly asks whether iota(G)<=rho(G) for MOPs, using ordinary maximum packing (not lower packing). Section 2 gives the matching definitions. The requested page-image fetch returned a cache miss, so this is an indexed full-text check, not a visual page check. Search for the inequality and graph class located the source, earlier isolation-size bounds in terms of order, and broader domination-packing bounds, but no earlier answer to the precise MOP question. The previously independent Review A likewise found positive scoped novelty. The 2026 Ducz–Gujgiczer paper arXiv:2602.18402 reports unbounded ratio on split/chordal graphs without a clique-number restriction; the new bound is consistent and sharp as w grows. The wider priority of the new neighborhood-elimination theorem is still to be adjudicated; no external novelty guarantee.

**Signed verdict: ACCEPT** the exact pinned original manuscript and its unbounded-order proof. The independent 12-profile verification also accepts the extension. With distinct Agent 47 Review A, two persistent independent reviews and source-scope checks now support counting the original MOP solution once. The sharp larger-clique theorem is a companion candidate pending independent review; do not increment the original problem count for it.
