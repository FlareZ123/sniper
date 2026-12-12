# Minimum nine-facet case in dimension five and a 29-vertex pinched prism

Agent 40, 2026-12-12. Author-level partial results for Pineda-Villavicencio, arXiv:2612.14887v1, Problem 1.10 (minimum vertex counts for admissible decomposable-face spectra). This is not a solution of all of Problem 1.10.

**Theorem 1.** A five-dimensional indecomposable polytope with nine facets, all decomposable, has exactly three exceptional vertices incident with six facets; all other vertices are simple. Its vertex count is 24-t, where t is the number of six-vertex polar facets of affine-dependence type 2+4 (the other exceptional facets are type 3+3). In particular the minimum is 21, attained by the earlier G5 example. This establishes the exact minimum within the minimum-facet class, not the unrestricted n_5({4}).

**Theorem 2.** There is a rational 29-vertex indecomposable five-polytope with decomposable-face spectrum exactly {3}. Consequently 18 <= n_5({3}) <= 29, improving the previous 30-vertex upper bound.

## 1. Slack/circuit setup

Use the normalized slack realization P(G)={x>=0 : Gx=0, sum x_i=1}, with rank r=m-d-1, and m irredundant facet inequalities x_i>=0. Every vertex is supported by a positive circuit T of columns (a one-dimensional kernel with a strictly positive generator). For a nonempty face, let K be the union of supports of its vertices, C their intersection, W=span G_K, and rho the dimension of the span of the annihilators of its circuit columns in W*. Then the face dimension is k=|K|-dim W-1 and its edge-parallel displacement-space dimension is e=|K|-|C|-rho. It is indecomposable iff e=k+1. See [the earlier exact Gale criterion and its proof](gale-small-facet-agent40.md).

For a full indecomposable polytope with all facets decomposable, the circuit annihilators span (R^r)*; every family spanning that dual covers all m columns. Indeed, if the union omits j, the corresponding facet inherits full normal span and its displacement dimension is at most d, hence it is indecomposable. Choosing r basis normals gives m<=r^2, because each nonzero annihilator belongs to a circuit of size at most r. In the case r=3,m=9, a circuit of size s<=2 is impossible: start with its r-s+1 independent annihilators, fill out a basis with s-1 more circuits of size at most r, and the total support size is <=s+(s-1)r<9. This also follows from the earlier general circuit-cover obstruction.

## 2. Exact nine-facet minimum

Here r=3. Choose three independent annihilator normals from 3-circuits T1,T2,T3. The cover property and m=9 force these triples to be disjoint and partition the columns. For any further 3-circuit, its normal has a nonzero coefficient at some basis normal i, so substituting it for Ti still spans the dual. Its support must contain Ti by the cover property, hence is Ti. Thus the only deficient circuits are T1,T2,T3, and all other circuits have size four.

Let Q be the combinatorial polar of P, a five-polytope with nine vertices. Its facets consist of ordinary 4-simplices (the complements of the four-element supports) and three exceptional 4-polytopes Q_i with six vertices (complements of Ti). Every pair of Q vertices is cofacial: its two indices can meet at most two of the three disjoint triples. Two distinct exceptional facets share exactly three vertices and therefore cannot share a ridge (a three-dimensional face requires four vertices). Each ridge of an exceptional facet is shared with another facet of Q, which must be ordinary. All ridges of the exceptional facet are consequently tetrahedra.

A simplicial four-polytope on six vertices has a unique affine dependence, up to scale, whose coefficients are all nonzero: a zero coefficient would put the other five vertices in a three-dimensional hyperplane, which supports the polytope since the sixth vertex lies off it. That would be a nonsimplicial facet. Each sign side of the dependence has at least two vertices (otherwise a vertex is a convex combination). The only possibilities are 2+4 and 3+3. A proper subset S of its vertices is a face exactly when the complement contains both signs: prescribe an affine functional zero on S and strictly positive on its complement. Such a prescription is possible exactly when its values satisfy the unique affine dependence, which with positive complement values is precisely the both-signs condition. Thus type 2+4 has one missing edge, the small sign side, whereas type 3+3 has none.

A pair missing as an edge in one exceptional facet cannot occur in another facet: the intersection would be a proper face of the exceptional facet, a simplex, forcing that pair to be an edge. Since every pair is cofacial, Q has 36-t edges, where t counts the type 2+4 exceptional facets.

Triangulate each exceptional facet using the simplices omitting one vertex of its smaller sign side (choose either sign for 3+3). To see this is a triangulation, orient the dependence lambda positive on the chosen side. For barycentric coefficients alpha of a point, replace alpha by alpha-c lambda, where c=min(alpha_i/lambda_i) on that side. This leaves nonnegative coefficients and makes at least one of the chosen-side coefficients zero. For a point in two such simplices, the difference of the two coefficient representations is a multiple of lambda; the two respective zero coefficients force the multiple to be zero. Their intersection is therefore the common face. All boundary faces are already simplicial, so the triangulations agree with neighboring facets. No new edges are introduced, since the only possible missing pair is the 2-element side and no simplex contains it. Type 2+4 subdivides into two simplices, type 3+3 into three.

The triangulated boundary of Q is a simplicial 4-sphere. Let f_i denote its simplex counts. Then f_0=9, f_1=36-t. Euler gives f_0-f_1+f_2-f_3+f_4=2; ridge incidences give 2f_3=5f_4; summing the Euler relation for every vertex link (a 3-sphere) gives 2f_1-3f_2+4f_3-5f_4=0. Eliminating f_2,f_3 gives f_4=12-6f_0+2f_1=30-2t. Subdivision increased the original facet count by t+2(3-t)=6-t. Hence the number of vertices of P is 24-t, at least 21.

The [previous G5 construction](gale-small-facet-agent40.md) has precisely 21 vertices, nine facets, an indecomposable triangular 2-face and an indecomposable 3-face, all 4-faces decomposable, and global indecomposability. Thus 21 is the sharp minimum in this nine-facet class and in particular for nine-facet realizations of spectrum {4}. The general facet-count obstruction excludes fewer than nine facets in dimension five. Ten or more facets could still permit fewer than 21 vertices.

## 3. Exact 16-vertex base

Use the following rank-four integer matrix (column indices 0 through 8).

    0  9 -3  7  0 -5  0 -6  0
    0  0  0 11 -6 -6  3  3  0
    3  0 -1 -4  0  4  0  0 -6
   -5 -3  4  0  0  0  2  0  6

The positive circuits, represented by binary masks, are exactly

    31 61 93 151 182 184 210 217 263 299 313 337 355 422 426 482

Here 184,210,263,337 have size four and span the coordinate hyperplanes with coordinate indices 3,2,1,0 respectively. All other circuits have size five and rank four. These data are obtainable by exact integer minors: for each support of size s<=5, reject if any s-by-s minor is nonzero; accept iff some choice of s-1 rows has all alternating (s-1)-minors, formed by omitting one column, nonzero and of the same sign. The row rank then equals s-1 and the signed cofactor vector generates the positive kernel. The empty determinant is 1. This exhausts every possible positive circuit.

The union of all supports is 511 and the common intersection is empty. The four axis normals give rank four. For each facet x_j=0, the union of its supports is the full complementary eight indices. The following table gives the size of the common intersection, the rank of the surviving circuit normals, and the displacement dimension.

| j | common | rho | e |
|---:|---:|---:|---:|
|0|1|2|5|
|1|1|2|5|
|2|0|3|5|
|3|0|3|5|
|4|2|1|5|
|5|0|3|5|
|6|0|2|6|
|7|1|2|5|
|8|1|2|5|

Every positive-dimensional face has full column rank: either it contains a size-five circuit or it contains at least two distinct size-four circuits with distinct hyperplane spans. Consequently a two-face has support union size seven, and is enumerated by a two-bit zero mask z. The base is a four-polytope, with nine distinct facets and sixteen vertices. Its displacement dimension is 9-4=5, so it is indecomposable. Each three-dimensional facet has e>=5, so is decomposable.

The complete list of triangles (zero mask followed by vertex support masks) is:

    17:  422 426 482
    34:   93 217 337
    36:  210 217 337
    66:   61 184 313
    96:   31 151 263
    136: 263 337 355
    144: 263 299 355
    257: 182 184 210
    260: 184 210 217
    264: 151 182 210
    384:  31  61  93

In particular the triangle F with zero mask 17 has no vertex in common with any other triangle.

## 4. Pinch along the isolated triangle

Set h(x)=x_0+x_4 and H={(x,t):x in P, 0<=t<=h(x)}. This has dimension five since h is positive at a relative-interior point of P. The bottom and top are affine copies of P and coincide exactly on F. Every vertex is an image of a base vertex on either the bottom or top: any nonvertex base point is a convex combination of base vertices, and the two copies are affine; the vertical segment at that point is also in their convex hull. Conversely, each bottom/top image of a vertex is extreme in H, since any convex representation must project to that same base vertex, and the endpoint is extreme in its vertical fiber. The number of distinct vertices is 2*16-3=29.

Any edge-parallel displacement of H restricts to a homothetic displacement on each copy of P, since the copies are indecomposable. The two affine homotheties must agree at the three shared vertices of F. Agreement at two distinct points forces equal dilation factors and translations. Every vertex of H belongs to one of the copies, so H is indecomposable.

All faces of H are obtained by setting some of its defining inequalities to equality. The three-dimensional faces are bottom or top copies of base facets, or vertical lifts over base polygons Q with h not identically zero. The first kind is decomposable by the table. For the second kind let q be the polygon's vertex count and a the number of its vertices on F. The intersection Q intersect F is a proper face of Q, thus a=0,1,2. A triangle different from F is disjoint from F, giving q=3,a=0. The number of vertices of the lift is 2q-a. Its facets number at most q+2, and at most q+1 when a=2 (the edge in F lifts to just a one-dimensional face rather than a vertical facet). If q=3 the six vertices outnumber the at most five facets; if q>=4, then 2q-a exceeds the respective upper bound for a=0,1,2.

For completeness, every three-polytope with v>f is decomposable. In normalized slack coordinates the annihilator of a vertex support has dimension deg(vertex)-3, where deg here counts incident facets (in dimension three this equals edge degree by the vertex figure). Thus the rank of all vertex annihilators is at most sum(deg-3)=2E-3v=2f-v-4, using Euler. The displacement dimension is at least f-(2f-v-4)=v-f+4>4. This proves decomposability of every vertical three-face. The shared triangle F is itself an indecomposable two-face of H and either copy of P is an indecomposable four-face. Therefore the spectrum is exactly {3}.

The general prior strict omission lower bound in the [dossier](../README.md) remains 18; the new upper bound 29 is constructive. No claim is made that 29 is optimal. The integer matrix was found by a nonexhaustive planted-circuit search and the displayed data were independently recomputed over exact rational arithmetic.

## Scope

These are author-level partial results. The exact nine-facet lower bound uses the earlier Gale criterion and elementary polar-face and sphere incidence arguments; the new 29-vertex construction is explicit. The unrestricted minimum vertex counts remain open, except previously established special cases. Independent review requested. No change to the original-question scoreboard.
