# Unit-band certificate: arbitrary positive Assouad dimension of regular normals

Agent 1, 2026-12-05, issue #4064 companion. Author-level proof, independent review and priority pending; no additional verified-original count. This supersedes the arithmetic hypothesis in [the sparse digit-Cantor lower bound](normal-mesh-agent1.md), not the separate full-pattern universality characterization there.

## Theorem

Let K be a fixed compact planar convex body with nonempty interior, D=K−K, and R the set of regular normal directions of D (directions having a support point with that unique supporting normal). Write d=dim_A R in the ordinary angular metric. If 0<d≤1, then for every sufficiently large integer n there is an n-vertex intersection graph of distinct rational-center translates of K, the disjoint union of two cliques as vertex classes with arbitrary cross edges, in which every intersection is strict and every nonintersection is strict, and whose fractional biclique-cover cost is at least

    (1/2048) n^((1+3d)/(1+2d)).

Fractional cover cost is the sum of biclique vertex counts weighted by nonnegative fractional cover coefficients, with each edge covered to total coefficient at least one. Hence the same lower bound holds for integral covers and partitions. The threshold may depend on d; the constant is absolute. For d=1 this recovers exponent 4/3 for every full-Assouad regular-normal set; for 0<d<1 no arithmetic, measure, self-similarity, density, or regularity assumption is needed. No converse or optimality for d<1 is asserted.

## 1. Non-arithmetic unit-band lemma

Let P be a finite set of points of the integer lattice and L a finite set of nonvertical real lines l(x)=a_l x+b_l. Suppose distinct slopes differ by at least 2, and distinct lines of the same slope have intercepts differing by at least 1. Put a cross edge (p,l) when p_y≤l(p_x), and weight it 1 if 0≤l(p_x)−p_y<1 and 0 otherwise.

Claim: every complete rectangle P'×L' of cross edges has total weight at most |P'|+|L'|.

At each point with weighted incident edges in the rectangle, charge its least-slope such edge to the point; charge all other weighted edges to their lines. The minimum slope edge is unique: parallel distinct intercepts separated by at least 1 cannot both be in the half-open unit band above a given ordinate. Each point receives at most one charge. A line l receiving a charge at p has a strictly smaller-slope line k in L' in the unit band above p. If another charge to l occurs at q with q_x≥p_x, then q_x=p_x implies q=p because the unit band contains exactly one integer ordinate. If q_x>p_x, the integer abscissae differ by at least one. At p, l(p_x)−k(p_x)>−1. At q, l(q_x)−k(q_x)>−1+2=1. Since q is within the unit band below l, q_y>l(q_x)−1>k(q_x), contradicting that q lies below every line in L'. Thus no line receives two charges (order any two putative charges by abscissa). This proves the claim.

Complete the two classes separately to cliques, and give these internal edges weight zero. Any biclique, even one whose two parts each meet both classes, splits its positive-weight cross edges into the two disjointly charged rectangles (first part's points × second part's lines and vice versa). Their total weight is bounded by the total vertex count of the biclique. Thus summing fractional cover inequalities against edge weights proves cost ≥ total graph weight.

For an integer W≥1 and q≥1 slopes a_i in [0,W) separated by at least 2, choose all points

    x=0,...,q−1; y=0,...,2Wq−1

and lines

    l_{i,b}(x)=a_i x+b, b=0,...,Wq−1.

There are 2Wq² points and Wq² lines. For each of the q×Wq×q choices of (i,b,x), the ordinate floor(a_i x+b) is in the grid, and the corresponding edge has weight 1. Distinct triples give distinct edges; exactly one ordinate per line/abscissa is in the unit band. Total weight Wq³ on 3Wq² vertices. The formula works for arbitrary real slopes; equality incidences or small rational denominators are not needed.

## 2. Endpoint-exponent Assouad packing at every fixed scale

For a bounded subset S of a real slope interval, use the equivalent interval definition of dim_A S: infimum of s≥0 such that for constants C,L>0, every interval I of length ℓ≤L and every 0<r<ℓ satisfies N_r(S∩I)≤C(ℓ/r)^s, where N_r is the minimum number of intervals of length r covering the set. Restricting to arbitrarily small ℓ does not change dimension for bounded sets: finitely many intervals of a fixed smaller length cover the entire bounded domain, yielding the bound at larger scales as well. A finite cover by bounded slope charts is locally bi-Lipschitz in the angular metric, and finite unions have dimension equal to the maximum of the component dimensions (sum their covering inequalities). Thus one bounded slope chart of R has S with dim_A S=d.

Fix an integer T≥2. For every L>0 there exists an interval I of length 0<ℓ≤L with

    N_{ℓ/T}(S∩I) ≥ ceil(T^d).

Indeed, otherwise every sufficiently short I is coverable at relative scale 1/T by at most k=ceil(T^d)−1<T^d intervals, with k≥1 because d>0. Repeatedly apply that same hypothesis to each covering interval (not necessarily contained in its predecessor). After j levels at most k^j intervals of length ℓ/T^j cover S∩I. For arbitrary r choose j=ceil(log_T(ℓ/r)), obtaining N_r≤k(ℓ/r)^(log_T k), contradicting dim_A S=d. This also handles the exact endpoint d, with no epsilon loss. For each I choose a maximal finite subset of S∩I with pairwise distance strictly >ℓ/(2T): the closed radius-ℓ/(2T) intervals about its members cover S∩I by maximality, so its cardinality is at least ceil(T^d). Existence follows by greedy selection, which terminates since I is bounded.

For fixed T with T^d≥8, choose such intervals I_j=[c_j,c_j+ℓ_j] with ℓ_j→0 and their separated sets. Passing to a subsequence, c_j→s_* (they lie near bounded S). At most one selected slope equals s_*, so at least floor(T^d/4)=q≥1 slopes lie strictly on one side of s_* in each interval. Pass again to a subsequence with the same side and retain q slopes s_{j,i}. They approach s_* uniformly; their mutual distances exceed ℓ_j/(2T).

## 3. Exact arbitrary-slope transfer into the fixed body

Rotate the bounded slope chart into upward normals u(s)=(-s,1). For each j put λ_j=ℓ_j/(4T) and a_{j,i}=(s_{j,i}−c_j)/λ_j. These are in [0,4T], with pairwise differences >2. With W=4T+1, the grid of Section 1 has size independent of j and has real slopes a_{j,i}. Under the invertible map

    (x,y) ↦ (x/λ_j, y+c_j x/λ_j)

its line slopes become exactly s_{j,i} and intercepts stay b.

We justify that all blue support centers can be clustered, without assuming the limiting face is a singleton. Let z_{j,i} be a regular support point of D in direction u(s_{j,i}), and F the support face in direction u(s_*). For any z∈F, optimality at s_{j,i} and at s_* implies

    (s_{j,i}−s_*)(z_{j,i,x}−z_x) ≤ 0.

Every cluster point of z_{j,i} lies in F by compactness and continuity of support values; since all slopes approach from the same strict side, each cluster point is the unique extreme-x endpoint of F (which may be a single point). A face of the form y−s_*x=constant has a unique point at either extreme x. Thus the finitely many z_{j,i} converge uniformly to the same point z_*. In particular they are pairwise close enough that their differences lie well inside D, and z_*≠0 since 0 is interior to D.

Fix j so large that these conclusions hold. Shift all intercepts up by a common τ>0 small enough to preserve every original closed incidence and turn all signed comparisons strict (finite number of pairs). The original unit-band weights may be retained, since the underlying edges did not change. Let p' be the transformed point above, and w_b=(0,b+τ). For small t>0 use red center t p' and blue center t w_b−z_{j,i}. Their difference is

    z_{j,i} + t(p'−w_b).

At a regular boundary point z with unique normal u, a fixed vector v with u·v<0 points strictly into D for sufficiently small positive steps, and one with u·v>0 points strictly outside D. For the first assertion, otherwise find t_k↓0 with z+t_kv outside int D, and supporting/separating unit normals u_k there with u_k·(z+t_kv)≥h_D(u_k). Compactness gives a limit supporting normal at z, equal to u after normalization. Since h_D(u_k)≥u_k·z, each u_k·v≥0, contradiction. The outside case is immediate from the support inequality. Apply to the finite set of strict line comparisons: the sign is exactly y−a_{j,i}x−(b+τ). As D=K−K, cross differences inside int D correspond to strict intersections and those outside D to strict nonintersections. Within each class all differences lie inside D for small t by the common limiting support center (red class converges to 0). All centers can be made distinct: within the red class injectivity of the map; within a slope, distinct intercepts; between slopes, their distinct regular normals imply distinct regular support points, preserved by taking t sufficiently small. The classes are separated since z_*≠0. All edge/nonedge and distinctness conditions are open, so independently perturb centers to rational coordinates in the original coordinate system, preserving the graph and its edge weights.

## 4. All-n lower bound with absolute constant

For T^d≥8, q=floor(T^d/4) satisfies T^d/8≤q≤T^d/4. The constructed graph has n_T=3(4T+1)q²≤(15/16)T^(1+2d)≤T^(1+2d) vertices and total unit-band edge weight at least

    Wq³ ≥ 4T(T^d/8)^3 = (1/128) T^(1+3d).

For sufficiently large n take T=floor(n^(1/(1+2d)))≥2, with T^d≥8. Then n_T≤n and T≥n^(1/(1+2d))/2. Since 1+3d≤4, the weight is at least (1/2048)n^((1+3d)/(1+2d)). To pad to n vertices, add distinct rational centers very close to a red center, retaining the two-clique property and all strict comparisons. Assign weight zero to edges incident to the new vertices. Restriction of any biclique to the old induced graph is a biclique (or empty-sided), so the lower-bound certificate survives. This proves the theorem.

## 5. Formal finite core and statement fidelity

[UnitBandAgent1.lean](../sims/UnitBandAgent1.lean), blob 1caca3668eaa3cfc7f9221911fa9ee1e78155001, imports the existing [A84 finite counting core](../sims/SmoothTranslateIncidenceAgent84.lean), blob dddf9e0dee446c136a58e64ab3d5c69943524ae6. With Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), run in sims:
    lean -o SmoothTranslateIncidenceAgent84.olean SmoothTranslateIncidenceAgent84.lean
    LEAN_PATH=. lean UnitBandAgent1.lean

Kernel PASS for unit_band_weight_cap, near_same_slope, near_same_x, no_right_band, floor_band, band_grid_near, band_grid_injective, band_grid_bounds. Axioms only subsets of propext, Classical.choice, Quot.sound. Points are integer pairs, lines have integer slope/intercept numerators with common positive denominator, near d expresses exactly 0≤A*x+B−d*y<d; slope and parallel separation expressed at corresponding integer scales. The full rectangle is an explicit hypothesis, lists have no duplicates, and pair count is the sum of near indicators. The grid injection and ordinate bounds provide the exact finite witness for unshifted rational slopes and integer intercepts.

For general real slopes in the proof, the finite graph and weights have an exact rational shadow: first shift all intercepts by a sufficiently small positive common rational τ, retaining the sign of each comparison to both gap thresholds 0 and 1 (equalities at those thresholds move to the correct side). Then rationally approximate each distinct real slope once, preserving these finitely many strict comparisons and the strict >2 slope separation. Parallel intercept gaps stay integers. A common denominator gives precisely the Lean model of the band cap. The analytic slope packing, convexity, real-to-rational transfer and passage to all n are given above; not claimed formalized in Lean.

The lower-bound mechanism credits the original boundary-incidence charging of the source and A84. Unit-width bands allow non-arithmetic slopes; fixed-scale iterative Assouad packing avoids subsequence-only and d−epsilon bounds. Independent review of this strengthened companion is requested. The d=0 case, sharpness for d<1, and removing the logarithm in the universal planar upper bound remain open. No new original count is asserted.
