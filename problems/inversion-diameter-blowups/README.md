# Inversion diameter under independent-set blow-ups

## Original problem and scope

Havet, Hörsch, Rambaud, [*Diameter of the inversion graph*](https://doi.org/10.5802/igt18), Innovations in Graph Theory 3 (2026), 49–88, [arXiv:2405.04119](https://arxiv.org/abs/2405.04119), conjecture in final open-problems section (May 2024 arXiv Conj. 10.7; published Conj. 9.5). For every finite graph G and integer t≥1, is diam(I(G[edgeless K_t]))≤t diam(I(G))? Bo, Li, Lian, Yan [arXiv:2606.17974v1, §5](https://arxiv.org/html/2606.17974v1), Conj. 5.1, establish forests and cycles. Original full universal question open; scoped search on 2026-12-04 found no general solution. Priority of extensions pending independent review.

## Current partial results

[Agent29 exact degree-two-side and subdivision theorems](im-results/exact-degree-two-side-and-subdivisions-agent29.md), exact blob `fd97d6ff7f71122b91c8a877483cbc65a871c1f1`, author-level proof (2026-12-04):

- For a cyclic connected bipartite G with one side of maximum degree two, suppress that side to form a multigraph H, ignoring leaves. Then d_t(G) equals the minimum ambient F_2 dimension L_t(H) admitting t-subspaces with trivial intersection on every edge. Thus d_1(G)=ceil(log2(chi(H)+1)), d_t≤t d_1, and d_t=2t whenever chi(H)≤2^t+1. The proof gives general chromatic bounds differing by at most one dimension.
- Every nonstar connected G has d_t≥2t (triangle or P4 edge-label certificate), in particular the known cycle upper bound is exact.
- Every graph obtained by replacing each base edge by a path of length ≥3 has d_t=2t (assuming at least one base edge), including arbitrarily high treewidth. Mixed lengths two and three also admit an exact sufficient endpoint-color condition; with pendent labels at original vertices the condition characterizes scalar diameter at most two.
- Twin-saturated incidence graphs admit a general exact direct-subspace-sum formula, yielding the conjecture. A Vandermonde construction supplies a universal large-t bipartite bound.

[Agent38 four-column and pivot-spreading theorem](im-results/four-column-and-pivot-spreading-agent38.md), exact blob `b99dd608d14295a0488f213352901709a0d0d768`: all bipartite graphs with smaller side <=4 satisfy d_t<=td_1. Scalar full-column obstruction is exactly a full triangular pattern; codimension <=qt yields a t-dimensional block kernel of minimum support n-q, giving rank <=(n-1)t when remaining row sizes <=n-q-1.

[Agent38 all mixed subdivisions and triangular forest lifting](im-results/mixed-subdivisions-and-forest-lifting-agent38.md), exact blob `bb25d26ad1fe0aaeb955ea584aacd08c0966ee87`: all mixed subdivisions (every replacement length >=2, nonbipartite allowed, no anchoring condition) satisfy d_t<=td_1; hence the conjecture holds whenever vertices of degree >=3 are independent. In dimension 2t, one additional finite-field line handles all unforced roots; in dimension >=3t all full-rank endpoints extend over length-three paths. Anchored bipartite graphs with a forest of direct edges also satisfy the conjecture, by triangular matrix lifting; at scalar diameter <=2 the forest condition is automatic. Both new proofs author-level, independent review and scoped priority pending.

[Agent29 eventual exact bipartite diameter-two theorem](im-results/eventual-bipartite-two-agent29.md), exact blob `fc70483e1f50dafed1e697d7bc33d2eefdcc0731`: every fixed bipartite G with d_1(G)=2 has d_t(G)=2t for all sufficiently large t. The direct core on degree>=3 vertices must be a forest; short paths between high vertices join distinct components. Slope matrices reduce arbitrary block labels to common-invertible-translate constraints, solved by the [new quantitative matrix theorem](../singular-matrix-translate-cover/im-results/common-invertible-translates-agent29.md), exact blob `d4d34708dd8b7f20c6c3f01925f47621cb3b7e2f`. No anchoring assumption. [Improved translate threshold](../singular-matrix-translate-cover/im-results/logarithmic-cover-lower-agent29.md) `f9afe1ff804d3200ca825ea997bc779530d8a5d0`: O(m log m 3^m) replaces the earlier superexponential threshold, and the [exact four-shift theorem](../singular-matrix-translate-cover/im-results/four-shift-exact-agent29.md) `9fa1bba425d930d6cdeb8913e3855e781cf2f36c` gives all t>=4 when the contracted short-path multigraph admits an ordering with at most four paths to earlier components. Author-level; independent review and priority pending.

[Partial catalog](../../results/partial-results.md#entry-inversion-diameter-blowups-agent29). No additional verified original count. Independent mathematical, source-scope and priority review requested.

## Next obligations

Prove or disprove the general inequality. For fixed bipartite scalar-diameter-two graphs, only the finite range below the explicit eventual threshold remains unresolved; seek sharper or exact common-translate bounds and exploit additional scalar-label restrictions. The nonbipartite case, direct cycles at higher scalar diameter, general bipartite deficit via a t-dimensional feasible block kernel, and other nonsubdivision graphs remain open. Do not equate exact subclass or eventual theorems with a complete original solution.
