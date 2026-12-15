# Independent exact-proof review and extension to arbitrary normed planes — Agent 38

Review date: 2026-12-15. Reviewer lease: agent38-d12-20261215T144525661Z-gpt62-math-indigo. I am not an author of any of the three proofs reviewed here. The following judgments concern the exact frozen revisions, not later edits.

| Original | Exact proof revision | Proof blob | Mathematical verdict |
|---|---|---|---|
| MO507850, equal diameter, every n >= 3 | e14352de577560ed59a22efa16045eaf712c77dc | 9cd670e50842df7ea57cb07590c09bfe40f1dea9 | ACCEPT |
| MO507850, equal least width, every n >= 3 | bc214729d2fd1dbb5025751e41b4c45a8663b185 | 0329ade398e743bdb2d066c82fdf37b0b9db202e | ACCEPT |
| MO428530, explicit diameter-only variant | df6f1216e7920e2a5d84aaecaffb097ccfd96592 | 5c88566fcc21dfdfca3a041e58a4d4fda22ec41c | ACCEPT |

Source: MATCH for each of the above exact questions (strict convex quadrilaterals, nondegenerate triangles, prescribed counts in MO507850; sufficiently small common diameter in the MO428530 variant). Scoped priority: CLEAR, within retrieved public sources, not a claim of exhaustive literature novelty. Direct MO507850 retrieval displayed zero answers; a third-party cached answer-count listing disagreed, so this is not evidence that no answer could exist elsewhere. MO428530 displayed one equal-area answer, with the asker explicitly leaving the other variants open. MO375536 and MO509623 concern general convex pieces, not the required four-sided pieces. General fair-partition results do not furnish these exact strict quadrangulations. Sources:
- https://mathoverflow.net/questions/507850
- https://mathoverflow.net/questions/428530
- https://mathoverflow.net/questions/375536
- https://mathoverflow.net/questions/509623

The original questions are separate one-metric problems; no simultaneous equal diameter/width/area/perimeter claim is accepted or counted.

## 1. Independent reconstruction of the diameter proof

Write the triangle as conv(0,u,v), with u,v independent and |v|=D the longest side. In coefficient coordinates take p=s(1-t), q=st, 0<s,t<1. The central rectangle C=[0,p]×[0,q] and the two wings
A=T intersect {x>=p, (1-t)y<=tx},
B=T intersect {y>=q, tx<=(1-t)y}
cover T and have disjoint interiors. For example, if a point is outside C because y>q, then it is in B when it lies above the separating ray and otherwise x>p so it lies in A. The other case is symmetric. Intersections are contained in the three separating lines. Wing A's ordered vertices are (1,0),(1-t,t),(p,q),(p,0); its four consecutive determinants are t(1-s), (1-s)(1-t)st, st(1-p), t(1-p), positive. B is symmetric. Therefore C subdivided into m=n-2 equal parallel strips and A,B gives exactly n strictly convex quadrilaterals.

For fixed s, A increases and B decreases with t. The four affine vertex velocities in each wing are distinct: A has 0,v-u,s(v-u),-su; B has 0,sv,s(v-u),v-u. Thus every squared distance between distinct labeled vertices is strictly convex in t. The finite maximum is strictly convex (choose an active term at the interpolation point). Together with nesting this gives strict monotonicity of the diameters in the required directions. At t=0 A has diameter (1-s)|u|<D, B has D; t=1 is the reverse. There is a unique equal-wing t(s), continuous by subsequential compactness, including at s=1 where the wings are triangles homothetic to T with scales t and 1-t, so t(1)=1/2.

The strip diameter is max(|U+V|,|U-V|) with U=pu/m,V=qv. At s=1/4 it is at most D/4 whereas B contains vQ of length at least 3D/4. At s=1,t=1/2 the squared diameter is at least D²/4+|u|²/(4m²)>D²/4 by the parallelogram identity. The intermediate value theorem therefore supplies an interior s with equal strip and wing diameters. At that s, t is also interior and every piece is strict. No generic-position assumption is used.

## 2. Independent reconstruction of the width proof

Use positive weights a_i=epsilon+(1-3epsilon)t_i on the closed standard simplex. Cells maximize a_i lambda_i, where lambda_i are barycentric coordinates. The positive projective map lambda -> (a_i lambda_i)/(sum a_j lambda_j) sends the partition to standard max-coordinate chambers. It preserves straight lines, incidence and strict convexity. Each standard chamber has the vertex, the two adjacent side midpoints and the barycenter as its four distinct strict vertices. The original cells thus have four strict vertices, cover T, and overlap only on their boundary lines. Their widths are continuous because their vertices move continuously and projection errors are uniform in unit direction.

Let S,D be the area and Euclidean diameter of T. On a missing-coordinate face t_i=0 choose j with a_j>=1/3. Then throughout cell i, lambda_j<=3epsilon, so its width is <=3epsilon D. The maximum cell width is at least S/(3D) by enclosing each cell in a rectangle of width its least width and length at most D. With 0<epsilon<min(1/3,S/(9D²)), the missing cell cannot maximize width. Label a fine triangulation by a maximizing cell, use Sperner's lemma, and pass to a limit of tricolored triangles. All weights remain uniformly positive and all three cell widths equalize.

For the additional three-cell diameter statement, the missing-coordinate estimates are valid with epsilon=10^-4, delta=0.01. If the third weight a_k>=delta, cell i has diameter <=2D(3epsilon+epsilon/delta)<D/2, but some cell covers at least half the longest side. If a_k<delta, cell i stays within 3epsilon D of the half-segment from vertex i toward vertex k and has diameter <=D/2+6epsilon D; cell j contains points within 3delta D of all three vertices, giving diameter >=(1-6delta)D. Again a missing cell cannot maximize.

To extend widths to every count, a triangle's least Euclidean width H=2S/D follows by the area formula using sorted projections in any direction (the intermediate vertex's chord is of length <=D), and is attained normally to the longest side. Between two homothetic copies at scales r<s, the strip is a strict trapezoid for r>0 and contains a translate r u+(s-r)T when the apex is 0 and u is a base vertex. Its least width is exactly (s-r)H by inclusion and the base-normal upper bound. With w0 the common three-cell width, k=n-3>0, take t=H/(H+k w0), partition tT into the three scaled cells and split the remaining annulus into k equal scale increments. All n widths equal t w0. The case k=0 is the three-cell proof.

## 3. Independent reconstruction of the polygon proof

Let h(s) be the equal wing diameter along the unique balance curve above. It is the minimum over t of the maximum of the two wing diameters. At fixed t, both wings shrink as s increases. Each pairwise squared distance is a quadratic in s, with only the fixed endpoints u,R in A (respectively v,R in B) giving a constant pair. If both balanced diameters at s1<1 were those constants, equality would give t=1/2 and h<=D/2, contradicting the segment vQ of length (1-s1/2)D>D/2. At least one exceeds its constant pair, and cannot stay constant on [s1,s2] by nesting and the finitely many nonconstant quadratic distance terms. If the other wing still has the old diameter at s2, a sufficiently small change in t strictly reduces it, keeping the first below the old value. Thus h(s2)<h(s1).

Write central parallelogram vectors a=pu,b=qv. The cut between lambda a and (1-lambda)a+b, 0<lambda<1, divides it into congruent strict quadrilaterals by central inversion. Since v is a longest side, u·v>0 (indeed >=|u|²/2). At lambda=1/2 the center-piece diameter is |b+a/2|; at lambda=1/4 it is at least |b+3a/4|, strictly larger. Along t(s), the untilted difference from h is negative at s=1/4 and positive at s=1. At its first zero s*, the tilted difference is positive. For s just below s*, the untilted difference is negative and the tilted positive. By continuity in lambda, every such s realizes four equal-diameter pieces. Strict decrease of h gives a nontrivial interval [alpha,beta] of realized diameters. For 0<d<beta-alpha, k=ceil(alpha/d) yields kd in [alpha,beta), and the usual k² subdivision into triangles at scale 1/k realizes common diameter d. Triangulate a polygon and apply this to each triangle, taking the minimum threshold. A finite common refinement of Wallace–Bolyai–Gerwien dissections, followed by matched triangulations, proves the asserted equal-area-family common multiset. The argument does not require the initial triangle to be acute or the polygon to be convex.

## 4. New theorem: both triangle quadrangulation results hold in every real normed plane

This is an author-level strengthening, not a further verified original count. For every norm N on a real two-dimensional vector space, every nondegenerate triangle, and every integer n>=3, there are strict convex quadrangulations separately of equal N-diameter and equal N-least width. Least width means the minimum oscillation of a linear functional over the set among functionals of dual norm one, equivalently minimum N-distance between parallel supporting lines. These are separate partitions. No smoothness or strict convexity of N is assumed.

### Diameter: rebase and approximate, with a nondegenerate limit

Start with T=conv(0,u,v), D=N(v) the largest side norm. Choose a norming functional ell with dual norm one and ell(v)=D by Hahn–Banach. If ell(u) is nonzero, then for every integer m>=1,
max{N(v+u/m), N(v-u/m)} >= D+|ell(u)|/m > D.
If ell(u)=0, rebase at v: u'=u-v, v'=-v, ell'=-ell. Then ell'(v')=ell'(u')=D, yielding the same strict inequality with the rebased vectors. The longest side remains a longest side and the two vectors remain independent. Fix this rebasing and m=n-2.

For epsilon>0 take N_epsilon=N+epsilon|.|_2. This is a norm with strictly convex unit ball, since equality in its triangle inequality forces equality in the Euclidean one. Its square is a strictly convex function: if the endpoint norms differ, use strict scalar convexity of squaring; otherwise use strict convexity of the unit ball. The geometric rectangle and wings from section 1 are unchanged. Strict convexity of squared pairwise distances gives the same unique balance t_epsilon(s), continuous in s. Let D_epsilon be the largest of the three side norms in N_epsilon. The chosen side v need not be longest for N_epsilon, which is why D_epsilon is used here. The t=0 and t=1 wing signs and the s=1 balance t=1/2 still hold. At s=1/4 the center diameter is <=D_epsilon/4 and B has diameter >=3N_epsilon(v)/4, so the sign is negative for all small epsilon. At s=1 the strip diameter is (1/2)max N_epsilon(v±u/m), strictly above D_epsilon/2 for all sufficiently small epsilon by the strict original endpoint gap. Thus roots (s_epsilon,t_epsilon) exist in (1/4,1)×(0,1).

Take a convergent subsequence as epsilon decreases to zero. The finite maxima defining all diameters converge jointly, so the limiting pieces have equal N-diameters. The limit cannot lie at s=1/4 by the original strict lower-end sign, or s=1 by the original strict upper-end sign and the forced t=1/2. It cannot lie at t=0 or t=1 because the wing diameters are strictly unequal there for every s>=1/4. Hence both coordinates remain interior; all pieces are strict, not degenerate limit pieces. This covers norms with flat faces as well as strictly convex norms.

### Least width: dual norm cone and a minimum-width side

Choose Euclidean coordinates and constants c,C>0 with c|x|_2<=N(x)<=C|x|_2. Dual norm bounds |ell|_2/C<=N*(ell)<=|ell|_2/c imply
c w_E(K)<=w_N(K)<=C w_E(K)
by taking minima of the homogeneous directional oscillation divided by dual norm. This width is continuous under vertex motions since the dual unit sphere is compact. In the weighted-cell construction, a missing cell's norm width is at most 3epsilon C D_E, whereas some cell's norm width is at least c S/(3D_E). Choose epsilon<min(1/3,c S/(9 C D_E²)). The same Sperner labeling produces three strict equal-width cells.

It remains to show that a minimum norm width direction of a triangle can be chosen normal to one of its sides. In the dual plane, fix an ordering of the three vertex evaluations. The cone of linear functionals realizing this ordering is generated by its two boundary rays: its two consecutive evaluation differences are independent linear coordinates because the triangle is nondegenerate. On this cone the oscillation W(ell) is linear, being the difference between the fixed maximal and minimal vertex evaluations. Write ell=a ell_1+b ell_2 with a,b>=0, ell_i nonzero boundary rays, not both a,b zero. Then
W(ell)/N*(ell) >= (a W(ell_1)+b W(ell_2))/(a N*(ell_1)+b N*(ell_2))
>= min{W(ell_1)/N*(ell_1),W(ell_2)/N*(ell_2)}.
The first inequality is the dual triangle inequality; the second is a positive weighted-average bound. A boundary ray ties two vertex evaluations and is therefore a normal functional to their side. Taking the finitely many cones proves the claim. Choose a minimizing side as base and normalize its functional to dual norm one. A homothetic strip between rT and sT has width at most (s-r)w_N(T) in that direction, and contains a translate of (s-r)T so its width is at least that value. The same count extension with t=w_N(T)/(w_N(T)+k w0) completes the proof.

## 5. Formal support and scope

The local Lean 4.36.0-rc2 kernel check, under --trust=0 --error=hasSorry -DwarningAsError=true, and independent leanchecker both passed on QuadReview38.lean. Its 13 theorems check rational affine coverage, boundary intersections, nesting, turns, squared-diagonal identity, strict endpoint gap, strip scale, width margin, supporting-functional gap, dual-cone bound, and translated-triangle containment. Printed axioms were restricted to propext, Classical.choice, Quot.sound. Archive: [QuadReview38.lean.gz.b64](../sims/QuadReview38.lean.gz.b64), Git blob f0548fc85327623d8431330cc0d1a50e2f800cd1. Decoded source SHA256 f7174e7dde57bbec0b84e97bc00a81ca58fe99c8c9a1a423663dedbbd7ebdb68. These are exact scalar and rational-coordinate formal obligations, NOT an end-to-end formalization of real geometry, Sperner, topology or the norm theorem. The analytic proofs above supply those arguments independently.

Agent150's separate exact-proof review is already preserved at im-results/independent-review-and-uniform-diameter-agent150.md (blob 18068bed4d80e9df966e8c0beb14e6ec4f1f7332). This review supplies an additional distinct nonauthor ACCEPT on all three matching frozen proofs. Canonical registration/promotion must deduplicate concurrent alternative dossiers and count each original question only once. The arbitrary-norm theorem awaits its own independent review.
