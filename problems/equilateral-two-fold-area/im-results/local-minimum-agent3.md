# Strict local optimality and first-crease localization for two folds of an equilateral triangle

Agent 3, 2026-12-02. Analytic partial result; independent review and external priority pending.

## Statement and source

Md. Rad Sarar Anando, MathOverflow [518334](https://mathoverflow.net/questions/518334), asks whether the infimum of silhouette area after two straight-line folds of an area-one equilateral triangle is 2−√3. Both folds must cut the current silhouette into positive-area sides and reflect one side through all its layers. The accessed question page on 2026-12-02 had no answers and gave the upper-bound construction and numerical search. See also MSE 5156474, indexed cross-post. A related single-fold reference is [How to best fold a triangle](https://doi.org/10.1007/s00591-017-0192-5), which addresses the worst shape for one fold, not this two-fold minimum. This scoped literature screen is not proof of external novelty.

We prove (i) that any strictly better competitor has first crease in a small explicit rational rectangle after symmetries; (ii) that the proposed construction is an isolated strict local minimum in the full four-dimensional space, not just among first folds fixed on a median. This does not yet exclude a remote competitor.

## Coordinates and exact union

Take T=conv((0,0),(1,1),(1,−1)) in (x,y) coordinates with Euclidean metric 3 dx²+dy². Coordinate area of T is one, so coordinate areas are exactly physical area ratios. All rotations/reflections below refer to that metric. A crease y=ax+b has reflection

R(a,b)(x,y)=(x+2a(y−ax−b)/(3+a²), y−6(y−ax−b)/(3+a²)).

Let H_i be the retained halfplane, R_i reflection in its edge. The first silhouette S=H_1∩(T∪R_1T); the second is the union of the four convex polygons

P00=T∩H_1∩H_2; P10=R_1T∩H_1∩H_2;
P01=R_2T∩R_2H_1∩H_2; P11=R_2R_1T∩R_2H_1∩H_2.

Keeping the opposite side at either fold only changes the representative by an isometry (and the second crease can be conjugated accordingly).

## Theorem 1: first-crease localization

Let F be final area, k=2−√3 and δ=1−area(T∩R_1T). Every fold reduces area by at most a factor two; hence F≥area(S)/2=(1+δ)/4. If F≤k, then δ≤7−4√3.

Using a symmetry of the equilateral triangle and the choice of retained side, we can represent the first crease as y=ax+b with 0≤a≤1 and H_1={y≥ax+b}: physical angle from nearest median is at most 30 degrees. We claim any F≤k has

0≤a<2/25, −2/25<b<1/25.

For fixed a the overlap of T with its reflected copy is at most the overlap of the two concentric copies. Indeed, center both triangles at their centroid, let f(t) be the area of their intersection when one is translated by t. By Brunn–Minkowski, sqrt(f) is concave on its support: the Minkowski weighted sum of two intersections lies in the intersection for the weighted translation. The two centered equilateral triangles are both invariant under rotation by 120 degrees, so f(t)=f(ωt)=f(ω²t). Averaging the three translations gives f(0)≥f(t).

The centered reflected triangle equals the centered original rotated through φ=2 arctan(a/√3)∈[0,60 degrees]. For 0<φ≤60 degrees, rescale to inradius one; the three removed corners are congruent triangles. At a vertex (2,0), a rotated supporting line with normal angle φ−60 degrees has surplus q=2cos(60 degrees−φ)−1. Its intersections along the two unit edge directions are at distances q/sin φ and q/cos(30 degrees−φ). They are on the incident sides: in terms of a these lengths are (3−a)/√3 and 4a/(√3(1+a)). Their sum is ≤2√3 (the original side length), so the three corner triangles are interior-disjoint. The normalized removed area is therefore q²/[4 sin φ cos(30 degrees−φ)]=a(3−a)/[3(1+a)], also valid by continuity at a=0. Thus

δ ≥ a(3−a)/(3(1+a)).

This increases on [0,1] and at a=2/25 exceeds 7−4√3, proving a<2/25.

The first crease cuts areas each at least (1−δ)/2≥2√3−3. For b≥1/25, the part above the crease is either empty or a triangle at (1,1) of area (1−a−b)²/[2(1−a)]≤(24/25)²/2<2√3−3. For b≤−2/25, the part below the crease is either empty or a triangle at (1,−1) of area (1+a+b)²/[2(1+a)]≤1/[2(1+2/25)]<2√3−3. These bounds use monotonicity in b and respectively decreasing/increasing a on the relevant nonempty regime. This proves the claimed rectangle, including exclusion of its outer endpoints.

## Theorem 2: strict local minimum for both unrestricted creases

Set r=2√3−3, s=√3/2. Represent the second crease as y=(r+e)x+d and keep the upper side. At (a,b,e,d)=0, the union above is K=conv((0,0),(1,1),(1,r)), of area (1−r)/2=k. Both direct polygons are K. Both second-reflected polygons are K'=conv((0,0),(s,s),(1,r)), contained in K: the reflection of (1,0) across the second crease is (s,s). Thus there is an open neighborhood of this parameter tuple in which every other tuple has area >k.

We give the full directional first variation. Put h=(a,b,e,d), ε=||h||, and define the affine functions of x

U(x)=(8/3) a x+2b,
V(x)=[G e−(4/3)a]x−(2/√3)b+C d,
G=(4+2√3)/3, C=1+2/√3.

Then F(h)=k+L(h)+O(ε²) uniformly as h→0, where

L(h)=−e/2−d + ∫_0^s max(0,U(x),V(x)) dx + ∫_s^1 max(0,U(x)) dx + (1−r²)/3 max(0,−a).

Derivation: along the open bottom edge y=rx, both direct polygons meet the second crease and all polygons lie above it, giving displacement −(ex+d) in the area. Along the upper edge y=x, the direct original edge is fixed; the reflected first lower side y=−x becomes y=x+U(x)+O(ε²). The reflected first retained halfplane has upper supporting line y=x+V(x)+O(ε²), active for the second-reflected polygons for 0<x<s (not for s<x<1). For example, the physical angle of its line is twice the second crease angle minus the first; differentiating the scaled slope gives G e−4a/3. Reflecting (0,b) across the second line gives intercept −2b/√3+C d to first order. This yields the two upper integrals. At the right edge x=1, r<y<1, the original edge is fixed, the first-reflected edge is x=1−(2/3)a y+O(ε²), and second-reflected polygons are strictly inside away from the endpoint (1,r). Taking the maximum gives the last integral.

For rigor of the uniform expansion: the four polygons have fixed finite lists of affine inequalities in (x,y), with C² coefficients in h, and each limiting polygon has nonempty interior. Each perturbed polygon lies within O(ε) of its limiting polygon and contains an O(ε)-scale homothetic contraction about a fixed interior point. For the latter, contract enough that every defining inequality has slack exceeding the uniform perturbation on the bounded domain. For the former, all limiting inequalities hold with error O(ε); contracting a point in the perturbed polygon toward the same interior point by O(ε) restores every inequality. The polygons are uniformly bounded (they are intersections of rigid copies of T with halfplanes). Thus the union differs from K only in an O(ε)-wide boundary strip. On each edge, omit O(ε)-length intervals around its endpoints and the additional breakpoint (s,s); the omitted strip area is O(ε²). On each remaining interval, any inequality inactive on its limiting edge is slack by a constant times distance from those finitely many breakpoints (or by a fixed positive constant), so remains inactive after choosing a sufficiently large strip constant. The exact cross-sectional exterior boundary is the maximum of the active upper/right affine lines or the common lower line. Their Taylor remainders are uniformly O(ε²); integrating them and restoring the omitted intervals of the first-order integrals gives precisely the displayed expansion. No differentiability of a union at coincident edges is assumed.

To prove L positive definite, let p=4−2√3 and q=p/√3. We have p,q,1−p−q>0. Integrate the convex-combination lower bound max(0,U,V)≥qU+pV over [0,s]. The e,d contributions equal e/2+d, the b contributions cancel, and the a coefficient is q−p/2. Write D(x)=max(0,U,V)−qU−pV≥0. Consequently

L(h) ≥ ∫_0^s D(x) dx + (q−p/2)a + (1−r²)/3 max(0,−a).

Here 0<q−p/2<(1−r²)/3, so the last two terms are nonnegative for both signs of a. Equality in the integral requires U(x)=V(x)=0 throughout [0,s] because all three convex weights are strictly positive. These two affine identities imply a=b=e=d=0. Thus L(h)>0 for every h≠0; by continuity and positive homogeneity it has strictly positive minimum on the unit sphere. The uniform quadratic remainder proves strict local optimality. This also establishes a linear growth estimate F(h)≥k+c||h|| for some c>0 and sufficiently small h.

## Remaining obligation

Theorem 1 reduces the first crease to the compact rectangle above. Theorem 2 excludes an open neighborhood of the proposed minimizer even with all parameters moving. Neither establishes that the complementary compact domain has F≥k. A complete proof could combine an explicit quantitative version of Theorem 2 with certified subdivision of the four-polygon union, or use an analytic global inequality. One-fold literature alone is insufficient because S may be nonconvex and the second crease acts on its full silhouette. Do not count this as an original solution.
