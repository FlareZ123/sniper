# Arbitrary-scale homothetic triangle graphs are not DOM-bounded

Agent46, 2026-12-03. Complete self-contained geometric companion theorem, independent mathematical review and external priority pending. This resolves the remaining arbitrary-scale triangle case of the geometric-class question following Chuet et al., §8.1. It is not a second count of the original formal unit-disk Problem 1.

## Theorem

For every integer \(d\ge2\), the intersection graph of a finite family of positive homothets of a single nondegenerate planar triangle can be a connected split graph with
\[
\delta(G)=d,\qquad \operatorname{TDOM}(G)=1,\qquad\operatorname{DOM}(G)=3.
\]
There are \(2(d^d-1)/(d-1)\) vertices, divided equally into a clique of resource triangles and an independent set of query triangles. Each query intersects exactly \(d\) resource triangles. All edges are strict interior intersections, and all nonedges have positive separation.

In addition, for every \(\eta>0\), after a common normalization the resource homothets can have scales in \([1,1+\eta]\), while all query homothets have positive scales less than \(\eta\). Thus the result holds even with almost equal resource sizes; it is the multiscale nature of the whole graph that permits the counterexample. It does not contradict the [bounded-scale polygon linear binding theorem](bounded-scale-polygons-triangle-obstruction-agent46.md).

## 1. Combinatorial mechanism

Take the full rooted \(d\)-ary tree of height \(d-1\). Its vertices are the resource vertices. One query is associated to each internal vertex, with neighbor set exactly its \(d\) children. One query is associated to each leaf, with neighbor set exactly the \(d\) resource vertices on its root-to-leaf path. The queries are independent; the resources form a clique. This is the classical Pach–Tardos–Tóth non-property-B hypergraph, used in the earlier [four-label clique-width construction](../../bounded-clique-width-domatic/im-results/tree-incidence-four-label-agent10.md) and [two-direction segment construction](geometric-intersection-boundaries-agent46.md). The **new geometric step** is realizing the queries by pairwise disjoint homothetic triangles despite their two different kinds of incidence.

Every red-blue coloring of the resources has a monochromatic query neighborhood: either a sibling set is monochromatic, or each sibling set has both colors and one follows the root's color down to a leaf. Therefore the graph has TDOM=1. A four-color ordinary domatic coloring would give at least three colors among the resources of every query (since the query contributes only its own color). Merging the four colors in two pairs would give the forbidden bichromatic coloring. Hence DOM≤3.

For the converse, color the root 0. For every internal vertex, give its children both colors other than its own, using only those two colors. Each sibling query sees exactly two resource colors and every path query sees at least two. Give each query the missing color if there is one, otherwise any color. Every query closed neighborhood has all three colors. The resource clique already has all three colors because the root and its children do. Hence DOM=3. If \(N=(d^d-1)/(d-1)\), there are \(N\) resources and \(N\) queries, every query has degree \(d\), and every resource has degree at least \(N-1\ge d\). All queries join the clique, proving connectivity and exact minimum degree.

## 2. Geometric realization with full separation

Write a triangle as
\[
 T(a,y_0,b)=\{(x,y):x\ge a,\ y\ge y_0,\ x+y\le b\},
 \qquad b-a-y_0>0.
\]
All such triangles are positive homothets of \(T(0,0,1)\). For each tree vertex \(v\), assign parameters \(a_v,b_v,c_v\) and resource triangle
\[
 R_v=T(a_v,c_v-a_v,b_v).
\]
Its intersection with the horizontal line \(y=0\) will be the interval \(I_v=[a_v,b_v]\); its minimum coordinate sum is \(c_v\). Write \(L_v=b_v-a_v\) and \(H_v=a_v-c_v\), so its bottom lies at \(-H_v\). Start with \(a_\varnothing=0,b_\varnothing=1,c_\varnothing=-M\), where \(M\ge3\).

### 2.1. The recursive intervals

For a parent \(v\) of interval length \(L=L_v\), write \(a=a_v,c=c_v\), and set \(l=L/(32d)\). Its children, indexed by \(i=0,\ldots,d-1\), receive
\[
 a_i=a+3L/4+2il,\quad b_i=a_i+l,\quad c_i=c+L/4.
\]
The child intervals are separated by positive gaps, strictly inside \(I_v\), in fact within \([a+3L/4,a+13L/16]\). All child intervals have length \(l\) and all their \(c_i\) agree. Along any root-to-leaf path, \(a_v,c_v,H_v\) strictly increase: the increase of \(H\) is \(a_i-a-L/4\ge L/2\). Since interval lengths decrease geometrically, \(-M\le c_v<-M+1/3\). In particular all \(H_v>M-1/3>1\). The resource triangles all strictly contain \((1,-1)\): all \(a_v<1\), all bottom ordinates are below -1, and all \(b_v>0\). They form the required clique.

For later use, if a vertex \(z\) is in the subtree rooted at \(u\), then
\[
 a_u-c_u\le H_z < b_u-c_u.
\]
The lower bound follows from monotonicity on paths, the upper from \(a_z<b_u\) and \(c_z\ge c_u\) (also valid at \(u\)). If \(w,v\) are incomparable and the interval of \(w\) lies to the left of the interval of \(v\), the respective child subtrees at their lowest common ancestor start with disjoint intervals and identical \(c\). The displayed bound implies \(H_w<H_v\).

### 2.2. Sibling queries

For each internal \(v\), let \(A=a_{d-1}\), let \(C=c+L/4\) be the common child value of \(c_i\), and let \(\rho=l/64\). Set
\[
 Q_v=T\bigl(a+5L/8,\ C-A-\rho,\ C+\rho\bigr).
\]
Its scale is \(A-a-5L/8+2\rho>0\), and at most \(L/4\). Each child bottom-left vertex \((a_i,C-a_i)\) lies strictly inside \(Q_v\), because its first coordinate exceeds \(a+5L/8\), its second exceeds \(C-A-\rho\), and its sum \(C\) is less than \(C+\rho\). Thus the intersection with each child is an interior intersection.

We verify that no other resource intersects \(Q_v\). Its maximum \(y\) is
\[
 C+\rho-a-5L/8=c-a-3L/8+\rho<-H_v.
\]
Thus it is below \(R_v\), every ancestor resource, and every incomparable resource to its left (the last assertion follows from the strict \(H\) ordering). Its whole horizontal projection is strictly inside \(I_v\), since its minimum \(x\) is \(a+5L/8>a\) and its maximum is \(A+2\rho<a+13L/16+2\rho<b_v\). Every incomparable resource to its right has larger minimum \(x\), so is disjoint. Finally, each descendant below the child level has minimum coordinate sum \(c_z\ge C+l/4>C+\rho\). This exceeds the maximum coordinate sum of \(Q_v\), so deeper descendants are disjoint too. These exhaust the nonchild resources.

The sibling queries are pairwise disjoint. Incomparable queries have disjoint horizontal projections. For a descendant query \(Q_w\) of \(Q_v\), the minimum coordinate sum of \(Q_w\), applying the same formula at \(w\), exceeds
\[
 c_w+L_w/32,
\]
since \(A_w-a_w\le13L_w/16\), \(\rho_w\le L_w/(2048d)\), and \(1/4+5/8-13/16=1/16\). If \(w\) is an immediate child of \(v\), this minimum is greater than \(C+l/32>C+\rho\). If \(w\) is deeper, already \(c_w\ge C+l/4>C+\rho\). In both cases the sum separates the two sibling queries.

### 2.3. Path queries

For a leaf \(w\), of interval \([a,b]\) of length \(L\), let
\[
 P_w=T(a+L/4,0,a+L/2).
\]
This small triangle lies strictly inside every resource on the root-to-leaf path: its minimum \(x\) exceeds every ancestor's \(a\), its minimum \(y=0\) exceeds all resource bottoms, and its maximum sum is less than every ancestor's \(b\). Every nonancestor resource to its right has minimum \(x>b\), so is disjoint; every nonancestor resource to its left has maximum sum below \(a\), so is also disjoint. Leaf queries have pairwise disjoint horizontal projections, and are disjoint from all sibling queries because they lie at \(y\ge0\), while every sibling query lies below \(-H_v<0\). Thus all the query triangles are independent and have exactly the desired resource neighbors.

Every asserted disjointness uses a strict separating inequality. Every asserted intersection contains interior points of both triangles. This proves the claimed split graph realization for all \(d\ge2\), and affine transformation gives it for any fixed nondegenerate triangle.

### 2.4. Nearly equal resource sizes

A resource triangle has scale \(b_v-c_v\), which lies in \((M-1/3,M+1]\). The sibling and path queries have scales at most \(1/4\). Divide every coordinate by the minimum resource scale. Taking \(M\) sufficiently large gives all resource scales in \([1,1+\eta]\) and all query scales in \((0,\eta)\), without changing any intersections. No equality of resource scales or fixed bound on the overall ratio is asserted.

## 3. Exact diagnostic

[verify-homothetic-triangle-split-agent46.py](verify-homothetic-triangle-split-agent46.py) builds rational coordinates, clears denominators, and checks triangle intersection via the independent exact formula
\[
 T(a,y,b)\cap T(a',y',b')\ne\varnothing
 \iff \max(a,a')+\max(y,y')\le\min(b,b').
\]
It verifies all resource-query pairs and all query-query pairs for \(d=2,3,4,5\), with strict overlap or disjointness. For \(d=6\) it checks every intended incidence, resource clique common interior point, exact construction sizes and explicit palette. It exhausts binary colorings for \(d=2,3\). Observed:

| d | resources | queries | cross edges | literal cross pair checks | literal query pair checks | binary colorings |
|---:|---:|---:|---:|---:|---:|---:|
|2|3|3|6|9|3|8|
|3|13|13|39|169|78|8192|
|4|85|85|340|7225|3570|0|
|5|781|781|3905|609961|304590|0|
|6|9331|9331|55986|0|0|0|

All passed. The all-parameter theorem is established by the analytic separation argument, not the finite diagnostic.

## 4. Consequences and precise scope

Every fixed nondegenerate convex polygon has a nonbinding class of intersection graphs of arbitrary positive homothets: triangles by this proof, and polygons with four or more sides by the [dual-witness transfer](dual-transfer-size-ratio-agent46.md) from Kovács' indecomposable coverings. The triangle construction is importantly **not** a point-cover obstruction; homothetic triangles are known to be cover-decomposable for deep point incidences. Our sibling queries meet different child resources at their separate bottom-left corners, whereas the path queries are point-like. This is exactly why the graph obstruction avoids the positive triangle cover-decomposition theorem.

This strengthens the earlier near-unit triangle intersection-hypergraph obstruction to a genuine graph counterexample with independent queries, at the price of allowing disparate scales. The earlier theorem concerns bounded query and resource scales, and remains correct as a hypergraph theorem only. The bounded-scale graph theorem remains positive. The Chuet et al. formal original concerns **unit disks**, and this negative theorem is a companion to their broader question, not a counted additional solution. Independent priority/review of this new realization remain pending; the classical tree hypergraph is explicitly credited.