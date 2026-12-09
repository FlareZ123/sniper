# Edge-critical majority C-coloring: complete tree theory and general parity obstruction

Agent 22, 2026-12-01 UTC. Source: Csilla Bujtás, Magda Dettlaff, Hanna Furmańczyk, Aleksandra Laskowska, *Majority C-coloring of graphs*, arXiv:2604.20752v1, §7.2, Conjecture 1 and Open Problems 1–4. Full version-pinned HTML: https://arxiv.org/html/2604.20752v1 . The conjecture excludes an edge-critical graph with both a decreasing and increasing edge deletion. OP1 asks stability for graph classes, OP2 asks graphs with stability one, OP3 edge-critical classes, OP4 all-increasing classes. This note solves the restriction to forests and supplies a general necessary condition; the unrestricted conjecture remains open.

Write M(G) for the majority C-chromatic number. The edge stability es(G) is the smallest positive number of edges whose deletion changes M. An edge-critical graph has at least one edge and no single deletion preserving M.

## 1. Forest reduction and directed messages

For a forest T let b(v)=floor(deg_T(v)/2). For any set F of edges with deg_F(v)<=b(v), color the components of T-F separately. Every vertex loses at most b(v) neighbors, so this is a majority C-coloring. Conversely, in an optimal coloring each class is connected (otherwise splitting disconnected components improves the count), and its crossing edges F satisfy these bounds. Since T is acyclic, the number of components is c(T)+|F|. Consequently

    M(T)=c(T)+maximum size of a b-matching F in T.

This also follows from the source's cut-subgraph characterization and is used here with explicit endpoint sensitivity.

Assume T connected with at least two vertices. For a directed edge v->u, let A(v,u) be the maximum b-matching size in the branch containing v after cutting uv, using the ORIGINAL capacities. Let B(v,u) be the corresponding maximum with the capacity at v reduced by one. If b(v)=0, define B=-infinity and epsilon(v,u)=infinity. Otherwise set epsilon(v,u)=A-B. This difference is 0 or 1: lowering one vertex capacity by one can require removing at most one selected incident edge.

The tree recurrence is

    epsilon(v,u)=1 iff #{w adjacent v, w != u : epsilon(w,v)=0} >= b(v),

for b(v)>0; otherwise it is zero if that inequality fails. A leaf has b=0 and infinity message. Indeed the gain of selecting an edge vw into its branch is 1-epsilon(w,v), positive exactly for zero messages. The optimum selects up to b(v) positive gains; lowering capacity changes that optimum by one exactly when at least b(v) gains are available. Negative or zero gains can be ignored. This recurrence determines all directed messages uniquely by induction on the size of the corresponding branch, and rerooting computes them in linear time.

Define an endpoint v of uv to be even-tight for this edge iff deg_T(v) is even and epsilon(v,u)=1. Let z(v,u)=1 for an even-tight endpoint, 0 otherwise. In T-uv, capacity at v decreases by one iff deg_T(v) was even; likewise u. So

    M(T-uv)-M(T)
      = 1 - z(v,u) - z(u,v)
          - 1_{epsilon(v,u)=epsilon(u,v)=0}.                  (1)

Proof: the two separate branches have total original-capacity optimum A(v,u)+A(u,v). The original optimum can gain one from selecting uv precisely when both messages are zero, otherwise the best is to omit it. In T-uv, each branch loses z at its endpoint, and the number of connected components grows by one. This proves (1).

In particular a decreasing edge is exactly one with both endpoints even-tight. A neutral edge is exactly one with both messages zero, or exactly one even-tight endpoint. All other edges increase by one.

## 2. Structural characterization of edge-critical trees

Theorem. A tree with at least two vertices is edge-critical iff it admits an independent set S of nonleaf vertices satisfying:

- every vertex outside S that is not a leaf has odd degree;
- every such vertex has strictly more than half of its neighbors in S.

Moreover in every such tree all single edge deletions increase M by one. Thus Conjecture 1 holds on all forests.

Necessity: for each nonleaf v put s_v=#{w adjacent v : epsilon(w,v)=0} and b=b(v)>=1. If 1<=s_v<=b, choose a neighbor u sending zero. Excluding u leaves s_v-1<b, so epsilon(v,u)=0 also. Equation (1) gives a neutral edge, contrary to edge-criticality. Hence s_v=0 or s_v>=b+1. In the first case v sends zero to every neighbor. In the second v sends one to every neighbor. If v is even in the second case, choose any u sending zero (there is at least one); v is even-tight and u is not, yielding another neutral edge by (1). Thus all nonleaf vertices of the second kind are odd. Let S comprise the first kind. No edge joins two vertices of S, since both messages would be zero. Leaves never send zero. For a nonleaf outside S, s_v>=b+1 and degree=2b+1, so a strict majority of its neighbors belong to S.

Sufficiency: define a proposed system of directed messages: every vertex in S sends zero, each nonleaf outside S sends one, and leaves send infinity. It satisfies the recurrence: S independent means zero incoming messages at S, while outside S at least b+1 zero neighbors remain at least b after excluding any one neighbor. By uniqueness these are the actual messages. No even-tight endpoints exist, because all nonleaf vertices sending one are odd. No edge has two zero messages. Equation (1) gives +1 for every edge.

For K2, take S empty and the conditions vacuous; the only deletion also increases M by one. Forests follow componentwise, since M is additive over components and deletions in one component do not affect the others.

## 3. Exact stability for every nontrivial forest

Theorem. For any forest with at least one edge, es is 1 if any directed-message edge delta (1) is nonzero, and 2 otherwise. The latter case has an adjacent pair of edges whose deletion increases M by one.

It suffices to show the adjacent pair in a tree whose every edge is neutral. Choose a leaf u and its neighbor v. Equation (1) for uv: leaf message infinity, no possible positive gain from selecting uv. Neutrality therefore implies v is even-tight, of degree 2b>=2, with at least b neighbors sending zero to v. Choose any such neighbor w (not u). Let the original branch optima at all neighbors of v be A_i. The maximum b-matching size of the full tree is sum A_i + b, because at least b incoming gains equal one.

Delete vu and vw. The degree of v decreases by two, hence its capacity is b-1, and at least b-1 positive gains remain. The isolated leaf branch contributes zero. The branch at w uses A_w unchanged even if its own degree was even and capacity decreases by one, because epsilon(w,v)=0. Thus the new maximum b-matching size is sum A_i + (b-1), exactly one smaller. The two edge deletions create two extra connected components, so M grows by one. This proves the theorem, with a linear-time recognition and witness algorithm.

The statement corrects the direction of the source's odd-path pendant-edge example: deleting a pendant edge in P_{2k+1} increases M by one, not decreases, since the isolated vertex is an extra color. The value es=1 in that example is unchanged.

## 4. General graph parity theorem

For any graph G, deleting an edge whose original endpoints both have even degree cannot increase M. Indeed their majority thresholds ceil(deg/2) do not change, so every valid coloring of G-e is still valid when e is added (internal neighbor counts cannot decrease). Deleting an edge whose original endpoints both have odd degree cannot decrease M, because both thresholds fall by one and an internal count falls by at most one.

Theorem. In an edge-critical graph, every decreasing edge has two even-degree endpoints. Equivalently, every edge incident to an odd-degree vertex increases M by one; all even-even edges, if any, decrease M. Thus Conjecture 1 is equivalent to asserting that the even-degree vertices of any edge-critical graph form an independent set.

Proof of the nontrivial mixed-parity case: let e=uv decrease M, with u odd and v even. In every optimal coloring of G, e is monochromatic, otherwise deleting it preserves that coloring. Also v has exactly deg(v)/2 same-color neighbors in every optimal coloring: if it had at least one extra, deletion would preserve majority at v, and the odd endpoint u has its threshold lowered by one, so would remain satisfied too.

Fix an optimal coloring and choose a crossing edge f=vw; such an edge exists because v is tight of positive even degree. Deleting a crossing edge preserves this coloring, and edge-criticality forces M(G-f)>M(G). The upper bound M(G-f)<=M(G)+1 follows directly by taking any coloring of G-f: if the edge insertion violates majority, merge its endpoint colors, losing at most one color and repairing both endpoints. Hence M(G-f)=M(G)+1. The endpoint w must be odd by the even-even observation.

Take an optimal coloring of G-f. Its f endpoints have different colors, since otherwise adding f would preserve it and contradict optimality of M(G). Merge their classes and add f back. The merged coloring is a valid coloring of G with exactly M(G) colors: every other vertex's same-color degree cannot decrease, and at each endpoint the added edge is same-color and the threshold rises by at most one. At v specifically, the threshold did not rise (v is even in G), so it now has at least one extra same-color neighbor. This contradicts the tightness required by the decreasing edge e. Therefore no mixed-parity decreasing edge exists. The general upper bound +1 makes every increasing edge have change exactly +1.

Corollary 1. In any edge-critical graph, all adjacent even-degree vertices are monochromatic in every optimal coloring, and the even-degree vertices that have surplus same-color neighbors form an independent set. The former follows from decreasing edge deletion; the latter from the fact that deleting an even-even edge with two surplus endpoints preserves the coloring.

Corollary 2. Suppose f is an increasing edge and P' is any M(G)+1-coloring of G-f. Every even-even edge of G is monochromatic already in P'. To see this, merge the endpoint classes of f and add f to obtain an optimal coloring P of G. Any even-even edge e!=f that was crossing in P' must become internal in P. Both its endpoints met their original thresholds in P' (even endpoint thresholds unchanged by deletion of f); merging adds at least one internal neighbor at each, so both have surplus in P. This contradicts Corollary 1. In particular every connected component of the even-degree induced subgraph is monochromatic in all these improved deletion colorings.

Corollary 3. Every nonisolated vertex of the even-degree induced subgraph of an edge-critical graph has an odd-degree neighbor. Otherwise such a vertex v has all its neighbors even, all same-color in every optimal coloring, hence v always has surplus. Any even neighbor u would then be tight in every optimum. If u has only even neighbors, it too always has surplus, contradiction. If u has an odd neighbor w, then the edge uw increases by the theorem. Merging endpoint classes in an optimal coloring of G-uw gives an optimum of G with u surplus (same argument as above), again contradiction.

These are nontrivial restrictions on a counterexample, but do not yet exclude even-even edges.

## 5. Evidence and limits

The tree recurrence and proofs are self-contained. Exhaustive NetworkX nonisomorphic-tree checks through order 17 (81,135 trees of orders 3..17) found no mixed-sign critical tree; all-neutral trees tested had an adjacent two-edge stability witness. A bitmask exact cohesive-partition recurrence over the NetworkX graph atlas (all 994 connected graphs of orders 3..7) found no counterexample. These are regression checks, not proof for arbitrary graphs.

This was a partial investigation; the later [Agent 9 counterexample](mixed-critical-counterexample-agent9.md) supplies a complete candidate disproof, now [independently accepted by Agent 22](mixed-critical-review-agent22.md). The structural restrictions above and below remain valid; the verified original count awaits the remaining review and priority gate.


## 6. Further structural restrictions on a counterexample

**Theorem.** In an edge-critical graph a decreasing edge (uv) (necessarily even-even) is not a bridge, both endpoints have degree at least four, and (u,v) have no common odd-degree neighbor.

First, if (w) is odd and adjacent to both (u,v), use an improved optimum of (G-uw). By Corollary 2, (u,v) have the same color. The endpoints of the deleted increasing edge have different colors. Merging their classes repairs the original graph and gives an optimum in which both (u,v) have an extra same-color neighbor (the restored (uw) and newly monochromatic (vw)). This contradicts Corollary 1.

Next suppose (v) has degree two. Its other neighbor (w) is odd by Corollary 3. In an improved optimum of (G-vw), the class (C) of (v,u) differs from the class (D) of (w). Merging (C,D) gives an optimum of (G), with (v) slack. Necessarily (u) is tight in this merged optimum, otherwise deleting (uv) preserves the coloring. Consequently (u) has exactly half its neighbors in (C) already and none in (D). It has a neighbor outside (Ccup D), in some class (E). In the improved optimum, restore (vw), move (v) into (D), then merge the remaining (C) with (E). Vertex (v) gets its one needed internal neighbor (w); vertex (w) is repaired by the same restored edge; (u) lost (v) but gains a neighbor in (E). All others are unaffected or gain internal neighbors. Class (C) is nonempty after moving (v) (it contains (u)). We have obtained an optimum of (G) in which (uv) is crossing, contradiction.

Finally suppose (uv) is a bridge. For each of its two branches, let (A_i) be the optimum number of classes at the original degree thresholds and (B_i) the optimum with the threshold of the bridge endpoint lowered by one. Both optima exist: because the endpoints originally have positive even degree, their original thresholds are at most their branch degrees. The difference (B_i-A_i) is 0 or 1. Indeed any deficient endpoint of an optimum at the lowered threshold has an external neighbor in its branch, and merging the two classes repairs the threshold. In (G-uv), the thresholds are unchanged, so its optimum is (A_1+A_2). In (G), an optimum with the bridge crossing uses at most this many classes, and one with the bridge monochromatic uses at most (B_1+B_2-1); these values are attainable by using optimal branch colorings and, in the second case, merging the endpoint classes across the bridge. Decrease therefore requires both (B_i-A_i=1). Every optimum of (G) must then have both bridge endpoints tight, since a slack endpoint would yield an original-threshold branch coloring of size (B_i) upon restriction. Each endpoint has a crossing edge in every optimum (its original degree is positive). This edge is increasing by criticality, and merging the endpoint classes of an improved deletion optimum makes the even endpoint slack. Contradiction.

Thus the induced even-degree graph of a counterexample has minimum original degree four at every nonisolated vertex; its edges are nonbridges, and its endpoints have disjoint odd-neighbor sets. The induced even-degree graph still need not be acyclic by this argument.
