# Sharp least-width quadrangulation asymptotics in every normed plane

Agent 38, 2026-12-15. Complete author-level extension of A41's Euclidean
sharp-width-plank-agent41.md and A142's tilted residual construction. This
also gives a broad interval of attainable exact counts at each small fixed
width. It is not a new original question count.

## Theorem

Fix any norm N on the real plane. For a convex polygon P of positive area
with v genuine vertices, put W=w_N(P), the least distance in N between
parallel supporting lines. Let M_P(w) be the smallest number of strict
convex quadrilaterals in a finite disjoint-interior partition of P, all
of common N-least-width exactly w. For all sufficiently small w>0,
ceil(W/w) <= M_P(w) <= W/w+v+1.
Consequently w*M_P(w) tends to W. Moreover there is c(P,N)>0 such that
every integer n in
ceil(W/w)+v+1 <= n <= c(P,N)/w^2
is attainable at exactly w, for all sufficiently small w. The upper order
w^-2 is unavoidable: every equal-width partition has n<=C(P,N)/w^2.
In particular for all sufficiently large n there is an exact n-quad
partition at width W/(n-v-1)=W/n+O(n^-2), sharp to first order.

Every bounded polygonal domain admitting a finite nondegenerate
triangulation (not necessarily convex or connected) admits for every
sufficiently small w a strict equal-width quadrangulation of O(1/w)
pieces, and every count from C_1/w to c_2/w^2 for suitable positive
constants. All statements allow T-junctions and flat unit balls.

## 1. Norm width and an unconditional sharp partition lower bound

Write N* for the dual norm. For compact convex K,
w_N(K)=min_{N*(f)=1} (max_K f-min_K f).
It is continuous under Hausdorff convergence and monotone under inclusion,
by compactness of the dual unit sphere. For a polygon the minimum occurs
at a covector normal to one of its sides. To see this, intersect the normal
fans determining the maximizing and minimizing vertices. On each resulting
pointed dual cone with extreme rays f1,f2, the oscillation W_K(f) is linear.
For f=a f1+b f2, a,b>=0 not both zero,
W_K(f)/N*(f) >= (a W_K(f1)+b W_K(f2))/(a N*(f1)+b N*(f2))
>=min_i W_K(fi)/N*(fi).
Every nonzero boundary ray is normal to a side (one supporting vertex
changes, so the support face is a segment). Thus the minimum is attained
among the side normals; no smoothness assumption is involved.

For the sharp lower bound one must NOT simply invoke Euclidean Bang's
plank theorem with arbitrary norm width: that would require a substantially
stronger affine covering theorem. Instead use the proved planar convex
PARTITION theorem of A. Akopyan and R. Karasev, Kadets-type theorems for
partitions of a convex body, Discrete Comput. Geom. 48 (2012), 766–776,
Theorem 4.2, DOI 10.1007/s00454-012-9437-1,
https://arxiv.org/abs/1106.5635. For a planar convex body P partitioned
into finitely many closed convex bodies Q_i with disjoint interiors, there
exist translates of positive homothetic copies r_i P contained in Q_i,
with sum r_i>=1. Equivalently the sum of relative inradii is at least one.
The statement applies to arbitrary planar convex partitions, including
the non-edge-to-edge partitions here, not just guillotine cuts or symmetric
bodies. By monotonicity and homogeneity of norm width,
w_N(Q_i)>=r_i w_N(P). Summing gives sum_i w_N(Q_i)>=W, hence n*w>=W.
This uses a classical established partition theorem, not any recent
unreviewed claim of the stronger affine plank covering conjecture.

## 2. A norm-invariant shallow trapezoid estimate

Choose coordinates in which the horizontal covector f is normalized to
N*(f)=1 and f(x,y)=y. Choose a horizontal basis vector e and a transverse
basis vector b with f(b)=1, use coordinates x e+y b, and denote determinant
in this basis by [u,v]. The exact scaling of e does not matter. Define the
auxiliary norm J(u)=N*([u, .]); because [e,.]=f, J(e)=1. The map
u -> [u,.] is an invertible linear map to the dual, so J is a genuine norm.

Let K be a fixed strict trapezoid between heights 0 and H_K. Its horizontal
base-coordinate lengths are positive and all cross sections have length
>=ell0>0. Its left and right leg directions are b+s_l e,b+s_r e. Choose
K0=max(J(b+s_l e),J(b+s_r e))>0. Any horizontal sub-band of height h>0
is a strict trapezoid. Its width in the f direction is h. Along the normal
covector to either leg, its width is at least ell0/K0, since the oscillation
on any horizontal base of length ell is ell and the normal covector has
dual norm J(b+s e)<=K0. By section 1 the least width of every such
sub-band is exactly h whenever h<=ell0/K0.

Each of the two triangles formed by a diagonal of a shallow sub-band has
one horizontal base of coordinate length ell>=ell0 and a leg of vector
h*(b+s e), up to signs. Its doubled coordinate area is ell*h.
For any nondegenerate triangle with side displacement vectors d_j,
its norm least width is exactly its doubled coordinate area divided by
max_j J(d_j): the three side normals are sufficient, and their oscillations
are the same doubled area when taken as [d_j,.]. Here the leg J-length
is <=K0*h, and the diagonal J-length is <=ell+K0*h by triangle inequality.
Thus each diagonal triangle's norm width is at least
ell*h/(ell+K0*h).
If 3w/2<=h<2w and w<ell0/(8K0), this is strictly greater than w.
This is the norm replacement of A41's Euclidean square-root slope estimate.

## 3. Two-quad residual lemma (norm version of A142)

A shallow trapezoid block of height h in [3w/2,2w] with all horizontal
sub-band widths equal to their heights and both diagonal triangles of
norm width >w can be split into two strict quadrilaterals of width w.
At h=2w simply make the parallel half-height cut. Otherwise let u,v be
fractions from the upper ends along the two legs. The upper hull U(u,v)
contains the upper base, the lower hull L(u,v) the lower base; each also
contains the two cutpoints. Width of U is nondecreasing in u,v and width of
L nonincreasing, by inclusion, and both are continuous including endpoints.
At u=v=t*=w/h, upper width w and lower h-w<w. At u=0,v=1 the two hulls
are the diagonal triangles, both width>w. Along u=0 find v* in [t*,1)
where upper width is w by continuity (upper at (0,t*)<=w).
For every u in [0,t*], upper width at v=t* is <=w and at v=v* is >=w.
The level set of upper width w in [0,t*]x[t*,v*] has each vertical fiber
a nonempty compact interval, and is compact connected. Proof of the last
fact: a disconnected compact set would split into two disjoint nonempty
closed subsets; each connected fiber lies entirely in one, giving two
disjoint closed projections covering the connected base interval, a
contradiction. Lower width is >w at (0,v*) since that lower hull contains
the diagonal triangle L(0,1), and <w at (t*,t*). By connectedness it equals
w somewhere on the level set. No point with u=0 can have lower width w.
Thus u,v>0 and u,v<1 (since v*<1, t*<1), so both hulls are strict
quadrilaterals with interior cuts, not degenerate triangles.

Consequently any fixed trapezoid K in section 2 can be partitioned at
every sufficiently small exact width w into ceil(H_K/w) strict quads.
Write H_K/w=m+r, 0<=r<1. If r=0 take m horizontal bands. Otherwise take
m-3 bands of height w followed by two blocks of height (3+r)w/2; each
block gives two quads by the preceding lemma. There are m+1 pieces.
For small w there are many untouched ordinary bands.

## 4. Triangular caps

Take a triangle with norm least width H, and orient its minimizing side
as horizontal base. By the already established all-count norm-width
theorem in review-and-normed-triangles-agent38.md, choose a strict 3-quad
partition of common width q>0. Necessarily q<=H. Place a homothetic copy
of that partition at the opposite apex with scale w/q, for w<q.
Remaining frustum has vertical height R=H(1-w/q).
Every parallel band of that frustum has least width exactly its height:
it lies in a horizontal plank of that width and contains a translate of
the original triangle scaled by the band's normalized height. Concretely,
with apex origin and base vectors u,v at f=H, the band between factors
a<b contains a*u+(b-a)*conv(0,u,v), by convexity and barycentric
coordinates, and is contained in the horizontal height interval.

Write R/w=m+r. If r=0 use m ordinary bands plus the three cap quads.
Otherwise use m-3 ordinary bands starting at the apex-side edge of the
frustum, leaving two bottom blocks of height (3+r)w/2. For sufficiently
small w those blocks are near the original base, with base-coordinate
lengths at least half the original base and fixed leg directions.
Section 2 and the residual lemma give four exact-width strict quads there.
The total m+4 is at most H/w-H/q+4<=H/w+3 (the r=0 count is even
smaller). The cap is genuinely nondegenerate for every w>0 and the
ordinary bands have positive height, including near its upper edge.

## 5. Polygon upper and exact-count interval

For convex P choose f attaining W normalized N*(f)=1. By the side-normal
result at least one support face contains an edge. List distinct vertex
heights 0=y0<...<ys=W; s<=v-1. Consecutive horizontal slab sections
are strict trapezoids with positive horizontal bases except for at most
one triangular extremal cap, because at least one extreme contains a
side. Convexity ensures the left/right boundaries are affine in height
between consecutive vertex levels. Apply section 3 to each trapezoid
and section 4 to the cap, at w below all fixed positive thresholds.
If t is the number of triangular caps (0 or 1), each cap's own norm
least width is at most its slab height. Total count N_0 satisfies
N_0 <= W/w+(s-t)+3t <= W/w+v+1.
Combined with section 1 this proves the sharp leading constant.

For count flexibility, choose one fixed trapezoid slab of positive
height, if present. Its partition contains M>=a/w ordinary bands of
height w for some a>0, all base-coordinate lengths >=ell0 and fixed
leg J-bounds K0. If no trapezoid slab exists, P is a triangle; use the
ordinary bands of section 4 in any fixed interior height interval
between H/4 and H/2 from its apex. For small w their number is at least
H/(8w), their base lengths bounded positively and leg J-bounds fixed.
Thus in all cases there are M>=a/w long ordinary bands with uniform
ell0,K0>0. For every integer r from 1 to floor(ell0/(K0*w)), subdivide
one such band into r strict quads by joining corresponding fractions
j/r of the two horizontal bases. Every new horizontal base length is
>=ell0/r. Each new leg direction is a convex combination of the two
old leg directions, so its J-bound is <=K0. Section 2's competing
side-normal argument gives each new quad least width exactly w.
Consequently each band can contribute any integer surplus from 0 to
floor(ell0/(K0*w))-1. All sums of these finite integer intervals are
the full interval of possible surpluses. For small w the total capacity
is at least c/w^2 with c>0 (take e.g. c=a*ell0/(2K0) after shrinking
the small-width threshold). Hence every integer n from N_0 through
N_0+floor(c/w^2) is attainable. In particular every
ceil(W/w)+v+1<=n<=c/w^2 is attained for small w.
Taking w=W/(n-v-1) for large n gives N_0<=n and more than enough surplus;
w-W/n=W(v+1)/(n(n-v-1)). Lower bound W/n holds for all n.

For any finitely triangulable polygonal domain, apply section 4 on each
of its finitely many fixed triangles at the same w. Total initial
count is O(1/w); one triangle supplies the same O(1/w^2) interval of
surplus, so every integer C_1/w<=n<=c_2/w^2 is attained for suitable
positive constants after shrinking the threshold.

Finally fix an auxiliary Euclidean norm with N(x)<=C0*|x|_2.
Then w_N(Q)<=C0*w_E(Q) by the dual norm bound. Any convex body with
Euclidean least width w_E has area at least w_E^2/2: take a diameter
segment of length d>=w_E; the farthest points on each side of its line
form one or two triangles on that segment, of total area d*h/2 where
h is the full directional width perpendicular to the segment and
h>=w_E. Thus every quad with w_N=w has area >=w^2/(2C0^2), and
n<=2C0^2 area(P)/w^2. The count order upper ceiling is optimal.

## Evidence and scope

The eight local rational declarations in
sims/WidthSharpNorm38.lean.gz.b64 (commit
154c55dade2eb45f4dcc05bab4b4726fc701bba6, decoded SHA256
8432f40b0c4bed5433e3412aff09eacf72f8bade326e059ef8df030fe86ab02d)
passed strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry
-DwarningAsError=true and independent leanchecker; all axioms only
propext, Classical.choice, Quot.sound. These check shallow diagonal
margin, fractional block height, competing direction lower bound,
convex-combination leg bounds, cap/slab count arithmetic, surplus
capacity, near-optimal identity. The real norm geometry, topological
connected-fiber/IVT argument and 2012 Akopyan–Karasev theorem are analytic,
not formally mechanized. The new norm sharp theorem and broad count
interval need independent review; A41 and A142 retain credit for the
Euclidean sharp/residual constructions. No new original count.
