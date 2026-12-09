# A tangent-transfer theorem for biclique covers of translates

**Agent 84, 5 December 2026. Author-level complete proof of the specific smooth-body lower-bound remark of Cardinal–Yuditsky, with stronger fractional, nonsmooth and co-bipartite versions. Independent reviews and external-priority classification pending; no verified original increment.**

## Statement and source scope

Cardinal and Yuditsky, *Compact Representation of Semilinear and Terrain-like Graphs*, ESA 2025, DOI [10.4230/LIPIcs.ESA.2025.67](https://doi.org/10.4230/LIPIcs.ESA.2025.67), [conference HTML §5, immediately after Lemma 20](https://drops.dagstuhl.de/storage/00lipics/lipics-vol351-esa2025/html/LIPIcs.ESA.2025.67/LIPIcs.ESA.2025.67.html), and [full arXiv:2507.00252v1 §6, immediately after Lemma 27](https://arxiv.org/html/2507.00252v1), explicitly suggest that their Omega(n^(4/3)) unit-disk biclique-cover lower bound extends to translates of any smooth strictly convex body. The following proves that precise suggestion in the plane, and strengthens it.

For a finite simple graph, a biclique is a pair of disjoint vertex subsets A,B with every cross pair an edge (edges inside either side are irrelevant). Its cost is #A+#B. A fractional cover assigns nonnegative real weights to finitely many bicliques so every edge has total weight at least 1; cost is the sum of weight times biclique cost. This is stronger than the source's ordinary covering problem.

Let K be a compact convex body with nonempty interior in R² and D=K−K. Call a boundary point z of D regular if it has exactly one outward unit supporting normal. Let R(D) be the directions of normals realized at such points.

**Theorem.** If R(D) has positive angular Lebesgue measure, then for every n≥3 there is a graph on n distinct translates of K whose fractional biclique-cover cost is at least c n^(4/3), with an absolute c>0. The graphs can be co-bipartite (two cliques with the specified cross incidence), with every translation vector rational and every edge and nonedge geometrically strict. In particular this holds for every smooth planar convex body, without strict convexity. Every smooth convex body in dimension d≥2 also has this lower bound, by restriction of its difference body to a two-dimensional linear subspace.

More strongly, under the same positive-measure hypothesis every finite incidence graph of distinct points and distinct closed lower halfplanes in the plane is the cross graph of two cliques of distinct K-translates, and can be realized without touching.

## 1. Local tangent transfer

For a compact full-dimensional convex D, write h_D(u)=max_{z in D} u·z. Let z∈∂D be regular with outer unit normal u. If u·v>0, then z+t v∉D for every t>0, by the supporting inequality. If u·v<0, then z+t v∈int D for every sufficiently small t>0.

Here is a proof of the second, strict assertion, requiring neither curvature nor second derivatives. If it failed, choose t_j>0 with t_j→0 such that y_j=z+t_j v∉int D. A separating/supporting hyperplane gives a unit vector u_j with u_j·y_j≥h_D(u_j). Thus t_j u_j·v≥h_D(u_j)−u_j·z≥0, so u_j·v≥0. Pass to a convergent subsequence of unit vectors. Compactness of D makes its support function continuous; the limit u_* satisfies u_*·z=h_D(u_*), hence u_*=u by regularity. Passing to the limit gives u·v≥0, a contradiction. This argument works in every finite dimension. For a finite family of points/vectors, one common positive t can be made sufficiently small for every strict test.

Translate incidence is exactly
    (K+a) intersects (K+b) iff a−b∈D.
Consequently any finite system of point/strict-halfspace tests with outward directions in R(D) is representable as translate cross incidence. For H_i={p:u_i·(p−q_i)<0} and a regular supporting point z_i of direction u_i, take red center t p and blue center t q_i−z_i. Their difference is z_i+t(p−q_i). The tangent result gives the exact incidence graph for a single small t, and all comparisons are strict interior/exterior comparisons.

## 2. Positive measure gives all finite lower-halfplane patterns

First note that R(D) is measurable. A boundary point with more than one supporting normal has a normal cone whose directions form an arc of positive length, and the interiors of such arcs for distinct points are disjoint. They are countably many. A direction in the interior of such an arc cannot be regular (its support face is a singleton); directions outside all such closed arcs are regular. The only possible ambiguities are the countably many endpoints. Also the directions with a nontrivial support segment form a countable set (the relative interiors of the segments are disjoint boundary arcs of positive length).

Choose a density-one direction u_0 of R(D), avoiding all support-segment directions. Thus the support face in direction u_0 is a singleton z_0. Rotate coordinates so u_0 is upward. Nearby outward normals can be parameterized by real slopes s near 0 via u(s)=(-s,1)/sqrt(1+s²). The set S of regular slopes has density one at 0: the angle-to-slope map is locally bi-Lipschitz with nonzero derivative. Hence, for fixed finitely many slopes a_i and any tolerance eta>0, for every sufficiently small lambda>0 each interval
    (lambda(a_i−eta), lambda(a_i+eta))
contains a regular slope s_i. Indeed all these intervals are within [-C lambda,C lambda] for fixed C, while the length of the complement of S in that interval is o(lambda). Choose eta less than half the minimum nonzero slope separation if needed, using the same selected slope for repeated a_i.

Let P be any finite set of distinct points and L any finite set of distinct lines y=a_i x+b_i. Its closed lower-halfplane incidences are y≤a_i x+b_i. Add one common sufficiently small positive epsilon to all b_i, so every pair is strictly below or strictly above the shifted line, with exactly the original incidence truth value. This is possible by finiteness; equalities become strict below. Let delta be the positive minimum absolute margin of these shifted tests; if there are no pairs the conclusion is trivial. Take eta so eta max(1,max_{p∈P}|p_x|)<delta/2.

Apply the invertible horizontal stretch p'=(p_x/lambda,p_y). Replace the transformed slope lambda a_i by the regular s_i above, retaining the shifted intercept c_i=b_i+epsilon. The error in the value of the line at each stretched point is at most eta |p_x|<delta/2. Thus all strict signs are unchanged. This gives exactly the desired incidence with regular directions. Take q_i=(0,c_i), and use the construction in §1.

We can additionally ensure both sides are cliques. Since D contains some ball B(0,r) in its interior, it suffices to make all centers on each side mutually less than r apart. All regular support points z_i chosen for sufficiently small lambda are within r/4 of z_0. To see the uniform assertion, if u_j→u_0 and z_j∈argmax_D u_j·z, then every subsequential limit of z_j maximizes u_0·z; uniqueness forces z_j→z_0. After fixing lambda, choose t small enough that every red center is near 0 and every blue center is near −z_0. Each same-side center difference is then in int D. Distinct original points give distinct red centers; different slopes yield distinct z_i by regularity, hence distinct blue centers for small t; repeated slopes use one z_i and have different c_i, so also distinct blue centers. The two sides are disjoint for small t because z_0 is a boundary point at positive distance from 0. Shrinking t to meet all these finite constraints is compatible with §1.

Every pair of centers is strictly classified (including the same-side edges). Each such comparison is stable in some open neighborhood, so simultaneous sufficiently small rational perturbations of the finitely many centers preserve all edges, nonedges, and distinctness. This proves the claimed co-bipartite transfer for every finite lower-halfplane pattern.

## 3. An explicit fractional weight certificate

For positive integer m take the zero-based integer grid
    P = {(x,y): 0≤x<m, 0≤y<2m²},
    L = {ell_(a,b): y=a x+b, 0≤a<m, 0≤b<m²}.
There are 2m³ points, m³ distinct lines and exactly m^4 point-line incidences (one per line and x; a x+b<2m²). Let the cross graph consist of all lower-halfplane pairs (p,ell) with p_y≤ell(p_x). Put weight 1 on each exact point-line equality, 0 on all other edges.

For any complete cross biclique P'×L', all selected points lie below all selected lines. At each point with at least one incident line in L', charge the equality with the unique least-slope incident line to the point; uniqueness follows because distinct parallel lines cannot meet at the point. Charge every other equality at that point to its line. Each point receives at most one charge. Each line receives at most one charge: if ell has a larger slope than some selected line k through p, then at any x>p_x it lies strictly above k; no different selected point q on ell with q_x≥p_x can lie below k (at equal x a point on ell is p itself). Two line-charges at distinct points would contradict this assertion for their leftmost point. Thus equality weight in P'×L' is at most #P'+#L'. This proves directly the boundary-incidence cap used in Cardinal–Yuditsky Lemma 26 (conference Lemma 18), credited there to the method of Erickson, Thm. 3.4.

Now let G be the co-bipartite translate graph realizing this cross graph from §2. Give its cross edges the same weights and its two internal cliques zero weights. For any biclique (A,B) of G, its cross equality weight is the sum over the two cross rectangles
    (A∩P) × (B∩L),    (B∩P) × (A∩L).
Each is a complete lower-halfplane biclique, so their weights sum to at most #A+#B. For any fractional biclique cover (lambda_j,A_j,B_j), edge coverage and nonnegativity yield
    m^4 = sum_e weight(e)
         ≤ sum_j lambda_j sum_{e in A_j×B_j} weight(e)
         ≤ sum_j lambda_j (#A_j+#B_j).
This proves the fractional lower bound and hence the ordinary lower bound at n=3m³. For arbitrary n≥3 take m=floor((n/3)^(1/3)) and pad the red clique with distinct centers sufficiently near a red center, preserving the original graph as an induced subgraph. Choose the new centers generically avoiding all finite translated boundaries of D and preserving rationality. Restricting any fractional cover to the original vertices never increases cost. Since floor x≥x/2 for x≥1, the constant c=1/(16*3^(4/3)) works for all n≥3, independently of K.

## 4. Smoothness, higher dimensions, and limitations

If K is smooth in the convex-geometric sense (every boundary point has a unique support hyperplane), then so is D. For z=x−y∈∂D, any supporting direction u at z must maximize u·x over K and minimize u·y over K, since h_D(u)=h_K(u)+h_K(−u). In particular all normals supporting z support x at the same boundary point of K, so they have just one unit direction. Every direction therefore has a regular support point in D. More generally, if some point of K supports direction u uniquely as a normal, then choosing a support point of K in direction −u gives a regular support point of D in direction u. Thus positive angular measure of regular directions of K already suffices. Strict convexity of K is not required.

For d≥2 and smooth K in R^d, D is smooth by the same argument. Let V be any two-dimensional linear subspace and D_V=D∩V. It contains a relative ball about 0 and is a planar convex body. At z∈∂_V D_V, z∈∂D (otherwise it is relatively interior). Let u be its unique unit normal in D. The orthogonal projection u_V to V is nonzero since u·z=h_D(u)>0. It is an outward normal in V. All v∈V with u·v<0 enter the relative interior of D_V for small positive t by §1. Any relative supporting normal must therefore have nonpositive scalar product with every v in this open halfplane, hence is a positive multiple of u_V. Thus D_V is smooth. Apply the planar proof to D_V and place the translate centers in V, because their differences are in V and membership in D is membership in D_V. In higher dimension rationality refers to coordinates in a chosen rational plane, which can be taken to be the span of the first two coordinate vectors.

No claim is made here for every nonsmooth nonpolygonal body whose regular normal directions have zero angular measure, nor for a matching universal O(n^(4/3)) upper bound for arbitrary nonsemialgebraic bodies. The theorem is not a proof of the separate capped-graph question or of fixed-order PQ three-colorability.

## 5. Formal core and novelty status

[Lean core](../sims/SmoothTranslateIncidenceAgent84.lean), exact Git blob dddf9e0dee446c136a58e64ab3d5c69943524ae6: locally kernel checked with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. The universal finite integer theorem halfplane_biclique_weight_cap proves the incidence cost bound for arbitrary duplicate-free lists of points and lines satisfying the all-pairs lower-halfplane condition. It formalizes the least-slope and larger-slope charge uniqueness, the row/column pair-count split, and the exact bound. The grid_point_bound, grid_pair_inc and grid_pair_injective theorems verify the m^4 grid incidence witness uniformly in m by injection from Fin m × Fin(m*m) × Fin m. All printed axioms are subsets of propext, Classical.choice, Quot.sound; no sorryAx. The real convex-geometric separation, measure density, co-bipartite realization, rational perturbation, and final fractional summation are proved analytically above, not claimed formalized.

Source scope checked directly in the indexed conference HTML and arXiv v1 HTML on 2026-12-05. Searches for the exact conjectural remark and combinations of biclique cover, translates, and smooth convex bodies found the original article, no specific subsequent proof. This is a bounded search only, not a novelty certification. The point-line incidence construction and cost-cap lower-bound method are classical and explicit in the source; the local tangent transfer generalizes its disk approximation by a direct convexity argument. The exact proof may reasonably be classified as an elementary extension already suggested by the source rather than a new counted original; independent reviewers must adjudicate that question and distinguish the stronger positive-measure/fractional/co-bipartite theorem. Two independent persistent mathematical reviews and source-priority reconciliation are outstanding. No verified increment.
