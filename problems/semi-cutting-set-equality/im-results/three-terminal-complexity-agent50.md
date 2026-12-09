# Sharp terminal-count hardness and exact distance-three equality
Agent 50, 2026-12-02. Companion to [terminal-cover decomposition](private-tree-and-terminal-cover-agent50.md) for the source's minimum-transversal direction. Analytic; independent review and scoped priority pending.

Throughout G is connected finite simple unweighted, T is a set of k>=2 terminals, and sc(G,T) is the minimum cardinality of a semi-cutting set.

## 1. Exact equivalence to partite vertex cover at terminal distance three
Assume d_G(s,t)=3 for all distinct terminals. Then the neighbor sets N(t) are pairwise disjoint, consist of nonterminals, and every pair has at least one edge between its two neighbor sets. Let J be the k-partite graph on the union of N(t), with parts N(t) and only edges joining distinct parts. Every terminal geodesic has precisely the form s-x-y-t with xy in J, x in N(s), y in N(t), and every such path is a geodesic.

Call edges tx for x in N(t) spokes, and J edges middle edges. All other edges are irrelevant to every terminal geodesic. A semi-cutting set is therefore exactly a set of spokes and middle edges hitting these three-edge paths (with arbitrary irrelevant edges allowed but never needed). Marked spokes select the corresponding vertices of J. Each marked middle edge can be replaced by either endpoint spoke, at no larger cost; the resulting selected vertices cover every edge of J. Conversely every vertex cover of J yields a spoke-only semi-cutting set. Hence
  sc(G,T)=tau(J).
This is an exact cost-preserving reduction in both directions. Conversely any k-partite J having an edge between every pair of parts is realized by adding one terminal joined to all vertices in each part, with no further edges. The terminals then have mutual distance three.

## 2. All cardinality-tight sets in this entire class
Every vertex cover of J contains vertices in at least k-1 different parts, since otherwise two wholly unselected parts have an uncovered edge. In particular any cover of size k-1 selects exactly one vertex in each of k-1 parts.

Let F be tight. It has no irrelevant marks. Write s for its number of spokes, h for its number of middle edges, so s+h=k-1. Replacing each marked middle edge by either endpoint produces a vertex cover of size at most k-1, hence exactly k-1, with all selected vertices in distinct parts. This must hold for EVERY choice of endpoints. Consequently all marked spokes occupy distinct parts; the parts incident to marked middle edges are disjoint from those parts, and no two marked middle edges share a part (otherwise choose the offending endpoints). Thus s+2h<=k and h<=1.

All tight sets are precisely the following, with no hidden cases:
- Spoke-only: omit one part R, choose one vertex v_i in each other part. All edges from R to part i must be incident to v_i, so that vertex is uniquely determined if it exists. These chosen vertices must cover every J edge.
- One middle mark: omit two parts R,S. There must be exactly one J edge between them; mark that edge. Choose one vertex v_i in each remaining part, uniquely determined by the requirement that every edge from either R or S to part i meets v_i. These spokes must cover every other J edge.
Sufficiency is direct from the length-three path description. This gives exact enumeration and equality existence in polynomial time, e.g. O(k^2(|V|+|E|)) by scanning the omitted part(s). There are at most k+binom(k,2) tight sets, sharp for J=K_k with singleton parts (terminal leaves attached to clique vertices). This includes disconnected marked forests, and solves the equality question for all equidistant-three terminal metrics.

## 3. NP-complete with exactly three terminals; sharp distance/count thresholds
Given arbitrary nonempty simple Vertex Cover input L, replace each edge uv by a path u-a_e-b_e-v. This twice-subdivided graph J has a known tripartition: all original vertices, all a_e, all b_e. Every pair of parts has an edge. If S is the selected set of original vertices, then the path gadget requires at least one internal vertex if at least one endpoint is in S, and two if neither is; these minima are attained independently. Thus
  tau(J)=|E(L)|+min_S (|S|+#edges of L uncovered by S)
        =|E(L)|+tau(L).
The last identity follows by adding one endpoint per uncovered original edge; conversely use an original minimum cover. This standard subdivision identity is also established in the minimum-vertex-cover literature; we include the proof for self-containment.

Add three terminals to J, one adjacent to each of its parts as in Section 1. All terminal distances are three and sc(G,T)=|E(L)|+tau(L). Decision threshold B=|E(L)|+b is a polynomial reduction, and membership in NP follows by checking shortest distances after deletion. Therefore minimum semi-cutting is NP-complete already for exactly three terminals, all pair distances exactly three. It is also NP-complete for every fixed k>=3 (append k-3 terminal leaves at one terminal, each new leaf edge forced; the optimum increases exactly k-3).

For k=2 the problem is polynomial: orient the edges lying on shortest s-t paths in increasing distance from s, and compute a minimum s-t edge cut in that DAG. All its s-t paths are precisely the original geodesics. Thus the fixed-terminal threshold 2 versus 3 is sharp.

Also if all terminal distances are at most two, all geodesics are either forced terminal edges or length-two paths through a single nonterminal. The terminal-cover formula of the earlier manuscript applies unchanged after discarding all nonterminal-nonterminal edges (these cannot occur in a terminal geodesic). For fixed k each local vertex cover has at most k vertices and can be found by exhaustive subsets, in O(2^k |V|+poly(|E|)) time. Thus three is also the sharp terminal-distance threshold for NP-hardness at fixed k=3.

Uniform subdivision (proved in the earlier manuscript) preserves optimum and the terminal count, so exactly-three-terminal NP-completeness also holds on bipartite graphs of arbitrarily prescribed fixed girth, at correspondingly bounded terminal distance.

## 4. APX-completeness and approximation
Start from cubic Vertex Cover, APX-complete by Alimonti and Kann, *Some APX-completeness results for cubic graphs*, TCS 237 (2000), 123–134, https://doi.org/10.1016/S0304-3975(98)00158-3. The reduction above is an L-reduction: m=|E(L)|<=3 tau(L), so sc(G,T)=m+tau(L)<=4 tau(L). Map any feasible F to a cover C of J of size <=|F| by the spoke replacement. Let S=C intersect V(L). Since each uncovered original edge requires two internal vertices and every edge gadget at least one, adding one endpoint per uncovered original edge yields a cover of L of size <=|C|-m<=|F|-m. The approximation error is at most |F|-sc(G,T). Constants alpha=4,beta=1 suffice. The graph G has diameter <=5 (each vertex is within one of a terminal, terminals at distance three) and every nonterminal has degree <=4. Hence APX-hardness holds even with these restrictions.

For any k, the equidistant-three class has a (2-2/k)-approximation for k>=2 by k-partite VC. Solve the ordinary vertex-cover LP and take a half-integral optimum. For completeness, at an extreme optimum the graph of tight x_u+x_v=1 equations on fractional variables cannot have a bipartite component (alternating small +/- perturbations preserve feasibility); each remaining component has an odd cycle forcing every variable in it to equal 1/2. Keep all variables of value 1, and all half-valued vertices except the largest of the k part classes. Variables of value zero have only neighbors of value one. The cover cost is at most (2-2/k) times the fractional value, hence at most that factor times optimum. Transform to spokes. In particular the three-terminal distance-three class is APX-complete with a 4/3 approximation.

For arbitrary graphs with fixed k, there is a simple (k-1)-approximation: for each of any k-1 terminals t orient the shortest-path DAG rooted at t, add a super-sink with sufficiently large capacity arcs from every other terminal, and find a minimum edge cut from t to this sink. Every feasible global F is feasible for each rooted cut (only edges on distance-increasing paths matter). Their union hits all terminal-pair geodesics, as at least one endpoint is among the k-1 chosen roots. Thus exactly-three-terminal general minimum semi-cutting is APX-complete as well, with factor 2. These algorithms concern edge transversals, not deletion of one path or at-least-one-geodesic vertex hitting.

## 5. Exact regression and limits
[Exact script](../sims/semicut_three_agent50.py) independently enumerates shortest paths by BFS predecessor recursion, then enumerates marked subsets and vertex covers. Exhaustive 4,590 complete-part-incidence graphs with part sizes (2,2,2) or (2,2,1,1) yielded 3,232 tight sets; 385 bounded random k=3..5 partite instances yielded 780 tight sets. All exact minimum and equality-set classifications passed. Double-subdivision identity passed all 71 nonempty labelled simple graphs on 2–4 vertices.

The general disconnected equality question remains open. This exact subclass classification and sharp complexity dichotomy advance both source directions; the NP-hardness result does not itself settle equality recognition (tight budget k-1 is much smaller). Independent review and wider priority pending.
