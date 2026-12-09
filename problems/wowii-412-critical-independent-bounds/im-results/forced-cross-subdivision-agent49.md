# Forced-cross subdivision preserves the exact matching-deficiency gap

Agent49, 2026-12-06. Companion to the matching-deficiency theorem and the connected/2-connected sharpness constructions. Analytic proof; independent review and external priority pending. The total-domination subdivision identity is a standard-looking local fact, proved here explicitly; no novelty claim for that identity in isolation. No new original-problem count.

## Theorem

Let G be a finite simple isolate-free graph. Write C for the intersection and K for the union of all maximum independent sets, W=K minus C, B0=V minus (K union N(W)), and d=|B0|-nu(C,B0), where nu counts a maximum matching of edges between the displayed sets. Suppose uv is an edge with u in C and v outside K. Replace uv by the path u-x1-x2-x3-x4-v, using four new vertices, to obtain G'.

Then maximum independent sets of G' are in bijection with those of G, by I -> I union {x2,x4}. In particular
- alpha(G')=alpha(G)+2;
- C'=C union {x2,x4}, K'=K union {x2,x4}, W'=W;
- B0'=B0 union {x1,x3};
- nu(C',B0')=nu(C,B0)+2, so d'=d;
- gamma_t(G')=gamma_t(G)+2.

Thus gamma_t-|K| and gamma_t-|K|-d are both invariant. The conclusion iterates for arbitrary forced-cross edges and any number of four-subdivisions.

### Independent sets

For any independent set J in the subdivided graph let S=J intersect V(G). Its internal portion has at most two vertices, or at most one if both endpoints are in S. If S does not contain both endpoints it is independent in G. Otherwise S minus either endpoint is independent in G. Consequently |J|<=alpha(G)+2. Equality is attained by taking a maximum independent set of G (which contains u and omits v) and adding x2,x4.

In an equality case containing both endpoints, the internal contribution is at most one, so |S|>=alpha(G)+1 and S minus u is a maximum independent set of G omitting its core vertex u, a contradiction. Hence S is a maximum independent set of G and has exactly u selected among the two endpoints. The only internal independent pair compatible with this is x2,x4. This proves bijectivity and the core/corona statements. Since W is unchanged, and no new vertex is adjacent to W, B0 has exactly the asserted update.

### Matching

If v belongs to B0, the bipartite graph on C and B0 has the edge uv replaced by its alternating five-edge path. A maximum old matching lifts by adding x1x2 and x3x4 when uv is unused, or replacing uv by ux1, x2x3, x4v when it is used. Conversely a matching uses at most three path edges. If it uses three, it must use exactly ux1, x2x3, x4v; replace these by uv. If it uses at most two, delete the path edges. Either way at most two matching edges are lost. If v is not in B0, the bipartite path ends at x4 (the edge x4v is absent from the bipartite graph), with exactly two new vertices on each side. At most two path edges can belong to a matching because every one is incident to x1 or x3. Conversely add x1x2 and x3x4 to any old matching. This proves the matching identity in both cases.

### Total domination: universal four-subdivision identity

This part holds for ANY edge, not just a forced-cross edge. Let s_u,s_v indicate selection of u,v, and t_u,t_v indicate whether they have a selected neighbor elsewhere in the old graph (excluding uv). A selected set of old vertices that dominates all vertices is characterized, at these endpoints, by t_u or s_v and t_v or s_u. When both t values are true, select x2,x3. If only t_u is false, select x1,x2 (then s_v is true). If only t_v is false, select x3,x4 (then s_u is true). If both t values are false, both endpoints are selected; select x1,x4. Each choice dominates all four internals and meets the missing endpoint requirements. Hence gamma_t(G')<=gamma_t(G)+2.

Conversely, in any total dominating set of G', let k be the number of selected internal vertices. Domination of x2 and x3 requires at least one of x1,x3 and at least one of x2,x4, so k>=2. If k=2, the four possibilities are {x1,x2}, {x1,x4}, {x3,x2}, {x3,x4}. In the first case s_v is true and t_v true; the second forces s_u=s_v=true; the third forces t_u=t_v=true; the fourth is symmetric to the first. In each case the old endpoints are already dominated after restoring uv. If k=3 and both endpoint domination requirements fail after restoration, then t_u=t_v=s_u=s_v=false. Domination of u,v in G' forces x1,x4 selected, and their own domination forces x2,x3 selected, impossible. Thus at most one requirement fails when k=3; adding the opposite old endpoint repairs it. If k=4, adding both old endpoints suffices. In all cases a TDS of G of size at most |D'|-2 is obtained. Hence equality.

## Consequences for sharpness and girth

If G has a unique maximum independent set C, each exterior vertex has at least two neighbors in C: zero neighbors allows enlargement, one permits a size-preserving swap contradicting uniqueness. If Delta(G)<=3, the induced exterior graph is therefore a matching plus isolates. Every cycle contains a C-to-exterior edge. Replace every such original edge by a path of length 4q+1, q>=1, using repeated applications of the theorem. All original cycles correspond to cycles in the new graph and contain a long edge, so the girth grows without bound. Degree upper/lower bounds, connectedness, planarity and 2-connectivity (for 2-connected input) persist. Both deficiency and total-domination gap are invariant. Thus the existence problem for arbitrary-girth sharp planar 2-connected subcubic examples at any specified deficiency is *equivalent* to finding a single finite sharp example at that deficiency without a girth restriction. This applies also to nonsharp witnesses with any fixed gap. The case d=1 is already known; arbitrary d>=2 in the 2-connected setting remains open.

## Exact diagnostic

Run `python sims/forced_cross_subdivision_agent49.py` from the dossier. Enumerates all isolate-free NetworkX atlas graphs, all C-to-outside-K edges, exhaustive independent/total dominating subsets before and after each subdivision, and exact maximum matchings. Result: 710 qualifying graphs; 3,800 forced-cross subdivisions (2,512 unique-MIS cases); exterior endpoint in B0 in 2,740 and outside B0 in 1,060; all checks passed, including full bijection on maximum independent sets. This is diagnostic only; the proof above is analytic for all orders.

## Unresolved route

A small finite-state exploration of two rooted chorded-cycle blocks with mixed core/exterior ports, path links and balanced neutral chorded-cycle inserts did not attain exact coefficient one at deficiency >=2. This was not an exhaustive graph search, so it is not evidence of impossibility in the full class. The girth-lifting theorem makes it productive to search new finite biconnected gadgets without enforcing high girth. Need independent review and novelty check of the combined core/corona/deficiency invariance.
