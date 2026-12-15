# Bipartite unmarked far components and exact simultaneous twin deletion

Agent 145, 2026-12-15. **Author-level structural lemmas**, extending [all-degree leafed fan component charge](all-degree-leafed-fan-components-agent145.md). The hypotheses and terminology of that note are used: S is the induced perfect matching of k+1 endpoints, k odd, y the endpoint of the unique leafed singleton midpoint p, z its mate, x the fan center, L the leaf at p. All other endpoint midpoints are unleafed doubled. H deletes the entire fan but retains S; no distinct endpoints have a common neighbor. All paths below are simple, with exact indicated length.

## 1. Every bipartite unmarked far component pays its defect

**Theorem.** For k>=3, every bipartite component P of H-S containing no marked edge (an edge between vertices with endpoint neighbors) has d(P)>=0, with or without far vertices. Thus a degree-seven fan in a graph of D<=1 has either a nonbipartite far component, or a bipartite far component containing a marked edge (and of cycle rank at most two).

The radius-two case is proved in the earlier note. Suppose instead d(P)<0 and there is a far vertex (distance three from S). Bipartiteness implies f<=2 as before.

Write J for the contracted connectors on the B and C3 core vertices of P, with b_J B vertices, k_J mark attachments, r_J internal rank, R contraction rank. With no marked edges, all leafed marks have hue z. Each is charged to one incident attachment as before. Let p_J count those charges and define U_J=k_J-p_J, e_J=k_J-b_J. All attachment edges at marks of hues other than z are uncharged. The earlier exact identity now reads

    d(P)=R+sum_J (U_J-2+e_J+3r_J)-1-f.

Each summand is nonnegative, at least r_J, and e_J>=0. Hence under d(P)<=-1 the total R+sum is at most f<=2.

**Path obligations.** Every exterior vertex v with no endpoint neighbor (including far vertices and B core vertices) has an H three-path y-v: the requisite five-path L-v cannot leave p through x, since that route ends at a mark after five edges. For a far vertex w, every t in S has an H four-path t-w, from the requisite five-path between w and a midpoint at t. Exiting that midpoint via x would spend three edges reaching another endpoint, leaving only two, impossible for a far vertex. Exiting via t leaves four edges and cannot traverse another full fan passage ending at an exterior nonendpoint.

Consider the connector J containing a far core vertex w, or containing the B support of a far leaf w. The y-three-path is y-a-b-w with mark a of hue y and B vertex b in J. For every endpoint t, the four-path t-w either begins t-mate(t)-a (mark a of hue mate(t), followed by an internal two-path a-w), or begins t-a (mark a of hue t followed by an internal three-path a-w). No marked edges are available and no two-path between distinct endpoints exists. In either case the mark attaches to J; after entering P, the remaining path cannot leave and reenter P in the available length. Fix any other matched pair u,v outside y,z (exists for k>=3). Its two four-paths to w require at least two distinct marks with hues in {u,v}: a single mark would have to possess both an internal two-path and an internal three-path to w, contrary to bipartiteness. These two attachments, and the y attachment, are uncharged. Thus U_J>=3.

If e_J=0, each B has exactly one mark attachment. In particular b with hue y itself requires an H three-path from y. The route through z is impossible since b has only its y mark. With no marked edges the route must be y-a'-b'-b, with b' distinct and carrying a y attachment. It yields a second uncharged y attachment edge in J. Hence U_J>=4 when e_J=0.

Therefore for the far connector U_J-2+e_J>=2, whether e_J=0 or e_J>=1. All other terms are nonnegative. The entire negative-defect budget is consequently exhausted:

    f=2, R=0, r_J=0 for all connectors,
    U_J-2+e_J=2 for the far connector.

Every other connector has residual zero, P is a tree, and every attachment within J has a distinct mark (otherwise two attachments of the same mark give a cycle). The only possible far connector cases are (e_J,U_J)=(0,4),(1,3).

**Case e_J=0.** There are exactly two B vertices carrying uncharged y ports, and two B vertices carrying uncharged ports of the chosen outside pair u,v; all other B vertices have a single charged port of hue z. The two y B vertices must be adjacent, because the three-path from y to each requires another y B neighbor. The B vertex of each outside-pair port must also be adjacent to a y B, by its y-three-path (it cannot use a z port). Thus the four uncharged B vertices form a connected subtree of J.

Every tree leaf of J must lie in this subtree: a C3 core vertex cannot have internal degree one, and any remaining B vertex has only one mark attachment, charged, and hence needs internal degree at least two (the leaf-support obstruction excludes a charge at a core-degree-two vertex). A finite tree containing a connected subtree that contains every tree leaf equals that subtree. So J consists of just these four B vertices and contains no far core vertex. A far leaf must be supported at a B vertex with a y attachment, by the y-three-path to that leaf. Its required four-paths from u and v cannot go via their mates, since its support has only a y mark. They force the two outside-pair B vertices (with hues u and v respectively) to be adjacent to its support. These are then tree leaves, hence core-degree-two vertices, contradicting the leaf-support obstruction. Thus no far leaf exists either.

**Case e_J=1.** There is exactly one y attachment and exactly two uncharged attachments of the chosen outside pair. The sole y B vertex needs a y-three-path; since there is no second y attachment or marked edge, it must have a z attachment, via the route y-z-a-b. This is the unique double port B. The two other uncharged ports occur at distinct single-port B vertices and each must be adjacent to the y B by its y-three-path. They form a connected three-vertex subtree. All other B vertices have one charged port, so the same tree-leaf argument makes this subtree the entire J. A far leaf at the y B would neighbor core-degree-two B vertices, impossible. Again there are no far vertices, contradiction.

This proves d(P)>=0. In particular, if k=3 and D<=1, the unique far component cannot be bipartite and unmarked, since the base charge is 2 and every other component is nonnegative.

## 2. Exact simultaneous twin deletion criterion

The earlier degree-three deletion witness generalizes with two additional endpoint-level obstructions. For each endpoint t, define

    B_t = {v in V(H)-S : H2(t,v), not H4(t,v),
                         and not H2(u,v) for every u in S-{t}}.

Here Hi denotes existence of an exact simple i-path in H. Write m(t) for the matching mate of t. For a subset T of S-{y}, delete the leaf L and one midpoint at each t in T, leaving all other vertices and edges. Let G_T be the resulting graph and U=T union {y} the newly or originally singleton endpoints.

**Theorem.** G_T is C6-free and is saturated if and only if all three conditions hold:

1. B_t is empty for every t in T.
2. H4(t,s) for every t in T and s in S-{t}.
3. H3(t,m(t)) whenever both t and m(t) lie in U.

Moreover the only missing five-path pairs in G_T are exactly the following: the remaining midpoint at a t in T paired with each v in B_t; that midpoint paired with each s in S-{t} lacking H4(t,s); and the two singleton midpoints of a matched pair in U lacking H3 between its endpoints.

**Proof.** C6-freeness is hereditary. All endpoint neighbors still have at least one midpoint. A five-path between H vertices that used the fan traverses a complete four-edge endpoint-to-endpoint passage; replacing a removed midpoint by its remaining twin preserves simplicity, since x occurs only once and the path uses distinct endpoints in the passage. Any x-to-H five-path likewise replaces its initial midpoint (x is never repeated). All remaining x-midpoint and midpoint-own-endpoint pairs are edges.

For a midpoint at t and v in H-S, a five-path either starts via t and uses H4(t,v), or starts via x, another surviving midpoint at u, then u, and uses H2(u,v). The latter can use u=t exactly when t still has two midpoints. The former cannot traverse a full fan passage and then reach a nonendpoint within four edges. This exhaustive list shows the lost paths to H-S are exactly the B_t obstructions at the newly singleton endpoints. Original singleton y already had B_y empty.

For a midpoint at t and another endpoint s, the same analysis gives an H four-path from t to s, or a five-path via its own other twin t-midpoint-x-midpoint-s (in the order starting from the tested midpoint, then t). A route starting via x would require an H two-path between distinct endpoints, impossible, and cannot revisit s. Thus if t is singleton it needs H4(t,s) for every other endpoint s; if t is doubled it always has the displayed twin route. All H4(y,s) were already necessary in G. This explains why condition 2 cannot be dropped even though repeated t originally had saturation.

For two surviving distinct midpoints of the same endpoint t, the path through x, a midpoint at m(t), then m(t), then t, then the second midpoint is a five-path. For midpoints at distinct nonmatched endpoints t,s, use x, a midpoint at m(s), then m(s), then s, then the second midpoint. If t and s are matched and at least one remains doubled, start at a midpoint of a doubled endpoint, go via x, its other midpoint, its own endpoint, the other endpoint, and the other midpoint. If both are singleton, a path through x is impossible: in the five-edge budget it must use another midpoint and a single endpoint edge between the third endpoint and the target endpoint, which forces the matching mate to be the starting or target endpoint, with no spare midpoint. A path avoiding x must use an H three-path between t and s. This proves condition 3 and exhausts all remaining nonedges.

Deleting |T| midpoints removes 2|T| edges, and deleting L removes one edge. The new graph remains connected, and so its cycle rank decreases by |T| and

    D(G_T)=D(G)+1-2|T|.

In a minimum-rank counterexample with D<=1 and k>=3, every repeated endpoint t outside {y,m(y)} must therefore have B_t nonempty or lack H4(t,s) for some s. For t=m(y), an additional obstruction is absence of H3(y,t). This uses the inherited small-rank exclusions and minimum-rank choice. For k=1, H3(y,z) is already forced by the missing x-y five-path, and H4(y,z) is forced at y, so the criterion reduces precisely to the earlier degree-three one.

## 3. Reproducible differential test and scope

[Python diagnostic](../sims/leafed_fan_twin145.py) independently computes literal missing-five-path pairs before and after each subset deletion. It checks the fixed degree-three witness and deterministic greedy C6-free extensions of fixed fans (200 trials each at k=1,3,5, retaining the saturated graphs). The local run found respectively 22,27,5 saturated graphs, with 44,216,160 deletion subsets, and no disagreement with the criterion or the exact missing-pair list. In 54+108 subsets for k=3,5, condition 2 failed; this is a genuine extra obstruction. These finite samples are not a proof of the theorem or a complete census. Push-only CI head `36c5951b270ad7670a0aba2ebbd86c38aaa7f50f` on ci/agent145.

Independent graph-level review pending. The nonbipartite far sector, bipartite marked-edge sector, and general unanchored saturation problem remain open. No original-problem count change.
