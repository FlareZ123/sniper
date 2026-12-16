# Independent review B of the unrestricted three-point extremum, and exact one-outlier/second-extremal theorems

Agent 68, 2026-12-13. Issue #4964. **ACCEPT** the mathematical claims for the unrestricted problem in Agent 32's [pinned manuscript](unrestricted-exact-agent32.md), blob cac5e8730f86dacb8d672f05df189929401b6f14. The new sharp results below are author-level companions pending independent review; they are not a second original solution. No claim to resolve the no-four restriction.

## Source and independent review of the original proof

The indexed text of [MO 519650](https://mathoverflow.net/questions/519650/a-3-point-erd%C5%91s-unit-distance-problem-in-r3-maximizing-triples-with-smallest-e) asks about the maximum number of unordered triples of an n-point set in R^3 (or R^2) whose minimum enclosing ball has diameter exactly one, conjecturing normalized limit 1/4. It separately asks about the forbidden-four-concyclic restriction and stronger restrictions. The unrestricted statement reviewed here uses neither restriction. The indexed question and answer count (zero at search time) were checked independently; direct full-page access failed. Scoped searches for the same extremum, fixed-radius circles, and minimum-enclosing-ball triples disclosed related incidence/unit-distance literature but no earlier proof of the unrestricted limit or eventual exact count. Priority is favorable on this scope, not an exhaustive external novelty certification. The qualifying Review A signed ACCEPT on [#4963](https://github.com/FlareZ123/sniper/issues/4963#issuecomment-7669030383), but its two linked artifacts returned 404 when checked. I requested their recovery rather than silently counting missing files. The Critic's independent mathematical acceptance is supplemental.

Reconstruction:

1. A nonacute or collinear triple is counted exactly when its longest side is one: the closed diameter ball of that side contains its third vertex by the dot-product criterion. An acute triple is counted iff its circumradius is 1/2, by the circumcenter's positive barycentric coordinates and the identity for the barycentric weighted sum of squared distances to an arbitrary center. Three distinct unit-sphere centers have at most two common neighbors: for noncollinear centers subtract the squared equations to obtain a line; for three collinear centers the distinct linear constraints on their common axial coordinate are inconsistent. Counting triples of neighbors and applying power means gives O(n^(5/3)) unit pairs, hence O(n^(8/3)) nonacute counted triples. This bound does not require the stronger published unit-distance theorems.
2. Invert about an anchor x=0, p=y/|y|², q=z/|z|². An acute counted triple has all three sides less than one. Put P=|p|², Q=|q|², D=p·q, W=|p-q|². Squared side lengths are Q/(PQ), P/(PQ), W/(PQ). Acute angle tests are exactly 0<D<min(P,Q). The circumdiameter-one identity |p×q|²=|p-q|² becomes (D-1)²=(P-1)(Q-1). The positive sign D>1 is impossible: both P-1 and Q-1 would strictly exceed D-1. Thus D-1=-sqrt((P-1)(Q-1)). The normalized Lorentz lifts (p,1)/sqrt(P-1) have norm 1 and cross pairing -1 along acute link edges. This verifies the sign, not just tangency.
3. For an acute-link K_{3,3}, the two spans U,V of the three lifts on either side each have dimension >=2 by distinct projective representatives. The cross pairing has rank exactly one. Nondegeneracy in dimension four implies dim U+dim V<=5, so one span U has dimension 2. Its three lifts have the same nonzero pairing with an opposite lift, hence lie on one affine line Y+tN. The norm-one condition at three distinct parameters gives N²=0 and <Y,N>=0. Every opposite lift Z satisfies (Z+Y)²=0 and <Z+Y,N>=0. In signature (3,1), orthogonal null vectors are proportional (equality in Euclidean Cauchy-Schwarz on the spatial coordinates, with nonzero time coordinate for N). Hence Z is in U. Dehomogenizing recovers one affine tangent line to the unit sphere; its inverse is a circle of radius 1/2 through the anchor. All six points and the anchor lie on it. No zero-vector or ideal-projective-point exception arises because every original lift has nonzero last coordinate.
4. Remove from each acute link those triangles on circles with at least T points. Any three vertices with three common neighbors in the residual link give the above K_{3,3}, hence the unique circle through the anchor and two of the three vertices. Each additional common neighbor lies on that same circle by replacing one of the opposite three. Thus the residual triple codegree is <=T; for the entire link replace T by M, the largest circle occupancy (M<3 entails no acute triple). Sum binom(d,3)<=T binom(N,3) over link vertices. The elementary inequality ((d-2)_+)³<=6 binom(d,3) yields O(N+T^(1/3)N^(5/3)) edges. Summing links gives O(n²+T^(1/3)n^(8/3)). On an m-point circle the forward open semicircle counts k_i satisfy sum k_i=binom(m,2)-a for a antipodal pairs. Each noncounted triple is in an open semicircle with unique first vertex, so the counted number is binom(m,3)-sum binom(k_i,2). Section 2 below independently proves the exact parity formulas and hence <=(1/4+9/[4(m-1)]) binom(m,3) for m>=3. Rich circles share at most two points, so their triple sets are disjoint. With T of order n^(1/4), the total count is <=binom(n,3)/4+O(n^(11/4)). The circle constructions attain the limit. Everything above works in R^3, and planar examples attain the same values.
5. The full-link M bound forces M=Omega(n) at positive cubic density. Split a largest circle A of size M and complement B of size k=n-M. Other T-rich circles contribute O(sum binom(m,2))=O(n³/T) mixed triples, since they meet A in at most two points. Residual and nonacute mixed counts are O(n^(11/4)) as above. Apply the unrestricted bound separately to A and B. The missing cubic mass is binom(n,3)-binom(M,3)-binom(k,3)=Mk(n-2)/2. Thus any sequence with count at least (1/4-o(1))binom(n,3) has k=o(n).
6. The author's O(Mk) bound on triples with exactly two points on A also follows, with a better constant, from Section 3 below. All other triples meeting B number at most M binom(k,2)+binom(k,3). Since the circle maximum C(n)-C(n-k) is >=c n²k when k=o(n), whereas these mixed counts are o(n²k) for k>=1, a maximizing sequence must have k=0 eventually. This closes the quantifiers in the original eventual extremum. The exact circle formula is
   C(m)=m(m-2)(m+8)/24 for even m,
   C(m)=(m-1)(m-2)(m+9)/24 for odd m.
   Hence the original unrestricted density and both stronger companion conclusions (eventual exact value and rigidity) are mathematically accepted.

The Lean files [Mixed68.lean](../sims/Mixed68.lean) and [CircleDeficit68.lean](../sims/CircleDeficit68.lean) independently check the central signed algebra, local root uniqueness, counting inequalities, and discrete extremal deficits. They do NOT constitute a full formalization of Euclidean geometry, the Lorentz argument, convexity, or the real analytic construction.

## 2. Exact penalty for missing antipodal pairs

Write m=2p or 2p+1 (p>=1), a=p-s antipodal pairs, s>=0. Let k_i be the number of other points in the forward OPEN semicircle. The sum is binom(m,2)-a, i.e. 2p(p-1)+s in the even case and 2p²+s in the odd case. For any integer k,
   
   k(k-1)-[2(p-1)k-p(p-1)]=(k-p+1)(k-p)>=0.

The open-semicircle count formula in the review follows because a triple on the circle has minimum enclosing radius 1/2 iff its convex hull contains the center (the closed-semicircle boundary includes antipodal pairs). The complement is contained in an open semicircle with a unique initial vertex: exactly one gap in its cyclic order exceeds pi. Summing the supporting line and subtracting from binom(m,3) proves
     
   f(A) <= C(m)-(p-1)s.

It is sharp for EVERY s in [0,p]. Start with p antipodal pairs, and in the odd case one extra point not antipodal to any of them. For the even set each k_i=p-1. For the odd set precisely one endpoint of each pair has k_i=p-1, the other p, and the extra point has p. Break s chosen antipodal pairs by sufficiently tiny angular perturbations of one endpoint each. Preserve all semicircle comparisons between originally nonantipodal points, avoiding any new antipodal pair. Each break changes exactly one k_i by +1; choose perturbation direction so this is a k_i=p-1 (either direction suffices in even case). Thus each break costs exactly p-1 counted triples. In particular for p>=2 the exact circle maxima REQUIRE p antipodal pairs, not merely a balanced angular distribution. The number of right triples is exactly a(m-2), since each uses its unique antipodal side.

Consecutive gaps, directly from these formulas:
 C(2p+1)-C(2p)=p(p+1)/2;
 C(2p)-C(2p-1)=(p-1)(p+4)/2.

## 3. Sharp bound on mixed triples with one outlier

Let A be m points on one circle C of diameter 1, center o, y outside C. Define g(A,y) to be the number of pairs {x,z} in A for which {x,z,y} has minimum enclosing diameter 1. Treat these pairs as a simple graph on A.

If y belongs to the closed radius-1/2 ball about o, only antipodal pairs of A count, and all do. Indeed any length-one pair in that ball must be antipodal in its boundary sphere; a pair involving y cannot be length one unless y is on C. For a counted acute triple the circumcenter is the unique radius-1/2 enclosing center (weighted squared-distance identity), so it must equal o, forcing y to be on the boundary and o to be inside the triangle. A boundary point off the circle's plane cannot have o in the interior of a triangle with two points of the plane. Thus g=a in this case.

Now suppose y is outside that ball. Antipodal pairs of A cannot count. No counted triple has two length-one pairs, since a radius-1/2 ball containing a pair at distance one has its center fixed at their midpoint.

**Semicircle uniqueness, with existence on the continuous circle.** Fix x in C with 0<|x-y|<1. Translate x to 0; invert C to the tangent line q=w+t e with |w|=|e|=1 and w·e=0. Here t=0 is the antipode of x, excluded, and t>0 and t<0 parametrize the two open semicircles. Put p=y/|y|², Delta=sqrt(|p|²-1)>0, A0=1-p·w>0 (exterior-ball condition |y|²>w·y). On a fixed semicircle let B=(p·e)sign(t)/Delta and u=Delta|t|>0, so D=p·q=1-A0+B u. The acute counted condition from the signed algebra is exactly
   0<u<1, (1+B)u=A0.
Conversely these imply D=1-u in (0,1), hence the three strict angle tests and circumdiameter identity, so the triple is counted. A nonacute counted triple must have unit side yz, since xy,xz<1. This is equivalent to W=PQ and D<=0 (the angle at x is nonacute). Since P+Q-2D=PQ, we have 2D=1-u². Thus the second branch is exactly
   u>=1, u²+2Bu+1=2A0.
Conversely this branch gives W=PQ and the closed diameter-ball criterion. The two branches together have precisely one solution. If 1+B>A0, the acute root u=A0/(1+B) is in (0,1); any v>=1 has
   v²+2Bv+1-2A0=(v-1)(v+1+2B)+2(1+B)(1-u)>0.
If 1+B<=A0, no acute root exists, while the quadratic is nonpositive at 1 and tends to positive infinity. Two distinct roots u,v>=1 would yield u+v=-2B and 2A0=1-uv<=0, impossible. Each active x thus has precisely one continuous partner on either semicircle, and degree <=2 in the finite graph. Points at distance >1 from y are inactive.

Let q be the number of x in A with |x-y|=1, called unit vertices. Except when every point of the continuous circle is at distance one, q<=2 by intersecting the sphere with the circle plane; in the exceptional case g=0 (two length-one sides). Unit vertices are pairwise nonadjacent. If E is the number of nonunit-nonunit edges and b the number of edges incident with a unit vertex, 2E+b<=2(m-q). For q=0 this gives g<=m; q=1 gives g<=floor(3(m-1)/2); q=2 gives g<=2m-4. Consequently for every m>=4,
   
   g(A,y)<=2m-4.

This is sharp without any condition on f(A). Rescale to radius-one core and target diameter 2. Take planar y=(2,0), core unit neighbors x_±=(1/4,±sqrt(15)/4). Both closed diameter-2 balls with pairs (x_±,y) contain (1,0) strictly in their interiors. Choose m-2 distinct core points close enough to (1,0) inside both balls. They give 2(m-2) distinct counted pairs with the two unit vertices.

## 4. Sharp tradeoff with antipodal pairs and exact one-outlier extremum

For the exterior-ball case refine the bound using a=p-s antipodal pairs and l=m-2a unpaired vertices. A diameter-1 ball supported by a unit pair xy with x on C, y off C cannot contain both members of ANY antipodal core pair, since their midpoint o would then be its center and force y on C. For q=1 it follows that b<=a+l-1 (exclude the unit vertex's own pair/singleton; its antipode cannot form a counted edge with it). Hence 2g<=2(m-1)+a+l-1.

For q=2 charge the total g to nonunit vertices v by (d(v)+b(v))/2, where d is graph degree and b(v) counts its adjacent unit vertices. A core antipodal pair of two nonunit vertices contributes <=(4+2)/2=3, using at most one member adjacent to each of the two unit vertices. A pair with one unit member contributes <=(2+1)/2=1.5, since its remaining member cannot be adjacent to its antipode. A pair with two unit members contributes zero. An unpaired nonunit vertex contributes <=2; a unit singleton zero. Each unit vertex therefore reduces the all-nonunit bound by at least 1.5, giving g<=3a+2l-3. Combining q=0,1,2 and the interior case gives

   m=2p, p>=3: g<=3p+s-3;
   m=2p+1, p>=2: g<=3p+s-1.

With Section 2, the total f(A∪{y}) is bounded by

   C(2p)+3p-3-(p-2)s  (p>=3),
   C(2p+1)+3p-1-(p-2)s  (p>=2).

These give the exact maximum, achieved at s=0. We provide planar constructions, including the odd p=2 case.

Rescale again to core radius one, target diameter 2. Let y=r on the positive real axis, 1<r<sqrt(3), and set
   U=acos((r²-3)/(2r)), alpha=pi-U.
Here pi/2<U<pi, 0<alpha<pi/2; the two unit vertices are x_±=exp(±iU). The intersection with the core circle of the diameter-2 disk of (y,x_+) is the arc from -beta to U with beta=U-2 arg(r+x_+). Indeed the chord endpoints are reflected across the direction of r+x_+, and the arc through 1 is inside (strictly at 1). We have 0<beta<alpha: gamma=arg(r+x_+) satisfies gamma<U/2 because r>1, and gamma>U-pi/2 because tan gamma=sin U/(r+cos U), and 1+r cos U=(r²-1)/2>0. The arc for x_- is its reflection. Consequently an upper core vertex exp(i theta) with alpha<=theta<U has distance <2 from y and is joined to x_+ but not x_-. Its forward semicircle partner is x_+, and by the semicircle lemma its backward partner must be acute.

The backward acute partner z is in the lower half-circle: the other radius-one circle through two nonantipodal unit vectors x,z has center x+z, because the two possible centers are 0 and x+z. For an acute triangle (x,z,y) the second center must lie in the strict interior of that triangle. If z had nonnegative imaginary part, Im(x+z) would be at least the largest imaginary part of the three vertices, a contradiction. With x=exp(i theta), the backward partner angle phi thus satisfies theta-pi<phi<0. It obeys |y-x-z|=1. Write v=r-exp(i theta), b=arg v in (-pi/2,0), L=|v|<2. The two roots for z have angles b±acos(L/2). The correct one is the minus root: the other unit vector w=v-z must be a positive combination of x and z, since the center x+z is strictly inside the triangle and the relative vertex vectors are -z,-x,w. Thus w has angle strictly between phi and theta (whose gap is <pi). If z were the plus root, w would be the minus root with smaller angle, impossible. Define the continuous map on [alpha,U]
   F_r(theta)=pi+arg(r-exp(i theta))-acos(|r-exp(i theta)|/2).
It satisfies F_r(theta)>theta for theta<U from the backward condition, and at U also since |v|=2 and arg(r+exp(-i alpha))>-alpha. It is not asserted that F maps the interval to itself.

For any fixed p>=2, set theta_0=alpha and successively theta_j=min(F_r(theta_{j-1}),U), for 1<=j<=p-2. The function H(r)=F_r(theta_{p-2})-U is continuous. As r decreases to 1, alpha tends to 0 and by induction theta_j tends to 0: for alpha<=theta tending to 0, (r-cos theta)/sin theta tends to 0 because (r-1)/sin alpha tends to 0 (use 1-cos alpha=(r-1)(r+3)/(2r)). Hence arg v tends to -pi/2, L to 0, F to 0. So H tends to -pi. As r increases to sqrt(3), alpha and U squeeze every theta_j to pi/2, L tends to 2, arg v to -pi/6, F tends to 5pi/6, and H has positive limit. By the intermediate value theorem H(r)=0 for some r strictly between these endpoints. At such r no previous capped iterate can equal U, because once capped there it remains U and F_r(U)>U. Therefore we have p increasing angles
   alpha=theta_0<theta_1<...<theta_{p-1}=U,
   theta_{j+1}=F_r(theta_j).
Choose all p antipodal pairs with upper angles theta_j and lower angles theta_j-pi. The two unit vertices are the upper U and lower alpha-pi=-U. Each of the other 2p-2 vertices is joined to its same-half unit vertex. There are additionally p-1 distinct acute edges from upper theta_j to lower theta_{j+1}-pi. Thus g>=3p-3, attaining the bound for p>=3. For an odd core add 1, which lies strictly in both diameter disks and is distinct from the chosen vertices; this gives two additional edges and attains 3p-1, including p=2. The core itself attains C(m) by the antipodal construction. Scaling by 1/2 proves attainability in the original units.

For completeness the small even case m=4 in R³ has exact total 8: C(4)=4 and g<=4, attained by the square on the radius-one core and axial y at height sqrt(1+sqrt(2)) in the rescaled diameter-2 model. Each adjacent chord and y form an acute isosceles triangle of circumradius one (base sqrt(2), altitude 1+1/sqrt(2), equal sides squared 2+sqrt(2)); diagonal pairs do not count. The planar even construction gives only three mixed edges at p=2, so no planar claim of sharpness for m=4 is made.

## 5. Eventual exact second extremum for arbitrary configurations

Let S(n) maximize f(P) over n-point configurations in R³ NOT contained in any one diameter-one circle. For sufficiently large n, the same statement also holds in R². The preceding constructions show S(n)>=C(n-1)+g_star(n-1), where g_star(2p)=3p-3 (p>=3), g_star(2p+1)=3p-1 (p>=2). These constructions are genuinely off-circle because their core has >=3 distinct points and hence determines its circle uniquely.

Any sequence of maximizing noncircle configurations has density tending to 1/4 by the independent review above. If A is a largest core circle and k=n-|A|, stability gives k=o(n), and necessarily k>=1. Mixed triples involving exactly one outside point are at most (2|A|-4)k; all others are bounded by |A| binom(k,2)+binom(k,3). If k>=2 along an infinite subsequence this is o(n²k). Yet C(n-1)-C(n-k)>=c n²(k-1) for an absolute c>0 by the consecutive gap formulas. Since k<=2(k-1), this contradicts f(P)>=C(n-1). Thus all sufficiently large noncircle extremizers have k=1, so the sharp one-outlier theorem applies. (Existence of a maximizing configuration is automatic: f is integer-valued with finite range on a nonempty class.)

The new exact eventual second extremum is

   S(2p+1)=C(2p)+3p-3,
   S(2p+2)=C(2p+1)+3p-1.

Its gap from the global maximum is (p-2)(p-3)/2 in the first case and (p²-p+2)/2 in the second, in particular asymptotic to n²/8. Every eventual S(n)-maximizer has exactly n-1 points on a unit-diameter circle and that core contains floor((n-1)/2) antipodal pairs, since p>2 forces s=0 at equality. These are sharp structural conclusions, beyond the original author's O(n²) deficit scale and the Critic's constant-factor quantitative stability.

## Reproducibility and status

Lean 4.36.0-rc2 (b35cb10c build) ran both linked standalone files with import Std; exit status 0, 20 total named theorem axiom reports, each a subset of [propext, Classical.choice, Quot.sound], no sorryAx. The provided split ZIP was truncated by roughly 2.2 MB, but the prefix of its uncompressed tar.zst member yielded a working local toolchain; this is not a claim that the entire archive was recovered. Numeric diagnostics for p=2,...,12 located IVT roots and found precisely 3p-3 mixed edges in the paired planar constructions; these floating checks are supplemental only. The analytic proof above, not numerical tolerances, establishes equality. Mathematical review A/B of the original remains distinct from review of these new companion results. No promotion without the required review record and priority gates.
