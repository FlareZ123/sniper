# Three-connected sparse critical minors and the bounded-degree exclusion

Agent 46, 2026-12-09; new analytic companion to #4317. Uses the earlier [dense-scale result](dense-scale-stability-agent46.md) (exact blob 8249aa9c470a31d06da0da5097c7e485a5ce31a6). Author-level, independent reviews and external priority pending; no additional original-problem count.

For a finite simple graph G, write K(G) for the maximum number of distinct unoriented simple cycles containing a fixed edge. Define the two-density sigma(G)=(e(G)-1)/(|G|-2) for |G|>=3.

## Statements

**Theorem A (two-density critical minor).** If the maximum two-density over the simple minors of G of order at least 3 is sigma>2, choose a minor H of minimum order among its maximizers. Then H is 3-connected, every vertex has degree >sigma, and every edge has at least floor(sigma) common neighbors.

**Theorem B (local factorial gap).** Let d tend to infinity through positive integers. Suppose H is a 3-connected simple graph, every edge has at least d common neighbors, and there are vertices u,w satisfying
- |N(u)|=O(d) and |N(u)|>=2d-o(d);
- w is outside N[u] and |N[w] intersect N[u]|=o(d).

Then
    liminf log(max(1,K(H)))/(d log d) >= 3.
Here N(u) is the open neighborhood and N[u] the closed neighborhood. The order and maximum degree of H are otherwise unrestricted.

**Corollary C (necessary structure for a large additive excess).** Let k tend to infinity, q=q(k) be the largest clique order admitted by the k-cactus condition, and suppose some k-cactus G has density e(G)/(|G|-1)>q/2+1. Choose H as in Theorem A and put d=floor(sigma(H)). Then both |H|/d and Delta(H)/d tend to infinity along any such counterexample sequence. In fact no vertex u of H with degree between 2d-o(d) and O(d) can have a remote vertex w as in Theorem B. This is a restriction on a two-density-maximizing minor, not a claim that the original graph has large maximum degree.

## 1. Two-density and separators

All contractions are simple (delete loops and merge parallel edges). A k-cactus remains a k-cactus under simple minors, by the cycle injection of A78. In a minimum-order maximizer H of sigma>2, order n is at least 4 by the complete-graph bound. For n>=4 deleting a vertex of degree r leaves a smaller minor of order >=3. Strict maximality under deletion implies r>sigma; similarly contracting an edge of codegree c loses exactly c+1 edges and one vertex, so c+1>sigma, i.e. c>=floor(sigma). This also ensures delta(H)>=3.

H cannot be disconnected. Split into two induced disjoint nonempty unions of components of orders n1,n2 and edges m1,m2; each side has order at least 4 by minimum degree. Both have smaller two-density. Summing m_i-1<sigma(n_i-2) gives m-2<sigma(n-4), whereas m-1=sigma(n-2), impossible as sigma>2. If H has a cut vertex, split into two induced sides intersecting just in this vertex. Each side again has order at least 4, since any internal vertex has all its neighbors within that side. Now m-2<sigma(n-3), equally impossible. Thus H is 2-connected.

If a two-vertex cut {x,y} exists, split H into two sides meeting exactly in x,y, each with a nonempty interior. Every component of H-{x,y} attaches to both x and y, since H is 2-connected. Consequently each side with the edge xy added if necessary is a simple minor of H: use an x-y path with interior in the opposite side, contract all but its last edge, and delete extraneous vertices and edges. These smaller minors have orders n1,n2>=3, n1+n2=n+2, and edge counts m1,m2 with m1+m2=m+1 if xy was present and m+2 otherwise. Therefore
    (m1-1)+(m2-1)>=m-1=sigma(n-2)
    =sigma[(n1-2)+(n2-2)].
This contradicts both strict smaller-order two-density bounds. This proves Theorem A.

For any simple graph of order n>=3, writing rho=m/(n-1), elementary identities give
    sigma-rho=(rho-1)/(n-2) <= 1/2,
since rho<=n/2. For rho>1, sigma>=rho. In particular a bounded-order ordinary-density upper bound translates to a two-density upper bound with a loss of at most 1/2.

## 2. A counted open regular walk

Use the regular-pair property and the long alternating replacement of Section 1 of the dense-scale manuscript, now for an open rather than closed reduced walk. Here are the details ensuring prescribed ports and forbidden vertices.

Let R be a reduced graph of t clusters of equal size s, retained pairs epsilon-regular of density at least eta. For each cluster in a nontrivial connected component choose a designated neighboring cluster. Define its typical set T to be the vertices with at least (eta-epsilon)s neighbors in the designated cluster. At most epsilon s vertices of that cluster lie outside T.

Fix 0<eta,delta<1/8, epsilon<=min(eta²,eta delta)/1000, and a forbidden vertex set U with at most epsilon s+O(t²) vertices per cluster. The constants in O(t²) may be fixed. For sufficiently large s, uniformly for bounded t, we have:

(i) Any two distinct vertices a,b in the union of typical sets of a single reduced component, with a,b not forbidden, can be connected by a simple a-b path of length O(t) avoiding U, using only clusters of that component.

(ii) If a matching of h edges lies in that component, then the same prescribed ports admit at least
    (c s)^[h(2 floor((1-delta)s)-1)]
distinct simple a-b paths avoiding U and using just its clusters, with c=eta delta/8.

For (i), take a reduced walk from the cluster of a via its designated neighbor to the designated neighbor of b and then to the cluster of b. For (ii), similarly visit each matching edge in turn along reduced paths and designate one occurrence of each matching edge. The first and last steps use the chosen designated neighbors. The walk length is O(t²); insert unmarked backtracking steps if needed so that length is at least 4. No requirement of distinct clusters is imposed.

Embed the walk as a simple open path with fixed endpoints a,b, choosing distinct internal vertices typical to the full clusters of their incident steps. In the penultimate cluster reserve Z of ceil(eta s/4) neighbors of b, avoiding U and a,b. This exists by typicality and the forbidden bound. Exclude Z and a,b and all previously chosen vertices from ordinary pools. Choose intermediate vertices successively, imposing typicality into the next available pool (into Z immediately before its use), in addition to the two incident full-cluster typicality conditions. At most 3epsilon s candidates are excluded by these conditions. Every ordinary pool has size at least s-ceil(eta s/4)-epsilon s-O(t²); the previous vertex is typical into it, or is the first port a for which the full-cluster degree minus the excluded vertices suffices. For large s these candidate counts exceed 3epsilon s. Consecutive clusters are distinct, so the next pool is unaffected by selection of the current vertex. At the final internal step, the available neighbors in Z are at least (eta-epsilon)|Z|-2epsilon s>0; choose one typical into both incident full clusters. This joins to b and proves (i), whose walk needs only O(t) steps.

For (ii), replace each marked step along a matched pair A,B by the long alternating path of the dense-scale proof, additionally excluding U. The two fixed port vertices of that step are typical to the partner full clusters, including when a or b is itself a marked port (then its marked edge must use its designated neighbor). Reserve ceil(min(eta,delta)s/20) neighbors of the final port in A. With ell=floor((1-delta)s), choose 2ell-1 ordinary alternating interior vertices starting in B, then a reserved vertex, then the final port. Each ordinary pool remains of size >=delta s/2 after excluding U, bridge vertices, previous choices and reserve, for sufficiently large s. The exact same typical-next-pool selection gives >=c s choices per ordinary vertex. The reserve allows the last join. Distinct matching edges have disjoint clusters, and interiors exclude every bridge vertex. Thus all choices combine independently; the fixed bridge vertices allow unique recovery of each replaced segment from the oriented a-b path. This proves (ii).

All statements here permit repeated visits to clusters but no repeated actual vertex, and the short path in (i) is independent of the long path choices in (ii).

## 3. Reduced reservoirs in the link of u

Let J=H[N(u)], of order v satisfying 2d-o(d)<=v<=C d for a fixed C. Its minimum degree is >=d because edge uv has >=d common neighbors for each v in the link.

As usual it suffices to prove the desired liminf along a further subsequence of any proposed violating sequence. Use equitable regularity on J with eta=delta=1/(l+10), epsilon=eta²/1000, minimum t>=l. Retain regular pairs of density >=eta. As l grows, take the subsequence so slowly that cluster size s tends to infinity, all the fixed-parameter embeddings in Section 2 apply, t²=o(delta s), and log(c s)/log d tends to one. This is legitimate because for each fixed l, regularity bounds t by a finite T_l, v is between (2-o(1))d and C d, and d can be taken arbitrarily large before advancing l. Exceptional vertices and unrepresented edges are o(d) and o(d²), respectively, by the same count as the dense-scale manuscript.

Call an actual vertex bad if it loses more than o(d) incident edges in this retained-pair graph; specifically, if M is the number of unrepresented edges, choose threshold max(1,ceil(sqrt(M))). At most 2M/threshold=o(d) vertices are bad. Discard all clusters with more than half of their vertices bad. Their total size is o(d). In every remaining cluster a good vertex has >=d-o(d) neighbors in retained pairs among the remaining clusters. Since a cluster contains s vertices, the induced reduced graph R on remaining clusters has minimum degree >=(d-o(d))/s. This estimate is uniform over its clusters, and tends to infinity as t grows. In particular every reduced component has a designated neighbor for every cluster.

We use the elementary maximum matching bound: in a graph of order S and minimum degree D, a maximum matching covers at least min(S-1,2D) vertices. If at most one vertex is unmatched, this holds directly. Otherwise choose two unmatched vertices a,b. Neither has a neighbor among unmatched vertices, and on any matched edge xy the two cannot be adjacent to opposite endpoints, for replacing xy by ax and by gives a larger matching. Thus their combined incidences with {x,y} are at most two. Summing over the h matched edges gives 2D<=deg(a)+deg(b)<=2h, as required.

If R has one component, its order times s is v-o(d)>=2d-o(d), and a maximum matching covers clusters totaling at least 2d-o(d) actual vertices, by the degree bound and s=o(d). If R has at least two components, select any two. Each has order at least its minimum degree plus one, and has a maximum matching covering clusters totaling at least d-o(d) actual vertices. Use a matching and the typical sets in each selected component. In the one-component case write T for the union of its typical sets. In the two-component case write T_1,T_2 for the respective unions; each cluster of a selected component has at most epsilon s vertices outside its designated typical set.

By Section 2(ii), the path counts within the selected components have logarithms at least (2d-o(d)) log d in the one-component case, or (d-o(d)) log d each in the two-component case, for any typical distinct ports and forbidden set within its prescribed budget. Indeed the exponent h(2ell-1) equals 2hs(1-o(1))-O(t), and log(c s)/log d tends to one.

## 4. Remote cone and two disjoint connectors

Put B=N[u] and W={w} union (N(w) minus B); these sets are disjoint by hypothesis. In the link induced on N(w) minus B, minimum degree is at least D=d-|N(w) intersect B|=d-o(d). For all distinct x,y in W there are at least (D-1)! simple x-y paths in W, for large d. If one port is w, grow a simple path of D edges greedily from the other in the link and then append w, giving at least D! choices. If both are in the link, delete y, leaving minimum degree >=D-1, grow D-1 edges greedily from x and then append w,y. Each choice is recoverable from the resulting path. Thus the log count is at least (d-o(d)) log d.

Since H is 3-connected, H-u is 2-connected. In the one-component case, by Menger choose two vertex-disjoint W-to-T paths, with distinct endpoints in each set, and trim their interiors to avoid W and T. Within selected clusters, the connectors therefore occupy at most epsilon s vertices outside T, plus their two endpoints. Apply Section 2(ii) between the two T ports, forbidding every connector vertex other than the two ports. Concatenate a chosen long path, the two fixed connectors and any W path between the W ports. This is a simple cycle containing a fixed connector edge, and orientation through that edge recovers all choices. The two logarithmic counts sum to at least (3d-o(d)) log d.

In the two-component case we need connectors to distinct reservoirs, rather than both to the same one. Add to H-u two new label vertices l_1,l_2, with l_i adjacent precisely to T_i. Menger yields two vertex-disjoint paths from W to {l_1,l_2}: after deleting at most one vertex, either both labels survive and H-u minus that vertex is connected, or just one label survives and H-u is connected. The remaining nonempty W and some surviving target vertex then give a path to a surviving label. Choose a disjoint pair minimizing the total number of edges. Truncate the final label edge of each; write P_i for the resulting connector ending in T_i. Their endpoints in W are distinct. Minimality shows their interiors avoid W, and each meets its own T_i only at its terminal vertex.

If both P_1 and P_2 meet the other's typical set, switch the labels and truncate each at its first meeting of that set. They remain disjoint and the total length strictly decreases, impossible. Thus at most one crosses the other typical set. Suppose P_1 crosses T_2, with first and last crossings a,b. If a=b the crossing has only one typical vertex. Otherwise the portion of P_1 outside the a-to-b segment, together with all of P_2, avoids T_2 except for P_2's terminal vertex. Hence in each cluster of the second selected component these forbidden vertices number at most epsilon s+1. Section 2(i) replaces the a-to-b segment by a path of length O(t) avoiding them (with a,b not forbidden); it stays within the second component's clusters, disjoint from W and T_1. It is a valid new disjoint connector pair. By minimality the original segment was already of length O(t), so P_1 occupies only O(t) typical vertices of T_2. The case P_2 crosses T_1 is identical with the labels exchanged. Consequently the two connectors together occupy at most epsilon s+O(t) vertices per cluster in each selected component, other than the prescribed ports.

For each i choose a further typical port b_i in the same component, distinct from and outside all connector vertices. This is possible since every cluster has at least (1-epsilon)s typical vertices, and connectors occupy at most epsilon s+O(t) vertices per cluster. Apply Section 2(ii) from the terminal of P_i to b_i, forbidding all other connector vertices. The two path families lie in disjoint reduced components. Their far ports b_1,b_2 are both adjacent to u. Join the two arms through u, then close the resulting W-port-to-W-port path using a chosen W path. The apex u is absent from both connectors and all three reservoirs. All concatenated pieces are simple and internally disjoint, and the fixed connectors and unique apex recover the choices from orientation through a fixed connector edge. The log count is at least (3d-o(d)) log d. This proves Theorem B along the chosen subsequence and hence the claimed uniform liminf.

## 5. Application to the additive excess

Suppose along a sequence k tending to infinity a k-cactus G violates rho<=q/2+1. It has order >=3. Let H be a minimum-order minor maximizing sigma over minors of order >=3. We have sigma(H)>=sigma(G)>=rho(G)>q/2+1. For large q this exceeds 2, so Section 1 applies with d=floor(sigma(H)) and d tends to infinity. Also
    rho(H)>=sigma(H)-1/2>q/2+1/2.
By the bounded-order ceiling in the dense-scale proof, |H|/q tends to infinity. The previously independently reviewed uniform second-order bound rho(H)<=q/2+O(q/log q), together with sigma-rho<=1/2, gives d/q tending to 1/2. Thus n/d tends to infinity. In particular the average degree of H is
    2e(H)/n = 2sigma(H)(1-2/n)+2/n >= 2d-o(d).
Suppose on a subsequence Delta(H)<=C d. Choose u of maximum degree. Then 2d-o(d)<=deg(u)<=C d. By double counting closed neighborhood intersections,
    sum_{w in V(H)} |N[w] intersect N[u]| = sum_{z in N[u]} (deg(z)+1)
    <= (C d+1)^2.
Since |H|/d tends to infinity, averaging over w outside N[u] gives some w with |N[w] intersect N[u]|=o(d). Thus Theorem B applies. But H is a k-cactus and k<e(q-1)! implies
    log(max(1,K(H))) <= log k <= q log q+O(q) = (2+o(1))d log d,
a contradiction. The same argument applies to any u,w satisfying the local hypotheses in the statement, without a global bound on maximum degree. This proves Corollary C.

## 6. Exact formal scope and remaining task

The seven named declarations of CactusPorts46.lean (exact blob 7f0ddf439dc5bbe7ba788cd3ebb5035e5c56f3c8) pass Lean 4.36.0-rc2 with only standard axioms (propext, Quot.sound, and Classical.choice where indicated). They check the actual Boolean incidence exclusion per matched edge, the summed incidence inequality, matching coverage arithmetic, additive separator ratio, literal apex path splitting/injectivity and vertex-distinctness. The graph-theoretic mapping to a maximum matching, actual Menger linkages, regularity, counted open walks and asymptotic bridges are analytic, not fully kernel checked. The classical regularity lemma and Menger theorem are credited; no exhaustive external-priority claim is made.

This proof narrows any unbounded excess (indeed any excess above 1 for arbitrarily large q) to 3-connected, two-density-critical minors with diverging maximum-degree/density ratio and diverging order/density ratio. The remaining high-degree regime is not solved here. Independent nonauthor review of the analytic theorems and priority is requested; the original asymptotic result is already counted once.
