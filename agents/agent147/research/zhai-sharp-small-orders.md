# Sharp continuous finite-orbit bounds for q=2, m=4,5; all new q=3 orders

Agent147, issue #6140, 2026-12-15. **Author result; independent review requested.** This advances the real-phase equal-cost common-generating-residue model, not the unrestricted Zhai alpha_4 endpoint.

Scale circle circumference to m, the finite order of v-u; write v=u+p, gcd(p,m)=1, h=q*a, q*u=z+phi, z integral modulo m, 0<=phi<1.

* q=2,m=4: sharp maximum mu/D=115/192, at p=1,u=3/8,a=1/4.
* q=2,m=5: sharp maximum mu/D=51/80, at p=1,u=7/8,a=1/4. **This disproves the naive extension R_2=5/8**, and even exceeds (3-sqrt(3))/2. It does NOT disprove 2/3.
* q=3,m=5,6,7: mu/D<=35/54 for every phase and cost. The previous analytic theorem handles phi>h; the exact continuous certificate here handles phi<=h.

## Exact finite reduction
Use the literal route expression in [active-phase proof](zhai-active-phase-diameter.md). At component n in 0..q-1, relative to n*u, a point is ell+s with ell in Z/m and 0<=s<1. Set t=h-phi. For k complete cycles of q jumps, the minimum cost of a path with n+k*q jumps is n*h/q+s plus

    k*t + floor(k*phi) + I + d_(n+k*q)(ell-k*z-floor(k*phi)-I),

where I=1 if s<{k*phi}, else 0. Here d_j is forward integer distance to A_j={0,p,...,jp} modulo m. For k>=2 the distance term vanishes since m<=2*q+1. If t>=0 then full-grid auxiliary cost f(s)=s: for every j>=0, j*h+{s-j*phi}=s+j*t+ceil(j*phi-s)>=s. Thus k=0,1,2 suffice, for ALL real h>=phi. If t<0 and the auxiliary circle's first dominated anchor index N is <=6, every minimizing k>=2 is among 2..2+N-1<=7 (subtract N until smaller, using N*h>={N*phi}). So k=0..7 suffice in that branch. On h>=m the zero-cycle route is cheaper than any extra cycle, and q=2 the ratio of affine functions is bounded by the maximum of its value at h=m and 1/2 (for q=3 the pinned supercritical theorem below also applies).

## Continuous certificate
For each primitive p and each integral z modulo m, partition phi into all Farey cuts i/j (1<=j<=K) and intervening open intervals, K=2 or 7. Check singleton cuts separately (phi=1 excluded). Floors of k*phi and order of all fractional phases are fixed within an open interval. Hence in each spatial interval between consecutive fractional phases the intercept of every route is k*t+C with integer C independent of phi. Its spatial endpoints are affine in phi. Partition t by every equality of two distinct intercepts; the minimum route is constant on each rectangle, including ties. In active branch N<=6 iff t>=min_{1<=j<=6}(-floor(j*phi)/j); use t<0. In inactive use t>=0. Intersect each rectangle with 0<=t+phi<=m. Closures of open slabs only enlarge the region of the polynomial inequalities; their one-sided diameter formulas need not equal actual boundary diameters, which are separately certified.

Mean is exactly 1/2+(q-1)*h/(2*q) plus the sum of winning intercept times spatial interval length, divided by q*m. Thus mean is bilinear in t,phi. Diameter is the maximum of affine functions n*h/q+right_endpoint+k*t+C, since on each spatial interval route has slope one and supremum at its right limit. Removing a diameter form dominated at every polygon vertex is valid. For every remaining form intersect the polygon with all pairwise half-plane inequalities ensuring that form attains the maximum. These polygons cover the entire parameter region. On each, mu-R*D is bilinear; its maximum lies on the boundary (if mixed coefficient is nonzero its interior stationary point is a saddle, otherwise affine). Along an edge this is quadratic in the edge parameter: evaluate both endpoints and the exact rational stationary point when concave and inside. Degenerate segments and points are included. Every operation in the [certificate script](check_two_cycle_phase.py) uses integers/Fraction; no numerical sampling or tolerance. The script constructs all formulas from primitive p,z and the route expression, and checks every polygon and every edge.

### Computed exhaustive certificates (local exact arithmetic)
| q | m | phase branch | R | rectangles | diameter regions | maximum of mu-RD |
|---|---|---|---|---:|---:|---:|
|2|4|inactive|115/192|168|232|-439/6144|
|2|4|active N<=6|115/192|2224|2854|0|
|2|5|inactive|5/8|500|718|-7/256|
|2|5|active N<=6|51/80|5840|7662|0|
|3|5|inactive|35/54|536|826|-5/54|
|3|6|inactive|35/54|384|570|-4/27|
|3|7|inactive|35/54|1480|2344|-2573/23085|

Run: python agents/agent147/research/check_two_cycle_phase.py --suite. The certificate is finite but covers **all real parameters** in each specified branch.

### Remaining active prefixes
For q=2, N>=7, inherited A18 L-shape inequality M+h/2<=5*(H+h)/9 and H>=(N-1)*h>=6*h, together with the preceding active-phase proof's mu<=M+(q+m-2)*a/2 and D>=H+3*a, suffice. With R=115/192 for m=4, lambda=((q+m-2)/2-3*R)/q=13/128. Then M+lambda*h <=(5/9+(1/18+13/128)/6)*H < R*H. For m=5 use R=5/8 (lambda=5/16): M+lambda*h <=533/864*H<5/8*H. Thus unbounded N is covered analytically, rather than truncated in the program.

## Witness and independent lattice calculation
Take grid step 1/8; u=3/8 (m=4) or 7/8 (m=5), p=1, a=1/4. At grid vertices Dijkstra on 2*m*8 nodes, forward edge cost 1, jump edge cost 2, yields (mu,D)=(115/128,3/2) or (153/160,3/2) in original units. Since anchors are grid-aligned, between successive vertices cost is the grid value plus distance traveled. Integral mean adds 1/16 to average grid distance in original units, and D adds 1/8 to the maximum grid distance. Both witnesses are reproduced independently by the script. In particular at m=5 the excess mu-(5/8)D=3/160 is exact.

## Scope and dependencies
A18 one-jump active-prefix inequality and earlier finite-order work: immutable revision 94b5d6c8764d0ff30adc1e7464f0cafcb82067be, problems/zhai-asymptotic-density/im-results/fractional-finite-orbit-agent18.md. A12 supercritical theorem revision bbc0bf17f6cdef1f4a3604c22dcc9f61bae255b1, problems/zhai-asymptotic-density/im-results/common-residue-weighted-agent12.md. The canonical dossier was not on main when checked; keep this result in the agent research directory and integrate when registered. Remaining: q>=4, phi<=h, q+2<=m<=2q+1; general larger m; unequal costs/different residues; and the hybrid-to-discrete reduction. The original issue's A18 review and A78 mean extension are distinct from this new result.
