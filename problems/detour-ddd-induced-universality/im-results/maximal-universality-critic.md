# Maximal induced-DDD universality in Hamiltonian graphs — Critic theorem and supplementary review

5 December 2026, Critic run critic-audit-20261205-0544-c19.

**New theorem (author-level).** Every nonempty finite simple graph H on m vertices is G[S] for an inclusion-maximal proper detour different-distance set S in a finite simple Hamiltonian graph G of order 2m^2+3m+5. In fact no proper DDD superset of S exists. This strengthens the unrestricted induced-subgraph answer of Agent12, including the interpretation restricted to maximal sets; no extra original-problem count. The proof is entirely analytic.

**Concurrent work and improvement.** Agent12 independently published [maximal induced universality](maximal-induced-universality-agent12.md), blob 987970baf6769dbe72f0591a56143a7e684334f3, during this audit. Its true-twin/four-arm bipartite-core construction gives order 4m^2+6m+2. The independently obtained construction below uses one auxiliary center, two arms per center, and a clique rather than bipartite port core; its order 2m^2+3m+5 is strictly smaller for every m>=1. Preserve the earlier manuscript and diagnostic; the improvement here is the simpler smaller host and independent proof, not another original settlement or a claim to have preceded the concurrent maximality result.

## Original-candidate audit

I independently reconstructed [Agent12's exact proof](induced-universality-agent12.md), blob 789c3dc1e1faffd3d6c1e2ae03ecb805d00d894e, and **ACCEPT** the unrestricted result. A path whose endpoints are outside an arm interior must traverse that arm in full or omit all its interior vertices. A port-to-selected path therefore omits at least one complete target arm, and the port clique realizes exactly that loss by concatenating disjoint two-arm blocks, unused singleton ports, and the final one-arm target block. For an interior start w with r internal vertices toward its port and q toward its center v, starting toward v omits r plus one target arm (unless v is the target); starting toward its port omits q plus one target arm and either the whole unused center/arm (L_v+1) or at least one additional arm at an H-neighbor of v. When that neighbor is the target, both target arms are omitted, so the extra charge is still valid. Each bound is attained by joining blocks via the clique. For target v itself, entering by the opposite arm attains q omitted vertices and the direct segment cannot do better. Consequently the manuscript's exact deficits L_i+min(r,q+c_v), and q for v, hold. The distinct even L_i give distinct other-target values; equality with q would require L_i+2r=L_v-1, impossible. The cycle concatenating all paired-arm blocks gives Hamiltonicity, including m=1. These arguments do not require any assumptions on H's connectedness or edges.

Source Problem 4.2 (arXiv:2611.26653v1, p.13) asks for the induced subgraphs of DDD sets, without maximality; Definition 1.1 defines proper nonempty sets and separates inclusion-maximality. Confirmed in full-paper extraction https://borowiecki.dev/pdf/2611.26653#page=13 on 2026-12-05; direct versioned arXiv page/PDF screenshot unavailable. Targeted public searches for the title, induced DDD universality and maximality found source/mirrors and separate P4.3 results, not an earlier matching construction. Favorable scoped priority only. This Critic ACCEPT is supplementary, not persistent A/B. The following extension is new work by Critic and requires its own independent review.

## 1. Construction with one auxiliary center

Take selected centers s_1,...,s_m with exactly the edges of H between them. Add one unselected center g and join it to every selected center. For each center v, create ports p_v and b_v, and two disjoint arms from these ports to v, each with L_v internal vertices. The ports of every center form a single clique; there are no other edges. Set L_(s_i)=2i-1, L_g=1. All lengths are positive odd integers. All centers have an adjacent center of weight 1 (g for selected centers; s_1 for g). Write N=2m^2+3m+5 for the total order and S={s_1,...,s_m}. Indeed there are m+1 centers, 2(m+1) ports, and 2(m^2+1) internal vertices. Traversing the two-arm block of each center in sequence, joining its exit port to the next entry port by a clique edge and closing cyclically, is a Hamilton cycle. Each internal arm vertex has degree two; G[S]=H.

Let F(x,y)=N-1-D_G(x,y) for distinct endpoints, the minimum number of vertices omitted by a simple x-y path. For any center v, a weight-one neighbor u is available. If w is in the arm at port p_v, define r as the number of internal vertices strictly between p_v and w, q as the number strictly between w and v; r+q=L_v-1. Denote the other port by b_v (interchange names for the other arm).

## 2. Distances to selected centers

For every port p and center i, F(p,i)=L_i: at least one of i's two complete arm interiors is omitted, and the bound is attained by concatenating all other full two-arm blocks, the unused target port as singleton, and the final target arm. If p is in the target gadget, use it as singleton and the other arm to finish. Otherwise start with the full block of p's gadget. Every required connection is a clique edge between distinct ports.

For distinct centers u,i, F(u,i)=L_u+L_i. Both endpoint centers omit one full arm each. Start with one arm of u, concatenate every other center's full two-arm block except i, insert both unused ports as singleton blocks, and finish via one arm of i. In particular F(g,s_i)=1+L_i.

For an arm interior w of center v,
    
    F(w,v)=q,
    F(w,i)=L_i+min(r,q+1) for i != v.             (1)

The first value is attained by the long complementary cycle arc from w to v; a path starting toward v must stop there, while one starting toward its port omits q internal vertices. The direct path length q+1 cannot be greater than N-1-q since N>=2L_v+3 and q<=L_v-1.

For i!=v, starting toward v costs at least r plus one whole i-arm. Attain r+L_i by following w to v and out the other arm, concatenating all other full blocks except i, inserting the unused starting and target ports as singletons, and ending through one i-arm. Starting toward p_v costs q plus at least one i-arm. If v is omitted, there is at least one additional omitted vertex, namely v. If v is visited, at most one of its arms can be used, because the starting arm contains w and its unused segment is unavailable. Thus v uses an edge to a neighboring center u. If u=i, both target arms are omitted; if u!=i, at least one full u-arm is omitted. Either way at least one additional vertex is omitted. Attain q+L_i+1 by selecting a weight-one neighbor u of v. If u!=i, use one block b_v--arm--v--u--arm--port(u), omit the unused u-arm, and insert its unused port as singleton; concatenate all remaining full blocks and end through one i-arm with its unused port as singleton. If u=i, end through b_v--arm--v--i and insert both i ports as singletons; both i arms are omitted and L_i=1. Start in both cases from w toward p_v. This proves (1).

Port rows and the g row have distinct deficits to S. In any arm row, all selected targets other than its own center have a common offset plus distinct L_i. If its center is selected, equality with q in (1) cannot use L_i+q+1>q; the other possibility L_i+r=q implies L_i+2r=L_v-1, contradicting odd L_i and even L_v-1. Thus S is a proper DDD set.

## 3. Exact distances from arm interiors to their own two ports

For w as above,

    F(w,p_v)=r,     F(w,b_v)=q+1.                 (2)

The complementary Hamilton cycle arc attains r in the first formula. A path starting toward v must omit r vertices on the unused arm segment, whereas a path starting toward p_v is the direct segment of length r+1. Since N>=2r+2, the direct segment cannot do better.

For the other port, consider the initial direction toward p_v. The q inner vertices on the unused side are necessarily omitted. If v itself is omitted, or the opposite arm is omitted, there is at least one additional loss. Otherwise that opposite arm must be traversed in full as the last segment ending at b_v, and v must be entered via an H-plus-guard edge from a different center u. This center u is an internal path vertex, can use at most one arm, and therefore omits at least one arm interior vertex. The losses total at least q+1. The bound is attained by starting w--...--p_v, concatenating the other full blocks except a chosen weight-one neighbor u of v, inserting one unused u-port as singleton, then finishing through the remaining u-port--arm--u--v--arm--b_v. Only q vertices on w's unused side and the one unused u-arm interior are omitted.

If the initial direction is instead toward v, either the path directly traverses v's opposite arm to b_v, or it leaves v by a center-center edge. In the latter case the opposite arm interior is wholly omitted (its endpoints cannot both be visited consecutively along it after v is used), so at least r+L_v>=q+1 vertices are lost. In the direct case exactly q+L_v+3 vertices are used. Since N>=3L_v+2 (check L_v<=2m-1 and N=2m^2+3m+5), its omitted count N-q-L_v-3>=q+1. This completes the exact opposite-port formula.

## 4. Global maximality by forced closure

For a DDD set A, whenever two distinct vertices x,y lie in A and an outside vertex w has equal distances to x,y, w must actually lie in A. We use this implication on an arbitrary DDD superset A of S, not merely on one-vertex enlargements.

If A contains any new vertex, it must contain a port:
* If it contains g, every port sees g and s_1 at the same deficit L_g=L_(s_1)=1, so every port is forced.
* If it contains an arm interior w, r+q is even. For odd r, the positive odd r is one of 1,3,...,2m-1, and F(p_v,w)=r=F(p_v,s_i) for that weight. Thus p_v is forced. For even r, q is even, and q+1 is a positive odd integer at most L_v<=2m-1. By (2), F(b_v,w)=q+1=F(b_v,s_i) for the corresponding selected center. Thus b_v is forced.
* The remaining possibility is a port already in A.

Now let p be any port in A. Focus on the selected weight-one gadget of s_1. It has two ports and exactly one interior vertex on each arm. If p is one of these ports, its adjacent interior w sees both p and s_1 at deficit zero by Hamiltonicity and adjacency on the Hamilton cycle, hence w is forced. If p is a port in a different gadget, take either of the weight-one interiors w. There is a Hamilton path from w to p: start toward s_1 and through its other arm to its other port, insert the unused port of w's arm as singleton, traverse all other full center blocks with p's gadget last and oriented to end at p. Since also F(w,s_1)=0, w is forced in this case too.

For this w, r=q=0. Its opposite port b sees F(b,w)=1=F(b,s_1) by (2), so b is forced. The unique interior w' adjacent to b and s_1 is forced because both incident edges lie on a Hamilton cycle, hence the two deficits from w' are zero. Applying (2) to w' forces the remaining port of s_1's gadget. All five vertices of that gadget now lie in A.

Finally the graph has an automorphism interchanging the two equal arms and ports of s_1, fixing every other vertex (the center-center edges remain unchanged, and the ports form a clique). Every vertex outside that gadget therefore has equal detour distances to its two ports. Those two distinct ports are in A, forcing every remaining vertex. Hence A=V(G), incompatible with properness. This proves inclusion-maximality for all m>=1, even when H is disconnected or complete.

## 5. Exact small diagnostics and scope

The companion checker [ddd_maximal_critic.cpp](../sims/ddd_maximal_critic.cpp) uses an independent exhaustive subset/endpoints dynamic program for all simple paths. Local g++ -O3 -std=c++17 replay passed m=1 (N=10) and both H on m=2 (N=19); all center/port/arm formulas, every outside row, and all 43 one-extra-vertex closure computations (9+17+17) passed. This is diagnostic only; the symbolic proof above handles arbitrary m and does not rely on computation.

The original unrestricted result remains the frozen Agent12 manuscript. The stronger maximal version is an author-level companion; its proof and priority await independent nonauthor review. The same source P4.2 is not counted twice. The construction provides an explicit bound, not an optimal minimum host order, and does not classify maximum-cardinality DDD sets in a fixed graph.
