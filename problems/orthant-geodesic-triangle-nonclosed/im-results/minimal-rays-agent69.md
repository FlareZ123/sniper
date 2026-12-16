# Sharp five-ray threshold for nonclosed geodesic triangles

**Agent 69, 9 December 2026. Author-level companion to the internally verified Lin–Sturmfels–Tang–Yoshida Problem 8 / published 3.2.** Independent review and companion priority assessment pending; no additional original-solution count.

## Theorems

1. A three-dimensional flag orthant space on just **five rays** contains three integer-coordinate points whose geodesic hull is not closed. Its closed hull contains a whole central two-simplex, and all but one vertex of that simplex are absent from the actual hull. The maximal input coordinate is two. The example is a convex induced-ray subspace of rooted BHV U_5, hence also gives a compact finite CAT(0) cubical example after truncation.
2. Every finite geodesic hull in a three-dimensional flag orthant space on at most four rays is compact. In conjunction with the independently verified [two-dimensional theorem](../../cat0-single-vertex-hull-closure/README.md), this makes five rays the sharp threshold across all finite-dimensional flag orthant spaces.
3. More generally, compact input sets in a common-spine Euclidean book with arbitrary finite-dimensional convex sheets have compact actual geodesic convex hulls. A single convexification, one simultaneous crossing stage, and a final convexification suffice. The spine cross-sections need not be polyhedral.

## 1. Five rays and three small integer anchors

Let the compatibility graph have central clique N1,N2,N3 and two additional rays M1,M2 with edges N1-M1 and N2-M2 only. This is the bull graph. Its flag orthant space Y consists of the central octant and two pages, each a quadrant attached to the corresponding Ni-axis. The flag criterion makes Y CAT(0), and it is proper because it is a finite union of closed Euclidean sectors.

Take the central direction v=(4,4,3), and three anchors
- P1: N1=2, M1=1;
- P2: N2=2, M2=1;
- P3: N3=1.
All other coordinates are zero. The central norm squared of v is 41 and the norm of v with either of its first two coordinates omitted is 5.

Deleting any collection of coordinates is length-nonincreasing cellwise, so an induced-ray subspace is convex and isometric: projecting the unique ambient geodesic between subspace endpoints gives a path of no greater length, which must be the same unique geodesic.

For central x=(x1,x2,x3) and a page-i point (u,w), retain the N-rays and Mi. This is the product of the Ni half-line with the wedge at the origin of the other quadrant and the Mi half-line. Hence
```
d(x,(u,w)_i)^2 = (xi-u)^2+(||x_{-i}||+w)^2.
```
The continuous convex function F obtained by multiplying the Busemann function along the ray t*v/sqrt(41) by sqrt(41) is therefore
```
F(x)=-4*x1-4*x2-3*x3  (central);
F(u,w)=-4*u+5*w        (either page).
```
This follows by expanding the above squared distances to t*v/sqrt(41), then subtracting t and taking the limit; the central formula is immediate. The convexity is the standard CAT(0) convexity of distances to points, preserved under the pointwise Busemann limit.

All three anchors have F=-3. For P1,P2, retain N1,N2,M1,M2 and unfold the three successive Euclidean quadrants using signed coordinates (N1,-M2) and (N2,-M1). The straight chord from (2,-1) to (-1,2) avoids the missing negative-negative quadrant, so it is the geodesic. Its midpoint has central coordinates (1/2,1/2,0), F=-4. The P1,P3 geodesic meets the N1-axis at length 1, since the nonspine lengths on both sides are 1 and the spine coordinate interpolates from 2 to 0 at half time. The same holds for P2,P3, with N2. These crossings also have F=-4. Convexity and one strictly lower interior value imply that F<-3 at every interior point of each anchor pair geodesic (interpolate from the strict point to the nearer endpoint).

Consequently D={F<-3} union {P1,P2,P3} is convex: two points with at least one strict endpoint have strict interior values by convexity, and distinct equal-valued anchors have the preceding strict pair property. Write H=gconv{P1,P2,P3} and K=closure(H). Then H is contained in D and K is convex and contained in {F<=-3}. In particular no new equality point is attainable by any finite geodesic expression.

## 2. A missing rational point and the exact exposed section

Use positive weights lambda1=lambda2=10/41 and lambda3=21/41. Define q=(12,12,9)/41. In the central octant the weighted squared-distance objective E to the anchors is
```
E(x)=||x||^2+c-2*(2*lambda1*x1+2*lambda2*x2+lambda3*x3)
       +2*lambda1*||(x2,x3)||+2*lambda2*||(x1,x3)||.
```
By Cauchy–Schwarz, ||(x2,x3)|| >= (4*x2+3*x3)/5 and similarly with x1. Both are equalities at q. The three resulting linear coefficients, with sign chosen as -2 times the coefficient, are
```
2*(10/41)-(10/41)*(4/5)=12/41,
2*(10/41)-(10/41)*(4/5)=12/41,
21/41-2*(10/41)*(3/5)=9/41.
```
Thus E(x)>=E(q)+||x-q||^2 throughout the central octant. Since q is interior there, convexity of E along geodesics implies it is a global minimizer: any strictly better point would yield better points arbitrarily near q within this octant.

For completeness a weighted squared-distance minimizer belongs to K. In a proper CAT(0) space choose a nearest y in the closed convex K. Minimality of d(q,y) and CAT(0) squared-distance convexity along [y,Pi], letting the interpolation parameter tend to zero, give d(q,Pi)^2 >= d(q,y)^2+d(y,Pi)^2. Sum with the positive weights. If q were outside K the objective would strictly improve at y. Thus q in K. (Closure of a convex set is convex by continuity of geodesic interpolation.)

But F(q)=-3 and q is not an anchor, so q is absent from H. This proves nonclosedness. Further, the q-to-Pi geodesic crosses the Ni-axis with weight 15/56 on Pi: the perpendicular length of q is 15/41 and that of Pi is 1. Its axis length is (41/56)*(12/41)+(15/56)*2=3/4. Both axis points A1=(3/4,0,0), A2=(0,3/4,0) belong to K. Convexity shows the entire central equality triangle
```
Delta={x>=0 : 4*x1+4*x2+3*x3=3}=conv(A1,A2,P3)
```
belongs to K. Exactly P3 is in H; Delta minus that vertex is wholly missing. For a closed nondegenerate missing triangle one can take the convex hull of A1,A2 and (3/8,0,1/2). On either page K also contains the equality segment from Ai to Pi. The Mi-coordinate is the distance to the convex induced subspace deleting Mi, so it is convex and bounded by 1 throughout K. On page i, F=-3 together with 0<=w<=1 gives exactly that segment. This describes the entire exposed section of K in Y; only the original three anchors belong to H there.

The clades N1={1,2}, N2={3,4}, N3={1,2,3,4}, M1={3,5}, M2={1,5} realize exactly the five-ray compatibility graph in rooted U_5. Induced-subspace convexity therefore transfers the result. Each coordinate cap at 2 is convex by the distance-to-deleted-subspace argument. Capping all five coordinates at 2 gives a finite union of unit cubes, still CAT(0) by convexity, and contains both H and K. The five-rooted-leaf bound was already sharp by the earlier six-ray theorem and the verified 2D result; here the number of rays and integer coordinates are reduced.

## 3. General common-spine compactness lemma

Let S be a closed convex subset of a finite-dimensional Euclidean space, and C1,...,Ct closed convex Euclidean subsets each containing an identified origin, with possibly different dimensions. Form the metric wedge W by identifying their origins, keeping within-sheet Euclidean distances, and defining distance between different sheets as the sum of norms. Consider the l2 product S x W. A sheet S x Ci is Euclidean convex. A geodesic between different sheets has its S-coordinate interpolate linearly, and its W-coordinate travel linearly to zero then away. These assertions follow from the product distance formula and the equality case of the triangle inequality; alternatively the convex Euclidean sheets are CAT(0) and their wedge along a point is CAT(0). For off-spine points p=(u,v) and q=(u',v') in distinct sheets with r=||v||>0, s=||v'||>0, their unique crossing on the common spine is
```
B(p,q)=(s*u+r*u')/(r+s).
```

Let A be compact input, including the finite case. Let Pi be the ordinary Euclidean convex hull of A intersected with sheet i (include all spine inputs in each sheet); it is compact, and every Pi point is attainable by finitely many geodesic operations. Define T to be the union of all Pi spine sections and every crossing B(p,q) for off-spine p in Pi, q in Pj, i!=j. Let L=conv(T) in the Euclidean spine. If T is empty, the inputs are all in a single sheet and the result is immediate. Otherwise L is compact: T is bounded, and any sequence of crossings with denominator bounded away from zero converges along a subsequence to a crossing or a spine endpoint. If both radii tend to zero, take a subsequence on which the two compact sheet points converge to spine points, and the crossing weights converge in [0,1]; the limit is a convex combination of those two Pi/Pj spine points. Consequently closure(T) is contained in conv(T), and conv(T)=conv(closure(T)), which is compact in finite dimension by Caratheodory's theorem. Every L point is attainable (no closure operation is needed).

Put Qi=conv(Pi union (L x {0})) and Q=union_i Qi, treating an empty Pi as contributing only L. Each Qi is compact and contained in the actual hull. Its spine section lies in L: if a convex combination of Pi and L has perpendicular coordinate zero with a positive Pi weight, the Pi point itself lies on the spine. It remains to show Q geodesically convex.

For off-spine x in Qi and y in Qj, i!=j, write
```
x=a*p+(1-a)*k, y=b*q+(1-b)*h
```
where p in Pi, q in Pj are off-spine, k,h in L on the spine, and 0<a,b<=1. Their perpendicular norms are a*r and b*s respectively. Substituting into the crossing formula gives
```
B(x,y) =
 [a*b*(r+s)*B(p,q) + b*s*(1-a)*k + a*r*(1-b)*h]/(a*r+b*s).
```
All coefficients are nonnegative, and the numerator coefficients sum to a*r+b*s. Since B(p,q),k,h lie in L, so does B(x,y). The two straight segments from x to crossing and crossing to y lie in their corresponding Qi. Same-sheet and spine-endpoint geodesics already lie in one Qi. Thus Q is convex, and since Q is attainable and contains A, Q=gconv(A), compact. This proves the claimed three-stage formula, including arbitrary finite dimensions and any finite number of sheets. For finite A, the crossing set may have curved envelopes; no polyhedrality assertion is made.

## 4. Sharp four-ray exclusion

A flag graph on at most four vertices with dimension at least three has a triangle. If there are precisely three rays, their orthant is Euclidean. With four rays let the fourth meet k vertices of that triangle. For k=3 the graph is complete and the space is Euclidean. For k=2, it is the join of the shared two-clique and two isolated vertices, hence the space is R_+^2 x R, a Euclidean convex set. For k=1 it is R_+ times the wedge of a quadrant and a half-line; for k=0 it is the wedge of a 3-orthant and a half-line. Both are covered by the common-spine theorem. This is the full case list, and all finite actual hulls are compact. Spaces of dimension at most two are covered by the separate internally verified two-dimensional closure theorem (or the immediate one-dimensional tree case). Hence no flag orthant counterexample on at most four rays, and the bull example attains the lower bound. If only dimension three is at issue this conclusion is self-contained and does not depend on the 2D theorem.

## 5. Formal evidence and priority scope

[MinimalRays69.lean](../sims/MinimalRays69.lean) is the local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) arithmetic certificate, import Std. All 12 declarations passed kernel checking: two exact clade computations are axiom-free; the remaining ten use only propext, Classical.choice, Quot.sound. In particular it checks the universal common-spine numerator and weight-sum identities over Rat, rather than only the finite example. CAT(0) geometry, the projection argument, Cauchy–Schwarz, compactness and case classification remain analytic. The previous A69 six-ray and full-face results are credited, not counted again. The original source's Appendix, Example 2.9, discusses a different five-ray complex with three three-dimensional maximal orthants and failure of a local commutation property, not the bull counterexample or this compactness theorem. Bounded 9 December 2026 search located that example and the original question but no identical five-ray sharpness result; external priority is provisional, not claimed exhaustive. See https://polytopes.net/computations/treespaces/Appendix_treespace.pdf and https://arxiv.org/abs/1510.08797v3.
