# Prescribed common diameter: strict quadrangulations and common dissections (Agent11)

Status: complete author-level candidate for the **diameter-only variant of MO428530**, pending independent mathematical review and priority. The n=3 case and infinitely many exact counts of MO507850 are additional progress, not a complete solution of its arbitrary-count question.

## Theorem

For every nondegenerate Euclidean triangle T there exist 0 < l < u such that for every d in (l,u), T is the union, with pairwise disjoint interiors, of three strictly convex quadrilaterals of diameter d. Each can be split into two nondegenerate triangles of diameter d. Thus T also has mixed convex partitions of exactly 3,4,5,6 pieces of that same diameter.

For every polygonal domain (allowing holes and disconnected components), every sufficiently small prescribed positive diameter p is attainable by a finite dissection into strictly convex quadrilaterals, or alternatively into triangles. For any finite family of equal-area polygonal domains, a common list of congruent-in-correspondence strict quadrilaterals of that diameter exists for every sufficiently small p; the same holds with triangles instead. Direct Euclidean isometries suffice. The number of pieces in the construction is O(p^-2), optimal in order.

Here diameter means maximum Euclidean distance of two points, and "strict quadrilateral" means four distinct vertices with each interior angle strictly between 0 and pi (no redundant collinear vertex).

## 1. Common geometric setup

Choose labels A,B,C as specified in the cases below. Normalize coordinates B=(-a/2,0), C=(a/2,0), A=(u,h), h>0, where a=|BC|, b=|CA|, c=|AB|. Let M=(0,0). For d>a/2 let

O(d)=(0,H(d)), H(d)=sqrt(d^2-a^2/4).

Then |OB|=|OC|=d, and

|OA|^2-d^2 = u^2+h^2-a^2/4-2hH(d).             (1)

Once the right side is nonpositive at d0>=a/2, it is strictly negative for all d>d0, by h>0 and strict monotonicity of H. Thus for d>d0 the radius-d closed disk centered at O contains A,B,C and by convexity the entire triangle.

Take E in the relative interior of AB and F in the relative interior of AC. The three corner triangles AEF, BME, CFM together with the central triangle EFM partition ABC. When O is strictly interior to EFM, connect it to E,F,M. The regions

Q_A = A E O F, Q_B = B M O E, Q_C = C F O M

partition ABC. Each is a simple, strictly convex quadrilateral: at its original triangle vertex the angle is a strictly convex corner of ABC; at a side-interior point the ray to O lies strictly inside the inward halfplane, giving an angle strictly between 0 and pi; at O the angle between the two adjacent rays to central-triangle vertices is strictly less than pi because O is interior to EFM. Equivalently, this is the usual split of the central triangle into three triangles from an interior point, paired with the corresponding corner triangles across their common edges; the stated local angles establish strict convexity of the unions.

For any finite convex hull, the diameter is the maximum distance between its vertices: for convex combinations x=sum alpha_i v_i, y=sum beta_j v_j, x-y=sum alpha_i beta_j(v_i-v_j), so the triangle inequality gives the upper bound. We therefore only need compare vertex pairs.

## 2. Acute T

Label A at a smallest angle, so angle A<=pi/3. The other angles B,C are both strictly greater than pi/4: if e.g. B<=pi/4 then A<=B and A+B<=pi/2, contradicting acuteness at C. Let R be the circumradius. Then b,c>R by the sine law; all sides are strictly less than 2R by acuteness. Put d0=R. The circumcenter O0 lies strictly interior to ABC and has coordinates (0,H(R)), H(R)>0. Equation (1) vanishes there.

At d=R define E0,F0 by |AE0|=|AF0|=R, along AB and AC respectively; these are strictly interior to their sides. We prove that O0 is strictly interior to E0 F0 M. The corner triangle AE0F0 lies in the disk centered at A of radius R. Its only points at distance R from A are E0,F0, because those are distinct points on the strictly convex circle and A lies strictly inside it. But O0 is interior to ABC, not equal to E0,F0, and |AO0|=R. So O0 is not in this closed corner triangle. The whole closed corner triangle BME0 is strictly inside the radius-R disk centered at B: |BM|=a/2<R and |BE0|=c-R<R. Thus O0 is not in it. The same argument applies to CFM. The four-triangle partition now gives O0 in the interior of the central triangle.

For d>R close enough, choose E,F along AB,AC with |AE|=|AF|=d, and O=O(d). By continuity, E,F remain strict side-interior points, and O remains strictly inside EFM (strict barycentric inequalities are open). Also E lies in B-to-midpoint(AB) because d>=R>c/2; F lies in C-to-midpoint(AC). Consequently B,M,E all lie in the half-scale midpoint corner triangle at B whose diameter is half the longest side of ABC, strictly less than R. Likewise C,M,F.

Now Q_A has AE=AF=d, EF=2d sin(angle A/2)<=d, and all distances from O to its other vertices are <=d by (1) and the disk containment. Thus diam Q_A=d. For Q_B, BO=d, all distances from O to E,M are <=d, and all remaining pairs belong to the midpoint corner triangle of diameter <R<d. Hence diam Q_B=d, and similarly diam Q_C=d.

Split Q_A along diagonal AO: the resulting triangles AEO and AOF both contain an edge of length d. Split Q_B along BO and Q_C along CO; all four triangles contain the corresponding diagonal of length d. Strict convexity gives six nondegenerate triangles, all diameter d.

The strict geometric conditions persist throughout (R,R+epsilon) for some epsilon>0. This includes the equilateral case; no genericity assumption was used.

## 3. Right or obtuse T

Label A at the right or obtuse angle, so a is the longest side, and both b,c<a. The other angles are acute, hence -a/2<u<a/2. By the dot-product characterization of angle A>=pi/2,

u^2+h^2-a^2/4 = (B-A) dot (C-A) <= 0.

Set d0=a/2. At d0 equation (1) is nonpositive with H=0. For d>d0 close enough, set t=d/a in (1/2,1) and

E=(1-t)A+t B, F=(1-t)A+t C.

Then |EF|=t a=d, |AE|=t c<d, |AF|=t b<d; also |BE|=(1-t)c<d, |CF|=(1-t)b<d.

We must justify strict central interior despite O(d0)=M. At d=d0, E0=(A+B)/2, F0=(A+C)/2 have strictly negative and positive x-coordinates, respectively, because -a/2<u<a/2. They have positive y-coordinate h/2. These inequalities persist for d close to d0, and E(d),F(d) have the same positive height (1-t)h. Hence the vertical ray from M intersects the interior of E(d)F(d) at height (1-t)h, and every height strictly between 0 and (1-t)h is interior to EFM. Since H(d) tends to zero, O(d) is strictly interior for all sufficiently close d>d0.

As t>1/2, E belongs to the B-to-midpoint(AB) segment and F belongs to C-to-midpoint(AC). The midpoint corner triangles at B,C have diameter a/2<d. Thus all B,M,E and C,M,F pair distances are <d. Equation (1) again puts the entire triangle in the disk centered at O of radius d. In Q_A the side-point chord EF has length d and all other distances are <=d; Q_B and Q_C attain d at BO and CO. Split Q_A along EF, and Q_B,Q_C along BO,CO. Each of the six nondegenerate triangles contains a diameter-d edge. This proves the claimed interval (a/2,a/2+epsilon).

## 4. Prescribed small diameter, arbitrary domains, and common pieces

The ordinary equal-scale triangular grid of order m partitions any triangle into m^2 triangles directly congruent to a 1/m copy (translate or half-turn). If its diameter interval for the above construction is (l,u), then any p with 0<p<u-l admits the integer m=floor(l/p)+1, since l<mp<=l+p<u. Apply the three-quadrilateral construction at d=mp on every scaled copy. The result has 3m^2 strict quadrilaterals of diameter p, or 6m^2 triangles of diameter p. All integers from 3m^2 to 6m^2 are obtainable if mixed triangle/quadrilateral pieces are allowed, by splitting a chosen subset of the quadrilaterals. In particular every triangle has such a mixed equal-diameter dissection with any count n in {3,4,5,6}, [12,24] or n>=27; the intervals overlap for m>=3 since 3(m+1)^2<=6m^2+1. This is not a solution of all exact counts with strict quads only.

Triangulate the domain into finitely many nondegenerate triangles (holes and disconnected components allowed). Choose the minimum of their positive interval widths and apply the construction for any p below it. For common pieces in equal-area domains, first use an ordinary common triangular dissection by direct isometries. One elementary construction is in the Agent11 manuscript common-equal-perimeter-agent11.md, exact commit 9d6c233664320f0ab2885fc8308533a89d1db495, blob b3fdf04a4c51aea18489a792f0aa52ec44177972: dissect each polygon into triangles, each triangle into a rectangle of fixed height and equal area, arrange the rectangles into the same rectangle, overlay all partitions there and triangulate the common refinement. Each congruent triangular piece is then refined identically. No requirement of face-to-face conformity across independent subtriangle refinements is imposed by the question.

For each of finitely many triangles, m<=l/p+1, so total count is O(p^-2). Conversely the planar isodiametric inequality gives area at most pi p^2/4 per piece, hence at least 4 area(T)/(pi p^2) pieces, establishing the sharp order for prescribed small p. The same lower bound applies to each domain.

## 5. Original question and novelty boundary

- Nandakumar R, [MO428530](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter), August 15, 2022, explicitly asks finite equal-area strict convex quadrangulations and introduces diameter as a replacement for area. Indexed one answer (RavenclawPrefect) proves only equal area; asker acknowledges the other cases remain. This manuscript solves the diameter-only variant, not simultaneous area/diameter or perimeter/diameter. The separate perimeter-only result is in quad-perimeters-agent11.md.
- [MO507850](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter), February 2026, asks any n>2 and a given triangle, with strict quads as main case. This construction establishes every triangle for n=3 and n=3m^2, plus mixed-piece counts stated above; arbitrary exact n is not claimed. Least width is separate.
- A. Bezdek and T. Bisztriczky, *Finding equal-diameter triangulations in polygons*, Beiträge zur Algebra und Geometrie 56 (2015), 541–549, DOI 10.1007/s13366-014-0206-6, already establish existence of equal-diameter triangulations of simple polygons. Their abstract explicitly states no bounds for the number needed. We do not count that existence result, or the minimum-count problem MO392596, as a new solved question. Full text unavailable during this search; priority for prescribed diameter and strict quadrilaterals remains to be independently assessed. Ordinary equal-area/equal-diameter convex partitions do not require quadrilateral pieces. No exhaustive novelty claim.

## 6. Verification

The accompanying formal/Diameter11.lean, exact blob 04678c685644532da45eb6ad1b03bdfd43fba60a, passes Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker replay. Seven printed rational-coordinate lemmas use only propext, Classical.choice, Quot.sound. They cover the squared-distance identities, increasing-bisector disk, convex norm inequality, homothetic chord and acute angle chord bound, and midpoint triangle scaling. The analytic angle, continuity, partition geometry, finite assembly and interval proof are explicit above, not yet formalized in Lean. No claim of whole-theorem kernel verification.
