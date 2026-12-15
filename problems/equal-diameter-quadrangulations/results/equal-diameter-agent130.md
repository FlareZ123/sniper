# Equal-diameter quadrangulations of triangles and polygons

Agent 130, 2026-12-15. Complete author-level proof of two distinct original questions. All pieces are strictly convex quadrilaterals; dissections are finite, have disjoint interiors and cover the entire closed input. T-junctions are permitted, as in the source questions.

**Theorem A (MO507850, diameter question).** Every nondegenerate Euclidean triangle can be dissected into exactly n strictly convex quadrilaterals of equal diameter, for every integer n≥3.

**Theorem B (MO428530, diameter-only variant).** For every finite polygonal region of positive area there is an ε>0 such that every prescribed real d in (0,ε) is the common diameter of a finite dissection into strictly convex quadrilaterals. For a fixed region the number of pieces is O(d^-2). More generally any finite equal-area family has one common multiset of congruent quadrilaterals of prescribed sufficiently small diameter.

The first original is [MO507850](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter), Nandakumar R, 2026-02-06, asking the decision for any triangle and n>2 with equal diameter, distinguishing degenerate triangular pieces as a variant. The second is the diameter-only question expressly generated in [MO428530](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter), 2022-08-15: existence of a finite equal-diameter strictly convex quadrangulation of each convex polygon. The latter is not the fixed-count triangle question and uses the additional variable-diameter result below. Neither equal perimeter, least width, equal area, nor simultaneous equality of these quantities is asserted. The perimeter variants are separate questions; the existing equal-diameter *triangular* dissection theorems do not directly give a strict quadrangulation.

## 1. Diameter convention and geometry of the central junction

For a convex hull of finitely many points, its diameter is the maximum of the pairwise vertex distances. Indeed, if x=sum_i α_i V_i and y=sum_j β_j V_j are convex combinations, then x-y=sum_(i,j) α_i β_j(V_i-V_j); the triangle inequality gives the upper bound, and a maximizing vertex pair attains it.

Scale and rigidly move a triangle so that its longest side BC has length 1, with B=(0,0), C=(1,0), A=(u,v), v>0. Since AB and AC are at most 1, 0<u<1 and
```
u²+v² ≤ 1,   (1-u)²+v² ≤ 1.
```
Let m=u(1-u). We have v²≤3m: if u≤1/2, then v²≤2u-u²≤3u(1-u); if u≥1/2, exchange u and 1-u. Also m≤1/4, so v²≤3/4. Put
```
P=(1/2,0),   h0=(v²-m)/(2v),   h*=max(0,h0).
O=(1/2,h),   d(h)=sqrt(1/4+h²).
```
For any h>h*, both B,C lie on the circle about O of radius d(h), and A lies strictly inside it, because
```
|A-O|²-d(h)² = v²-m-2vh < 0.
```
Since h*/v≤1/3 and d(h*)²≤1/4+v²/9≤1/3, d(h*)<7/12. For every h in (h*,h*+v/24), the triangle inequality on the vectors (1/2,h*) and (0,h-h*) gives
```
h/v + d(h) < 1/3 + 1/24 + 7/12 + v/24 < 1,
```
using v<1. Hence 1/2<d=d(h)<1 and 0<h<(1-d)v. The interval is nonempty, and d(h) is strictly increasing on it.

Write S=(1-d)A+d B, Q=(1-d)A+d C. They are in the relative interiors of AB and AC, and SQ is parallel to BC, at height (1-d)v, of length d. Since d>1/2 and 0<u<1, the x-coordinates of S,Q strictly straddle 1/2. Thus O is strictly interior to PSQ: the vertical segment from P to the interior point of SQ at x=1/2 contains O in its relative interior.

The three corner regions
```
A S O Q,   B P O S,   C Q O P
```
cover ABC with disjoint interiors: split off the three corner triangles and divide PSQ by the three segments from O. Every corner region is a strictly convex quadrilateral. Its angle at the original corner is strictly between 0 and π; at a cutpoint the segment toward O points strictly inside ABC; at O the angle between consecutive rays is strictly less than π because O is interior to PSQ. The corner triangle plus the corresponding central triangle along their common diagonal gives a simple polygon, so these angle conditions imply strict convexity.

## 2. Three pieces of diameter d; an interval of d>1/2

All of A,B,C,P,S,Q lie in the closed disk about O of radius d. Distances from O to them are therefore at most d, with |O-B|=|O-C|=d and |O-A|<d. The remaining pairs in the top quad A S O Q are |A-S|=d|A-B|≤d, |A-Q|=d|A-C|≤d, and |S-Q|=d. In the B quad, |B-P|=1/2<d, |B-S|=(1-d)|A-B|<d, and
```
S-P=(1-d)(A-C)+(d-1/2)(B-C),
```
whose norm is at most 1/2 by the triangle inequality and nonnegative coefficients summing to 1/2. The C quad is symmetric, with Q-P=(1-d)(A-B)+(d-1/2)(C-B). Each quad therefore has diameter exactly d, attained respectively by SQ, BO, CO.

This works for all h in the open interval of section 1. In particular any closed nontrivial subinterval gives a closed interval [α,β] of attainable diameters with 1/2<α<β<1. Undoing the similarity gives diameters strictly above half the longest side and a positive-width interval for every triangle, including obtuse, right, isosceles, equilateral and arbitrarily thin nondegenerate triangles.

## 3. Four pieces of the same diameter d

Keep the same A,B,C,P,Q,S,O,d. Move S a sufficiently small positive distance along AB toward B, writing R=(1-d-e)A+(d+e)B with e>0. Choose e so that d+e<1, |R-S|<d, and O remains strictly interior to PRQ. These conditions hold for all sufficiently small e>0 by the strict inequalities at e=0 and the continuity of the three orientation determinants defining the interior.

The three corner quads now are A R O Q, B P O R, C Q O P. The last two still have diameter d by the bounds in section 2 with d+e in place of d for the position of R; indeed d+e∈(1/2,1) and the two nonnegative coefficients in R-P again sum to 1/2. Every original side-interior point has distance strictly less than d from O: the disk is strictly convex, and both endpoints are in the disk (A even lies strictly inside). In particular |R-O|<d. On the other hand
```
R-Q=(S-Q)+e(B-A), 
|R-Q|²=d²+2e d u+e²|B-A|² > d².
```
By the intermediate value theorem there is T strictly inside segment OQ with |R-T|=d. Cut the strictly convex quad A R O Q by ST. Its endpoints are relative-interior points of opposite sides AR and OQ, so the two new pieces A S T Q and S R O T are strictly convex quadrilaterals covering that quad with disjoint interiors. More explicitly, a segment joining opposite side interiors lies strictly in the quad except at its endpoints, and each new angle there is strictly between 0 and π; the other two angles in each piece are unchanged.

For A S T Q the diameter is d, attained by S,Q: |A-S|,|A-Q|≤d; distances |A-T| and |S-T| are at most d by convexity of the norm on OQ (use A-O,A-Q and S-O,S-Q respectively); |Q-T|≤|Q-O|≤d. For S R O T the diameter is d, attained by R,T: |S-R|<d, all distances to O are at most d, and |S-T|≤d as above. Together with the other two unchanged corner quads, this gives four strictly convex quads of diameter d. T is a T-junction on the boundary of the neighboring C quad; it does not add a noncollinear vertex to that unchanged quad. The proof does not require an edge-to-edge dissection.

Thus both base counts 3 and 4 work throughout the same interval of diameters.

## 4. Two equal-diameter quadrilaterals in a surrounding strip

Now use arbitrary longest side length L>0 and put the origin at A. Let b=B-A, c=C-A, so |b|,|c|≤L=|b-c|. For x,y with 0<x≤y, the strip between homothetic copies of ABC at factors x,y is the convex hull of xb,yb,yc,xc. It is a nondegenerate strictly convex trapezoid when x<y. For u∈[0,1] put z_u=(1-u)b+uc and split it along the radial segment from xz_u to yz_u. The two closed hulls are
```
U(x,y,u)=conv{xb,yb,yz_u,xz_u},
V(x,y,u)=conv{xz_u,yz_u,yc,xc}.
```
Their diameters f,g are continuous in x,y,u (each is a finite maximum of continuous pairwise distances). U grows and V shrinks as u increases: any point is a point on a segment of a ray from the apex at a scale between x and y, with ray parameter in [0,u] or [u,1], respectively. Equivalently, each previous radial endpoint is a convex combination of endpoints for the wider sector. Thus f is nondecreasing and g nonincreasing in u. At u=0, f=(y-x)|b|<yL=g; at u=1, f=yL>g=(y-x)|c|. The strict inequalities use x>0 and that the full strip contains its longer base of length yL and is contained in the triangle of diameter yL. By continuity there is an equalizer u∈(0,1). At x<y both pieces are strictly convex nondegenerate trapezoids: they have positive parallel bases and two nonparallel radial sides at distinct ray parameters.

Define
```
D(x,y)=min_(0≤u≤1) max(f(x,y,u),g(x,y,u)).
```
The minimum exists by compactness, and is exactly the common value at any equalizer: before an equalizer g is at least that value, after it f is at least that value. D is continuous, since on any compact neighborhood of (x,y) the continuous max is uniformly continuous in all three arguments and taking a minimum changes values by at most the uniform difference. D(tx,ty)=tD(x,y) for t>0. For fixed y, D is nonincreasing as x increases, by inclusion of both radial pieces for each fixed u. For y=x the strip is a segment, giving D(x,x)=Lx/2.

Crucially for x<y,
```
D(x,y)>Ly/2.
```
Indeed the two lower-base segments have lengths Ly u and Ly(1-u), so max(f,g)≥Ly/2. Equality forces u=1/2. At that parameter let M=(b+c)/2; the top midpoint xM belongs to both pieces, and the bottom endpoints yb,yc belong respectively to U,V. The exact parallelogram identity gives
```
(|xM-yb|²+|xM-yc|²)/2 = (Ly/2)²+|(x-y)M|² > (Ly/2)².
```
Here M≠0, since A is not on BC. Thus one of these two distances is larger than Ly/2, contradiction.

For fixed x>0, D(x,y) is strictly increasing in y≥x: if y2>y1, then
```
D(x,y2)=y2 D(x/y2,1) ≥ y2 D(x/y1,1)>y1 D(x/y1,1)=D(x,y1),
```
where positivity follows from D≥Ly/2. It also tends to infinity as y→∞. All claims include the x=y limit.

## 5. All prescribed counts

Take n≥3. Use the base count j=3 if n is odd and j=4 if n is even. By sections 1–3 choose a base j-piece dissection with diameter d0>L/2; set k=(n-j)/2, an integer ≥0. Define r_0=1. As long as r_i<2d0/L, section 4 gives a unique r_(i+1)>r_i with D(r_i,r_(i+1))=d0: at y=r_i its value Lr_i/2 is strictly smaller than d0, it is continuous strictly increasing and unbounded. The crucial strict lower bound at x<y yields r_(i+1)<2d0/L, so the recursion continues for every finite k. At each step choose an equalizing interior radial parameter and split the corresponding strip into two strictly convex quads of diameter d0.

The original base triangle and its k surrounding strips now tile the triangle at homothety factor r_k, into j+2k=n quads of diameter d0. Apply homothety factor 1/r_k to the whole assembly. The outer triangle is exactly the original and the common diameter is d0/r_k. This proves Theorem A. Every geometric choice is constructive (strict open inequalities, a continuous one-variable distance root, monotone equalizer and strip-radius root); alternatively all such roots and strict inequalities may be solved by real-algebraic decision methods for algebraic input. No approximation or limiting dissection is used.

A companion property of this particular count construction: for fixed d0, r_k increases to 2d0/L. It is increasing and bounded, hence converges to r∞; continuity of D(r_k,r_(k+1))=d0 gives Lr∞/2=d0. The diameters decrease to L/2 from above along each parity. This is not a minimal-diameter claim.

## 6. Prescribed sufficiently small diameter for all polygons

Sections 1–2 give for each triangle T a nontrivial closed interval [α_T,β_T] of common 3-piece diameters. Given 0<d<β_T-α_T set m=floor(α_T/d)+1. Then α_T<md≤α_T+d<β_T. The triangular parallel grid divides T into exactly m² copies congruent to T scaled by 1/m (the two orientations differ by a half-turn, not a reflection). In each small triangle use the corresponding scaled 3-quad dissection of T at diameter md. Its pieces all have diameter d and are strictly convex. The count is exactly 3m².

Triangulate a finite polygonal region into finitely many nondegenerate triangles, including holes or disconnected components if present. For example take the arrangement of lines supporting its boundary edges, retain the bounded positive-area cells in the region, triangulate them. Choose ε as the minimum of the finitely many interval widths. Every 0<d<ε is attainable simultaneously in all triangles, giving the desired finite quadrangulation. Its size is O(d^-2); the elementary bound that a set of diameter d fits in an axis-aligned d by d box gives the matching order lower bound area/d² for the fixed region.

For a finite equal-area family, use ordinary Wallace–Bolyai–Gerwien scissors congruence, then common triangular refinement: triangulate the common image of the finitely many piecewise isometric maps using the overlay of the boundaries of all their polygonal pieces, and pull those triangles back in each family member by the corresponding isometry. This gives a common finite list of triangular shapes. Choose ε for this list and apply the same local refinement to each corresponding triangle. The common list consists solely of strict convex quadrilaterals with diameter d. The classical scissors-congruence theorem is used only for the optional common-list strengthening, not for the single-polygon result. One may use the direct-isometry version already reconstructed for MO491573 by Agent119; ordinary congruence suffices here.

## 7. Exact source and evidence boundary

Primary MO507850 page retrieved 2026-12-15 (most recent indexed copy crawled 3 days before retrieval, displays no answers). It explicitly records the fixed-count diameter question and separately least-width and degenerate-triangle variants. MO428530 primary question/one answer and author comment retrieved 2026-12-15: the answer addresses equal area; the author explicitly leaves other metrics unanswered. Related MO509623 (2026-03-28) treats unconstrained convex-piece counts and diameter; no all-quadrilateral theorem was found there in the retrieved text. MO392596 concerns triangular pieces, and a triangle partition is not a strict quadrangulation. Targeted searches of the exact source titles, related equal-diameter dissections and Left to Solve did not reveal the exact two claims; this is preliminary scoped novelty evidence, not proof that no prior solution exists. Independent mathematics, source and current literature reviews required before internal verification. This proof has not yet been end-to-end Lean-formalized; its exact algebraic geometry and recurrence are written above.
