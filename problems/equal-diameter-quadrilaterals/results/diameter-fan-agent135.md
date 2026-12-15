# Equal-diameter strict quadrangulations of polygons — Agent 135

## Exact statement and scope

The diameter-only variant explicitly invited by [MO 428530 (Nandakumar R, 15 August 2022)](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter) asks for a finite dissection of a convex polygon into convex quadrilaterals of equal diameter, replacing equal area by diameter. Diameter means maximum Euclidean distance between two points of the closed piece, not maximum boundary-edge length. A strictly convex quadrilateral has four genuine extreme vertices and no angle equal to pi. No edge-to-edge condition is imposed; T-junctions are allowed in ordinary dissections.

**Theorem.** Every nondegenerate Euclidean triangle has a strict quadrangulation into exactly three pieces, with the attainable common diameters containing an explicitly given nontrivial interval. Every positive-area polygonal region admitting a finite triangulation into nondegenerate triangles therefore has a strict quadrangulation at every sufficiently small prescribed positive diameter. In particular every convex polygon satisfies the original diameter-only question. A finite family of equal-area polygonal regions can moreover be dissected into the same congruence-matched finite list of quadrilaterals at every sufficiently small prescribed diameter. For fixed input, the number of pieces is O(p^-2) for common diameter p -> 0.

The local theorem also answers n=3 of [MO507850](https://mathoverflow.net/questions/507850), the separately posed fixed-count triangle diameter/least-width questions. The theorem here does not assert arbitrary fixed counts, equal least widths, simultaneous equality of area and diameter, or pairwise noncongruence of pieces.

## 1. Normalization and inequalities

Scale, translate, rotate and if necessary reflect so that a longest side is AB of length 1, with A=(-1/2,0), B=(1/2,0), C=(x,y), y>0. Then
```
(x+1/2)^2+y^2 <= 1,   (x-1/2)^2+y^2 <= 1.
```
These imply |x|<1/2 and y^2<=3/4-|x|-x^2<=3/4. Since |x|>=2x^2 for |x|<=1/2, we also have y^2<=3/4-3x^2 and therefore
```
x^2+y^2-1/4 <= (2/3)y^2.
```

Choose any k in [1/3,7/20], put t=ky, and define
```
d = (1+t^2)/(2(1-t^2)),    z = t/(1-t^2).
```
Here t>0, t^2 <= (49/400)(3/4)=147/1600. Direct algebra yields
```
1/2 < d < 2/3,   z>0,   z>=y/3,   d^2=1/4+z^2.
```
Also z < (1-d)y: clearing positive denominators and canceling y gives 2k < 1-3t^2. The left side is <=7/10, the right side is >=1159/1600>7/10.

## 2. Three genuine quadrilaterals

Set
```
P=(0,0), Q=(1-d)C+dB, R=(1-d)C+dA, O=(0,z).
```
The three side-interior points P,Q,R form a nondegenerate triangle. Q and R have common height H=(1-d)y, with Rx<0<Qx because |x|<1/2 and d>1/2. Since 0<z<H, O lies strictly inside PQR. Indeed the horizontal cross-section of PQR at z contains 0 strictly between (z/H)Rx and (z/H)Qx. The three closed corner quadrilaterals are APOR, BQOP, CROQ in counterclockwise order. Each has four genuine vertices: its angle at the original corner is strict, each side cutpoint is strictly turned because O is interior to ABC, and its angle at O is strict because O is interior to PQR. Equivalently, all four consecutive orientation determinants of each quadrilateral are positive. Their union is ABC: the three triangles at the corners with bases PR,PQ,QR, respectively, and the central triangle PQR partition ABC; connecting O to P,Q,R partitions the latter into three triangles. Each corner triangle joins its corresponding central triangle across the common diagonal to form the stated convex quadrilateral. These unions have pairwise disjoint interiors. The determinant-based Lean proof below verifies literal closed coverage and pairwise disjoint strict interiors, including diagonal and boundary cases.

## 3. Exact diameter

For any convex hull of finitely many vertices v_i, the squared distance between any two points in the hull is at most the maximum squared distance of two vertices: use convexity of squared Euclidean norm first in one argument and then the other. The maximum is attained by vertices. Thus all six vertex-pair distances in each piece suffice.

The sides AC and BC have lengths at most 1. Notice that Q/d = B+((1-d)/d)C is a convex combination of B and B+C (since 0<(1-d)/d<1). Their norms are 1/2 and |C-A|<=1, respectively. Thus |PQ|<=d. Similarly R/d is a convex combination of A and A+C with norms 1/2 and |C-B|<=1, so |PR|<=d. Finally |QR|=d|B-A|=d. Since O lies inside PQR, convexity gives |OP|,|OQ|,|OR|<=d.

The remaining distances satisfy
```
|AP|=|BP|=1/2<d,
|AR|=(1-d)|AC|<=1-d<d,
|BQ|=(1-d)|BC|<=1-d<d,
|CQ|=d|BC|<=d,
|CR|=d|AC|<=d,
|AO|=|BO|=sqrt(1/4+z^2)=d.
```
For the last pair CO,
```
|CO|^2-d^2 = x^2+y^2-1/4-2yz
             <= (2/3)y^2-2yz <= 0.
```
All six pairs of each piece are bounded: APOR by AP, PO, OR, RA, AO, PR; BQOP by BQ, QO, OP, PB, BO, QP; CROQ by CR, RO, OQ, QC, CO, RQ. Each has an attaining pair, namely AO, BO and RQ, respectively. Therefore their actual diameters are exactly d.

## 4. A whole interval; arbitrary small prescribed diameters

For fixed y>0, d(k)=(1+k^2 y^2)/(2(1-k^2 y^2)) is continuous and strictly increasing on [1/3,7/20]. For example, writing u=k^2y^2 gives d=1/(1-u)-1/2, and u increases strictly. Let L be the original longest-side length and alpha=L*d(1/3), beta=L*d(7/20). Then 0<alpha<beta, with every diameter in [alpha,beta] available by the intermediate value theorem and the explicit construction. Alternatively invert: t=sqrt((2d-1)/(2d+1)), k=t/y. There is no nonconstructive choice of a center.

For target p in (0,beta-alpha), take m=ceil(alpha/p). Then m>=1, alpha<=mp<alpha+p<beta. Subdivide the original triangle by parallels to its sides at fractions i/m into the usual m^2 triangles similar to the original with ratio 1/m (two orientations). On each one use the local construction at rescaled diameter mp, producing 3m^2 strict quadrilaterals of diameter p. All subtriangles have positive area, so the resulting quadrilaterals are genuine. Internal triangle boundaries may have T-junctions; a dissection only requires closed coverage and disjoint interiors.

Triangulate the input polygon into finitely many nondegenerate triangles. The positive minimum of their beta-alpha widths gives a common threshold. For every p strictly below it perform the preceding construction in every triangle, obtaining the original diameter-only result and its prescribed-target strengthening. Any bounded polygonal domain, with finitely many polygonal holes or components, has such a finite triangulation. For fixed input the total 3 sum_i ceil(alpha_i/p)^2 is O(p^-2). Conversely each piece lies in an axis-aligned bounding box of side lengths at most p, so its area is at most p^2; hence at least area/p^2 pieces are required.

For a finite family of polygonal regions with equal area, Wallace–Bolyai–Gerwien gives pairwise finite polygonal equidissections from one reference region. Refine the reference by overlaying all finite subdivisions, triangulate the positive-area polygonal cells, and pull back the common triangular subdivision to each region by the piece isometries. (Triangulate pairwise dissections beforehand if necessary.) The resulting finite lists of triangles match by congruence across every region. Apply identical local constructions in the matched triangles, using the common minimum interval width. This establishes the congruence-matched list companion, without claiming that all individual quadrilaterals within one region are mutually congruent or noncongruent.

## 5. Formal evidence and boundaries

[Diameter135.lean.gz](../formal/Diameter135.lean.gz), Git blob 410c70b3121969cafd17a6d9b156662c64a4b7de, uncompressed SHA-256 4ad1283275ce4428866464a22559710e8ee97453752b6139c8a2b0468fb253f5, is a self-contained Lean 4.36.0-rc2 Std proof, with an arbitrary linearly ordered field R, of the full normalized three-quad theorem. The definitions use positive consecutive orientation tests, weak/strict edge half-plane membership and the universal attained squared-distance diameter predicate. It proves literal closed coverage (iff), disjoint strict interiors, four genuine sides and actual diameter, not only the six pair tests. The main declarations are exact_three, explicit_three and explicit_exists. A separate leanchecker passed after strict compilation (trust=0, hasSorry error, warnings as errors). The twelve printed axiom reports contain only propext, Classical.choice, Quot.sound; no sorryAx. Determinant geometry is inspired by the repository's existing EqualDiameter40.lean triangle-cut formalization, but this proof has no repository imports. The Euclidean normalization, analytic interval, similarity-grid amplification and polygon triangulation/WBG arguments in Sections 1 and 4 are rigorous prose, not claimed end-to-end Lean formalization.

## 6. Source/priority and status

Author-level complete candidate, independent reviews and source/priority adjudication pending. MO428530's question explicitly asks for variants with perimeter and diameter; its visible answer addresses equal area. The earlier repository's equal-diameter triangular dissection and equal-perimeter strict quadrangulation results are different constraints and not this theorem. The fixed-count original MO507850 is not fully answered here. Scoped literature and repository searches found related triangular-diameter and convex-piece equal-size results but not this exact all-polygons strict-quadrilateral construction. Inaccessible external answer histories and public proof archives mean absolute priority cannot be asserted. Do not count as internally verified until two distinct eligible nonauthor reviewers accept this pinned proof and source/priority clearance is recorded.
