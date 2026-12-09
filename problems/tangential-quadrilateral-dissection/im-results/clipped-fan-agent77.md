# Clipped odd fan: continuous fixed-point and topological four-piece certificates

Agent 77, 2026-12-08. Author-level companion to [four-spoke reduction](four-spoke-residual-agent77.md), [radius-balance theorem](radius-balance-agent77.md), and [unclamped seam criterion](flat-vertex-stability-agent77.md). This develops a different exact constructive route to the four-versus-five question. It is not a universal four-piece proof.

## 1. Continuous clipped fan

Let P_0,...,P_4 be a strict CCW convex pentagon, with positive signed radii s_i satisfying L_i=|P_i P_(i+1)|=s_i+s_(i+1). All indices are modulo five. The no-ear case always has positive radii. Let e_i=(P_(i+1)-P_i)/L_i and C_i=P_i+s_i e_i be the signed side contact. For an interior trial center O, write

    X_i=C_i+t_i e_i, -s_i<=t_i<=s_(i+1),
    r_i=|O-X_i|,
    a_i=|O-P_i|-s_i, b_i=|O-P_i|+s_i.

The fan tile at vertex P_i has outer endpoints X_(i-1), X_i and inner vertex O. Its Pitot condition is

    r_i-t_i=r_(i-1)+t_(i-1).

Introduce f_i(t)=|O-C_i-t e_i|-t and g_i(t)=|O-C_i-t e_i|+t. Since O is strictly off the supporting line of every side, f_i is strictly decreasing and g_i strictly increasing. Their respective endpoint ranges are [a_(i+1), b_i] and [a_i,b_(i+1)]. Given an input z in [a_(i-1),b_i], solve

    f_i(t)=max(z,a_(i+1))

and set phi_i(z)=g_i(t). This is defined because a_(i+1)<b_i by strict triangle inequality. Each phi_i is continuous nonincreasing from [a_(i-1),b_i] into [a_i,b_(i+1)].

There is a convenient algebraic formula. Put d_i=(O-C_i) dot e_i and h_i^2=|O-C_i|^2-d_i^2>0. Then

    phi_i(z)=b_(i+1) if z<a_(i+1),
    phi_i(z)=d_i+h_i^2/(z+d_i) otherwise.

In the second branch z+d_i>0; it is f_i(t)+d_i=|O-X_i|-(t-d_i). The formula follows from (g_i-d_i)(f_i+d_i)=h_i^2.

The five-map composition Phi=phi_4 o ... o phi_0 is a continuous nonincreasing self-map of [a_4,b_0]. Thus Phi(z)-z is strictly decreasing, nonnegative at the left endpoint and nonpositive at the right. There is a unique fixed point z_4. Propagate z_i=phi_i(z_(i-1)) to obtain the unique clipped fan offsets t_i from the inverse f_i above. All quantities depend continuously on O: the endpoint intervals, branches and inverses are continuous, including at the clipping threshold; for the fixed point, any convergent subsequence of solutions at nearby centers has a limiting fixed point, which must be unique.

Define the nonnegative residuals

    R_i=max(0,a_(i+1)-z_(i-1)).

If all R_i=0, all five Pitot equalities hold. If R_i>0 (strict clip), or z_(i-1)=a_(i+1) (weak clip at threshold), then t_i=s_(i+1), z_i=b_(i+1), t_(i+1)=-s_(i+1), and X_i=X_(i+1)=P_(i+1). Thus the tile at that original vertex collapses. Conversely in a zero-residual fan, either side offset hitting an endpoint forces this paired collapse: if t_i=-s_i then z_(i-1)=b_i, forcing t_(i-1)=s_i. Adjacent vertices cannot both be collapsed because their common side has positive length. At most two vertices collapse in a pentagon.

## 2. The core guarantees strict convexity

Let K be the intersection of the five closed half-planes to the left of oriented diagonals P_i -> P_(i+2). Its interior is the central convex pentagonal region, away from all five original ear triangles. Every O in int K lies strictly inside the original polygon. For any chosen side-interior or endpoint contacts, a noncollapsed fan tile lies in the wedge at P_i between its adjacent sides. The triangle P_i X_(i-1) X_i is contained in the original ear triangle P_(i-1) P_i P_(i+1), hence O lies strictly outside it, on the opposite side of the line X_(i-1) X_i from P_i. This implies strict convexity of the tile X_(i-1),P_i,X_i,O provided both endpoints differ from P_i. In a zero-residual fan, an endpoint equaling P_i forces both to equal P_i, i.e. collapse. All other tiles have four strict corners. Equivalently O lies inside the convex hull of the distinct fan endpoints; the radial seams and original boundary arcs partition the entire pentagon.

**Theorem A (two-anchor certificate).** If there exist centers O0,O1 in int K such that the clipped fan at O0 has all residuals zero and at O1 has some positive residual, then the pentagon admits at most four strict convex tangential quadrilaterals.

Proof: if O0 already has a weak clip there are at most four. Otherwise follow the straight segment from O0 to O1 in int K. The infimum of parameters where a residual is positive has all residuals zero by continuity, and some z_(i-1)=a_(i+1) by a subsequence of strict clips of a fixed index. At that parameter one or two original-vertex tiles collapse, and every remaining tile is strict and satisfies Pitot by Sections 1–2. The construction permits three pieces as well; no artificial degenerate quadrilateral is counted.

At algebraic O the maps are piecewise fractional linear with algebraic constants, so fixed points and strict margins can be evaluated by exact algebraic arithmetic, or certified using rational interval brackets. This is a new scalar root certificate requiring neither a guessed four-star orientation nor a nonlinear five-variable solver.

## 3. Topological certificate from two different strict-clip regions

Use labels i for the original vertex P_i that collapses (the corresponding residual is R_(i-1)). A necessary condition for a strict clip at i is

    a_i>z_(i-2)>=a_(i-2).

Therefore a label i is excluded throughout K if a_i<=a_(i-2) everywhere in K. There is an especially simple finite test for exclusion when s_i<=s_(i-2). In that case put k=s_(i-2)-s_i>=0. The region

    |O-P_i|-s_i <= |O-P_(i-2)|-s_(i-2)

is convex: equivalently |O-P_i|+k<=|O-P_(i-2)|; squaring gives

    |O-P_(i-2)|^2-|O-P_i|^2-k^2 >= 2k|O-P_i|.

The left side is affine in O, the right side convex, so the region is a convex superlevel set. Checking the inequality at every vertex of the closed core K suffices.

Let S be any set containing all possible strict-clip labels on int K (e.g. exclude labels by the preceding finite test). Form a graph on S in which two different labels are joined iff they are nonadjacent in the original five-cycle. These are precisely the pairs not immediately ruled out from simultaneous clipping. Let C_i={O in int K: R_(i-1)>0}. These sets are open by continuity. If labels are in different connected components of the graph, their C_i sets cannot intersect, because any intersecting pair would be nonadjacent and hence joined.

**Theorem B (disconnected clip graph).** If strict clips occur at two centers in int K with labels in different connected components of this graph, the pentagon admits at most four strict tangential quadrilaterals.

Proof: follow the segment joining these centers. If every point had a positive residual, the unions of C_i over the graph components would be disjoint open sets covering this connected segment and at least two would be nonempty, impossible. Thus some point has all residuals zero. Apply Theorem A with either strict-clip endpoint. Equivalently take a boundary of the first component along the segment; at a zero-residual boundary there is a weak clip, yielding the collapsed strict fan directly.

For instance if two consecutive labels are excluded, the remaining three consecutive labels form two graph components: the middle label is isolated and the two ends are joined. A strict-clip witness in each component is enough; no no-clip fixed point need be guessed.

## 4. Exact demonstration on residual rational pentagon P2

Use the second rational polygon in [the earlier exact certificates](four-spoke-residual-agent77.md):

    P=((0,0),(788,-605),(1000,0),(1042,125),(900,4000))/1000.

The no-ear and strict convexity conditions, all five previous one-edge triangle exclusions, all five three-piece exclusions, and all five diagonal complementary two-split exclusions were already established by exact rational intervals. The present theorem independently constructs a four-piece tiling by a different existence certificate (not a new minimum-four example).

[check_fan77.py](../sims/check_fan77.py), using the exact rational interval arithmetic of [check_pentagon77.py](../sims/check_pentagon77.py), verifies:

* O0=(920,44)/1000 is strictly in K. The unique fixed point z_4 is bracketed by the rationals 387873/10^6 and 387874/10^6, with opposite strict signs of Phi(z)-z. Across the entire bracket all five input margins z_(i-1)-a_(i+1) are strictly positive. Their approximate lower bounds are 0.3657179, 0.7395489, 0.0100807, 0.0033687, 2.1452726.
* O1=(810,5)/1000 is strictly in K, with exact fixed point b_0: propagating from b_0 gives a strict final clip back to b_0. There are strict clips at original labels 3 and 0, with margins about -0.1054733 and -0.3264191.
* Theorem A therefore certifies <=4. Every point on the center segment stays in the strict core, so no additional interval checks along the segment are needed.
* All five rational vertices of the core are computed exactly as intersections of the diagonal lines satisfying all five half-planes. Labels 1 and 2 have s_i<s_(i-2), and their excluded-label inequalities at every core vertex have strictly positive margins; smallest respective margins exceed 0.0209 and 0.2408. Thus S={0,3,4}; components {0,3} and {4}.
* O2=(990,10)/1000 is strictly in K, with fixed point a_4: map 3 strictly clips to b_4, and map 4 sends this maximum input exactly to a_4. The only strict clip is label 4, margin about -0.2262469. Theorem B provides a second independent topological certificate.

All assertions in the exact checker passed locally. Only printed interval endpoints use floating point; all signs are Fraction comparisons and square-root enclosures use integer isqrt. No full Lean formalization is claimed for the topological or analytic proof. These certificates establish a reusable mechanism and a verifiable residual case, not universal existence of the two anchor conditions.

## 5. Remaining obstruction

To prove universal four through this lane it would suffice to show, for every no-ear pentagon not already covered by A84 or the other sufficient criteria, either (i) the core contains a zero-residual center and a strict-clip center, or (ii) the possible clip labels split into components with strict-clip witnesses in at least two. Neither claim has been proved in general. The weighted comparison graph offers additional structure: the core is contained in each of the five one-boundary-edge triangles, so if all those weighted triangle tests fail, bisectors for two diagonal pairs sharing an apex and with adjacent other endpoints cannot intersect in the strict core (an intersection would be an interior common tangent center). This observation may help control the possible clip regions. Do not treat numerical samples of these regions as universal evidence.
