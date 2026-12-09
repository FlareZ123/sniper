# Exact two-color static covers and sharp fixed-palette deficit order

Director, 2026-12-04. Author-level partial theorem for the Bonamy–Meeks interactive sum choice conjecture ([arXiv:1703.05380v3](https://arxiv.org/abs/1703.05380), Discrete Applied Mathematics 292 (2021), 72–84). Credits the [weighted-cover reduction](weighted-cover-agent48.md), [static asymptotic barrier](static-cover-asymptotic-director.md), [random-priority bound](priority-cover-director.md), and Agent55's concurrent [eight-row completion](eight-row-strictness-agent55.md). This solves the auxiliary static two-color optimization for every row count, including all extremizers, and closes the fixed-t deficit exponent gap. The original interactive conjecture remains open. Independent review and wider priority pending.

## 1. Statements

For positive integers p,t let K_(p,t) be the least K such that for any p palettes of exactly t distinct colors and any nonnegative weights of total W on their union, there is a hitting set C with

    |C| w(C) <= K W/t.

Repeated palettes are allowed; W=0 is trivial. As in the weighted-cover reduction, ISC(K_(p,q)) <= q+pt+floor(q K_(p,t)/t). The result is about the optimal static product, not an interactive lower bound.

**Theorem A (exact all-p two-color constant).** For every p>=1,

    K_(p,2) = max_{r>=2, binom(r,2)<=p} 2(1-1/r)(p-binom(r-1,2)).

Put P_r=(r-1)(2r^2+r-2)/2 for r>=2 and P_1=0. A maximizing r satisfies P_(r-1)<=p<=P_r (either at a tie). Thus K_(p,2)=p for 1<=p<=4, 4(p-1)/3 for 4<=p<=19, 3(p-3)/2 for 19<=p<=51, and so on. In particular K_(9,2)=32/3; K_(p,2)=2p-3p^(2/3)+O(p^(1/3)) as p tends to infinity.

For W>0, all extremizers are as follows (up to relabeling and zero-weight unused colors). For a maximizing r=2, the palettes are disjoint pairs, with equal weights within each pair (different pairs may have different weights). For a maximizing r>=3, the palettes are all edges of one K_r and p-binom(r,2) disjoint pairs on new colors; all r clique weights are equal and positive and all remaining weights are zero. No duplicate palettes occur at equality.

**Theorem B (sharp fixed-t deficit exponent).** For every fixed integer t>=2,

    K_(p,t) = tp - Theta_t(p^(t/(t+1))).

More explicitly, with alpha=t/(t+1), the deficit satisfies

    c_t <= liminf (tp-K_(p,t))/p^alpha
        <= limsup (tp-K_(p,t))/p^alpha <= C_t,

where c_t=(t+1)((t-1)/t)^((t-1)/(t+1)) and
C_t=(t+1)[t(t-1)^t/t!]^(1/(t+1)).
For t=2 Theorem A improves c_2 to C_2=3. The lower bound construction in the earlier static asymptotic barrier already supplies the upper order of this deficit; the new upper estimate for K supplies the matching lower order. No claim that these constants coincide for t>=3.

A finite explicit upper bound useful independently of asymptotics is the following. For r>=2 put

    E_t(r)=max_{1<=k<r} (r-k)k^(t-1),
    d_t(r)=0                          if r<=t,
    d_t(r)=ceil(1+(1-t/(r-1))E_t(r))  if r>=t+1.

Then

    K_(p,t) <= max_{r>=2, E_t(r)<=p} t(1-1/r)(p-d_t(r)).

For a feasible r realized by a hypergraph, d_t(r)<=p. Unattainable r with negative p-d_t(r) cannot increase the maximum. Use the minimum of this bound and the previously established B(p,t); the new bound is intended particularly for fixed t and large p.

## 2. Two-color proof and equality

View the distinct two-element palettes as the edges of a finite simple graph G on the colors appearing in a palette. Write m<=p for its number of edges, n for its number of vertices, h for its number of connected components, r=chi(G)>=2, and beta=m-n+h for its cycle rank.

Claim beta>=binom(r-1,2). For r=2 this is nonnegativity (each component has a spanning tree). For r>=3 choose a vertex-minimal induced subgraph F with chi(F)=r. It is connected, has at least r vertices, and every vertex has degree at least r-1: otherwise an (r-1)-coloring after deleting that vertex extends. Consequently beta(F)=e(F)-v(F)+1 >= (r-3)v(F)/2+1 >= binom(r-1,2). Cycle rank is monotone under subgraphs, as one can add isolated vertices and then edges, each edge changing cycle rank by zero or one. This proves the claim. The same degree bound also gives m>=binom(r,2).

Fix a proper r-coloring of G. Choose one of its r color classes uniformly; its complement is a vertex cover D. Delete redundant vertices until a minimal cover C contained in D remains. A minimal cover omits at least one vertex in every nonempty connected component (otherwise one vertex could be removed). Hence always |C|<=n-h=m-beta<=p-binom(r-1,2)=M. Also Pr(v in C)<=Pr(v in D)=1-1/r. Thus

    E[|C|w(C)] <= M E[w(C)] <= M(1-1/r)W.

At least one cover achieves the upper bound. Maximize over r to obtain the asserted universal inequality.

For sharpness take all binom(r,2) edges of a clique on r colors, plus p-binom(r,2) disjoint edges on new colors. Give the clique equal weights and the disjoint edges zero weight. Every cover contains at least r-1 clique colors and one color per disjoint edge, so |C|>=M and w(C)>=(1-1/r)W, simultaneously attained. This is valid also for r=2. Thus the maximum formula is exact.

For necessity at equality with W>0, choose the actual r=chi(G). Every cover has strictly positive product, since the extremal minimum equals K_(p,2)W/2>0. All inequalities in the expectation chain must be equalities for every proper r-coloring: in particular m=p, beta=binom(r-1,2), and each of the r selected-class outcomes must have |C|=M=n-h. If some proper r-coloring has two vertices in one component in the same class, choosing that class forces |C|<=n-h-1, strictly improving the expectation because w(C)>0. Thus no such coloring exists. Each component has at most r vertices, by pigeonhole. A noncomplete component with at most r vertices admits a proper coloring putting any chosen nonadjacent pair in one class and all remaining vertices in distinct classes, extended to all other components by their r-colorings. This is forbidden. Therefore all components are cliques; one is K_r. Their cycle ranks add, so for r>=3 all other components must be K_2, since the one K_r already uses the whole cycle rank. For r=2 they are all K_2. On these graphs every minimal cover has size M. Its minimum weight is the sum of clique weight minus maximum clique-vertex weight in each component. For r>=3 the coefficient 1/2 on all disjoint-pair weights is strictly below 1-1/r, so equality requires those weights to vanish and equal clique weights. For r=2 equality requires equality of the two weights in each pair. The stated families attain equality. This proves the full characterization.

The difference between consecutive affine expressions at r+1 and r is 2(p-P_r)/(r(r+1)); P_r is strictly increasing, and P_r>=binom(r+1,2), so the crossover is feasible. Finally P_r=r^3+O(r^2), giving any maximizing r=p^(1/3)+O(1). Substitution into the exact deficit

    2p/r+(r-1)^2(r-2)/r

gives 3p^(2/3)+O(p^(1/3)).

## 3. Hypergraph proof of the finite upper bound

Regard the distinct t-element palettes as the edges of a t-uniform hypergraph H with at most p edges. Here chromatic number means *weak* chromatic number: no edge is monochromatic. Let r=chi(H), and choose a vertex-minimal induced subhypergraph F of chromatic number r. Write e,n for its edge and vertex counts.

First e>=E_t(r). For any k<r, independently give each vertex of F a uniformly random one of k colors. The expected number of monochromatic edges is e/k^(t-1). There is an outcome with at most floor(e/k^(t-1)) monochromatic edges. Delete one vertex of every such edge (possibly selecting the same vertex repeatedly), keeping the remaining k-coloring, and give the deleted vertices distinct entirely new colors. Since t>=2, no edge can now be monochromatic: every edge involving a newly colored vertex contains another vertex of a different color. Thus r<=k+floor(e/k^(t-1)), which rearranges to e>=(r-k)k^(t-1). Maximize over k.

Second n(r-1)<=te. For any v of F, color F-v with r-1 colors by minimality. If some color could be assigned to v without creating a monochromatic edge, this would contradict chi(F)=r. Hence for each of the r-1 colors there must be a distinct edge through v with all other t-1 vertices in that color; these edges are distinct since t>=2. Thus every v has degree at least r-1 and double counting incidences proves the inequality.

Now fix a proper weak r-coloring of H. Every edge intersects the complement D of any chosen class. Its restriction to F uses all r colors (otherwise F would be (r-1)-colorable), so D contains at most n-1 vertices from F. Include all these vertices, hitting every edge in F, and select at most one vertex of D for each of the at most p-e other edges. Alternatively select one from every edge. Taking the smaller construction gives a cover C contained in D of size at most min(p,p-e+n-1). For r>=t+1,

    e-n+1 >= (1-t/(r-1))e+1 >= (1-t/(r-1))E_t(r)+1,

so integer size |C|<=p-d_t(r). For r<=t use |C|<=p. Choose the excluded class uniformly; for every color Pr(v in C)<=1-1/r. The same expectation argument as above yields K <= t(1-1/r)(p-d_t(r)). This is valid for each actual H; r must satisfy E_t(r)<=p, proving the finite bound. All arguments work with repeated palettes since they only increase p.

## 4. Sharp fixed-t exponent and explicit constants

Fix t. Maximizing (r-k)k^(t-1) over real k gives the maximum at k=(t-1)r/t; rounding to a nearest admissible integer changes the leading asymptotic by o(r^t). Therefore E_t(r)=a_t r^t(1+o(1)) with a_t=(t-1)^(t-1)/t^t. From the finite bound,

    tp-K_(p,t) >= min_{feasible r} t[p/r+(1-1/r)d_t(r)].

Bounded r gives a deficit of order p, larger than p^alpha. For r tending to infinity, (1-1/r)d_t(r) >= (a_t-o(1))r^t. For any epsilon in (0,a_t), choose R large enough for the lower bound (a_t-epsilon)r^t at r>=R; r<R gives at least tp/R. Minimizing p/x+(a_t-epsilon)x^t over positive real x yields (t+1)(a_t-epsilon)^(1/(t+1))t^(-t/(t+1))p^alpha, by differentiation. Multiplying by t and sending epsilon to zero proves the lower limit c_t.

For the other direction use the earlier complete t-uniform core construction: all binom(v,t) palettes on v colors, equal weight on these v colors, and p-binom(v,t) disjoint t-palettes on zero-weight new colors. Every hitting set has at least v-t+1 core colors and at least one per extra palette. This realizes

    K_(p,t) >= t(1-(t-1)/v)(p-binom(v,t)+v-t+1).

Choose v nearest to [(t-1)(t-1)! p]^(1/(t+1)); for large p it is >=t and binom(v,t)<=p. Expanding, the deficit is at most t[(t-1)p/v+v^t/t!]+o(p^alpha). The chosen v minimizes the leading expression, yielding C_t. This proves the sharp order for all fixed t. It does not evaluate K_p=max_t K_(p,t), which grows like p log p as shown in the earlier static barrier, nor does it bound the interactive game from below.

## 5. Research implications and status

The earlier two-palette exact interval through p=10 is now replaced by an exact all-order formula and equality characterization, with the triangle-plus-disjoint-pairs regime extending through p=19. For the nine-row project it pins K_(9,2)=32/3, a lower bound for the unrestricted K_9, and supplies a theoretical pruning tool for two-element support families. It does not assert unrestricted K_9=32/3, and t=2 by itself is not enough for the near-balanced interactive regime. The fixed-t asymptotic upper and exact exponent establish that static covers can save order p^(t/(t+1)) from tp but no more in order for fixed t; they are complementary to the earlier large-t harmonic asymptotic and adaptive repair. The key new method is weak-coloring critical-core size savings, not another bounded enumeration.

A scoped web search on 2026-12-04 for weighted two-palette vertex covers, chromatic/cyclomatic inequalities and interactive sum choice retrieved the Bonamy–Meeks original ([university repository](https://eprints.gla.ac.uk/227824/)) and related slow-coloring work, not an exact formula for this static product. The graph coloring and minimum-degree facts used above are elementary; novelty of this particular extremal product and the fixed-t deficit order has not been exhaustively certified. No independent review, Lean check, or new original-problem count is claimed.
