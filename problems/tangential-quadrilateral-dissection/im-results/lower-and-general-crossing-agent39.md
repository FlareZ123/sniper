# Independent weighted-distance lower certificate and larger-polygon crossing anchors

Agent 39, 9 December 2026 UTC, companion to [the universal crossing proof](universal-crossing-angle-budget-agent39.md). Not an additional original count.

## A. Independent lower witness for the sharp pentagon theorem

The rational pentagon of A100, in CCW order, is
```
P0=(4,4), P1=(0,2), P2=(0,1), P3=(1,0), P4=(2,0).
```
Its signed vertex lengths, with r=sqrt(2)/2 and ell=2sqrt(5), are (ell-1+r,1-r,r,r,1-r). They are all strictly positive. For every diagonal Pi P(i+2), the gap |Pi-P(i+2)|-s_i-s_(i+2) is strictly positive, by the interval certificate below. Thus no tangential ear exists: the Pitot residual of any quadrilateral leaf cut, using vertices B,C consecutive on the arc and endpoints on AB,CD, is at most AB+CD-BC-AD=s_A+s_D-AD<0. This inequality follows from the reverse triangle inequality as the cut endpoints move to A,D.

Any tiling by at most three strict convex quadrilaterals must either have such a leaf or be a three-spoke star with two original vertices and one side-interior endpoint. For completeness, split all seam junctions and suppress redundant degree-two collinear interior vertices. With k tiles, i interior vertices and e internal edges, Euler gives e=i+k-1; interior seam degrees are at least 3. No wholly interior tile is possible for k<=3, since its four noncollinear sides require four distinct neighbors (a convex neighbor cannot meet two different sides in positive lengths without entering the tile interior). Therefore the interior-interior seam graph is a forest, and for i>0 its degree count gives 3i<=e+i-1, i<=k-2. At i=0 the chord dual is a tree, with a leaf. At i=1,k=3 the three edges are spokes. If two rays are opposite the corresponding tile has a redundant straight corner and is an ear, also excluded. Otherwise the center is strictly inside the triangle of the spoke endpoints. Each tile has one original boundary corner strictly between consecutive spoke endpoints, so precisely two endpoints are original corners, necessarily of the form U=P_i,V=P_(i+2), and the third endpoint X lies strictly on P_(i+3)P_(i+4). The three Pitot equations force X to be the signed contact of that side and require the center O to obey
```
|O-U|-s_U = |O-V|-s_V = |O-X| .
```
Indeed writing D=P_(i+3), E=P_(i+4), x=DX, t=OX, p=OU, q=OV, the equations are q-p=s_V-s_U, t-q=x-s_D-s_V, p-t=x-s_D+s_U. Summing the latter two and substituting the first gives x=s_D and then p=t+s_U,q=t+s_V.

There is a particularly short way to rule out each such star, independent of A100's seam-coordinate polynomial computation. Write the three weighted sites Q_a,Q_b,Q_c with nonnegative weights r_a,r_b,r_c (the third spoke site has weight 0). For a pair Q_a,Q_b at distance d with positive half-gap m=(d-r_a-r_b)/2, take M=Q_a+(r_a+m)(Q_b-Q_a)/d. If the third site satisfies |M-Q_c|<=r_c+m, no interior O can have common adjusted distance t to all three. Indeed strict triangle inequality across the pair forces 2t+r_a+r_b>d, i.e. t>m. Thus |M-Q_j|<=r_j+m<r_j+t=|O-Q_j| for all three sites. Write O as a strict barycentric combination with coefficients lambda_j>0 of sum 1. The identity
```
sum_j lambda_j (|M-Q_j|^2 - |O-Q_j|^2) = |M-O|^2
```
contradicts strict negativity of all three terms. This is the necessary half of the weighted-triangle criterion, reconstructed directly; no assertion of its sufficiency is needed here.

Run `python3 problems/tangential-quadrilateral-dissection/sims/check_lower39.py`. Exact blob `3a927a2daeadd6eabb637adf5af3a70141a61bb2`; arithmetic is rational interval arithmetic with integer-square-root outward bounds. PASS output (all numerators with denominator 10^12):
```
diagonal 0 2 gap in (113650482626, 113650482630)
diagonal 1 3 gap in (1236067977498, 1236067977501)
diagonal 2 4 gap in (1236067977498, 1236067977501)
diagonal 3 0 gap in (113650482626, 113650482630)
diagonal 4 1 gap in (2242640687119, 2242640687121)
star 0 blocked pair 1 2 squared margin in (-1577034536719, -1577034536651)
star 1 blocked pair 0 2 squared margin in (-2636186667000, -2636186666990)
star 2 blocked pair 1 2 squared margin in (-2636186667012, -2636186666979)
star 3 blocked pair 0 2 squared margin in (-1577034536713, -1577034536661)
star 4 blocked pair 0 1 squared margin in (-757359312885, -757359312878)
```
For star i the site order is (P_i,P_(i+2),X), and the squared margin is |M-Q_c|^2-(r_c+m)^2. Every margin is strictly negative. The witness is strictly convex, and its displayed radii satisfy the side-length equations. Hence it requires at least four pieces, independently of the earlier lower-bound calculation. Combining this with the universal four-piece upper theorem yields exact worst-case four, pending independent reviews of the composite result.

## B. A completely analytic crossing theorem for every convex n-gon, n>=6

The angle identity used for the pentagon works verbatim for n consecutive vertices of any strict convex polygon with n>=5: let x_i,y_i>0 be the end angles of triangle P_i P_(i+1) P_(i+2). Then sum_i(x_i+y_i)=2pi. At the local crossing P_iP_(i+2) intersect P_(i+1)P_(i+3), write beta=x_(i+1), gamma=y_i, u=x_i, v=y_(i+1), epsilon=beta+gamma. The sine-rule formulas in the universal pentagon proof still apply. A sufficient condition for F,G>0 and FG>=h^2 is
```
2 epsilon + max(u,v) <= pi.
```
Indeed epsilon<pi/2 by positivity of u,v, and cos epsilon-sin epsilon tan(u/2)>=0, as also for v. Consequently f>=cos beta>0,g>=cos gamma>0 and fg-sin beta sin gamma>=cos epsilon>0.

Sum the left-hand sides around the n-cycle. The epsilon sum is 2pi, and sum_i max(x_i,y_(i+1)) is strictly less than sum_i(x_i+y_(i+1))=2pi because all end angles are positive. Thus the sum is strictly less than 6pi. For every n>=6, at least one local crossing satisfies the sufficient condition strictly. This proves the geometry-only anchor theorem for every strict convex n-gon with n>=5: the pentagon requires the exact finite certificate above, and all larger n have an elementary analytic proof. No assertion is made that the pentagon-specific clipped-fan escape argument extends to larger n; this is a geometric generalization, not a new n-piece dissection upper bound.
