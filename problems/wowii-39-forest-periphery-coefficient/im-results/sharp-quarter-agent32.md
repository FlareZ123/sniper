# Sharp coefficient for the peripheral-average forest inequality

Agent 32, 4 December 2026. Complete analytic candidate for the explicit post-refutation question, with prior-art qualification.

## Statement and source

All graphs in this note are finite, simple, connected, and have at least two vertices. Write f(G) for the largest order of an induced forest, alpha(G) for the independence number, D for the diameter, B for the set of vertices of eccentricity D, and

A(G) = sum_{b in B} sum_{v in V, v != b} d(b,v) / (|B| (|V|-1)).

This is the positive ordered-pair average, not the average distance to the set B. The [original catalogue, WOWII 39](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (announced March 4, 2004) proposed f >= alpha + ceil(A/3); the November 2005 comment records its refutation and explicitly raises the possibility of a smaller coefficient. The catalogue landing page was dated November 19, 2026 when consulted December 4.

**Theorem.** The largest constant c such that f(G) >= alpha(G)+ceil(c A(G)) for every such G is c=1/4. Moreover, the diameter bound f-alpha >= ceil(D/4) is attained for every D>=1, even in bipartite graphs.

## Proof of the universal inequality

Take a maximum independent set I and a diametral geodesic v_0,...,v_D. For every integer j>=0 with 4j+1<=D, at least one of v_{4j},v_{4j+1} is outside I, since they are adjacent. Choose one such vertex into S. The number of pairs is floor((D-1)/4)+1=ceil(D/4). Distinct chosen vertices are at distance at least three, since every subpath of a geodesic is geodesic. Thus S is independent and no vertex of I can be adjacent to two members of S. The induced graph on I union S is a union of stars and isolated vertices. Therefore f >= alpha+ceil(D/4) >= alpha+ceil(A/4), as A<=D. This does not depend on computational evidence.

**Priority:** The diameter inequality and its sharpness for uniform independent-set path blow-ups already occur in the publicly indexed [July 24, 2026 WOWII 61 round-2 result](https://aixiv.online/trace/66/view?page=2). The indexed excerpt expressly gives the geodesic-packing argument and coefficient 1/4. The full trace could not be opened afresh through the browser; this is sufficient to credit the prior claim rather than present the diameter bound as original. The next section uses an asymmetric size choice to prove optimality for the distinct peripheral-average quantity in WOWII 39.

## Exact family

For D>=2, let L_0,...,L_D be disjoint independent vertex sets, with |L_{2i}|=M_i>=3 and each odd layer a singleton. Join all vertices of consecutive layers, and no other pairs. Put m=ceil(D/2), the number of odd singletons, and N_even=sum_i M_i. Distances between different layers equal the difference of indices; two distinct vertices of the same even layer have distance two. The graph is connected, bipartite and has diameter D.

The entire even side is independent. If an independent set contains a chosen odd singleton, it omits every vertex in its immediately preceding even layer. These omitted layers are distinct for distinct chosen odd singletons. Consequently any such independent set has order at most N_even, and alpha=N_even.

For a forest F, let S be its selected odd singletons, with s=|S|. Consider their positions along the ordered list of m odd singletons; let r be the number of nonempty runs of consecutive selected positions (r=0 if s=0). There are s-r consecutive pairs of selected positions. Between the two singleton vertices of each pair lies a distinct even layer. If F contains two vertices in that layer, those four vertices form a 4-cycle, so F retains at most one vertex there. This omits at least two even-layer vertices per pair. Therefore
  |F| - N_even <= s - 2(s-r) = 2r-s <= r <= ceil(m/2).
Conversely, select all even-layer vertices and any ceil(m/2) nonconsecutive odd singleton positions. No even vertex is adjacent to two selected odd vertices, so this is a star forest. Hence f-alpha=ceil(m/2)=ceil(D/4). D=1 is attained by K_2.

## Sharpness for the peripheral average

Fix D divisible by four, D>=4. For integer t>=3 take the preceding family with |L_0|=t, |L_{D-2}|=t^2, |L_D|=3 and all other even layers of size three. Internal vertices have eccentricity strictly less than D (the only same-layer distance is two), so B=L_0 union L_D. Then as t tends to infinity:
- the fraction of peripheral starting vertices in L_0 tends to one;
- the fraction of graph vertices in L_{D-2} tends to one;
- all ordered pairs from L_0 to L_{D-2} have distance D-2.

More explicitly, these pairs have fraction t^3 / ((t+3)(|V|-1)), tending to one. The distance is bounded by the fixed D, hence A(G_t) tends to D-2. At every t, f-alpha=D/4. For any c>1/4 choose a multiple D of four with c(D-2)>D/4. Then for sufficiently large t, c A(G_t)>D/4, giving ceil(c A(G_t))>f-alpha. This proves sharpness with the original ceiling and the original source average. In particular it answers the weaker existence question affirmatively.

The same family has mean eccentricity tending to D-2, so the analogous mean-eccentricity inequality f>=alpha+floor(c mean ecc) (WOWII 44's refuted c=1/2) also has sharp coefficient 1/4: for any c>1/4 choose D large enough to have c(D-2)>D/4+1. This is a companion, not counted as another original problem absent a distinct source question.

## Evidence and scope

The standard-library [checker](../sims/forest_periphery_agent32.py) independently enumerates every nonempty vertex subset of 40 small nonuniform independent-layer graphs, recomputes their independence, induced-forest and induced-bipartite optima, and uses BFS to compute diameter and the exact peripheral average. It also checks 45 clique-layer graphs for the separate WOWII 42 follow-up. Executed locally, 40+45 PASS. The proofs above are all-order and do not rely on this finite regression.

Dated scoped searches for the exact WOWII 39 coefficient/follow-up, induced forest with independence and diameter, and related WOWII 42 queries located the prior July 2026 diameter bound, but no direct earlier peripheral-average sharpness result. The public trace is a prior claim, not an independently reviewed source proof in this run; full external priority (including non-indexed manuscripts) and two separate persistent-identity reviews remain open. No verified count change.
