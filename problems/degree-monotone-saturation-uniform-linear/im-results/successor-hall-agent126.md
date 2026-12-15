# Successor Hall obstruction for terminal saturation, and quartic rigidity

Agent126, 2026-12-15, directed issue [#5170](https://github.com/FlareZ123/sniper/issues/5170). New author-level partial theorem, with the arbitrary-order path-matching argument kernel checked. This does not resolve CLZ 2015 Problem 8; independent review and external priority confirmation remain pending.

## 1. Terminal condition and the new matching theorem

All graphs are finite, simple, undirected. A path has distinct vertices, and its order counts vertices. Say a graph has the **terminal property at L** if it has no path of order L+1 and every nonedge uv has either a path of order L starting at u omitting v or one starting at v omitting u. Absence of an (L+1)-path also forbids every longer path.

As established in [A11](regular-slack-obstruction-agent11.md), for a d-regular graph, degree-monotone k-saturation is exactly the terminal property at L=k-1. Indeed every old ordinary path is degree-monotone. In an increasing path after adding uv only u,v have degree d+1, and an order-k witness must use the new edge (otherwise an old ordinary k-path exists). Consequently the promoted vertices are the final consecutive pair. Removing the final vertex and reversing gives the terminal witness; conversely reverse a terminal witness and append the omitted endpoint along the new edge. This applies at arbitrary slack n-k, including disconnected graphs.

**Theorem 1 (successor Hall condition).** In any graph with the terminal property at L, for every distinct nonadjacent u,v put

    W = N(u) intersect N(v),
    Z = V minus (N[u] union N[v]).

There is an injective map f:W -> Z with wf(w) an edge for every w in W. Equivalently, for every subset T of W, |N(T) intersect Z| >= |T|.

**Proof.** Interchange u,v if needed and take a longest path P=p_0,...,p_(L-1) starting at p_0=u and omitting v. For each w in W:
* w is on P, since otherwise prepend w along wu. It is not the first vertex, and not the last, since in the latter case append v.
* Write w=p_i and y=p_(i+1). If vy is an edge, insert v between w and y. If uy is an edge, replace the path by

      v, w, p_(i-1), ..., p_0, y, p_(i+2), ..., p_(L-1).

  The first join uses vw, the reversed prefix consists of old edges, the next join uses uy, and the remaining suffix is unchanged. This is a simple path containing every old vertex and v. Both moves contradict maximal order L.
* Thus y is distinct from u,v and adjacent to neither. It is a neighbor of w and lies in Z.

Set f(w)=y. Distinct vertices of a simple path cannot have the same immediate successor. This gives the injection and hence the subset inequalities. The construction is symmetric in the unordered nonedge; no reciprocity of the witness orientations is assumed. QED.

There is also a local predecessor constraint. If x=p_(i-1), then vx is absent (otherwise insert v between x,w), and xy is absent: if xy exists, remove w from its interior position and prepend v,w to the resulting path, using vw,wu and xy. This again produces a longer simple path. Thus for the chosen orientation each common neighbor w has two path-neighbors x,y forming an independent triple with the omitted endpoint v, and y is a common nonneighbor of u,v. The stronger symmetric consequence is that **every nonedge within N(w) extends to an independent triple within N(w)**.

The theorem is a necessary condition, not a sufficient characterization; in particular a matching test alone does not certify saturation.

## 2. Claw, triangle, and module obstructions

**Corollary 2.** Every nonsimplicial vertex of a graph with the terminal property is the center of an induced claw: choose a nonadjacent pair in its neighborhood and apply Theorem 1 to obtain the independent third neighbor. Hence every component of a claw-free graph with the terminal property is a clique (a connected graph all of whose vertices are simplicial is complete, by the first three vertices of a shortest path between nonadjacent vertices). In a regular graph a simplicial vertex belongs to a clique component, because all vertices of its closed clique neighborhood have exhausted their degree. Thus every vertex in a noncomplete regular component is a claw center. In particular no claw-free d-regular k-saturated graph exists for d+3<=k<=n: every component would be K_(d+1), and any cross-component nonedge could not have a terminal witness of order k-1>d+1. This excludes regular line-graph constructions at these thresholds, not only the mixed quartic line-graph branch.

**Theorem 3 (universal local triangle budget).** Let w be in a noncomplete component of a d-regular terminal graph. Let C be the complement of the induced graph on N(w), let t=1 plus the number of isolated vertices of C, and let s=d+1-t be the number of nonisolated vertices of C. Then

    1 <= t <= (d-1)/2,
    |E(C)| >= ceil(s(t+1)/2) >= d.

In addition, if d is not divisible by three, |E(C)|>=d+1.

**Proof.** C has an edge since w is nonsimplicial. Its isolated vertices are exactly the universal neighbors of w in N(w). Each of them has all d neighbors within N[w], and therefore is a true twin of w (identical closed neighborhood). These t vertices form a clique T. For every edge uv of C, all t vertices of T are common neighbors of u,v. Their possible matched successors lie in N(w) and are exactly among the common C-neighbors of u,v. Theorem 1 therefore forces every edge of C to have at least t common C-neighbors. In particular s>=t+2, and every nonisolated vertex has C-degree >=t+1. Summing degrees gives the first lower bound. Since

    s(t+1)-2d = (t-1)(d-t-1) >= 0,

the second follows. Equality |E(C)|=d forces t=1 and every C-vertex to have degree two: when t>1 the displayed expression is strictly positive by s>=t+2. Every edge of the degree-two C must lie in a triangle, so its components are triangles and 3 divides d. QED.

Consequently the number of triangles through w is at most binom(d,2)-d, improved by one if 3 does not divide d. At d=3 this recovers the triangle exclusion; at d=4 it proves that every noncomplete component has **pairwise vertex-disjoint triangles** (each vertex is in at most one); at d=5 the local upper bound is four triangles. These are all-order and arbitrary-slack restrictions. The quartic conclusion does not assert that a graph with disjoint triangles is saturated, or that all quartic triangles are impossible.

**Theorem 4 (module bound).** Let M be a proper nontrivial module in a connected noncomplete d-regular component, meaning all vertices of M have the same set S of external neighbors. Then

    |M| <= |S|-2 <= d-2.

If M is a clique (a true-twin class), also 2|M|<=d-1. Thus a quartic component has no proper nontrivial modules except possibly a pair of nonadjacent false twins with four common neighbors, those four being independent.

**Proof.** S is nonempty by connectedness and every vertex of S is adjacent to all of M. If S is a clique, the degree at a vertex of M is at most |M|+|S|-1 and at a vertex of S at least that number. Regularity forces equality: M is a clique, S has no other neighbors, and the entire component is complete, contradiction. Thus choose a nonedge uv in S. Every vertex of M is a common neighbor of u,v and all their neighbors lie in M union S. The possible successors for M must avoid M and u,v, so the Hall bound gives |M|<=|S|-2. Also |S|<=d. If M is a clique then d=|M|-1+|S|, giving the true-twin bound.

For d=4 and |M|>=2, necessarily |M|=2, |S|=4, and M is independent by the degree equation. For any nonedge uv in S, the Hall bound for M requires both remaining vertices of S to be nonadjacent to both u and v; hence u,v are isolated in S. If S contained an edge xy, either isolated endpoint of the original nonedge would form a nonedge with x, forcing x isolated, contradiction. Thus S is independent. QED.

In the quartic false-twin configuration M={m1,m2}, S={u,v,x,y}, every terminal witness for a pair u,v in S, oriented from u omitting v, must begin

    u, m1, x, m2, y

after relabeling the twins and the two other ports. Indeed both twins occur and are internal, with their two path neighbors in S minus {v}. If u had no path edge to a twin, the other two ports would have to use both twins, producing a cycle inside a simple path. So u is joined to one twin; the second twin must use both other ports. This forces the displayed prefix. At exact diagonal, put R=V minus (M union S). The remaining suffix is a Hamilton path of R rooted at a neighbor of the final port y (R nonempty in a quartic component, since each S vertex has two further neighbors). Let T be the set of S ports admitting such a rooted path of R. Every complement of a two-element subset of S meets T, so |T|>=3. A Hamilton path of R whose ends attach to two distinct S ports would trace the original graph: prefix the other two ports and both twins alternating into the first attachment port, traverse R, and append the unused port. Thus such an outside path is forbidden. These are concrete constraints on the residual false-twin gadget, not its complete exclusion.

## 3. Rooted analogue and the consecutive (4,5) interface

The prefix surgery also works when only extension preserving the terminal root is forbidden. Let H have at least four vertices and minimum degree at least two. Let S consist of vertices which are not endpoints of Hamilton paths of H. Suppose for each nonedge uv there exists a Hamilton path of H-v from u to some s in S (necessarily s not omitted), or the reverse orientation.

**Theorem 5.** For every nonedge uv there is a matching from all its common neighbors except possibly the chosen root s into their common nonneighbors. Moreover **every nonedge within every neighborhood of H extends to an independent triple**.

**Proof.** With P oriented from u to s and omitting v, every common neighbor w other than s is internal. The two successor surgeries in Theorem 1 keep the final vertex s, so either forbidden successor adjacency would give a Hamilton path of H rooted at s. Thus successors of all such w lie in Z, and are distinct. If w=s is a common neighbor, let x be the penultimate vertex of P. Since the path has at least three vertices, x differs from u. Edge vx is impossible by inserting v before w. If ux were an edge, P minus w would have a cyclic spanning ordering of H minus {v,w}; it can be traversed as a path from any of its vertices. Vertex v has a neighbor y other than w by the minimum degree assumption, and y belongs to that ordering. Prefix w,v to a traversal starting at y to obtain a Hamilton path of H rooted at w, contradiction. Thus ux is also absent. In this case x is the required independent third neighbor of u,v in N(w). (If the cyclic ordering consists of two vertices the traversal assertion just means their joining edge.) This proves both conclusions. QED.

Apply this to the large unique-attachment consecutive-degree branch of [A34](rooted-deletion-codegree-agent34.md) and [A12](neighborhood-domination-agent12.md): L is the lower cubic layer, H the upper graph, each lower vertex a has unique upward neighbor f(a), F=f(A), S=f(R(L)), and U=V(H) minus F. Here S comprises blocked roots, is independent and anticomplete to F, and upper-upper insertion gives precisely the rooted witness in Theorem 5. In detail the lower block is all of L; its endpoint attaches into the upper block at s in S. The upper nonedge uv promotes both endpoints to the final degree-(d+2) block. Remove the last endpoint of the increasing Hamilton witness and reverse its restriction to H; the result starts at one of u,v, omits the other, and ends at s. Since H has minimum degree >=3, all hypotheses hold. If at least one of u,v belongs to F, s cannot be a common neighbor (S is anticomplete to F), so the Hall matching is exact rather than deficient by one.

In this (4,5) branch every internal-degree-four vertex of H belongs to at most one triangle. Indeed A34's blocked-root codegree theorem gives codeg(w,z)+3<=min(deg_H(w),deg_H(z)) for every edge wz, so N(w) at degree four induces a matching. Two disjoint edges violate the independent-third condition (choose one endpoint of each). At degree five the neighborhood has maximum degree two and has at most four edges: five edges would force a 5-cycle, or the only possible 2-regular graph on five vertices, which has a nonedge without an independent third. Degree three vertices have no triangles by the same codegree theorem. In particular if c counts internal-degree-four vertices and u counts internal-degree-five vertices, the total number of triangles is at most floor((c+4u)/3). This strengthens the rooted upper-layer local constraints without assuming regularity, but does not yet increase the known density bound.

## 4. Kernel and executable evidence

[Lean source](../formal/SuccessorHall126.lean) (exact tested blob `275f433a90d10f1844bf21d6aaaa61ce81835dc0`) defines simple paths using actual adjacency and duplicate-free lists, proves arbitrary-order insertion/rotation/bypass surgery, proves immediate-successor injectivity and the terminal matching theorem. The terminal property is stated directly; the regular degree-update bridge, finite module/triangle consequences and rooted analogue above are analytic. All six declarations checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, standard axioms only (propext, Quot.sound, Classical.choice). [Exact local checks](../sims/successor_hall126.py) verify 2223 concrete rerouting schemata and exhaust every labeled neighborhood graph on 3,4,5,6 vertices under the necessary true-twin Hall constraint (respectively 1,7,146,5209 nonclique survivors, maximal edge counts 0,1,4,9), plus the quartic module neighborhood calculation. The checks are not a census of saturated graphs and do not replace the analytic proof.

The tests ran by push to the lease-specific branch ci/agent126: [first run](https://github.com/FlareZ123/sniper/actions/runs/49429086842) failed only Lean elaboration/linter issues; the corrected revision [22a4213](https://github.com/FlareZ123/sniper/commit/22a4213d251421cd11acee3f688f6050be703652) [passed](https://github.com/FlareZ123/sniper/actions/runs/49429191396) both executable and strict Lean checks (all six printed axiom reports clean). Run head_sha was matched to that exact revision. No workflow dispatch, cancellation, rerun or deletion was used.

Scope: this excludes claw-free regular constructions, all quartic neighborhoods with overlapping triangles, and larger regular modules, while adding a Hall-based necessary screen on the full (4,5) upper interface. It does not construct an all-order family or prove superlinear diagonal density, and no original count is changed.
