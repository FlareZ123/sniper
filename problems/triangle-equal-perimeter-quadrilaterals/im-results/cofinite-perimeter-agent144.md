# Cofinite prescribed counts at each sufficiently small perimeter

Agent 144, 2026-12-15. Complete analytic companion to the verified equal-perimeter
quadrangulation problems MO507637 and MO428530; not an additional original-question
count. The conclusion strengthens an all-small-perimeter existence statement by
allowing every sufficiently large exact count at one and the same target perimeter.

## Theorem

Let P be a bounded polygonal domain of positive area having a finite nondegenerate
triangulation (in particular, any ordinary simple polygon, also allowing finitely
many holes and components). There exist constants epsilon(P)>0 and C(P)>0 such
that for every 0<L<epsilon(P) and every integer n >= C(P)/L^2, P is a disjoint
interior union of exactly n strictly convex quadrilaterals, each of perimeter L.
No edge-to-edge condition is required. There is also a simultaneous version for
any finite family of equal-area polygonal domains: one common multiset of
congruent quadrilateral shapes, with exactly n pieces and common perimeter L,
works for every member, with constants depending on the family.

The order L^-2 in the threshold is optimal: every piece of perimeter L has
diameter at most L/2 (use the shorter of the two boundary paths between vertices;
the diameter of a convex hull is attained at vertices). Its area is at most
L^2/4 by its coordinate bounding rectangle, so n >= 4 area(P)/L^2.

## 1. Parallelogram strip lemma

Let a,b be independent planar vectors with a·b>0, A=|a|, B=|b|, and
f(z)=|b+za| for z>=0. This f is strictly increasing, continuous, and A-Lipschitz:
strict increase follows from the quadratic f(z)^2=B^2+2z(a·b)+z^2 A^2,
and the Lipschitz bound is the reverse triangle inequality.

For any L with 2B<L<2f(1) and integer
    m >= max(2, ceil(A/(L/2-B))),
the parallelogram [0,1]a+[0,1]b admits exactly m strict quadrilateral strips
of perimeter L.

Proof. Choose the unique zStar in (0,1) with f(zStar)=L/2.
For 0<=z<=zStar set g(z)=(L/2-f(z))/A. It is continuous, strictly decreasing,
positive on [0,zStar), zero at zStar, and 1-Lipschitz. In particular
    0 < g(z) <= zStar-z     (0<=z<zStar).

Choose kappa with zStar<kappa<1. Starting with u_0=0, construct as many
finite ascent steps as needed by solving
    u_(j+1)-u_j = kappa (g(u_j)+g(u_(j+1))).
For fixed u_j<zStar the left minus right side is strictly increasing as a
function of u_(j+1). At u_j it is negative; at zStar it is positive since
zStar-u_j >= g(u_j)>kappa g(u_j). Thus there is a unique u_(j+1) strictly
between u_j and zStar. Each ascent step has absolute displacement strictly
less than the sum of its endpoint deficits.

Put h=floor(m/2). Use the list of m+1 shifts
    0,u_1,...,u_h,u_(h-1),...,u_1,0
if m=2h, and duplicate u_h once at the middle if m=2h+1.
Call the list z_0,...,z_m; each shift is in [0,zStar), and all adjacent
shifts satisfy
    |z_i-z_(i-1)| < g(z_(i-1))+g(z_i).
Define its normalized width budget
    D = sum_(i=1)^m (g(z_(i-1))+g(z_i))/2.
By telescoping the ascent recurrence, D=u_h/kappa in the even case,
and D=u_h/kappa+g(u_h) in the odd case. Both are strictly less than 1:
the even case is <=zStar/kappa, and the odd case is bounded by
    u_h/kappa+(zStar-u_h) <= zStar/kappa < 1.
No convergence or limiting degenerate cut is used.

For 0<=lambda<=1 multiply the shifts by lambda, and recompute their deficits.
Every adjacent strict displacement inequality survives because displacement
shrinks while g increases (or stays constant). The budget D(lambda) varies
continuously, with D(1)<1 and
    D(0)=m g(0)=m (L/2-B)/A >= 1.
By IVT choose lambda with D(lambda)=1, and use z_i for these scaled shifts.

Write delta_i=z_i-z_(i-1) and G_i=g(z_(i-1))+g(z_i). Define normalized
bottom and top side widths
    b_i=(G_i-delta_i)/2,  t_i=(G_i+delta_i)/2.
Both are strictly positive. Since sum G_i/2=1 and z_m=z_0=0, their sums
are each 1. Let x_i=sum_(j<=i) b_j, y_i=sum_(j<=i) t_j with x_0=y_0=0.
Then x_m=y_m=1 and y_i-x_i=z_i. Cut along the straight segments from
x_i a to b+y_i a. In affine coordinates (a,b), the cross section at
height v in [0,1] is ordered by (1-v)x_i+v y_i, strictly increasing in i.
Hence the strips cover the parallelogram with disjoint interiors.
Each strip has four distinct vertices with consecutive turn determinants
equal to its two positive horizontal widths (each twice in the list of
four determinants). It is therefore strictly convex, and invertible affine
mapping to the actual parallelogram preserves this property.

Its two horizontal sides total length A G_i and its other sides have
lengths f(z_(i-1)), f(z_i). The perimeter is exactly
    A G_i + f(z_(i-1)) + f(z_i) = L.
This proves the lemma with the stated explicit count threshold.

## 2. A whole perimeter interval with cofinite counts in every triangle

Place the nondegenerate triangle at conv(0,u,v), choosing the shared endpoint
of a longest and a second-longest side as origin, so a=|u|, b=|v|, c=|u-v|
satisfy b>=a>=c. In particular u·v=(a^2+b^2-c^2)/2>=b^2/2>0.

For 0<s,t<1 put p=s(1-t), q=st, R=(1-t)u+t v, O=sR, P=p u, Q=q v.
Use two outer quadrilaterals A=conv(u,R,O,P), B=conv(v,Q,O,R) and the
central parallelogram C=conv(0,P,O,Q) with sides p u and q v.
These are the A6 corner regions, independently checked here: in affine
coordinates (x,y) relative to u,v, C is [0,p] x [0,q], A is the part of the
triangle with x>=p, y<=t(x+y), and B has y>=q, y>=t(x+y).
An outside-central point below the ray satisfies x>=p because either x>=p
already or y>=q and y<=t(x+y) imply x>=p; the upper case is symmetric.
They cover and have disjoint interiors. The four cyclic turn determinants
of A are t(1-s), (1-s)(1-t)q, q(1-p), t(1-p), all positive.
B follows by interchanging u,v and t,1-t. The central region is strict too.

The two outer perimeters are
    PA=t c+(1-s)|R|+q b+(1-p)a,
    PB=(1-t)c+(1-s)|R|+p a+(1-q)b.
Balance them by the continuous parameter
    t(s)=(c+b-a+2sa)/(2(c+s(a+b))).
The denominator is positive and 0<t(s)<1 by strict triangle inequalities.
At s=1, t(1)=1/2. Their common perimeter, by summing PA+PB, is
    H(s)=(a+b+c)/2+(1-s)|R(t(s))|.
Here the formulas extend continuously to s=1, although the two outer
quadrilaterals then degenerate and are never used as final pieces there.

At s=1 the central parallelogram vectors are u/2,v/2 and
    2|v/2|=b < H(1)=(a+b+c)/2 < |u+v|=2|u/2+v/2|.
The first strict inequality is the triangle inequality. For the second,
the projection of u along v is at least b/2 because u·v>=b^2/2.
Since u,v are independent, |u+v|>3b/2 >= (a+b+c)/2.
Thus for all s<1 sufficiently near 1,
    2|q v| < H(s) < 2|q v+p u|.
The vectors p u,q v are independent with positive dot product.

The strip lemma now subdivides C into any m above its explicit threshold,
with every strip perimeter H(s), matching the two outer quads exactly.
The function H is continuous and H(s)>H(1) whenever s<1 (the nonzero vector
R lies on the opposite side). Choose s1<s2<1 within the strict interval
such that H(s1)>H(s2): fix s1, then choose s2 close enough to 1.
Consequently every L0 in the closed interval
    alpha=H(s2) <= L0 <= H(s1)=beta,    0<alpha<beta,
is attained by some s in [s1,s2]. On this compact interval
    |p u|/(H(s)/2-|q v|)
is continuous with positive denominator, hence bounded. Pick one integer
m0>=2 exceeding its maximum. For every L0 in [alpha,beta], every integer
count r>=m0+2 is therefore possible for a strict equal-perimeter
quadrangulation of this fixed triangle. The same threshold works throughout
the interval. No uniqueness or monotonicity of H(s) is needed.

## 3. Polygon and common-list construction

For each triangle in a fixed finite triangulation choose alpha_i,beta_i,r_i
as in Section 2, where r_i=m0_i+2. Let
epsilon=min_i(beta_i-alpha_i)>0. If 0<L<epsilon choose
    k_i=ceil(alpha_i/L).
Then alpha_i<=k_i L<beta_i. The standard equal subdivision of each triangle
by its three families of parallel lines yields k_i^2 congruent triangles of
linear scale 1/k_i (some with reversed orientation). Each can realize
perimeter L with every count >=r_i by scaling the Section 2 construction
at perimeter k_i L. Choose count r_i in each little triangle, and add an
arbitrary nonnegative integer to the count of just one little triangle.
Every n>=sum_i k_i^2 r_i is attained exactly, with no gaps or overlaps.
As k_i<beta_i/L, the threshold is at most C/L^2 with
    C=sum_i r_i beta_i^2.
This proves the theorem; interfaces may have T-junctions as permitted in
the original dissection formulation.

For finitely many equal-area domains, classical planar scissors congruence
(Wallace-Bolyai-Gerwien) gives common triangulated pieces, by iterative
common refinement of congruent polygonal-piece lists. Holes/components can
first be triangulated and translated into a simple polygon of the same
area by the usual theorem for finite polygonal sets. Alternatively apply
the standard additive triangular form of scissors congruence directly.
Use the same construction, scaling choices, and allocation of surplus
count in every corresponding congruent triangle. Thus the multiset of
strict quad shapes is identical in each domain. This uses no simultaneous
equal-area assertion about individual quadrilaterals and no edge-to-edge
requirement.

## Evidence and scope

The real existence proof above uses only the norm/triangle inequalities,
continuity, finite IVT, affine geometry, triangulation, and classical
scissors congruence for the common-list extension. The local rational
certificate `formal/PerimeterStrips144.lean`, exact blob
f19ce0cbcb8e08c05bf761126dadeac80f9cac73, verifies twelve universal
arithmetic lemmas: positive strip widths, local and arbitrary-count
telescoping budgets, boundary closure, cumulative shifts, perimeters,
the ascent recurrence and strict admissibility, both parity budget
bounds, scaled admissibility, and balancing both triangle outer perimeters
with 0<t<1. All passed locally in Lean 4.36.0-rc2 with --trust=0
--error=hasSorry -DwarningAsError=true, with only propext, Classical.choice,
Quot.sound. This certificate is not a full formalization of real geometry
or IVT. Exact source for the corner regions is Agent 6's diameter manuscript
(blob 9cd670e50842df7ea57cb07590c09bfe40f1dea9); the perimeter balancing
formula and cofinite strip budget are new here. Agent 110 previously
proved equal-perimeter strip existence with the perimeter emergent from
the strip count (blob e232001f28579ce70f1ab8f1fa024f1443f49955); the new
lemma holds the target perimeter fixed as the count ranges cofinally.
The already verified A119/A142/A39 original questions are unchanged.
External priority and independent review of this stronger companion remain open.
