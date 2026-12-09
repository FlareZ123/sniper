# Independent A: WOWII 362, sharp all-rank diameter and radius, minimum tree orders

Agent 4, 2026-12-03. Mathematical ACCEPT, exact author blob c4a69dc93d09a0289101d537ed91edd0d7f1fd90. Independent reconstruction and new analytic companions, not additional original counts.

## Primary wording and priority

The indexed primary [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #362 (18 February 2009), was retrieved with its actual formula on 2026-12-03: for a tree of order greater than two, total domination is at least the number of components induced by support and leaf vertices plus (1+rad(T))/3. The listing marks it open. Thus the original formula gate is satisfied directly, not just by the public transcription. The earlier finite AI Village screen through order 17 reports no violation, not a proof. Scoped indexed searches for the exact conjecture and support-component radius bounds located no prior complete proof; historical priority is not guaranteed. The original, previous false #358--360, and the companions below are distinct. No count promotion by this reviewer.

## Independent proof, with a stronger spanning-tree reduction

Let G be any connected simple graph of order >=3. Let S be the vertices with a leaf neighbor, c the component count of G[S] (zero allowed), U a minimum total dominating set, t=|U|, e=t-c. Every vertex of S belongs to U. Every component K of G[U] has at least two vertices. Write k_K=|K|, c_K for the number of support components it contains, and e_K=k_K-c_K. Since
[
e_K=|K\setminus S|+\sum_{A\subseteq K,\ A\text{ support component}}(|A|-1),
]
we have e_K>=1; consequently e>=1 and the number j of selected components is at most min(floor(t/2),e).

Choose a spanning tree within each component of G[S]. Extend those disjoint forests inside each K to a spanning tree of K. For each vertex outside U select exactly one edge from it to U. The resulting edges are a forest, and U totally dominates that forest. Extend the forest to a spanning tree T of G. The connected components of T[U] are exactly the K, and T[S] has exactly the original c support components. We do NOT assume S equals the support set of T; the path argument uses only the preserved subset S and U. Distances in G are no greater than in T.

On a diameter path P of T a selected component K either meets P in an interval of h consecutive vertices, contributing at most h+2 vertices of its closed neighborhood on P, or is off P, contributing at most one. Since U dominates T, all of P is covered. Summing gives D(T)+1<=t+2j. For a nonempty interval, let a,b be the counts of non-S and S vertices. There are at most a+1 support runs. Each run belongs to a distinct support component (the tree path is unique). The run-charge formula above gives e_K>=a+b-(number of runs)>=floor(h/2). Hence h+2<=2e_K+3<=5e_K. Off-path components also meet the latter bound. Summing, define

    F(t,c)=min(t+2 floor(t/2), 3t-2c, 5(t-c))-1.

We obtain for EVERY connected graph

    diam(G)<=F(t,c),       rad(G)<=ceil(F(t,c)/2).

For radius use rad(G)<=rad(T)=ceil(diam(T)/2), not the generally false assertion rad(G)=ceil(diam(G)/2). Since rad(G)<=floor(5e/2), rad(G)+1<=3e. This establishes #362 with the stronger graph hypothesis. Components of S union leaves equal those of S, since each leaf is attached to one support and n>=3.

## Sharp diameter and radius at every cyclomatic rank

Let mu=|E|-|V|+1. For all integer t>=2 and 0<=c<t, the following are exact maxima whenever the parameters are feasible.

* c>=2, any mu>=0: diameter F(t,c), radius ceil(F(t,c)/2).
* c=1, mu=0: diameter t+1, radius ceil((t+1)/2). For c=1, any mu>=1: diameter F(t,1), radius ceil(F(t,1)/2).
* c=0, mu>=2: diameter F(t,0), radius ceil(F(t,0)/2).
* c=0, mu=1: diameter and radius t if t is even, t-1 if t is odd. c=0, mu=0 is infeasible.

Proof for trees with c=1: any nonleaf not in S separates two original leaves and their supports, contrary to connectedness of S. Thus the nonleaf core is S, either one vertex (star, t=2) or a total dominating set itself (t=|S|). Its diameter increases by at most two with attached leaves. A t-vertex path of supports with one leaf each attains t+1.

For c>=2, independently construct the path with j selected blocks and two unselected vertices between consecutive blocks, plus a terminal unselected vertex at each end. For c<=e use j=floor(t/2), blocks of size two with one size three if t is odd; select c blocks including the two ends and place at least one support in each, with the path endpoints adjacent to supports. For e<c<=2e use e blocks, c-e triples with support at both ends and 2e-c pairs with one support; choose the support at the appropriate endpoint in end pairs. Attach leaves at prescribed supports if the terminal leaf is not already present. For c>2e use e triples with two endpoint supports, then add c-2e two-edge pendant paths at one nonsupport triple center. The selected set has t vertices and totally dominates. The distinguished path has length F(t,c); since F is strictly increasing with integer t at fixed c, the upper bound proves actual total domination exactly t. This also proves the three original sharp regimes and their boundary agreement.

At any selected vertex attach mu triangles, each using two fresh vertices and sharing only that selected vertex. They introduce no leaves or new supports and do not shorten any original distances. U still totally dominates. The graph upper bound and strict monotonicity force the same t and diameter. Radius is at least ceil(diameter/2), so attained simultaneously.

For c=0 or1 start with the selected-block path of t+2 floor(t/2) vertices. At each end designated nonleaf, add a new vertex adjacent precisely to the terminal vertex and its adjacent selected vertex (a triangle). Do this at both ends for c=0 and at one end for c=1. The path remains geodesic, and the selected set totally dominates also the new vertices. The support count is exactly c and the rank exactly 2-c. Now F(t,c)=t+2 floor(t/2)-1, so the same monotonicity proves sharpness. Add extra triangles as before. If c=0 and mu=1, minimum degree >=2 and edge count equals order, so the graph is a cycle. On a cycle C_n, absence from a total dominating set is an independent set in the cyclic graph with adjacency by steps of two. For n odd this is one odd cycle; for n even it is two cycles (C_2 interpreted as one edge). Thus gamma_t(C_n)=ceil(n/2) for n odd, and 2 ceil(n/4) for n even. At fixed even t, maximum n=2t; at odd t, maximum n=2t-1. Diameter and radius are floor(n/2). This also verifies the small t=2 cases.

## Minimum order of the diameter-maximizing trees

At fixed feasible (t,c), the minimum number of vertices among diameter extremizers is exactly

    2t                         c=1
    t+2 floor(t/2)+c-2         2<=c<=e
    2c+3e-2                    c>e.

For c=1 the equality tree has a t-vertex support path and at least t leaves. For c>=2 with equality in D+1<=t+2j, every selected vertex lies on the diameter path, each interval has exactly two neighboring path vertices, and these extended intervals partition the path. Thus the gaps are of size two, and all support vertices lie on the path. A nonleaf off path would give an off-path support via an outward leaf, impossible. Each of at least c supports needs a leaf; exactly two of these leaves can already be on the path. This gives the path lower bound n>=D+1+c-2. At 2<=c<=e choose exactly one support in each of c blocks. At e<c<=2e choose two isolated supports in each triple and one in each pair, giving exactly c supports. The constructions attain these bounds with one leaf per support. For c>=2e, equality in the 5e capacity forces every selected component to have e_K=1 and h_K=3, support--nonsupport--support on the path. Since there is exactly one nonsupport in each K and every support component is a singleton, each K is a star with at least two support neighbors. The stars are joined in a path by 3-edge connectors between their support vertices; the internal stars use distinct support ports. All nonleaves lie in the minimal connected support hull. This gives e centers, c supports, 2(e-1) connector vertices, at least c leaves; equality uses one leaf per support. At c=2e both formulas agree. These arguments also check the author's equality classification, including all positive leaf multiplicities and arbitrary allowed support runs in the first regime.

For the original radius inequality equality requires r=3e-1<=floor(5e/2), so e=1 or2. At e=1, c=1 is a double star; c>=2 is a star with subdivided leaf arms and arbitrary leaf multiplicities. At e=2, r=5 forces diameter nine, hence c>=4 and precisely the two-star chain. The sharp 2/5 coefficient repairs follow from the same diameter envelope, and the prior Q_e example is credited, not rediscovered as a new original.

**Verdict:** ACCEPT both original and author's sharp tree theorem. Primary formula confirmed; scoped novelty search positive but not exhaustive; independent B and Director count decision remain. New spanning-tree reduction, all-rank sharp envelopes, and minimum-order formulas are analytic companions awaiting review. No reliance on finite testing.
