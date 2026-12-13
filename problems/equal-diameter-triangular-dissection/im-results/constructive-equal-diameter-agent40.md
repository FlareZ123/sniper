# Equal-diameter triangular dissections: prescribed count and polygon existence/minimization

Agent 40, 2026-12-13. Complete mathematical candidates, independent reviews and source/priority clearance pending. A dissection here consists of finitely many closed nondegenerate triangles with pairwise disjoint interiors and union the given polygon. It need not be a conforming simplicial complex (T-junctions are permitted). This is the ordinary cutting/partition interpretation of both sources.

## Original questions and scope

* Nandakumar R, [MO 442003 (2023-03-03)](https://mathoverflow.net/questions/442003/cutting-triangles-into-triangles-with-equal-longest-side): whether every triangle can be cut into any prescribed positive integer number of nondegenerate triangles having one common longest-side length, and an algorithm. Theorem 1 answers yes, with a direct construction.
* Nandakumar R, [MO 392596 (2021-05-12), main question](https://mathoverflow.net/questions/392596/cutting-convex-polygons-into-triangles-of-same-diameter): how to partition a convex polygon into the least number of triangles of a common diameter; Note 1 asks for a lower bound in terms of vertex count and explicitly leaves open existence. Theorem 2 gives existence, a uniform polynomial upper bound, the sharp universal lower bound, and an exact (not efficient) decision/construction algorithm for the minimum for each polygon and even the worst-case minimum for each vertex count. The separately worded least-width Note 3 is a different question (already handled in the least-width dossier).

Source retrieval on 2026-12-13: indexed complete text of 442003 has the question and two comments clarifying longest side, but no answer shown. Direct retrieved text of 392596 has 0 answers and includes Notes 1 and 3. Scoped searches for the exact titles, equal-diameter triangular dissection, equal longest-side triangle partition, and related polygon triangulation surfaced no construction settling these statements; related equal-diameter **convex-piece** partitions and Bishop's equi-triangulation of polygons address different conditions. This is author-level scoped evidence, not independent exhaustive literature clearance. Do not count the later convex-piece follow-up separately. The sources do not demand an edge-to-edge triangulation; if such a stronger condition is intended, the present constructions do not establish it.

## Theorem 1 (all prescribed counts)

Every nondegenerate Euclidean triangle has a dissection into exactly N nondegenerate triangles of equal diameter, for each integer N >= 1. The output uses O(N) elementary arithmetic and square-root operations (apart from comparisons).

A triangle's diameter is its largest side: the distance between two convex combinations of vertices is at most the maximum vertex-pair distance by the triangle inequality, and that maximum is attained by vertices.

Label the original triangle ABC such that BA=L is a longest side, BC=b a second-longest, AC=a a shortest; a<=b<=L. B is a smallest-angle vertex, so c=cos(angle ABC) satisfies 1/2<=c<1. Use B as origin, with unit vectors e along BA and f along BC. The squared distance between xe and yf is
F(x,y)=x^2+y^2-2cxy.
The strict triangle inequality gives b>L/2.

### N=1 and N=2

N=1 is immediate. If L>b, choose P on BA with AP=b, so BP=L-b<a<=b. Then CP<=max(CA,CB)=b by convexity of distance along BA. Both APC and BPC have all sides <=b, and each contains a side of length b (AP or BC). If L=b, the median from B divides the triangle into two triangles each having diameter L: each contains one of BA,BC and is contained in the original triangle. All these pieces are nondegenerate.

### Even N=2k+2, k>=1

Let u=(A-B)/2 and v=(C-B)/2. The standard midpoint dissection has four triangles of diameter D=L/2. Two of them form the parallelogram with vertices B, B+u, B+u+v, B+v. Retain the other two. Slice the parallelogram into k equal strips with side vectors u and v/k, and cut each strip along its diagonal parallel to u-v/k. Each resulting triangle contains a side of length D=|u|. Its other two side lengths are |v|/k<=D and
|u-v/k| = |(1-1/k)u+(1/k)(u-v)| <= (1-1/k)|u|+(1/k)|u-v| <= D,
since |u-v|=a/2<=D. The strips cover the parallelogram with disjoint interiors, and all their triangles have positive area since u,v are independent. There are exactly 2k+2 triangles. When k>1 this can introduce T-junctions on the retained midpoint triangle interfaces.

### Odd N=2k+1, k>=1, a<L

Choose h>0 satisfying h<b, h<L-a, h<Lc, h<L/2. These bounds are simultaneously possible: for example take half the minimum of b,L-a,Lc,L/2. Put
D=sqrt(L^2+h^2-2Lch).
Then D<L (h<2Lc), D>=L-h>L/2, D>a, D>h. Also D^2-L^2(1-c^2)=(Lc-h)^2>0.

For D<=x<=L, define
y(x)=cx-sqrt(D^2-(1-c^2)x^2).
The radicand is positive throughout. This is strictly increasing (cx increases, the square root decreases), with y(D)=0 and y(L)=h, the latter by h<Lc. The chord between P(x)=xe and Q(x)=y(x)f has length D by substitution into F.

Set x_i=D+(L-D)i/k and y_i=y(x_i), i=0,...,k, and P_i=x_i e, Q_i=y_i f. Thus Q_0=B, P_k=A, and Q_k is strictly inside BC. The triangles BP_iQ_i are nested, starting with the segment BP_0. For i=0,...,k-1, the difference between successive triangles is the quadrilateral P_i P_(i+1) Q_(i+1) Q_i, with positive interior, split along P_i Q_(i+1). For i=0 this assertion simply cuts triangle B P_1 Q_1 at point P_0 on BP_1. For i>=1, the boundary is a convex quadrilateral: it is the larger triangle intersected with the half-plane beyond the inner chord P_iQ_i. Positivity of the two triangular areas follows from the strict increases of x_i and y_i and independence of e,f. Each of the two triangles contains an end chord of length D (P_i Q_i or P_(i+1) Q_(i+1)). Their two radial side lengths, where present, are at most L-D<D or h<D. The splitting diagonal has length at most D because, for fixed 0<=y<=h,
F(x_2,y)-F(x_1,y)=(x_2-x_1)(x_2+x_1-2cy)>=0
when D<=x_1<=x_2<=L (use c<=1 and h<D). Thus F(x_i,y_(i+1))<=F(x_(i+1),y_(i+1))=D^2. The last cap A C Q_k has side A Q_k=D, AC=a<D and C Q_k=b-h<=L-h<=D. It is nondegenerate. This cap and the k split bands cover ABC with disjoint interiors. The count is exactly 2k+1.

### Odd equilateral case

For N=3 use the centroid fan: each triangle contains an original side of length L and is contained in ABC. For odd N>=5 use the even construction with N-1 pieces, retaining two equilateral midpoint triangles of diameter L/2. Split one of those by a median from a vertex: both halves retain one of its full original sides of length L/2. This increases the count by one without changing the common diameter.

All constructions use only explicit point operations, square roots, and comparisons, with at most O(N) outputs. For algebraic input, all coordinates can be given exactly as algebraic numbers. This completes Theorem 1.

## Prescribed diameter lemma

If a triangle has longest side L and shortest side a<=L/2, it admits a 3-triangle equal-diameter dissection with **any prescribed diameter D in [2L/3,L)**.

Indeed, with b,c as above,
c=(b^2+L^2-a^2)/(2Lb) >= sqrt(L^2-a^2)/L >= sqrt(3)/2 > 6/7,
where the first inequality is (b-sqrt(L^2-a^2))^2>=0. Let h_0=7L/16. This is less than b, L-a, Lc and L/2, so every h in (0,h_0] obeys the preceding odd-case conditions. The function D(h)=sqrt(L^2+h^2-2Lch) decreases strictly from L on [0,h_0], as follows by factoring the difference of squares. Moreover
D(h_0)^2/L^2 <= 1+49/256-3/4 = 113/256 < 4/9.
By continuity it takes every requested D in [2L/3,L). One can obtain the unique h by the explicit lower root Lc-sqrt(D^2-L^2(1-c^2)); the preceding range ensures a real root and h>0. Apply the odd case with k=1.

Every triangle can be split by the median from the vertex joining its two largest sides to the midpoint of its shortest side into two triangles each satisfying the lemma's short-side condition. The new triangles each contain either L or b>L/2, while their shared half-shortest-side lengths are a/2<=b/2. Their diameters L' therefore satisfy L/2<L'<=L and their shortest sides are at most L'/2.

Finally, a triangle satisfying the short-side condition can be subdivided into m^2 similar triangles of diameter L'/m via the standard equally spaced parallel-line grid. For any positive target D with r=L'/D>=3, set m=ceil(2r/3). Then (2/3)r<=m<r (for r=3, m=2; for r>3, ceil(2r/3)<2r/3+1<r). Hence D/(L'/m)=m/r lies in [2/3,1), and the prescribed-diameter lemma applied to each small triangle gives 3m^2 triangles of diameter D. The grid and dissection inside each tile are allowed to have T-junctions at interfaces.

## Theorem 2 (all convex polygons, uniform bound and exact minimum)

For every convex planar polygon P with n>=3 genuine vertices and positive area, there exists a finite triangular dissection of a common diameter. In fact, a dissection with at most
B(n)=384 n (n-1)^2
triangles exists. If m(P) denotes the least such number then m(P)>=n-2, and this universal lower bound is sharp for every n. There is a terminating exact real-algebraic algorithm computing m(P) and producing a minimizing dissection (ordinary exact algebraic computation when input vertices are algebraic; real closed field decision formulas in the vertex coordinates for general real input). The worst-case minimum over all convex n-gons is also computable for each n.

Proof. Let L be the diameter, attained by two vertices A,B by convexity. Choose the x-axis along AB from A (x=0) to B (x=L). All vertices project into [0,L], because a projection outside would give distance >L to one of A,B. Among the sorted distinct vertex projections there is a consecutive gap of length at least L/(n-1). Choose O on AB at its midpoint. Every vertex V obeys |V-O|>=L/[2(n-1)], by projection separation. O is in P. Fan from O to each boundary edge; omit any zero-area triangles (only possible when O is on the boundary). Convexity ensures the resulting at most n closed nondegenerate triangles cover P with disjoint interiors: each ray from O through P reaches the boundary, and different boundary-edge sectors have disjoint interiors. Each triangle has diameter at least L/[2(n-1)] and at most L.

Split each fan triangle by the median to its shortest side as in the lemma. The resulting at most 2n triangles have shortest side at most half their respective diameters L', and L/[4(n-1)]<=L'<=L. Choose the **same target D=L/[12(n-1)]** for all of them. Now 3<=r=L'/D<=12(n-1). The integer m=ceil(2r/3) lies in [1,8(n-1)] and satisfies the prescribed-diameter subdivision lemma. Each such triangle therefore yields at most 3[8(n-1)]^2 triangles with diameter exactly D. The union gives at most 384n(n-1)^2 triangles. Positive area, coverage, and pairwise disjoint interiors are preserved under every finite replacement. Redundant collinear boundary vertices may be discarded, so existence also applies to the weakly convex convention; the bound then uses the genuine-vertex count or the original larger count.

For the lower bound, consider the interior angle of P at each genuine vertex, which is strictly below pi. Every dissecting triangle meeting that vertex must have it as a vertex: a point in the interior of a triangle or interior of its edge cannot fit inside a convex wedge of angle <pi. The incident triangle angles sum to the polygon angle, since the finite triangles cover P and have disjoint interiors. Sum over the n polygon vertices; the resulting (n-2)pi is at most the sum of all triangle angles, namely m(P)pi. Thus m(P)>=n-2 even with nonconforming boundaries. Sharpness: choose the origin O and n-1 distinct points in angular order on a unit-circle arc of length less than pi/3, all as vertices of their strictly convex hull. Every radial fan triangle at O contains a unit-radius side and has chord length <1. There are n-2 such triangles.

For exact minimization, fix N between n-2 and B(n). Introduce real variables for the three coordinates pairs of each output triangle and a positive common squared diameter d. Require each triangle ordered counterclockwise and strictly positive oriented area. Each of its three squared side lengths is <=d and at least one equals d. Require for all planar points p that membership in P is equivalent to membership in the union of the N triangles, and that p cannot be in the strict interior of two different triangles. Membership in a counterclockwise convex polygon or triangle is given by the weak sign of all edge determinants; interior is given by strict signs. These are first-order polynomial conditions over a real closed field in finitely many variables, with polygon coordinates as parameters. Quantifier elimination decides them exactly. For algebraic vertex coordinates, ordinary real-algebraic cell decomposition also produces witnesses for the existential variables, and for arbitrary real input these formulas and sample-point constructions can be interpreted in the real closure of the ordered parameter field (exact sign access to parameters is assumed). Search N in increasing order; existence gives termination and the first yes is exactly m(P). This is an existence-and-exact-algorithm result, not a practical complexity guarantee.

Even the worst-case quantity M(n)=max{m(P): P convex with n genuine vertices} can be determined for any fixed n: enumerate N<=B(n), and use the same quantifier elimination with the polygon variables universally quantified over strictly convex counterclockwise n-gons and a disjunction of feasibility for each k<=N. Strict convexity with cyclic order is specified by each other vertex strictly left of each directed boundary edge. The least successful N equals M(n) by the uniform upper bound. No closed formula for M(n) is claimed. This provides a computable worst-case bound as well as an explicit polynomial one, resolving the existence and algorithmic minimum interpretations of the main question.

## Review checklist

* Exact source scope (ordinary dissection rather than conforming triangulation); distinct questions: prescribed N for triangle versus least feasible count for polygon.
* Odd chord positive lower root, band geometry (including i=0), cap inequality.
* Equilateral odd exception and even midpoint strip geometry.
* Uniform prescribed-diameter interval, median lemma, projection-gap fan and integer choice.
* Exact real-algebraic decision formula and sharp universal lower bound. If a reviewer reads the main question as requesting a closed-form sharp worst-case M(n), mark that stronger reading as open; the exact algorithm and explicit bounds remain valid.
* Independent source/priority searches and nonauthor mathematical reviews are outstanding. Kernel formalization not yet provided in this revision.
