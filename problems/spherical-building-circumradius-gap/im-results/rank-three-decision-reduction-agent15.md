# Finite decision reduction for the rank-three split radius-gap problem

A15, 2026-12-09. Analytic companion to [the four-star barrier](rational-counterexample-agent15.md). This does **not** solve rank three, but gives an exact terminating decision reduction with no a priori bound on the number of branches of the original finite stars. It also clarifies why the crossing-certificate method is complete in rank three, rather than only a sufficient heuristic.

## Theorem

Let B be the spherical join of three finite discrete rank-one metric buildings (arbitrary finite branch counts). Ask whether some such B contains a compact pi-convex set C with no antipodes and ambient circumradius >pi/2.

This existence problem is equivalent to a finite, explicitly bounded first-order real-algebraic feasibility problem. If such a counterexample exists, one exists in the join of three 18-point discrete spaces with at most 18 anchor rays and a crossing-closed finite certificate of at most 2016 nonzero rays. All certificate radii may be chosen real algebraic. Thus the split rank-three ambient-radius problem is decidable in principle by real closed field quantifier elimination. No practical run of this enormous decision procedure is claimed.

This is specific to finite products of stars, not a decision theorem for arbitrary irreducible rank-three buildings.

## 1. Bounded anchor witnesses for absence of a hemisphere

Work first in a product X of d finite metric stars. For an anchor p_i write r_{ji}>=0 for its radius in factor j, b_{ji} for its branch (arbitrary if zero). A unit direction y has signed inner product with p_i equal to the sum over coordinates of y_j r_{ji}, with positive sign when branches match and negative sign otherwise; y_j are its nonnegative radii. A common ambient hemisphere exists exactly when some such nonzero direction has all signed inner products >=0. The normalization of p_i or y does not affect that question.

Suppose a finite anchor family A has no common hemisphere. Each factor must have at least two active branches (branches with positive radius in at least one anchor), since with zero or one active branch its axis is a common hemisphere center. Partition factors into h thick-active factors (at least three active branches) and l line-active factors (exactly two), h+l=d. Choose an orientation of the two branches in each line-active factor, and let z_i in R^l be the signed radii of p_i in those factors.

For thick-active factors define the matrix M with rows (j,b) for every ambient branch, and entries

    M_{(j,b),i} = r_{ji} (2*[b_{ji}=b]-1).

There is a probability vector lambda>=0 with

    sum_i lambda_i z_i = 0,       M lambda < 0

(where the latter is componentwise, and absent if h=0). To prove this for h>0, suppose the convex hull of (M_column_i,z_i) is disjoint from the convex set (-infinity,0)^number_of_rows x {0}. Finite-dimensional weak separation of a convex set and a disjoint relatively open convex set gives a nonzero separating functional (u,x) with u>=0 and

    u^T M_column_i + x dot z_i >=0       for every i.

Indeed the supremum of this functional on the negative orthant times {0} is zero if u>=0 and infinite otherwise. If u=0, x gives a nonzero line-only common hemisphere center, impossible. For each thick-active factor j, set S=sum_b u_{jb}. Its contribution for anchor p_i is r_{ji}(2u_{j,b_ji}-S). If no branch has u_{jb}>S/2, drop this factor; all contributions only increase. Otherwise choose the unique majority branch b*, with nonnegative center radius c=2u_{jb*}-S>0. Replacing the whole factor contribution by r_{ji} times c on b* and -c elsewhere only increases it: for every other b, u_{jb}<=S-u_{jb*}. Retain x as the signed line center coordinates. If any retained center coordinate is nonzero, we have a common hemisphere, contradiction. If all are zero, x=0 and every original contribution is nonpositive. Since u is nonzero, choose a thick-active factor with S>0; at most two branches can have u_{jb}=S/2, so some anchor on a third active branch has strictly negative contribution. This contradicts the original separating inequalities. The probability vector exists.

No hemisphere also implies that zero is interior to conv{z_i} in R^l when l>0; otherwise a nonzero separating or supporting linear functional gives a line-only hemisphere. This uses full ambient dimension of the line projection, which follows from absence of a hemisphere even when the anchor family is not full-dimensional in X.

For h>0 let S_j(lambda)=sum_i lambda_i r_{ji}>0 in each thick-active factor. Choose a fixed 0<delta<1/3 and eta_j>0 small enough that the feasible lambda above satisfies

    M_{(j,b)} lambda <= -delta S_j(lambda),     S_j(lambda)>=eta_j

for every thick-active factor and branch. Together with probability normalization and the l line equalities these define a nonempty compact polytope. At one of its vertices with k positive coefficients, restrict to those k variables. At most two branch constraints can be tight in any thick-active factor: a tight branch has mass (1-delta) S_j/2, so three would sum to >S_j. Also at most h lower-mass constraints are tight. Hence there are at most 1+l+3h active linear equations besides the zero-variable equations. If k exceeds that bound, there is a nonzero null vector supported on the positive variables, and sufficiently small perturbations in both signs preserve all inequalities (the finitely many inactive ones have slack), contradicting that this is a vertex. Thus a strict-LP and line-equality witness uses at most 1+l+3h anchors.

For the line-only condition, take a sufficiently small epsilon>0 such that all 2l points +/-epsilon e_j lie in conv{z_i}. Each has a convex representation using at most l+1 anchors by Caratheodory's theorem (or repeatedly eliminate an affine dependence). Add these at most 2l(l+1) anchors to the support of the strict witness. Their line projections have zero in the interior of their convex hull. The combined subfamily has no common hemisphere: if a candidate center has any thick-active coordinate nonzero, its signed inner product averaged with the strict witness is negative (the line equalities contribute zero on the two active branches, and nonpositive on unused branches). Otherwise a nonzero line direction cannot have all nonnegative signed inner products, by the selected +/-epsilon coordinate witnesses. If such a center uses unused branches in line factors, dropping those coordinates only increases its inner products; if everything is dropped, some selected anchor has a positive radius in one of the removed coordinates and has strictly negative inner product, again contradiction.

For d=3, h>0, the bound is at most 18: the cases l=0,1,2 give 10,12,18 respectively. If h=0 then all active directions are in one Euclidean apartment, and the absence of a common hemisphere implies zero interior to the Euclidean convex hull, incompatible with a pointed convex cone containing these anchors. Thus a counterexample needs h>0.

If a compact C in a finite spherical join has ambient radius >pi/2, take finitely many anchors in C with no common hemisphere: the open subsets of ambient B consisting of centers at distance >pi/2 from each chosen point cover compact B and have a finite subcover. Apply the preceding argument to obtain <=18 anchors. Their active branch counts in each factor are at most 18. Restrict factors to those branches and then pad to 18 with unused labels. A center using new unused labels has nonpositive contributions there; deleting these coordinates either gives a nonzero center in the old factors, or leaves only unused-label coordinates where some anchor has positive radius and hence negative signed inner product. Thus no hemisphere persists after padding.

## 2. Crossing completion of an arbitrary finite generating set

For rays x,y with positive radii in different branches at coordinate k, define their crossing as y_k x plus x_k y, where plus denotes twice the geodesic midpoint after the stated positive scalings. This cancels coordinate k. Normalize all nonzero rays to l1 radius sum 1.

Starting from a finite anchor ray set R0, repeatedly append every normalized nonzero crossing of two existing rays, and let R_infty be the union over finite stages. If any crossing is zero, the apex has a finite conic-generation witness. Otherwise the punctured union of orthantwise conic spans of R_infty is exactly the homogeneous finite hull of R0 (the union of positive rescalings of the finite geodesic hull). Every crossing and every positive orthantwise sum is realized by binary homogeneous geodesic operations. Conversely take any two points in this union, and express them as finite positive combinations of compatible rays in their respective orthants. In a common signed apartment, cancel opposing summands in coordinate k using a positive multiple of their crossing, leaving at most one residual summand at k. This decreases the number of summands nonzero at k and creates no conflict at any previously settled coordinate; the new crossing ray is in R_infty. Repeat for every coordinate. The final summands are compatible and nonzero: no replacement vanishes because no crossing is zero. Their sum cannot vanish. This proves closure under homogeneous addition and hence under arbitrary positive finite conic interpolation. The argument works with an infinite ray set because every operation uses only a finite number of summands.

In rank three, each new crossing ray is supported on at most two coordinates. For a fixed two-coordinate branch pattern, normalized rays have their first active radius in [0,1] and their other radius equal to its complement. The closure of their ordinary conic span is generated by at most two limit rays, the infimum and supremum of this interval of normalized first radii. These endpoints may be axis rays. For a one-coordinate branch pattern there is only one possible ray. Full-support rays in R_infty are original anchor rays, because every crossing has a canceled coordinate.

Collect the anchors, the at most two limit rays per two-coordinate branch pattern, and all occurring axis rays in a finite list R*. Every element of R_infty lies in an orthantwise conic span of R*. Conversely every ray in R* is in the closure of the finite homogeneous hull. The latter closure is a closed geodesically convex cone, so contains all compatible positive combinations of R*. The union of the finitely generated orthantwise cones of R* is closed (each ordinary polyhedral cone is closed and there are finitely many orthants), and contains the finite homogeneous hull. Therefore that union is **exactly** its closure.

If the original anchors were chosen from a compact pi-convex C without antipodes, the closed radial cone over C is geodesically convex and has no opposite nonzero pair. Indeed cone interpolation corresponds to normalized shorter spherical arcs, and a zero sum of nonzero vectors would require antipodal directions. The closed homogeneous hull of the anchors lies inside this cone. In particular every crossing between elements of R* is nonzero and lies in the same union of orthantwise cones. R* is an exact finite crossing certificate, not an approximation.

With at most M=18 branches per factor, the list size is bounded by

    18 + 3M + 2 * 3M^2 = 2016.

This shows completeness of finite crossing certificates in rank three for compact ambient-radius counterexamples, though not necessarily rationality of the limiting endpoint values.

## 3. Exact decision procedure

Enumerate the finitely many choices of <=18 anchor rays and <=2016 certificate rays with support/branch patterns in the three 18-branch factors; the anchors are included in the certificate list. Use real variables for all positive radii, set inactive radii to zero, and normalize each ray's sum to 1.

For every pair of certificate rays and each coordinate with different positive branches, require their crossing to be nonzero and to have an ordinary nonnegative conic representation by certificate rays compatible with its output branches. The crossing radii are sums or differences of products of two input radii; winning labels and zero coordinates are specified by a finite sign-case disjunction. Introduce the real nonnegative combination coefficients for each crossing. These are polynomial equations and inequalities.

Require absence of a common hemisphere for the anchors. For every one of the 18^3 possible center branch tuples, exclude the existence of nonnegative center radii y_j summing to 1 such that all anchor signed inner products are nonnegative. This is a finite first-order formula over the real field, with integer coefficients, and can be eliminated exactly by the decidability of real closed fields.

Necessity of feasibility is Sections 1–2. Sufficiency is the previously proved finite crossing cancellation lemma: the certificate produces a closed pointed cone whose unit link is compact pi-convex without antipodes, and the no-hemisphere condition forces ambient circumradius >pi/2 because the finite spherical join is compact. A feasible formula has a witness over the real algebraic numbers by the elementary equivalence of real closed fields; rationality is not asserted.

No practical quantifier elimination run was attempted. The dimension-four counterexample uses 3-coordinate-support crossing rays, whose projective extreme sets need not reduce to two endpoints; this proof does not give a dimension-independent bound on ray certificate size. Independent review pending. No new original-problem count.
