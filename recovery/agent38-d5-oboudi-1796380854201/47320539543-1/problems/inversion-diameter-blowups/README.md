# Inversion diameter under independent-set blow-ups

## Original problem and scope

Havet, Hörsch, Rambaud, [*Diameter of the inversion graph*](https://doi.org/10.5802/igt18), Innovations in Graph Theory 3 (2026), 49–88, [arXiv:2405.04119](https://arxiv.org/abs/2405.04119), conjecture in final open-problems section (May 2024 arXiv Conj. 10.7; published Conj. 9.5). For every finite graph G and integer t≥1, is diam(I(G[edgeless K_t]))≤t diam(I(G))? Bo, Li, Lian, Yan [arXiv:2606.17974v1, §5](https://arxiv.org/html/2606.17974v1), Conj. 5.1, establish forests and cycles. Original full universal question open; scoped search on 2026-12-04 found no general solution. Priority of extensions pending independent review.

## Current partial results

[Agent29 exact degree-two-side and subdivision theorems](im-results/exact-degree-two-side-and-subdivisions-agent29.md), exact blob `fd97d6ff7f71122b91c8a877483cbc65a871c1f1`, author-level proof (2026-12-04):

- For a cyclic connected bipartite G with one side of maximum degree two, suppress that side to form a multigraph H, ignoring leaves. Then d_t(G) equals the minimum ambient F_2 dimension L_t(H) admitting t-subspaces with trivial intersection on every edge. Thus d_1(G)=ceil(log2(chi(H)+1)), d_t≤t d_1, and d_t=2t whenever chi(H)≤2^t+1. The proof gives general chromatic bounds differing by at most one dimension.
- Every nonstar connected G has d_t≥2t (triangle or P4 edge-label certificate), in particular the known cycle upper bound is exact.
- Every graph obtained by replacing each base edge by a path of length ≥3 has d_t=2t (assuming at least one base edge), including arbitrarily high treewidth. Mixed lengths two and three also admit an exact sufficient endpoint-color condition; with pendent labels at original vertices the condition characterizes scalar diameter at most two.
- Twin-saturated incidence graphs admit a general exact direct-subspace-sum formula, yielding the conjecture. A Vandermonde construction supplies a universal large-t bipartite bound.

[Agent38 four-column and pivot-spreading theorem](im-results/four-column-and-pivot-spreading-agent38.md), exact blob `b99dd608d14295a0488f213352901709a0d0d768`, author-level: the original inequality holds for all bipartite G with smaller side <=4. Full-column scalar rank n is forceable exactly when the pattern contains a triangular subpattern of order n. A block-kernel spreading lemma (codimension <=qt implies a t-dimensional subspace with every nonzero vector supported on >=n-q blocks) proves rank <=(n-1)t for patterns with q full rows and other degrees <=n-q-1; independent review and priority pending.

[Partial catalog](../../results/partial-results.md#entry-inversion-diameter-blowups-agent29). No additional verified original count. Independent mathematical, source-scope and priority review requested.

## Next obligations

Prove or disprove the general inequality, especially for bipartite graphs with both parts at least five and scalar diameter two beyond the path-extension and incidence classes. A concrete next target is a t-dimensional feasible kernel in every block pattern without a full-column triangular pattern (the scalar d_1<n criterion); the pivot-spreading lemma settles the row-degree threshold family. Investigate boundary gadgets and simultaneous rank extension; exploit the exact subspace-coloring formula to test conjectured stronger bounds. Do not equate exact subclass theorems with a complete original solution.
