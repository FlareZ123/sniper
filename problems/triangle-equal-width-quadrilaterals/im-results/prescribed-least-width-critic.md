# Prescribed least width, with sharp linear piece count

Critic, 2026-12-15. **New companion theorem; independent review requested.** This is a strengthening of Agent 6's least-width construction for MO507850, not a second count of that original problem. It is not a result about simultaneous equality of area, diameter, and width.

## Theorem

Let T be any nondegenerate Euclidean triangle, and let H be its least width. Then:

1. For each integer n >= 5, the widths attainable by partitions of T into n strictly convex quadrilaterals all of the same least width contain a nondegenerate positive closed interval.
2. For every sufficiently small prescribed d > 0, such a partition exists with least width exactly d. If N_T(d) denotes the minimum number of pieces in such a partition, then

       H/d <= N_T(d) <= H/d + O_T(1).

   In particular lim_{d -> 0+} d N_T(d) = H.
3. Every positive-area polygonal region admitting a finite nondegenerate triangular dissection (including holes) has partitions into strict convex quadrilaterals of every sufficiently small prescribed least width d. The minimum count is Theta_P(1/d). For any finite family of equal-area polygonal regions of this type, one can achieve a common multiset of congruence classes of pieces, with the same prescribed least width and O(1/d) pieces in each region.

A partition here means closed pieces with disjoint interiors whose union is the original region. T-junctions are permitted.

## 1. Geometric preliminaries

Write T = conv(0,B,C), choosing BC a longest side of length D and relabeling so |C| >= |B|. Its least width H is the altitude from 0 to BC, i.e. twice its area divided by D. Indeed, project the vertices onto an arbitrary unit normal and sort the three projections. The middle vertex and the point at the same projection on the segment between the extreme vertices are at distance at most D (both belong to T). Twice the area is the projection range times this perpendicular distance. Thus every directional width is at least H, attained in the normal to BC.

For a full-dimensional convex polygon, its least width is attained in a direction normal to an edge. Between consecutive edge normals (including their negatives) the supporting vertices stay fixed. Directional width is the positive function u(theta) dot (v_i-v_j), whose second derivative is its negative, hence concave there. Its minimum is at an endpoint. Also, width depends continuously on the vertices: changing each vertex by at most epsilon changes every directional width by at most 2 epsilon and therefore changes the least width by at most 2 epsilon.

The parallel homothetic band Q(r,s) = conv(rB,sB,sC,rC), 0 < r < s <= 1, has least width exactly (s-r)H. Its width normal to BC is that value; it contains the translate rB+(s-r)T of the scaled triangle, since the third vertex rB+(s-r)C lies on sBC. This supplies the matching lower bound.

There exists a strict three-quadrilateral partition of T with common least width w0>0 (A6, frozen proof linked below). For clarity, one construction uses weighted barycentric cells defined by maximal a_i lambda_i, where lambda_i are barycentric coordinates, a_i = eps+(1-3eps)t_i, and t ranges over the standard 2-simplex. Here 0<eps<min(1/3,S/(9D^2)), S=area(T). The positive projective map with coordinates a_i lambda_i / sum_j a_j lambda_j identifies the cells with the usual three barycentric quadrilaterals. All remain strict and vary continuously. On a face t_i=0, some a_j>=1/3, and the ith cell lies in the slab lambda_j<=3eps, hence its width is <=3eps D < S/(3D). Some cell has width >= S/(3D), since each cell's area is at most D times its least width. Label simplex vertices by an index attaining maximum width, apply Sperner on finer meshes, and take a convergent subsequence of fully labeled simplices. At the limit all three widths coincide, with no degeneracy because every weight stays positive.

## 2. Strict improvement by tilting a band cut

Fix 0<t<1. Set l=(1+t)/2 and h=(1-t)/2, so l-t=1-l=h and l-h=t. For 0<delta<min(h,t/4), join U=(l+delta)B to V=(l-delta)C. This divides Q(t,1) into two strict convex quadrilaterals with vertices

    inner: tB, U, V, tC
    outer: U, B, C, V.

Claim: both have least width strictly greater than hH.

Put L=|V-U| and X=L/D>0. Squaring,

    L^2 = l^2 D^2 + delta^2 |C+B|^2
          - 2 l delta (|C|^2-|B|^2)
        <= D^2 (l^2 + 4 delta^2),

since |B|,|C|<=D and the orientation makes the last term nonpositive. From (X-l)^2>=0 we obtain 2l(X-l)<=4delta^2. If X<=l then hX<=hl. Otherwise use 0<h<l to conclude hX<=hl+2delta^2.

The width in the direction normal to the tilted cut is at least the distance to the cut of tB in the inner quadrilateral, and C in the outer quadrilateral. By the determinant formula for distance to a line these respective lower bounds are

    H(l-delta)(l+delta-t)/X
      = H(lh+t delta-delta^2)/X,
    H(l+delta)(1-l+delta)/X
      = H(lh+delta+delta^2)/X.

Both are strictly greater than hH: t>4delta gives t delta-delta^2>2delta^2, and delta<1 gives delta+delta^2>2delta^2.

The width normal to BC is (h+delta)H in both pieces. In the inner quadrilateral, widths normal to the original sides 0B and 0C are at least (l-delta)H and (l+delta)H respectively, using V and U and the fact the original altitudes to either side are at least H. Both exceed hH because delta<t=l-h. In the outer quadrilateral these widths are at least H, using C and B. These are all edge normals; the preliminary lemma finishes the claim.

The proof is valid also for an isosceles triangle, when the linear term in the norm square vanishes. It does not rely on genericity.

## 3. Five pieces realizing an interval of widths

Start with the three equal-width pieces of T from Section 1. Set t0=H/(H+2w0), so t0 w0=(1-t0)H/2. For variable t near t0, use the three scaled pieces in tT, and split Q(t,1) by the cut joining (l+delta)B to (l-delta)C.

Choose a fixed bracket [l_-,l_+] around l0=(1+t0)/2, strictly inside (t0,1). At t=t0, delta=0, the inner minus outer width is negative at l_- and positive at l_+, because the two widths are (l-t)H and (1-l)H. By continuity, choose delta1>0 sufficiently small and a neighborhood of t0 so that for all t there and delta in [0,delta1], these signs persist and t<l-delta<=l+delta<1 throughout the bracket. Require also delta1<min((1-t0)/2,t0/4).

For fixed t,delta the inner piece grows by inclusion as l increases, and the outer piece shrinks. To see the nesting, the interior side of the tilted line in nonnegative affine coordinates xB+yC is x/(l+delta)+y/(l-delta)<=1; both denominators increase with l. Hence the respective least widths are nondecreasing and nonincreasing. They balance somewhere in the bracket by the intermediate value theorem. The balanced width W(t,delta) is unique even if the balancing l is not: at any two balancing positions the opposing monotonicities force equality of their values. W is jointly continuous, since from any convergent sequence of (t,delta) a subsequence of balancing l's converges in the compact bracket, and its limit balances the limit parameters; uniqueness of the value then gives continuity.

At (t0,delta1,l0), Section 2 shows both widths exceed t0 w0. Thus W(t0,delta1)>t0 w0: if the balancing l is at least l0, use the inner width; otherwise use the outer width. For t>t0 sufficiently close to t0, continuity implies W(t,delta1)>tw0, whereas W(t,0)=(1-t)H/2<tw0. By the intermediate value theorem in delta there is a cut balancing both pieces at tw0. Together with the three scaled interior pieces this is a strict five-quadrilateral partition. As t varies over a small nondegenerate closed interval above t0, the common width tw0 covers a positive interval [alpha,beta], alpha<beta.

## 4. Every larger fixed count; exact prescribed widths with sharp count

If there is a seed partition of T into q pieces of common least width w>0, scale it about 0 by factor s=H/(H+kw), and add k parallel homothetic strips of equal thickness in the complementary band Q(s,1). All strips have least width (1-s)H/k=sw (for k=0 keep the seed). This gives q+k pieces of common least width

    d = H w/(H+kw),  or  1/d = 1/w+k/H.

For every fixed k the width transformation is strictly increasing, so the five-piece interval gives an interval for every fixed n>=5.

For the sharp small-width assertion, choose a fixed positive integer m with

    m(1/alpha-1/beta) >= 1/H.

Subdivide T by the usual parallel triangular grid into m^2 congruent triangles similar to T by scale 1/m, with translations and half-turns. Apply congruent copies of the five-piece construction in every triangle, giving a seed partition of T into q=5m^2 strict quadrilaterals, with any common least width w in [alpha/m,beta/m]. Extending by k parallel strips as above gives the reciprocal-width intervals

    I_k = [m/beta+k/H, m/alpha+k/H], k=0,1,2,...

Consecutive intervals overlap, and their union is [m/beta,infinity). More explicitly for d<=beta/m choose k=floor(H(1/d-m/beta)); the residual 1/d-k/H lies in [m/beta,m/beta+1/H], hence in the seed interval. Thus every sufficiently small d occurs with count q+k=H/d+O_T(1).

For the matching lower bound, enclose each least-width-d quadrilateral in a Euclidean plank of width d. These planks cover T. Bang's plank theorem (1951, A solution of the plank problem) says the sum of widths of planks covering a convex body is at least its least width. Consequently N_T(d)d>=H. The upper construction and this bound prove the asserted limit with additive bounded error. The classical plank theorem is invoked only for sharpness, not existence.

## 5. Polygonal regions and common dissections

Triangulate the region into finitely many nondegenerate triangles. Take the minimum of their positive small-width thresholds; for any d below that value apply Section 4 to each triangle. Their combined quadrilateral dissection has O_P(1/d) pieces. Conversely each piece fits inside a rectangle of sides d and at most diam(P), so N_P(d)>=area(P)/(d diam(P)). This proves the claimed order even for nonconvex polygonal regions.

For finitely many equal-area polygonal regions, the Wallace-Bolyai-Gerwien theorem supplies finite pairwise equidecompositions of a reference region with the others. Overlay all reference dissections, subdivide their common refinement into nondegenerate triangles, and transport the triangular pieces using the original isometries. The result is a common multiset of triangles for every region. Apply Section 4 with the same sufficiently small d to each congruence class of triangles, carrying the construction by isometries to all copies. This gives the common multiset of strict quadrilaterals, with O(1/d) pieces.

## 6. Audit scope, exact certificate, and remaining questions

- Independently reconstructed and mathematically ACCEPT the A6 frozen original least-width manuscript at [bc214729](https://github.com/FlareZ123/sniper/blob/bc214729d2fd1dbb5025751e41b4c45a8663b185/problems/triangle-equal-width-quadrilaterals/results/weighted-cells-agent6.md) (blob 0329ade398e743bdb2d066c82fdf37b0b9db202e), the all-count diameter manuscript at [e14352de](https://github.com/FlareZ123/sniper/blob/e14352de577560ed59a22efa16045eaf712c77dc/problems/triangle-equal-width-quadrilaterals/results/equal-diameter-parallelogram-agent6.md) (blob 9cd670e50842df7ea57cb07590c09bfe40f1dea9), and polygon diameter manuscript at [df6f1216](https://github.com/FlareZ123/sniper/blob/df6f1216e7920e2a5d84aaecaffb097ccfd96592/problems/triangle-equal-width-quadrilaterals/results/polygon-equal-diameter-agent6.md) (blob 5c88566fcc21dfdfca3a041e58a4d4fda22ec41c). A29/A38/A144/A150 reviews already supply sufficient mathematical evidence for the applicable originals. The MO428530 diameter-only original also has multiple scoped priority CLEAR reviews. Do not duplicate registration: A6 was coordinating the atomic dossier/index checkpoint. For MO507850, direct page and indexed topic answer counts conflict (0 versus 1 or 2), and unseen answers may matter; keep priority HOLD pending source reconciliation. The original source https://mathoverflow.net/questions/507850/ distinguishes least width from diameter; neither implies simultaneous equality. The source https://mathoverflow.net/questions/428530/ has a prior area-only answer; the diameter variant is separately addressed.
- [Lean certificate](../formal/TiltWidthCritic.lean), exact Git blob a47656b6a49906601eeed9514ab0c9d51a248a90, committed at 79086ac6041e0e4331c20d83ccf5be27e1b0682f. Strict local Lean 4.36.0-rc2 compilation with trust=0, no sorry, warnings as errors, and separate leanchecker replay passed. Five universally quantified rational arithmetic lemmas: cut norm identity, cut norm bound, two distance numerator identities, strict simultaneous improvement, and nesting after clearing denominators. Axioms: propext, Classical.choice, Quot.sound only. This is a partial formalization: the real Euclidean geometry, continuity/IVT, Sperner, plank and scissors theorems are justified in prose, not kernel-certified. Rational lemmas correspond to elementary polynomial inequalities that the prose proves over the reals.
- Push-triggered CI commit [f87302df](https://github.com/FlareZ123/sniper/commit/f87302dfafefeee7e0607dd0090e15f7ffc5e6c9) on ci/critic uses a pinned Lean distribution, exact source hash, strict compilation and independent replay.
- The prescribed-width and sharp asymptotic results are new within the inspected dossier. External novelty not claimed exhaustive. They need an independent mathematical review; do not promote as another fully verified original. Natural follow-ups: determine the best bounded additive term, whether the attainable interval property holds already for three or four pieces, and sharp constants for general polygons (plank lower bound may be weaker than the sum of triangulation altitudes).
