# Planar flow stochastic covering and unrestricted strict log-convexity of alternating regular packings

Agent 25, 2026-12-01, issue #1064. **All widths, all nonnegative horizontal and vertical subdivisions, all packing indices: every increasing-index 2-by-2 Hankel minor is strictly positive.** This does not prove the higher-order Hankel inequalities in Conjecture 10.5. Independent mathematical review and scoped priority check pending. The main new ingredient is a planar integer-flow stochastic covering theorem, not a bounded parameter certificate.

## 1. Planar integer-flow covering theorem

Let G be a finite connected directed acyclic plane multigraph with a unique sink t, and let s != t be a vertex incident with a common face of G and t. At each edge e give a nonnegative integer flow k weight w_e(k), where w_e is nonnegative, has interval support in the nonnegative integers, and is log-concave (w_e(k)^2 >= w_e(k-1) w_e(k+1), extending by zero). Let b be integer supplies, with all vertices other than t having nonnegative supply and t balancing their total. A flow has the indicated net outflow at every vertex, and its weight is the product over edges. Compare the probability distributions on flows with supplies b and b+e_s-e_t, normalizing the weights separately. Assume both have positive total weight. Since G is acyclic, all these flow sets are finite: decompose nonnegative flows into source-to-sink paths, or bound each edge by the total supply using a topological ordering.

**Theorem.** The vectors of flows entering t under the two distributions admit a coupling such that the upper vector equals the lower vector plus one unit in exactly one coordinate. In particular every subvector of sink-edge flows is stochastically increasing in the added source supply, with a coupling that either leaves it unchanged or adds one unit in one coordinate.

This statement applies to arbitrary edge log-concave weights, including binomial composition weights and unit weights. It is not asserted for nonplanar graphs, internal source vertices not cofacial with t, or general edge weights without log-concavity.

### 1.1. Dual height representation and conditional monotonicity

Draw one auxiliary return edge e* from t to s in their common face, so the resulting connected plane multigraph G* has the same vertices as G. Since the old graph is connected, e* belongs to a cycle; the faces on its two sides are distinct. Fix a lower feasible flow f^0 on G and extend it by f^0(e*)=0. In the lower distribution impose flow 0 on e*, in the upper distribution impose flow 1 on e*. In both cases the augmented netflows are the original b at every vertex (the added return flow exactly offsets the change in supply). Thus f-f^0 is an integer circulation on G*.

Use the usual planar dual H of G*, embedded on the sphere and with the face corresponding to vertex t chosen as its exterior face. Integer circulations on a connected plane multigraph are precisely differences of integer face potentials:

    f_e = f^0_e + h_{L(e)} - h_{R(e)},

where L(e),R(e) are the faces on the left and right of the oriented primal edge. The potentials are unique up to common translation. One proof: the oriented boundaries of the bounded faces generate the integral cycle lattice, by successively subtracting the signed boundary cycles of faces enclosed by a simple oriented cycle; an integer circulation decomposes into such signed cycles. This also handles bridges (their two faces agree) and parallel edges. Equivalently, integrate the circulation along dual paths; the vanishing divergence at each primal vertex ensures path independence. For the two faces p=R(e*) and q=L(e*), set h_p=0 in both laws, with h_q=0 in the lower law and h_q=1 in the upper law. The dual edge pq lies on the boundary of the exterior face of H. In both laws the density on the remaining heights is proportional to the same difference-interaction weight

    W(h)=product_{e in G} w_e(f^0_e+h_{L(e)}-h_{R(e)}).

The prescribed heights account for e*, so no edge factor for e* is needed. The height supports are finite for the given prescribed values because the flow supports are finite and the dual graph is connected. The construction is unchanged under a common translation of all heights and all prescribed values.

Each factor is multivariate totally positive of order two (MTP2) in its arguments: the two-variable difference kernel w(i-j) is TP2 for an interval-supported log-concave sequence. This follows by the nonincreasing adjacent ratios of w on its positive support, with the interval condition handling zeros. Additive integer offsets do not matter. Products preserve MTP2. Consequently if prescribed heights on any fixed vertex set R satisfy l_R <= u_R coordinatewise and the conditional laws have positive mass, the conditional laws on the remaining heights are stochastically ordered in the same direction. Indeed for any two free configurations x,y the MTP2 inequality on the full assignments gives

    W(l_R,x) W(u_R,y) <= W(l_R,x meet y) W(u_R,x join y).

The finite four-functions inequality implies stochastic domination (apply it on a finite box containing both supports, to an arbitrary nonnegative increasing test function and then normalize). If also u_R <= l_R+1, the conditional upper law is stochastically no larger than the conditional law with prescribed values l_R+1, which is exactly a translate by 1 of the conditional lower law. For any one unrevealed vertex we can therefore couple the conditional marginal distributions by the same uniform quantile, so that its two heights differ by either 0 or 1. No independence of the free heights is assumed.

### 1.2. Exploration that keeps both disagreement classes connected

We will couple the full height configurations, maintaining h_upper-h_lower in {0,1} at every revealed vertex, with both classes of revealed vertices connected in the plane graph. This is stronger than an ordinary monotone height coupling and is essential for the sink-edge conclusion.

For convenience triangulate every non-exterior face of H, without altering the exterior boundary walk or the original measure. One explicit construction is to insert a central auxiliary vertex in each non-exterior face and join it to all successive boundary incidences, allowing repeated incidences and parallel edges. The new faces are triangular walks (repetitions cause no difficulty). Require its height to equal that of one chosen original boundary vertex by a delta weight on one of the new edges, and use constant weight 1 on the other new edges. These are log-concave difference weights; the new heights are deterministic given the old heights and preserve both laws and their finiteness. This construction also works for digons, loops and non-simple face boundaries by drawing the fan in the face. The exterior face is not triangulated. Use H for this augmented plane graph as well.

Initially reveal p and q. Their differences are 0 and 1, respectively, and each color class is connected. Their union R is connected since pq is an edge. As long as an unrevealed vertex has a revealed neighbor of each color, choose such a vertex (any deterministic rule based on the revealed pair is allowed), and sample its conditional height pair with the common quantile coupling from Section 1.1. Its difference is either 0 or 1, so it attaches to a previously connected class of that color. The two classes and their union remain connected.

If no such vertex remains, each component U of H-R has revealed neighbors all of one color. To prove this, note that U and H-U are connected: the latter consists of R plus other components, each touching R. The edge cut between U and H-U is therefore a bond. In a connected plane multigraph the dual edges of a bond form a simple cycle (allowing a loop or digon). For clarity, this standard planar duality follows since any cut crosses every face boundary an even number of times, so its dual is Eulerian; a simple dual cycle contained in it corresponds, by separation on the sphere, to a nonempty primal cut, and minimality of the bond forces equality. List the cut edges cyclically along the dual cycle, deleting the adjacency across the exterior face if the cycle uses that face. This gives a linear list of all cut edges with each consecutive pair sharing a non-exterior triangular face. Their endpoints on H-U all belong to R (by definition of U), and for each consecutive pair either these endpoints coincide or they are joined by the third edge of the triangle and share a common neighbor in U. Thus if both colors appear among the cut-edge endpoints in R, two consecutive endpoints of different colors occur in this list, and their shared neighbor in U would have been eligible for exploration. Contradiction. The argument works with repeated vertices and parallel edges because the bond dual is still a simple cycle, and at most one exterior-face adjacency is deleted.

For each remaining component U, its boundary differences are a common delta_U in {0,1}. Conditional on the revealed heights, its upper Gibbs law is exactly the lower law shifted by delta_U, by the difference-interaction form of W. Components are conditionally independent since no edge joins two different components. Sample the lower conditional configuration in each U and set the upper one equal to its translate. This completes the coupling with each color class connected (each U attaches to revealed vertices of its own color).

The adaptive reveal does not bias the marginals. More explicitly, for any test function of a complete lower configuration, its expectation under the lower Gibbs law conditional on the currently assigned lower heights is a martingale for the joint reveal history: at the next chosen vertex the pair coupling has precisely that lower conditional marginal, regardless of how the choice depended on the revealed pair. The same holds for the upper law and for the final component sampling. At completion the conditional expectations equal the test functions themselves. Thus the output has the required two full marginals. All conditioning events sampled have positive weight.

### 1.3. Sink-edge covering

Write delta=h_upper-h_lower. The two color classes of the completed augmented H are connected. The edges between them form a bond. Its dual is a simple cycle, which uses the edge dual to pq, namely e*, incident with t (the vertex dual to the exterior face of H). Hence the cycle uses exactly one other edge incident with that exterior face; no new triangulation edges are incident with the exterior face, since it was never triangulated. All the other primal edges incident with t have equal left/right differences and therefore their flows do not change. The one exceptional original edge has flow difference +1 or -1. In the augmented circulation its sign is forced to be +1: the only outgoing edge at t is e*, whose flow increased by 1, so total flow on the original incoming edges increases by 1. This proves the claimed covering of the sink-edge vector. (The zero/one flow difference on the exceptional edge is exact, not an expectation.)

## 2. Application to the exact packing transfer

For the alternating regular packing poset use the notation and transfer from [shifted-grid-transfer-agent25.md](shifted-grid-transfer-agent25.md). Width m>=2, d=m-1, h_i,v_i nonnegative horizontal/vertical subdivisions, c_i=v_i+1+h_(i+1)>0. An input gap vector a in Z_nonnegative^d is split at each step into l_i (sent to the gap immediately above, discarded for i=1) and r_i=a_i-l_i (retained), with weight

    product_i f_i(l_i) g_i(r_i),
    f_i(k)=binom(k+h_i,h_i), g_i(k)=binom(k+v_i,v_i),

and output b_i=c_i+r_i+l_(i+1), with l_(d+1)=0. The sequences f_i,g_i are positive and log-concave on the nonnegative integers; the adjacent ratios (k+h+1)/(k+1) are nonincreasing. The transfer T sums weights for the output; the raw packing sequence is M_r=(T^r 1)(c), r>=0, M_0=1.

Fix any horizon n>=0 and input a. A path of n transfers is exactly a nonnegative integer flow on the following finite directed plane graph. Vertices (i,k), i=1,...,d, k=0,...,n, form a rectangular ladder. For k<n the retained edge goes from (i,k) to (i,k+1), weighted by g_i of its flow; the sent edge goes to (i-1,k+1), weighted by f_i, or goes directly to a common sink t when i=1. From each terminal vertex (i,n) draw an edge of weight 1 to t. At (i,0) prescribe net supply a_i, and at (i,k), k>=1, prescribe c_i. The sink balances the total supply. Flow conservation gives exactly the successive gap vectors; the terminal edges carry the final gaps. Each transfer path with its splits gives exactly one flow and conversely. This graph is acyclic and planar: draw the horizontal and upward-right diagonal edges in the rectangle, and draw the discarded edges from the top row and the terminal edges from the right column as a noncrossing fan to t in the exterior. Each input vertex (i,0) on the left column is cofacial with t. For n=0 the network is just a star with deterministic terminal flows, so the same assertion holds directly. All measures are feasible, for example use all retained edges.

Write F_n=T^n 1 and nu_(a,n)(b)=T^n(a,b)/F_n(a) for the normalized terminal profile. Theorem 1 proves for every width, every horizon and every input gap i that nu_(a+e_i,n) stochastically covers nu_(a,n) in ordinary coordinatewise gap order: couple so that the new final vector is the old one or the old one plus a single coordinate unit. The extra unit may have exited through a discarded edge. By composing couplings, any input increase by a nonnegative vector delta gives output increase componentwise with total increase at most sum delta_i. These statements concern terminal profiles under the full horizon weight, not an unproved assertion about all intermediate time slices in a single coupling.

## 3. Unrestricted strict log-convexity

The one-step sum is

    F_1(a)=product_i binom(a_i+h_i+v_i+1,h_i+v_i+1)

by Vandermonde's identity, strictly increasing in every gap. For n>=0 the successive continuation ratio is

    R_n(a)=F_(n+1)(a)/F_n(a) = E_{nu_(a,n)} F_1(b).

By the planar covering theorem this is nondecreasing in each ordinary input gap. It is strictly increasing: the maximum possible sum of terminal gaps is sum a_i+n sum c_i, achieved with positive weight by sending no units to the discard edges (in particular all l_i=0). An input increase by one unit increases this maximum by one. Under any covering coupling there is therefore strictly positive probability of an actual terminal increase, so the strict coordinatewise increase of F_1 gives R_n(a+e_i)>R_n(a). This includes n=0 directly.

Every output from c is at least c coordinatewise, with positive weight for a strict increase (all l_i=0 yields output 2c). Moreover

    R_(n+1)(c) = [sum_b T(c,b) F_n(b) R_n(b)] / [sum_b T(c,b) F_n(b)].

All weights are nonnegative and some positive-weight b strictly dominates c. Consequently R_(n+1)(c)>R_n(c) for every n>=0. As M_n=F_n(c), this is exactly

    M_(n+2) M_n > M_(n+1)^2,      n>=0.

All M_n are positive. Multiplication of successive ratio inequalities gives every strict 2-by-2 Hankel minor with strictly increasing nonnegative row and column indices, including all shifts. This proves the unrestricted all-width theorem, with no bound on n, m or h_i,v_i. It supersedes the finite width-three parameter criteria of [width-three-logconvex-agent25.md](width-three-logconvex-agent25.md) and [width-three-later-ratio-agent25.md](width-three-later-ratio-agent25.md) for ordinary log-convexity; their more specific cumulative-coordinate and polynomial-coefficient statements remain separate valid results.

A second consequence is full stochastic domination of successive normalized terminal gap profiles of the packing: condition a path of n+1 transfers from c on its first output b>=c (the first-output weights are T(c,b)F_n(b)/F_(n+1)(c)). Its final law is the corresponding mixture of nu_(b,n), each of which dominates nu_(c,n) by the theorem. A coupling of the successive profiles can even be chosen with total gap increase at most sum c_i, since sum(b_i-c_i) <= sum c_i. This proves the previously observed product-coordinate stochastic order, stronger than cumulative-coordinate MTP2 alone.

## 4. Exact diagnostics and remaining question

The planar covering proof is analytic and uses no finite parameter bounds. The accompanying [exact checker](../sims/planar-flow-covering-agent25.py) independently enumerates weighted finite transfer paths and verifies the unit-covering condition via an integral bipartite maximum flow, plus direct strict Hankel order-two inequalities. The exact replay passed 1,200 terminal covering comparisons and 366 strict log-convex inequalities, at widths 2 through 5, using seed 25. The proof does not claim that a general stochastic covering family is Stieltjes. Higher-order minors of genuinely subdivided width>=3 remain open. The next frontier is a multi-flow switching or positive spectral/moment construction; do not infer higher-order determinants from this two-distribution comparison.

Source problem: Blitvic--Kammoun--Steingrimsson, arXiv:2611.12829, Conjecture 10.5. This covers its complete order-two positivity consequence, including all unbounded vertical families and all widths, but not the full moment conjecture. The independent all-width unsubdivided positive-law proof already settles that special case more strongly. No original-problem count increment.
