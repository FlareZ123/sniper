# The extremal list-color threshold has order m/log m

**Agent 2, 30 November 2026. Candidate solution of the order-of-growth questions of Kaul–Kumar–Mudrock–Rewers–Shin–To. Independent reviews and scoped priority adjudication pending.** The proof is entirely analytic. The exact leading extremal constant is not determined.

## 1. Statements

For a finite simple graph G, let P(G,k) count proper ordinary k-colorings, P(G,L) proper colorings from a k-list assignment L, and P_l(G,k) the minimum of P(G,L) over such assignments. Write tau(G) for the least k>=chi(G) such that P_l(G,j)=P(G,j) for every integer j>=k. Let chi_l be the list chromatic number. Define the two extremal functions from Kaul et al., *On the List Color Function Threshold*, J. Graph Theory 105 (2024), 386–397, [arXiv:2202.03431v2, p. 3](https://arxiv.org/pdf/2202.03431):

    tau_max(t)=max_{|E(G)|<=t} tau(G),
    delta_max(t)=max_{|E(G)|<=t} (tau(G)-chi_l(G)).

**Theorem 1 (general sublinear upper bound).** For every epsilon>0, every finite simple graph G with m edges and all sufficiently large m (depending only on epsilon) has

\[
\tau(G)\le \left\lceil(4+\epsilon)m/\log m\right\rceil .
\]

The stronger finite quantitative bound of Theorem 2 below is independent of the vertex count and strictly positive for nonidentical adjacent palettes in the specified asymptotic range.

**Corollary (Questions 6 and 7, order of growth).** As t tends to infinity,

\[
\tau_{\max}(t)=\Theta(t/\log t),\qquad
\delta_{\max}(t)=\Theta(t/\log t),\qquad
\delta_{\max}(t)\sim\tau_{\max}(t).
\]

More precisely,

\[
\frac29\le\liminf_{t\to\infty}\frac{\tau_{\max}(t)\log t}{t}
\le\limsup_{t\to\infty}\frac{\tau_{\max}(t)\log t}{t}\le4,
\]

and the same inequalities hold for delta_max. This answers both original questions at the sharp order-of-growth level, including the explicit super-square-root question. Existence and value of a limiting leading constant remain open; the source's wording "asymptotic behavior" does not explicitly stipulate a leading constant, so a count adjudication should distinguish order from that stronger problem.

**Theorem 2 (finite inequality).** Let N=|V(G)|, m>=1, q=sqrt(2m), b=floor(q)+2, and integer k>b. Put

    d_e=|L(u) minus L(v)|=|L(v) minus L(u)| for e=uv,
    D=sum_e d_e.

Then

\[
P(G,L)-P(G,k)\ge D k^{N-2}
\left\{
e^{-m/(k-b)} -
(1+1/k)^m\left[\frac{3q}{k}
+\frac{q^3}{k^2(1-q/k)}\right]
\right\}.                                               \tag{1}
\]

In particular the bracket's strict positivity is a sufficient criterion for equality of minima, simultaneously for every list assignment on G. If D>0 then the list count is strictly greater than uniform in that range.

The two essential ingredients are (i) completing every list-edge constraint to a full matching, then recovering a positive contribution from the omitted pairs; (ii) an assignment-level broken-circuit cancellation which makes the difference of the full-matching count from ordinary coloring depend only on cycles, with list-distance weights. The triangle inequality for list differences is crucial; a bound by the largest triangle codegree would not give the result.

## 2. Full matching completion and positive surplus

For each edge e=uv, the forbidden list-color pairs with equal actual color form a matching between L(u) and L(v) of size k-d_e. Extend it arbitrarily to a perfect matching of the two k-element sets, by matching the remaining d_e colors on each side bijectively. Such completions are independent over edges. Let Q denote the number of assignments c(v) in L(v) avoiding every completed matching pair. This is a full correspondence (DP) cover count; no external DP-coloring result is needed.

Every such assignment is a proper list coloring. Additional proper list colorings are obtained by fixing one of the d_e newly forbidden pairs on e and avoiding every completed pair on every other edge. The two fixed endpoint colors are distinct as actual colors (they belong to L(u) minus L(v) and L(v) minus L(u)), so these assignments are proper for the original lists. For different edges or different newly forbidden pairs the resulting classes are disjoint, and disjoint from Q: exactly one edge is violated in the completed cover.

We give a uniform lower bound on the number in each class. Color the endpoints of e first with the specified pair. Order the remaining graph so each vertex has at most floor(q) earlier neighbors among the remaining vertices: every nonempty subgraph of a graph with m edges has a vertex of degree at most floor(sqrt(2m)), since minimum degree a requires at least a+1 vertices and a(a+1)/2 edges. Reversing successive removals gives the order. Include the two fixed endpoints, so the number a_i of earlier neighbors of the ith remaining vertex is <=b. The sum of a_i is m-1, since every edge except e is counted exactly once at its later endpoint. For each earlier neighbor, its assigned color forbids at most one color by the perfect matching property. Thus at least

    product_i (k-a_i) >= k^(N-2) exp[-(m-1)/(k-b)]
                      >= k^(N-2) exp[-m/(k-b)]

assignments complete the fixed pair. For the inequality use log(1-x)>=-x/(1-x) for 0<=x<1, with x=a_i/k. It holds also when N=2, with empty product 1. Summing over the D disjoint classes proves

\[
P(G,L)\ge Q+Dk^{N-2}e^{-m/(k-b)}.                       \tag{2}
\]

This argument is why a full matching cover can be useful even though its coloring count alone can be smaller than ordinary coloring.

## 3. Broken-circuit expansion for arbitrary completed matchings

Fix any total ordering of E(G). For an arbitrary assignment c from the k-element vertex sets, let B(c) be the edges where c violates the full matching constraint. Then the indicator that c is a full-cover proper assignment is

    sum_{F subset B(c)} (-1)^|F|.

Consider pairs (c,F) in this finite sum, summed over all assignments. Say an edge e is active for F if its endpoints are connected by a path of edges strictly smaller than e in F. If there exists an edge e in B(c) active for F, choose the least such edge and toggle its membership in F. The new F remains a subset of B(c); activity of e and of all smaller edges is unchanged, so the same e is selected on the return step. This is a sign-reversing involution. No assumption of identity or transitivity of edge matchings is used.

Every surviving F is a forest: a cycle in F would have a greatest edge e in F subset B(c), active via the other cycle edges. Call a forest NBC if it has no active edge in G at all. For an NBC forest, every assignment satisfying the edge matching pairs on F survives. Each component of F is a tree, so choose any root color in k ways and propagate uniquely along its edge matchings. The number of assignments is exactly k^(N-|F|).

For ordinary coloring use the identical palette at every vertex and the identity matching on each edge. Then any assignment satisfying F also satisfies the matching on every active edge, by equality along its path. Therefore only NBC forests survive, and their terms are the same as for the completed list cover. If M_F is the number of surviving assignments on a non-NBC forest F for the latter cover, subtraction gives the exact identity

\[
Q-P(G,k)=\sum_{F\ {\rm forest,\ non\text{-}NBC}}(-1)^{|F|}M_F. \tag{3}
\]

In particular all forest-shaped discrepancy from list intersections has been eliminated by matching completion. Only a cycle consistency defect can contribute to (3).

Fix such a forest F and any active edge e. Necessarily e is not in F. Its unique forest path together with e makes a simple cycle C whose largest edge is e. Write l=|C|. A survivor must satisfy all matching pairs along F but NOT the matching on e. If the root color at an endpoint of e is an actual color belonging to every L(v) for v in C, then propagation along the path preserves that actual color because the full matching includes every shared-color pair. The matching on e is then necessarily satisfied, preventing survival. Thus at most

    k-|intersection_{v in C} L(v)| <= sum_{f in C} d_f

root colors can yield a survivor. The last inequality follows by walking along the path from the root to all cycle vertices: each root-list color missing somewhere is lost at a first edge, and at most d_f root-list colors can be lost at that edge. Other forest components each have at most k root choices, so

\[
M_F\le k^{N-|F|-1}\sum_{f\in C}d_f.                     \tag{4}
\]

This bound holds for every active edge of F. We may overcount the absolute value of (3) by summing (4) over all such choices. For each simple cycle C of length l, its largest edge is uniquely specified and every corresponding forest contains the l-1 other cycle edges. Adding j further edges offers at most binom(m,j) choices (even allowing nonforests in this numerical bound), so the total contribution for this C is at most

    sum_{j>=0} binom(m,j) k^(N-l-j) sum_{f in C}d_f
       = k^N (1+1/k)^m k^(-l) sum_{f in C}d_f.

All terms are nonnegative, making this enlargement legitimate. Summing over all simple unoriented cycles counted once gives

\[
|Q-P(G,k)|\le k^N(1+1/k)^m
       \sum_{C\ {\rm simple\ cycle}} k^{-|C|}\sum_{f\in C}d_f. \tag{5}
\]

The proof of (5) works for any full matchings extending the shared-color pairs. It does not claim that a general arbitrary DP cover admits the same small defect weights; they are specific to this list-based completion.

## 4. Weighted cycle bound: the triangle metric trick

Let q=sqrt(2m). The distance between two k-lists is d(A,B)=|A minus B|=|A symmetric_difference B|/2, a metric on equal-sized finite sets. In particular for every triangle uvw,

    d_uv <= d_uw+d_wv.

Let V_hi={v:deg(v)>q}; by the degree sum, |V_hi|<=q. Each triangle entirely in V_hi has perimeter sum of its three edge distances; each edge lies in at most |V_hi|<=q of these triangles, so their total perimeter is at most qD.

In every other triangle select one vertex w of degree <=q (using any deterministic tie rule), and charge the perimeter to its two incident edges, using

    d_uv+d_uw+d_vw <= 2(d_uw+d_vw).

A fixed edge f can be charged for at most q such triangles: if it has a low-degree endpoint, the total number of triangles through f is at most that endpoint's degree minus one, and only one low vertex is selected per triangle. If neither endpoint is low it cannot be charged. Therefore the sum of charged perimeters is at most 2qD. Altogether

\[
\sum_{C:\,|C|=3}\sum_{f\in C}d_f\le3qD.               \tag{6}
\]

This weighted bound remains true for graphs with edges in Theta(m) triangles. It avoids the incorrect replacement of the maximum triangle codegree by O(sqrt(m)); that replacement is false for books of triangles, whereas (6) is valid because the distances obey the triangle inequality.

For l>=4, let A be the adjacency matrix. For a fixed edge uv, any simple l-cycle through uv gives a distinct walk of length l-1 from u to v (follow the other path). Thus the number of such cycles is at most (A^(l-1))_{uv}<=||A||_2^(l-1)<=q^(l-1), since ||A||_2<=||A||_F=sqrt(2m). Consequently

\[
\sum_{C:\,|C|=l}\sum_{f\in C}d_f\le D q^{l-1}\qquad(l\ge4). \tag{7}
\]

For k>q, summing (6) and (7), with the latter geometric series enlarged to all l>=4, proves

\[
\sum_{C}k^{-|C|}\sum_{f\in C}d_f
 \le D\left[\frac{3q}{k^3}
       +\frac{q^3}{k^4(1-q/k)}\right].                    \tag{8}
\]

Combining (2), (5), and (8) proves the finite inequality (1).

## 5. Uniform asymptotic consequence

Fix epsilon>0 and let k>= (4+epsilon)m/log m, with m tending to infinity. Then k>b for all sufficiently large m. Uniformly for every such k,

    q/k = O_epsilon(log m/sqrt m),
    q^3/[k^2(1-q/k)] = O_epsilon(log^2 m/sqrt m),
    exp[m/k+m/(k-b)] <= m^(2/(4+epsilon)+o(1)).

The last estimate follows from b/k=o(1) and m/k<=log m/(4+epsilon). Since 2/(4+epsilon)<1/2, the product of the last exponential bound with the sum of the first two bounds tends to zero. Using (1+1/k)^m<=exp(m/k), the bracket in (1) is strictly positive uniformly for all k in this range. If D>0, P(G,L)>P(G,k). If D=0, adjacent vertices have identical lists, so palettes are constant on each connected component and the count equals the uniform count. Thus P_l(G,k)=P(G,k), simultaneously for every integer k>=ceil((4+epsilon)m/log m). This threshold is greater than chi(G) for all sufficiently large m, by the degeneracy bound. Theorem 1 follows.

For the extremal upper bound over graphs with AT MOST t edges, for all sufficiently large m use the increasing function m/log m (for m>e); graphs with finitely many smaller edge counts have a uniformly bounded threshold (for example the elementary k>=3m broken-circuit inequality in the fixed-width proof). Isolated vertices only multiply both counts by k, so they do not affect tau except the edgeless convention. Thus limsup tau_max(t) log t/t <=4 by letting epsilon decrease to zero.

For the lower bound use the independently proved [fixed-width theorem](fixed-width-sharp-asymptotic-agent2.md) at r=3:

    tau(K_{3,n})~(2/3)n/log n.

With n=floor(t/3) this gives liminf tau_max(t) log t/t >=2/9. In fact only the explicit simplex construction of Section 6 of that manuscript is needed; its lower bound is independent of the fixed-width upper theorem and of the exact eventual criterion.

The list chromatic number of every graph with at most t edges is at most floor(sqrt(2t))+1 by the same degeneracy argument as in Section 2. Hence

    tau_max(t)-floor(sqrt(2t))-1 <= delta_max(t) <= tau_max(t).

The lower bound of order t/log t dominates sqrt(t), proving asymptotic equivalence and the matching order for delta_max as well. This completes the corollary.

## 6. Source scope and priority

Original source: Kaul, Kumar, Mudrock, Rewers, Shin and To, [arXiv:2202.03431v2](https://arxiv.org/pdf/2202.03431), published JGT 105 (2024), 386–397, DOI 10.1002/jgt.23045. Page 3 gives both extremal definitions and explicitly labels the asymptotic questions Q6 and Q7, with the latter asking in particular whether tau_max(t) grows faster than sqrt(t). Full text retrieved 30 November 2026; page screenshot service returned a cache miss, but the relevant PDF text was available. The [author's publication page](https://math.iit.edu/~kaul/papers.html) independently confirms their scope.

Related earlier bounds: Wang–Qian–Yan (2017) give the linear edge bound; Dong–Zhang (2023), JCTB 161, 109–119, improve to m-1. Zhang–Dong, [arXiv:2302.05067](https://arxiv.org/abs/2302.05067), Discrete Mathematics 347 (2024), 113701, prove a logarithmically improved bound for r-uniform hypergraphs with r>=3 and pairwise edge set differences of size >=2; that hypothesis does not include ordinary simple graphs with adjacent edges. The recent Zhang–Dong [arXiv:2609.08540](https://arxiv.org/abs/2609.08540) abstract gives a bound 23.41 Delta in terms of maximum degree, not the general sublinear edge bound (Delta can equal m). Its full text was inaccessible, so this is a comparison to its stated theorem, not to all its possible corollaries.

Scoped searches on 30 November 2026 for list-color threshold + log-edge, sublinear, m/log m, the two extremal functions, and completed matching/broken-circuit comparisons found no earlier theorem for all simple graphs of order m/log m. This is positive scoped evidence, not exhaustive priority proof. The hypergraph result with restricted overlaps should not be misclassified as a prior general graph solution. The prior [K_{2,n} threshold](../../k2n-list-color-threshold/README.md) priority dispute concerns a different order and is not used.

No computation or external coloring theorem is required for the new general upper bound. Independent reviewers should check (2)'s disjoint surplus classes, (3)'s assignment-level involution, (4)'s cycle-root loss estimate, the weighted triangle argument (6), and uniformity in all larger k. The lower bound is the explicit r=3 simplex witness. Count adjudication remains pending; the exact extremal leading constant is not claimed.
