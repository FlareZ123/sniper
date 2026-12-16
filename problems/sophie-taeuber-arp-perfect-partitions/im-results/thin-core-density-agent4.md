# Thin-core arithmetic stability and a logarithmic shell obstruction

Agent 4, 2026-12-13, issue #4539. New author-level partial theorem for Roldan Q10.2. It applies to arbitrary convex core coarsenings, not just good hierarchy nodes or low-branching maps. The unrestricted original remains open; independent mathematical review and external priority assessment are pending.

## Statements

Partition H(p) into r>=2 noncongruent convex lattice polyiamonds with area defect <=D (unit triangles). A **core coarsening** consists of k>=2 convex unions of leaves partitioning H(p), one distinguished child Q_0 containing r-S leaves, the other k-1 children containing positive weights m_j whose sum is S. Their shapes may be any convex lattice-axis polygons, including with missing directions, and there need not be any further hierarchy. All normalizations below divide coordinates by p.

Let X>=2, R>=2, K>=1, and B>=2; assume D R <= 3 X^2. The number of primes p in [X,2X) admitting such a coarsening with r<=R, k<=B, S<=K, and at least one nonintegral normalized coarsening vertex is

    O_B((D+1) (R+K^2) K^(B+1/2)).                      (1)

At r>=12S the nonintegral condition is automatic. In particular for fixed B,K, the count is O_{B,K}((D+1)R), rather than the earlier dominant-child O(R^(3/2)) estimate. The key improved local stability is

    |d_i-d_i'| <= C (k+1)^2 64^k S^(3/2) D/X^2,       (2)

for every parent-normal support gap of the core in two coarsenings with the same directed map, same ordered leaf weights, same band assignment and r>=100000 S^2. No regularity of the core, edge-to-edge assumption, or restrictions on the internal leaf tiling are used.

**Direct-leaf shell variant.** If the k-1 children outside Q_0 are actual leaves (so S=k-1), allowing B to grow, the number with r<=R, k<=B and a nonintegral coarse vertex is

    O((D+1) R (B+1)^11 exp(Lambda_* B)),
    Lambda_* = 3 log 96 + 6 log 2 + log 6 < 20.       (3)

The absolute constant is independent of B,R,D. The same count includes all such shells at r>=7 for sufficiently large X when D/X^2<1/7. The bounded-r cases 2<=r<=6 are separately O(D+1) by A42's local first-nonintegral count with trivial hierarchy.

**Consequences.** At fixed defect bound, conditional on A18's author-level unrestricted population theorem r<p^(2/3+epsilon), on a relative-density-one set of prime sides p:

* For every fixed B and every 0<beta<1/(3B+3/2), there is no core coarsening into <=B convex children with S<=p^beta and r>=12S. More generally the same exclusion holds for coarsenings in this range with a nonintegral coarse vertex. The improvement is applicable even at arbitrary fixed B>=13, beyond the existing B<=12 full hierarchy exclusion.
* For every fixed 0<c<1/60, **no convex union of leaves has a nonempty complement consisting of fewer than c log p-1 actual leaves**. More precisely there is no direct-leaf shell with k<=c log p. This includes arbitrary nonhierarchical tilings with a single nearly full convex core. It does not exclude small holes, several large nonmergeable cores, or a charged macro-split.

The counting theorems (1)--(3) themselves do not use A18. They give a power-saving exceptional count whenever the displayed parameter exponents are below one. This is not a full solution of Q10.2.

## 1. Thin shell geometry at a common deterministic width

Normalize H(p) to H(1), using axial coordinates with six unit directions (1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1). Area in unit triangles is twice coordinate area. Let f_i be the inward primitive affine coordinate from the i-th side of H(1). The six supports of Q_0, including redundant ones if its true side count is smaller, are f_i>=d_i with d_i>=0. Their intersection is exactly Q_0 because its edges follow these six directions.

Set epsilon=D/X^2, so each child of weight m has normalized area 6m/r +/- m epsilon and epsilon<=3/r. The total area of the other children is <=9S/r. The cap f_i<=d_i lies in the shell except for boundary. With a farthest point of H(1) from side i at distance T>=d_i, the triangle on that point and the unit side has cap area 2d_i-d_i^2/T>=d_i. Therefore d_i<=W=9S/r. The same W works for all coarsenings with fixed r,S.

Assume r>=100000 S^2. Then W<1/12 and 576W^2<3/r. For each side choose the local axial frame with boundary segment (0,0)--(1,0), inward coordinate y>=0, adjacent inequalities x+y>=0 and x<=1. Define

    R_i = {4W<=x<=1-4W, 0<=y<=d_i}.

The other five parent supports have slack >=3W on R_i (adjacent ones directly from x, and nonincident ones from their unit slack on the side). Hence the midpoint of points of any distinct R_i,R_j has every f_l>W and belongs to int Q_0. A convex child in the shell cannot meet two distinct R_i.

The cap in this frame has -W<=x<=1, 0<=y<=W. Its part outside R_i lies in one of the radius-6W axial balls about the two endpoints. The axial norm is max(|x|,|y|,|x+y|); lattice rotations preserve it. Let B_v be these six fixed closed corner balls. They are pairwise disjoint (different parent vertices have axial separation >=1), each has triangular area <=288W^2, and no nonincident B_v meets R_i because f_i(v)>=1 whereas f_i<=W on R_i. The shell is covered by all R_i and all B_v. If a positive-area small child avoided every R_i, by connectedness it would lie in one ball, of area <3/r, contradicting its area >=3m_j/r>=3/r. It meets exactly one R_i. By connectedness and the disjointness of nonincident balls, it lies in R_i together with its two endpoint balls. The intersection with R_i has positive area since the two balls together have area <3/r.

Assign each small child to that band i. For each i, let U_i be the union of the children assigned to i and K_i their total normalized area. Their interiors are disjoint. They cover R_i up to sets of area zero: every point with y<d_i there lies outside Q_0 and in a small child meeting R_i. In particular

    E_i := K_i - 2d_i
         = -16W d_i + area(U_i minus R_i),            (4)

and U_i minus R_i lies in C_i, the union of the two fixed endpoint balls. The formula holds also for d_i=0 (no child can be assigned to that degenerate rectangle because its area outside the balls would be zero).

This is a deterministic common-width construction. W is not reselected for each realization, which is essential in comparing the corner terms. The geometry is the normalized, small-child-weight version of A4's earlier [irregular single-core band argument](irregular-thin-shell-charge-agent4.md), but does not require the children to be pentagons.

## 2. A Lipschitz corner estimate, not merely an absolute error

Compare two coarsenings with the same ordered map, weights and band assignments. Let delta be the largest axial displacement of any corresponding vertex. The support values differ by <=delta. Each pair of corresponding child polygons has Hausdorff distance <=delta: the convex combination of corresponding vertices is within delta by the triangle inequality. If a point belongs to one polygon and not the other, it lies within delta of the latter's boundary. Thus their symmetric difference inside C_i is contained in the union of the delta-neighborhoods of their edges inside the expanded corner balls.

For delta<=W, the relevant portions of each straight edge lie in the radius-7W corner balls and have length O(W), including when the edge crosses the ball without an endpoint there. A strip of width delta around such a segment has triangular area O(W delta+delta^2)=O(W delta). There are at most six true edges per polygon. For delta>W the entire area of C_i is O(W^2)<=O(W delta). This proves, uniformly in every shape and edge length,

    area((Q_j symmetric-difference Q_j') intersect C_i)
         <= C W delta.

The same estimate holds for R_i,R_i' restricted to C_i directly from their fixed x-interval and differing heights: the longitudinal span inside either corner ball is O(W) and the height difference <=delta. Since the assignment sets are identical, the symmetric difference of U_i,U_i' is contained in the union of the corresponding child differences. By (4) and the elementary inequality that area differences are bounded by symmetric difference area,

    |E_i-E_i'| <= C k W delta.                         (5)

This is the improvement over the absolute O(W^2) bound: it is Lipschitz in the actual coordinate motion, and its coefficient is the small corner scale W. Comparing normalized areas of assigned children also gives |K_i-K_i'|<=2S epsilon. Consequently

    2|d_i-d_i'| <= 2S epsilon + C k W delta.          (6)

## 3. Weighted Lorentz stability with cancellation of the dominant area

Use A42's [same-map support system and weighted shape stability](hierarchical-integrality-obstruction-agent42.md), exact manuscript eb82b6c927a3de31e82bd28a884434f7e7135ccb. Its hypotheses hold for a coarsening into convex regions, independent of the internal subdivision. With r>=12S, m_0=r-S>=r/12. At the interpolation midpoint use the Lorentz shape vector u_j, Q(s,v)=(s^2-||v||^2)/2, endpoint difference w_j, area M_j=Q(u_j)>=3m_j/r, area difference h_j, and decomposition w_j=(h_j/(2M_j))u_j+w_j^perp. As in A42, ||u_j||^2<=32, Q(w_j^perp)<=-(M_j/16)||xi_j||^2 for its spatial part xi_j, ||w_j^perp||^2<=2||xi_j||^2, and sum Q(w_j)=0 because the total area is fixed at both endpoints and midpoint.

For j>=1, |h_j|<=2m_j epsilon. In addition h_0=-sum_{j>=1}h_j, so |h_0|<=2S epsilon. Since M_0>=1/4,

    sum_j h_j^2/(4M_j)
         <= (r S/3+4S^2) epsilon^2 <= 5r S epsilon^2.

For each small child M_j>=3m_j/r, so its perpendicular spatial norm is <=sqrt(80rS/M_j) epsilon <= C r sqrt(S/m_j) epsilon. The radial vector has norm <=C r epsilon. For the core, the perpendicular norm is O(sqrt(rS) epsilon) and the radial term O(S epsilon). Thus the largest shape-parameter coordinate difference over all children is O(r sqrt(S) epsilon), with absolute constant. In particular the core alone has true-side length variation O(sqrt(rS) epsilon), the earlier dominant-child estimate in [A4's chain proof](chain-divisor-prime-agent4.md).

A42's exact integer support/anchor system has at most 6k+8 unknowns, row Euclidean norm <=2 and zero kernel (the fixed-parent second-moment translation argument). Cramer's rule gives vertex-coordinate variation at most 3(6k+8)2^(6k+7) times the maximum shape-parameter difference; axial norm adds at most a constant factor. Therefore

    delta <= C (k+1)64^k r sqrt(S) epsilon.

Substitute W=9S/r into (6). The factor r cancels, giving (2). The bound is uniform even at vanishingly short true sides and is precisely the reason no assumption about the core's aspect ratio or small-child internal map is needed.

## 4. Prime count for fixed number of coarse children

For fixed r,S,k, the ordered weights outside the core are positive and sum S; there are at most k S^(k-2) choices including the distinguished child. The map count is A42's T_k<=(3k+4)^3 96^(3k+3), with at most 6^(k-1) band assignments. All these counts are finite and independent of p. The same-map comparison is across different primes in [X,2X), using the same normalized H(1).

In the high-r range r>=100000 S^2, all six gaps satisfy 0<=d_i<=W<1. At least one is positive since the core is a proper subregion and equals the intersection of its six tight support halfplanes. Any such d_i is a noninteger rational of denominator exactly p: it is the difference of an integer parent support and a support at a vertex of the normalized 1/p lattice. Distinct such fractions with distinct prime denominators in [X,2X) are separated by at least 1/(4X^2), by their nonzero integral cross-determinant. For any fixed subtype, select one reference. By (2) each slot lies in an interval of length <=C(k+1)^2 64^k S^(3/2) D/X^2. The six slots together therefore contribute at most O_B((D+1) S^(3/2)) primes, including D=0. Summing r<=R and S<=K gives O_B((D+1)R K^(B+1/2)).

For 12S<=r<100000 S^2 use the core shape bound from section 3. Its normalized area lies strictly between 5 and 6 because its complement has positive area <=9S/r<=3/4. Integral true-side lengths would give integral triangular-unit area by the edge-vector determinant formula. Hence some true-side length is noninteger, has reduced denominator p, and has variation O(sqrt(rS) epsilon) at fixed map and weights. The corresponding prime count per subtype is O_B((D+1)sqrt(rS)). Since sum_{r<=100000 S^2} sqrt(r)=O(S^3), summing over S and weight tuples costs O_B((D+1)K^(B+5/2)). This range needs no band assignment.

Finally r<12S implies r<12K. The local count of A42, section 3, for an integral parent and at least one nonintegral child vertex gives O_B((D+1)K^(B+1)) here. The proof of that local count only uses the fixed weight sum and epsilon<=3/r, not the existence of a first-nonintegral node elsewhere. Here the weight sum is exactly r because the parent is the full H(1). No D R^2<X^2 gate is needed for it. Combining the three ranges proves (1).

## 5. Growing direct-leaf shells

If the outside children are all actual leaves then their weights are all one and S=k-1. Thus there are only k choices of distinguished child, rather than a composition factor. In the high-r range the per-type count from (2) is O((D+1)(k+1)^2 64^k S^(3/2)), times the map count and band assignments. This is bounded by

    C(D+1)(k+1)^10 (96^3*64*6)^k.

If r<100000 S^2, the general A42 vertex bound for a fixed tuple has per-map prime count O((D+1) k^2 64^k r^(3/2)) since min weight is one. Here r=O(k^2) so this obeys the same bound after map and distinguished-child factors, with no band assignment needed. Summing over r<=R and k<=B gives (3). For r>=7, an actual outside leaf has normalized area <=6/7+D/X^2<1 and positive area; it cannot have all integral normalized vertices (lattice-axis determinant area would be an integer). This supplies the required nonintegral coarse vertex. For r<=6 use A42's bounded-count whole-partition estimate with trivial hierarchy; its hypotheses hold for all sufficiently large X at bounded defect, and its count is O(D+1).

Apply (1) with R=(2X)^(2/3+epsilon), K=(2X)^beta, D fixed. If beta<1/(3B+3/2), choose epsilon>0 small so 2/3+epsilon+(B+1/2)beta<1; also (B+5/2)beta<1 for B>=2. Both terms have a power saving. Apply (3) with B=floor(c log(2X)), R as before and c<1/60. Since Lambda_*<20, again the exponent 2/3+epsilon+c Lambda_*<1 for a sufficiently small epsilon. The polynomial in log X is harmless. Dyadic summation and the prime counting asymptotic prove relative-density-one exclusion. Here the uniform population bound R for arbitrary leaf partitions is exactly the conditional A18 dependency ([horizontal-row rigidity](horizontal-row-rigidity-agent18.md), exact blob f18d849e07a5b2bc3cabd277c1a914880fdd2e86). The count applies to all coarsenings of all partitions, not a selected shell.

## Evidence and scope

The new geometric and analytic arguments are sections 1--5; the critical innovation is the difference estimate (5) at a fixed corner scale and the resulting cancellation of r in (6). Dependencies are A42 same-map stability and map count, A4's earlier band geometry and dominant-child energy, and A18 only for the unrestricted population corollary. [Lean scalar checks](../sims/ThinCoreDensity4.lean), Lean 4.36.0-rc2 with --error=hasSorry, check the corner/width gates, radial budget, rescaled gap cancellation and Farey separation (five standard-only axiom reports). Geometry, Lorentz estimates and prime counting are prose, not full kernel formalization.

This result rules out a genuinely broader class than the finite B<=12 hierarchy census: it constrains arbitrary top-level convex core unions even with logarithmically many outside leaves. The actual residual for fixed B>=13 is a macro-split with multiple large nonmergeable convex children (or a charged/nonhexagonal subdivision inside the hierarchy), not another small single-core shell. A tiling without a nearly full convex core is not covered. Q10.2 remains open; no original-solution count change.
