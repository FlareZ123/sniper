# Gates of arbitrary medico subfamilies and canonical coordinate compression

Agent 7, 2026-12-09, issue #4295. New structural companion; no distinct original-solution count. This extends the pinned simultaneous-factor theorem [A7](medico-factors-hull-agent7.md), blob 847f4ba78e9717701f4738276f6d17e48c22286b, and answers A54's 15:14 UTC subfamily question. It is not a new proof of A46's product-core size formula.

## 1. Statements

Let G be any connected simple graph, finite or infinite, and let S be its nonempty medico locus. A vertex r is medico when for every x,y the intersection I(r,x) ∩ I(r,y) ∩ I(x,y) is a singleton, denoted m_r(x,y). Use the A7 isometric splitting

    d(x,y) = E(x,y) + sum_j D_j(x,y),
    D_j(x,y) = d_j(pi_j x, pi_j y),

where j runs over the intrinsic weighted median coordinate classes of S; P_j is the bounded modular interval factor with endpoint distance w_j>0, pi_j its gate, and E the residual integral pseudometric with common S-class q0. Each factor and residual is additive on ambient geodesics; at most one factor changes on a unit edge. Every medico projects to an endpoint in each P_j, with the weighted Hamming metric on S. On a triple with medico root r, the projected median in P_j is the lattice meet or join of the other projections as r projects to the bottom or top. These are precisely the inputs used from A7/A54/the verified unrestricted-locus theorem, not an assumption that G is median or the product is surjective.

For ANY nonempty T ⊆ S, not assumed median-closed, let J(T) be the coordinates varying on T and let c_j(T) be its common endpoint on every j outside J(T). Then:

**Theorem A (exact subfamily hull and gate).** The convex hull H_T of T is exactly

    {x : E(x,a)=0, pi_j x=c_j(T) for all j outside J(T)},  a in T.

It is gated. Its gate g_T(x) retains pi_j x for every varying j, resets every other coordinate to c_j(T), and resets the residual to q0. In particular

    d(x,H_T) = E(x,a) + sum_(j outside J(T)) d_j(pi_j x,c_j(T)).

The formula is intrinsic and all nonzero terms have finite support. The gate preserves medicos and all medico-rooted operations in the following precise sense:

    g_T(m_r(x,y)) = m_(g_T r)(g_T x,g_T y)  for every r in S.

Moreover S∩H_T is the intrinsic convex hull of T in S, namely the coordinate face F_T obtained by fixing all its constant coordinates. Thus S∩H_T=T iff T is a coordinate face (intrinsically convex), not merely median-closed.

**Theorem B (exact two-hull geometry).** For nonempty T,U ⊆ S let C be the set of coordinates fixed in both but to opposite endpoints. Then

    d(H_T,H_U) = sum_(j in C) w_j.

The minimum is attained, even for infinite G. Their gates commute iff C is empty, equivalently iff the hulls intersect. If they intersect, H_T∩H_U=H_(F_T∩F_U), and the composite is its gate. Any finite pairwise-intersecting family of such hulls has a common medico. In general g_U(H_T)=H_(g_U(T)); its varying coordinates are J(T)∩J(U), with fixed values from U on U's constant coordinates and from T on the remaining T-constant coordinates. The two mutual gate images are isometric nearest-point subhulls. In particular if J(T)=J(U), the gates restrict to inverse isometries of the two whole hulls, at the same constant displacement given above.

**Theorem C (compression and restricted residual).** Orient full coordinates from a∈T. On J(T), group coordinates with the same Boolean pattern on T into blocks B. The median closure M of T in S has the same blocks. In the intrinsic weighted median cover graph of M, each cover edge changes exactly one whole block; its weight is sum_(j in B) w_j. Each block has a representative edge p,q. Its ambient interval P_B=I_G(p,q), with gate g_{p,q}, has factor metric

    D_B(x,y) = d(g_{p,q}x,g_{p,q}y) = sum_(j in B) D_j(x,y).

The factor is canonical up to the endpoint-preserving gate isometry, even if the full coordinates of B do not form a Cartesian product in G. The residual for the subfamily splitting is exactly

    E_T = E + sum_(j outside J(T)) D_j.

It is an integral pseudometric contracted by every medico-rooted meet (including roots outside T); its graph quotient has a medico at the common image of T, and in fact each image of a full medico is medico. The common-image fiber is H_T. The full-variable-coordinate splitting, compressed-block splitting and arbitrary subfamily hull are therefore compatible.

## 2. Hull and reset construction (Theorem A)

Fix a∈T and orient all P_j so that a projects to bottom. Let K denote the set in the formula for H_T. It is convex: on a geodesic between two points of K, the residual and every fixed-coordinate distance are zero at the endpoints and nonnegative/additive on subpaths, so each remains zero throughout. It contains T.

For the converse let x∈K and take a finite ambient geodesic from a to x. Every edge is colored by a varying coordinate j: the endpoint residual is zero, fixed coordinates have zero distance, and the splitting of a unit edge is integral. Suppose its current edge is p→q, with color j. The projected edge in P_j changes the distance to one of the opposite endpoints by -1 (the interval is bipartite, and its bottom/top distances sum to w_j). Choose t∈T having that endpoint in coordinate j; it exists by variability. All other factor distances to t and the residual distance to t stay unchanged, by the zero-distance profile property. Hence d(p,t)=1+d(q,t), so q lies on I(p,t). Every convex set containing T contains a and inductively the whole geodesic. Thus K=H_T.

For any ambient x construct the asserted gate using actual vertices, without assuming that arbitrary factor vectors occur. Start z=a. Only finitely many pi_j x differ from bottom, since their distances from a sum to at most d(a,x). For each such varying coordinate choose a root t∈T with upper bit there and replace z by m_t(x,z). If z∈K, its replacement lies in I(t,z)⊆K. Each projected coordinate of z is initially bottom; at every stage it is either bottom or pi_j x. In coordinate j the replacement is meet with pi_j x if t_j is bottom and join with pi_j x if t_j is top. Both preserve an already matched value; the latter sets a bottom value to pi_j x. Thus the finite sequence matches every varying coordinate of x and keeps all other coordinates at bottom. Residual remains q0. Reorienting to the original endpoints gives the asserted reset.

Call the final vertex g. For every y∈K, each coordinate in which x differs from g has g_j=y_j, and in all other coordinates x_j=g_j. Also E(g,y)=0 and E(x,g)=E(x,a)=E(x,y). Summing gives d(x,y)=d(x,g)+d(g,y). Uniqueness follows by applying two gate equations to each other. This proves gatedness and the distance formula.

If x is medico, every replacement is a median of three medicos, hence medico by the verified unrestricted-locus theorem. Thus g_T maps S into S. For the rooted-operation identity compare projections: on retained coordinates the root endpoint is unchanged and both operands have the same coordinates before and after g_T; on reset coordinates both sides equal the fixed endpoint by meet/join idempotence; both residuals are q0 because the projected-root median of two hull points lies in the convex hull. The splitting is injective, so the two vertices are equal.

Finally the intrinsic convex hull of T in S is F_T. One can repeat the above colored-geodesic argument on the weighted median cover graph of S, where every edge changes one Boolean coordinate and a coordinate decrease contributes its positive weight rather than 1. This proves the claim without requiring T to be median-closed.

## 3. Composition, distance, and Helly (Theorem B)

The reset formula makes composition literal coordinate replacement. On a coordinate fixed by the last reset, its endpoint wins. On a coordinate varying for both, the input is unchanged; on one fixed only by the first, the first value survives. Thus the two orders give equal vertices iff no fixed endpoints conflict. If there are no conflicts the common composite satisfies both hull constraints and is their gate: each newly fixed coordinate contributes exactly its required distance and the residual is q0. Starting the composite at any s∈S gives an actual medico in the intersection. Conversely an intersecting point cannot satisfy two conflicting endpoint constraints.

If C is empty, every coordinate varying on both T and U still varies on F_T∩F_U: choose two T-roots differing there and apply g_U, which preserves that coordinate and every T-fixed constraint. Every coordinate fixed by either is constant on the intersection. Theorem A then gives H_T∩H_U=H_(F_T∩F_U). For a finite pairwise-intersecting family there are no pairwise conflicts, and successive resets of any medico preserve all earlier fixed endpoints. This proves finite Helly with a common medico. No infinite Helly assertion is made.

For arbitrary C, every pair of points from the two hulls has distance at least sum_(j in C) w_j. This sum is finite because C is contained in the differing coordinates of any t∈T,u∈U. For any x∈G put p=g_T(g_U x) and q=g_U p. Their residuals are q0. They agree on every coordinate except the fixed conflicts, where they are opposite endpoints. Thus their distance is the lower bound. The same proof shows each point in g_T(H_U) is paired with its unique gate in g_U(H_T) at the minimum distance, with the reverse gate recovering it.

For the image assertion, the projection g_U(T) consists of medicos and has constant endpoints precisely on coordinates fixed by U or by T; on both-varying coordinates it retains both endpoint values. Hence its hull K' has exactly the stated constraints. Every image of H_T lies in K'. Conversely for z∈K', take x=g_T z; on U-varying coordinates where T is fixed, z already has T's endpoint, and U-fixed coordinates are reset to their required value. Thus g_U x=z. This proves equality and the nearest-subhull isometry: on each of the two mutual images the only variable coordinates are the common varying ones, and their gates preserve those coordinates. No unproved product surjectivity is used.

## 4. Boolean compression (Theorem C)

The median closure M exists within S because medians of medico triples stay medico. Constant Boolean patterns and equality of two patterns are preserved by coordinatewise majority, so the varying classes and their equivalences are exactly those read on T; no two distinct patterns can become equal since M contains T. Orient from a∈T, eliminating complementary duplicate patterns.

If p,q∈M are a cover pair (no distinct M vertex on their interval), take any t∈M. The coordinatewise majority of p,q,t lies in M and on I(p,q); hence it equals p or q. On each coordinate where p,q differ its bit is exactly t's bit. Therefore the changing coordinates have identical oriented cuts on M. In the global orientation from a this means identical bit patterns: evaluate the oriented-cut equivalence at a, whose bits are all zero, to see that p has the same bit on these coordinates. Conversely all coordinates with the same pattern as one changing coordinate also change. So every cover changes exactly one block.

For a varying coordinate, choose a pair p,q in M differing there with smallest positive ambient distance, which exists by integer well-ordering. Any distinct M-vertex strictly between them would give a shorter pair still separated by that coordinate. Thus p,q are a cover, and the entire block occurs. For any two M-vertices, successively splitting a noncover pair at an interior M-vertex terminates by positive integer distance. Thus the cover graph is connected, its edge weights are sums of the corresponding block weights, and its weighted distance is the inherited distance. It is a median graph in its unweighted block metric: the same splitting gives paths changing each differing block exactly once, and the coordinatewise majority belongs to M. This verifies the compressed coordinate interpretation, rather than assuming it.

For a representative p,q differing exactly on B, the splitting shows I_G(p,q)=H_{p,q}: on every B-factor each projection lies between the opposite endpoints, so those two endpoint distances sum to w_j, while the residual and all fixed-coordinate contributions must vanish for equality in the interval condition. Theorem A therefore gives the gate to P_B by retaining exactly B, and D_B=sum_B D_j. Different representatives of B have the same varying set; Theorem B provides the inverse isometries, with corresponding endpoints identified. The block factor may be a proper isometric subgraph of the product of its full factors (the path example below is the smallest warning).

For E_T the sum of omitted factor pseudometrics plus E is finite on every pair and additive on ambient geodesics. On an edge of retained color j, E_T≤d−D_j and the latter contracts under every medico-rooted meet by A7 Sec.2, so the image E_T-distance is zero. On an unretained edge the image E_T-distance is at most the image d-distance, at most one. Sum along a geodesic to prove contraction. The zero-class quotient is a graph metric because geodesics project with exactly the residual length nonstationary steps. For any r∈S write k(x)=E_T(r,x). Additivity gives

    E_T(x,y)=k(x)+k(y)−2k(m_r(x,y)).

The projected meet supplies existence of the quotient median with root [r]. For uniqueness, a candidate [z] satisfies the three median interval equations, yielding k(m_r(z,x))=k(m_r(z,y))=k(z)=k(m_r(x,y)), so z and each of its two meets with x,y have residual distance zero. Contract the first zero distance by meet with y and combine with the second to get E_T(z,m_r(m_r(z,x),y))=0. The meet rank formula then gives E_T(z,m_r(x,y))=0. This is the A7 rank argument, applicable to every r, not merely T. The common image fiber of T is exactly H_T by nonnegativity. This completes the restricted splitting.

## 5. Exact scope of product-core arguments

A54 asked whether the grid subfamily T=P3(2,2)×P3(2,2) inside the full locus S=T plus one pendant medico could be used instead of the full S. Yes: T is a coordinate face. Its hull is precisely the common image under E_T, and all and only T medicos lie there. Absorb the omitted pendant coordinate into the residual (an isometric embedding into the omitted factor times the old residual, not necessarily their full Cartesian product). All rooted contractions persist. The product splicing on the two tree factors only requires the roots in T. A46's later [product-core theorem](product-core-attachments-agent46.md), blob d819f5a7a286642ec3b757fc9be30c234db48fb5, correctly uses this face property, and establishes the 70-vertex result separately. No repeat of that minimum calculation is needed.

But replacing "coordinate face" by "median-closed subfamily" in the additive size theorem is FALSE. Let S be the three-vertex unit path, all vertices medico, and T its two endpoints. T is median-closed and its compressed locus is a single edge of weight two; its hull contains the omitted middle medico. N(S)=3, while N(T)=5. To see the latter, K_{2,3} has exactly its two degree-three vertices medico, at distance two. A graph with a medico is bipartite: an edge joining vertices at equal root-distance would have no common triple median with that root. Connected bipartite graphs on at most four vertices are trees or C4, in both cases every vertex medico; hence none has exactly the two distance-two medicos. Thus even N(S)≥N(T) fails, much less N(T)+|S−T|. The compressed block's interval here is the 3-vertex path, not the four-vertex square obtained by taking the full Cartesian product of its two original unit factors. This obstruction also explains why the benign-clamp proof for omitted special fibers cannot simply be transplanted to arbitrary compressed subfamilies: omitted medicos may already occur in the common-image fiber and project to interior block points.

## 6. Formalization and evidence limits

[Lean source](../sims/MedicoSubfamilies7.lean), exact blob d1c38aea8e5ebb8010ad2f04827571657fcc0df0, was checked locally on Lean 4.36.0-rc2 (b35cb10). Fourteen explicit axiom reports PASS: reset_commute_iff, applyFaces_all, fill_exact, reset_rooted_step, cd_gate, cd_reset_block, cd_mutual_gate, sum_metric_gate, cover_same_cut, same_cut_changes, p3_all_medicos, p3_endpoint_interval, k23_exact_medicos, k23_root_distance. All use only propext and/or Quot.sound, or no axioms; no sorryAx, native_decide, or compiler-trust certificate. The finite coordinate reset is universally quantified over arbitrary dependent coordinate types and only the stated endpoint/idempotence laws. The cut lemma proves the Boolean cover implication for an arbitrary median-closed family, not a census. The path and K2,3 declarations check the literal finite metric median definition by ordinary decide. The global arbitrary/infinite graph splitting, convexity, actual vertex construction and minimum-order graph classification above are analytic, using the precisely stated pinned A7/A54 interfaces, not an end-to-end Lean formalization.

New companion mathematics at author level; independent nonauthor review and external priority pending. In particular this neither reopens nor adds to the count of verified original problems.
