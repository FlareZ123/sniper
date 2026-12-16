# Vertical-slice elimination of all graph translations (Agent 108)

2026-12-10, Director issue [#4450](https://github.com/FlareZ123/sniper/issues/4450). Author-level structural theorem and exact local certificate. It does not improve the complete global 29/80 lower bound or solve Question 5.3.

## 1. Exact fixed-ordinate LP

Let finitely many oriented rational piecewise-linear test graphs have knots (t_ij,f_ij), 0=t_i0<...<t_i,k=1, with endpoints zero. Each placement has knots

    (s_i+t_ij, y_ij),   y_ij=f_ij+(1-t_ij)e_i0+t_ij e_i1.

For now the two endpoint ordinates per graph are fixed, but all horizontal translations s_i vary, including any prescribed intervals [a_i,b_i]. One graph is anchored, s_0=0. Let z_0<...<z_m be all distinct y_ij. If m=0 the hull is horizontal and has zero area (translation feasibility alone suffices). Otherwise introduce lower and upper horizontal slice coordinates L_j,U_j at height z_j. Impose discrete convexity of L and concavity of U: with a=z_j-z_(j-1), b=z_(j+1)-z_j,

    b L_(j-1) - (a+b)L_j + a L_(j+1) >= 0,
    b U_(j-1) - (a+b)U_j + a U_(j+1) <= 0.

Require L<=U at the extreme levels; the interpolated thickness is concave, so this implies it at every level. The objective is exactly the trapezoid integral of U-L. At each knot of graph i in level j, the necessary and sufficient shift bounds are

    L_j - t_ij <= s_i <= U_j - t_ij.

Therefore eliminate s_i completely: every lower bound must be <= every upper bound, including the prescribed constant interval endpoints a_i,b_i. In particular every within-graph ordered knot pair (k,l) gives

    L_(level k) - U_(level l) <= t_ik - t_il.

Tied ordinates are not perturbed or assigned an arbitrary order: all corresponding bounds are imposed at the same slice. There is no need to enumerate cross-graph vertex pairs or guess a hull triangulation.

A bound max(s_i)-min(s_i)<=D is also exactly eliminable. Once each graph's intersection is the interval [ell_i,u_i], the condition is precisely ell_i<=u_i and ell_i-u_j<=D for all i,j. Necessity follows from any feasible shifts. For sufficiency set M=max_i ell_i, r=M-D, and choose s_i=max(ell_i,r). It lies in both intervals [ell_i,u_i] and [r,r+D]. The anchor is included as [0,0]. An efficient extended formulation keeps a single shared window variable r in [-D,0], inserts r among every graph's lower bounds and r+D among its upper bounds, and then compares each within-graph pair of bounds. This eliminates every individual graph translation while avoiding the full cross-graph Cartesian product.

The LP equals the minimum hull area for the prescribed ordinates and shift constraints. Indeed any actual hull gives convex/concave slice data satisfying the LP, and its area is at least the trapezoid integral (equality holds here because all hull vertex heights are in the levels). Conversely any feasible LP point gives a convex polygon by linear interpolation of L and U. Interval intersection constructs all shifts, so all knots and thus every polygonal graph lie inside it. The polygon's area is exactly the objective. For bounded shift intervals [-D,D] and the anchored graph, restricting all L,U to [-D,1+D] preserves the optimum: every actual selected hull lies in this strip, and any reconstructed feasible polygon contains a selected hull. This proves an exact finite LP, including ties, without midpoint-shift branching.

## 2. Penalty-free vertical-box relaxation

Now let each pair (e_i0,e_i1) vary in a closed rational rectangle E_i; orientations and shift intervals remain fixed. At a fixed sample height z, for a pair of knots a,b of the SAME graph whose ordinates always bracket z (y_a<=z<=y_b throughout E_i), the horizontal intercept of their chord is

    s_i + t_a + (t_b-t_a)(z-y_a)/(y_b-y_a).

When the denominator is positive at all four corners, its offset has exact extrema at rectangle corners. In fact write an interior point of the rectangle as a convex combination of the corners. The numerator and denominator are affine; the ratio is a convex combination of the corner ratios with weights proportional to the positive denominators times the original weights. This holds equally for t_b<t_a. If some corner has zero denominator, use the safe interval [min(t_a,t_b),max(t_a,t_b)]; in an actual tie the entire segment lies at z and an endpoint is a valid witness. A vertex whose ordinate is constantly z supplies the singleton offset t_a.

For every such guaranteed witness let [p,q] contain its offset. The actual hull slice necessarily has U(z)>=s_i+p and L(z)<=s_i+q. Take P_i(z)=max p and Q_i(z)=min q over witnesses of graph i. These need not satisfy P_i>=Q_i: they are relaxed bounds, not asserted slice endpoints. Insert L(z)-Q_i(z) among lower shift bounds and U(z)-P_i(z) among upper bounds. Eliminate all shifts exactly as above. Retain only sample heights having at least one guaranteed witness. For every actual placement in the box all retained levels are in the hull's ordinate range, so actual convex/concave slices satisfy the resulting LP. Its trapezoid objective is a lower bound for the actual area on these levels, hence for the full hull area. No vertical padding penalty appears.

Any finite sample set is valid. The implemented default is all corner knot ordinates and their midpoint ordinates, dropping unsupported levels. For a point rectangle this includes every actual knot height, so the LP is exact by section 1. For nested boxes, a common fixed set of retained sample heights and witnesses gives monotonically strengthening lower constraints; additional valid levels can only strengthen the trapezoid lower bound by discrete concavity of width. At tied/collapsing vertical levels no uniform convergence of the penalty-free scheme alone is claimed.

The bounded-variable dual is entirely rational. For rows A x<=b, objective c.x, bounds alpha_j<=x_j<=beta_j, and any nonnegative rational row weights w,

    c.x >= -w.b + sum_j min(alpha_j R_j,beta_j R_j),
    R = c + A^T w.

This follows by subtracting w.Ax and using the interval bounds. The checker uses Fraction only; a numerical optimizer merely proposes weights. Neither floating-point infeasibility nor numerical optimality is evidence. The graph-specific pair constraints can be large but admit exact separation: at a proposed point, only the maximum lower and minimum upper bounds of each graph need be compared. A violated pair yields a new row; a subset of rows always gives a valid relaxation.

## 3. Safe midpoint alternative and a strict improvement

In the thin-worm normalization of [A98](improved-global-lower-agent98.md), a selected hull containing the centered tent has maximum vertical thickness at least 1/2, even after affine vertical addition. Concavity of thickness gives area A>=W/4, where W is horizontal width. Thus if A<T, W<4T, D=4T-1 bounds the shift range, and all horizontal slice extrema of the selected hull are in [-D,1+D] after anchoring. These facts apply to all witnesses below because the literal family includes that tent.

If endpoint ordinates are rounded to their midpoints with max error delta, every knot moves vertically by at most delta (affine interpolation of endpoint errors). The midpoint graphs lie in the actual hull K plus the vertical segment [-delta,delta]. Cavalieri or direct slice integration in the horizontal direction gives area of the expansion A+2 delta W <=(1+8 delta) A. Hence a fixed-ordinate LP lower bound B at the midpoint transfers to A>=B/(1+8 delta). This gives a uniform fallback even at tied levels. It is not a claim that the midpoint minimizes area.

There is a strict, exact comparison on the first six-graph shift box of [A98 flow_examples98.py](../sims/lifted_lower98/flow_examples98.py) (source blob 9b2b6dc7c10e760b633c1722d0976ab8c870c416). The literal independent fixture reproduces these oriented shapes, checks their energies, fixes the parabola anchor, and uses the endpoint centers (in units 1/100000)

    (0,0), (21463,9195), (-8019,621), (15962,-5),
    (5808,-124), (-8391,248).

The five nonanchor endpoint rectangles have radius delta=1/200 in each coordinate. With T=73/200, D=4T-1, the robust LP has 108 levels, 217 variables (including the shared window) and 47,849 rows. The literal 216 nonnegative rational row weights verify the exact lower bound

    19537751792567447091199999928370182243
    /53453852850810094355109937500000000000
    = 0.36550689521104096... > 73/200.

At the vertical midpoint and horizontal shift midpoints, an exact feasible selected hull has area 3385560149/8960000000 = 0.37785269520089... . Dividing this upper bound on the exact midpoint optimum by 1+8 delta gives 0.36331989923... <73/200. Consequently even an exact optimal midpoint LP cannot certify this product box at threshold 73/200 using the uniform padding factor, whereas the penalty-free LP does. This is a local box already covered by A98's separate horizontal-flow method; the novelty is the vertical-box certificate and exact shift elimination, not a new global threshold.

## 4. Reproduction and limits

From the problem directory run, with assertions enabled:

    python3 sims/lifted_lower98/check_vertical_slice108.py

The checker reconstructs all rational rows and their exact dual, verifies every graph's unit Sobolev energy, and computes the feasible midpoint hull by rational monotone chain. It needs no NumPy, SciPy, or original graph-pool file. The optional proposal routine in vertical_slice108.py uses HiGHS and must never be treated as a proof without dual replay.

[Lean scalar file](../sims/SliceShift108.lean) checks six declarations: interval intersection, bounded interval intersection, midpoint transfer arithmetic, common shift window sufficiency, positive-denominator corner mixture, and per-coordinate bounded dual residual. Lean 4.36.0-rc2 with warnings-as-errors passes; all six report only propext, Classical.choice and Quot.sound. The Euclidean slice geometry, corner-height construction and the finite rational row replay remain written/exact Python, not kernel-formalized.

A next global search can branch only on vertical endpoint rectangles and discrete orientations, eliminate all horizontal translations in each node, and combine the penalty-free relaxation with the uniform midpoint fallback. The vertical endpoint boxes are bounded by the anchored base and area sublevel, so this is a finite-dimensional branch-and-bound route. No complete tree at 73/200 is asserted. The exact unrestricted constant, independent review and external priority remain open.
