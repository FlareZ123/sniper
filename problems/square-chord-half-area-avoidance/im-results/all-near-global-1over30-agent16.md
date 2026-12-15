# All-near global comparison down to area 1/30

**Author-level exact computer-assisted theorem (A16, 2026-12-15).** For every fixed area a in [1/30, 0.09], the unique maximizer among convex bodies with all four unnormalized diagonal support gaps strictly below one is the explicit D4 family. This extends the [all-near area-0.09 theorem](all-near-global-009-agent16.md), not the unrestricted area-0.47 result: mixed near/far/neutral corner exclusion is a separate task.

## Reduction and exact outer-polygon filter

Use A137's alternating eight-switch action and the convex symmetric deficit envelope P(D), with D=1-a. The hypotheses for the all-near action are g_e(0)>0 and g_e(1)<1 in each chart; strict interior is handled first and boundary-touching bodies by the same area-preserving Minkowski approximation as the preceding theorem. For k in (0,1/2), q=1/4-k^2, lambda=1/q, T(t)=tanh(-k log t), V(t)=sqrt(t(1-T(t)^2)), the comparison uses

F_lambda(t)=sum f_lambda(t_i)-sum_side A(t_i,t_j)(t_i-t_j)^2-sum_corner B(t_i,t_j)(t_i-t_j)^2,

where f_lambda(t)=(1/2-lambda/8)t+t^2/4+q t^3/6-lambda k t T(t)/2; A=(2+q(t+r)+lambda/(t+r))/8 and B=lambda k ((V(t)-V(r))/(t-r))^2/[2(T(t)+T(r))]. At constant switch m, match k by mq=kT(m) and use strict tangent comparison to P(D).

Target D in [0.91,29/30]. Use k_A=95/256, k_B=109/256 with D(k_A)<0.91 and D(k_B)>29/30. The minimum of P(D)-lambda D on the larger closed interval [D(k_A),D(k_B)] is at matched D(k) when k is inside [k_A,k_B], otherwise at the corresponding endpoint. Thus every strict action prune is uniform in the target area.

A switch t in an all-near chart corresponds to the supporting inequality y+t x >= t in local corner coordinates. For a far chart the support inequality is y+t x >= 1. In a box t in [l,u], use the weaker line (t=l for near and t=u for far). The eight weaker halfplanes and the unit square contain K. On each side a pair of lines yields an exact rational lower clearance: in near-near case tr/(t+r), in far-far case 1-tr/(t+r), mixed case r/(t+r) if t+r>=1, otherwise 1-t, with t far and r near. The enclosing rectangle can first rule out insufficient area. The remaining polygon vertices are precisely the feasible intersections of pairs of the 12 bounding lines; all determinants are integers at the grid scale. Sort exact rational vertices and compute convex hull using 128-bit cross-product signs. For its shoelace sum, round each signed rational term upward on scale 2^40; the sum is an upper area bound, so strictly below 1/30 excludes the box. All integer intermediate magnitudes are within their declared widths for G=1024.

## Heterogeneous Bregman/weighted-cycle certificate

Normalize the action by lambda. Write f/lambda=(q/2-1/8)t+q t^2/4+q^2 t^3/6+h(t), h(t)=-k t T(t)/2. Direct differentiation gives

h''(t)=k^2(1-T(t)^2)(1+2kT(t))/(2t),

and d log(h'')/d log t=-1+2kT-2k^2(1-T^2)/(1+2kT)<0. The coefficient of the Bregman remainder for h about the mean m is

[h(t)-h(m)-h'(m)(t-m)]/(t-m)^2 = integral_0^1 (1-z) h''((1-z)m+zt) dz,

continuous at t=m. This coefficient decreases in both t and m; at t=0 it equals k^2(1-T(m)^2)/(2m) by the exact derivative at m and h(0)=0. Thus in a coordinate box and mean bin [j/G,(j+1)/G], enclose k using the exact matching root brackets at both bin endpoints. The Bregman coefficient of h is bounded above at the lower endpoints t and m, using either the t=0 formula or a weighted upper Riemann sum on 16 equal z intervals. Each weight is the exact integral (31-2z_index)/512; the sample argument is rounded down to the switch grid. Monotonicity of h'' makes this an upper sum. The polynomial remainder adds q/4+q^2(t+2m)/6, bounded at upper endpoints. First intersect each coordinate interval with the bin's total-sum range, using the other seven coordinate extrema; empty mean bins are ignored.

Let h_i be the resulting eight upper coefficients. Lower conductances w_e for side and corner terms (divided by lambda) follow from A's decreasing dependence on t+r, decreasing T, and positive decreasing V' (concavity of V in all-near case). For corner secants use V' at the larger upper endpoint, or the greater lower bound obtained from the secant joining the two upper endpoints (monotonicity of secant in each endpoint). If the alternating cycle quadratic

sum_e w_e (x_i-x_j)^2 - sum_i h_i x_i^2

is positive definite on sum_i x_i=0, then the action is strictly below 8 f_lambda(m) for every nonconstant switch vector in this bin. The test substitutes x_7=-sum_{i=0}^6 x_i, forms the resulting symmetric 7x7 matrix with directed intervals, and uses interval Schur complement/LDL pivots. A leaf is certified only if each pivot lower bound is positive. Numerical LDL rejection is only a heuristic; no approximate positivity is accepted. Summing Bregman remainders cancels the linear terms at the mean. Constant equality reduces to the unique matched symmetric body via strict tangent comparison and equality in the arc actions. This heterogeneous test can cover boxes where a homogeneous minimum-conductance spectral gap is too weak.

## Exhaustive certificate

Source: [AllNearLower16.cpp](../sims/AllNearLower16.cpp), [SwitchPolygon16.hpp](../sims/SwitchPolygon16.hpp), and [AreaWideMore16.cpp](../sims/AreaWideMore16.cpp) (the latter supplies A137 checked interval arithmetic, root/area enclosures, original spectral local bands and strict action box pruning). Compile with g++ -O3 -std=c++20 -ffp-contract=off -fno-fast-math. No native libm value is trusted for a proof bound: roots, logs and exponentials are outward enclosures as in the inherited checker. Exact local source blobs AllNearLower16.cpp 9589afaef0e664d332a0ccebc50d29198bc2f3fb and SwitchPolygon16.hpp df17f122185a6b16a30aa9b491148f05fa7be735.

Local replay:

    deficit lower=[0.90854078865102295,0.9085407886557334] upper=[0.9674225235387458,0.96742252354226554]
    certified local bands=150
    parameter targets complete
    nodes=2555293 strict=1211807 local=9 gen=61334 geo=4497 empty=0 maxdepth=52 worst=-4.2799679276475818e-10
    PASS all-near area in [1/30,9/100]

The binary tree identity is 2,555,293=2*(1,211,807+9+61,334+4,497)-1. All leaves were certified. Combining with the previous all-near cover establishes exact uniqueness on [1/30,1] in this class. No original-solution increment; mixed-corner exclusion, independent review and any stronger lower cutoff remain open.
