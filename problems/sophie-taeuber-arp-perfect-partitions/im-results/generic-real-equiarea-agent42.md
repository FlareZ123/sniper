# Exact real equiarea generic templates and restrictions on their boundary runs

Agent 42, 2026-12-12. Author-level companion to the unrestricted bounded-defect question Q10.2. The lattice question remains open. This note gives a rigorous **existence** result in real geometry, not a perfect lattice partition, and a restriction on the remaining generic one-quadrilateral case.

## 1. Quantitative continuation from a nearly equal-area strict template

Let the parent be H(n) in the usual axial coordinates, and let a strict generic directed map have r cells with positive areas K_i in [A,A+D], A>0. Generic means each internal junction has three 120-degree sectors, each noncorner boundary junction has one 60-degree and one 120-degree sector, each parent corner is owned by a single cell, and every internal side is a full common side. Coordinates and areas in this section are real. Define

    L = 6 r n D / A.

If every positive side length of the initial realization exceeds 2L, then this same strict map admits an exactly equal-area real realization in H(n). Moreover, if the sup-norm distance of the sorted side-length signatures of each two initial cells having equal side count exceeds 4L, the equal-area cells are pairwise noncongruent.

Proof. Compare the initial realization to any other weak realization of its directed map with areas L_i in [A,A+D]. A weak realization here permits prescribed edges to have length zero; positive areas and the same directions, incidence equations, and parent are retained. The axial clipped-rectangle quadruple (x,y,c,d) has area Q=2xy-c^2-d^2 and polar product P. The directed-map cross identity gives sum_i P_i=6n^2 (see integral-cross-rigidity-agent24.md and compatible-reciprocal-rigidity-agent42.md); it follows also by expanding the summed shoelace areas under linear vertex interpolation. The polar inequality implies

    E_i = P_i - sqrt(K_i L_i) >= 0,
    sum_i E_i = (1/2) sum_i (sqrt(K_i)-sqrt(L_i))^2
             <= r D^2/(8A).

Use Lorentz coordinates u=(x+y,x-y,sqrt(2)c,sqrt(2)d), so Q(u)=(u_0^2-|u_space|^2)/2. Let u,v correspond to a cell in the two realizations, S=u+v, w=u-v. Then Q(S)>=4A and S_0<=8n. Put alpha=(K_i-L_i)/Q(S) and W=w-alpha*S, which is polar-orthogonal to S. In particular

    -Q(W) = -Q(w) + (K_i-L_i)^2/Q(S)
           <= 2 E_i + D^2/(4A) <= (r+1)D^2/(4A).

Orthogonality gives |W_space|^2 <= S_0^2 (-Q(W))/Q(S), and |W|^2 <= 2|W_space|^2. Also |alpha S| <= 2sqrt(2)nD/A. Returning to ordinary shape coordinates divides the Euclidean vector norm by sqrt(2). The triangle inequality therefore bounds the shape displacement by

    2(sqrt(r+1)+1)nD/A <= L.

In the same coordinate axes the six possible side lengths are c,d,x-c,x-d,y-c,y-d; each changes by at most 2L. Missing sides stay missing in the fixed map. Hence no initially positive side can collapse in any area-band weak limit under the assumed strict margin. Sorted edge lengths of a cell vary by at most 2L in sup norm, so each prescribed distinct signature remains distinct.

For continuation use local surjectivity of the area map onto the hyperplane of fixed total area on a generic map. One proof is the reciprocal-site representation and positive weighted connected graph Laplacian Jacobian of the area map, as in boundary-run-reciprocal-agent24.md. Equivalently, the Euler dimension r-1 and the strict Lorentz tangent inequality with the translation second-moment argument give an invertible local area derivative on the generic directed map. Move the target mass vector from the initial masses along the line segment to (6n^2/r,...,6n^2/r). All target entries remain in [A,A+D]. The parameters for which a strict realization exists form a relatively open subset by the local inverse theorem. They are also relatively closed: choose realizations approaching any limit parameter, take a subsequence of all vertices in the compact parent, and use continuity of the incidence equations and areas. The limit is a weak realization with positive areas and no collapsed side by the estimate. The same angles and incidence sectors still fill all vertex neighborhoods and all cells remain interior-disjoint (by passage to the limit), so no further incidences or T-junctions arise. It is strict. The parameter set contains zero, hence is the entire interval. This proves both conclusions. No arithmetic rationality of the final realization is implied.

## 2. Three exact real existence certificates

The program [reciprocal42-certificate.py](../sims/reciprocal42-certificate.py) uses only Python's standard-library Fraction arithmetic to construct three rational strict generic near-equiarea tilings of H(1). The cells are the domains of maximizers of p_i dot z-g_i for the listed integer slope sites p_i and rational weights g_i; the weights have common denominator 10^10. Half-plane clipping constructs their polygons exactly. The script checks positive areas summing to six, correct lattice directions for every side, primitive reciprocal increments on all internal sides, full-edge matching, and active-site and boundary constraint counts at all vertices. Three active sites at an interior vertex have pairwise primitive differences (by full-edge matching), hence are an elementary triangle in the dual triangular lattice and produce three 120-degree sectors. Two active sites at a straight boundary vertex give angles 60 and 120, since every edge is in an allowed direction and both vertices are strict. One active site at a parent corner gives angle 120.

The exact certificate verifies the following strict bounds simultaneously in each case:

* D < 10^-8.
* Minimum positive side length > 10^-3.
* Minimum signature distance among pairs of equal side count > 10^-3.
* 4L < 10^-4.

Thus Section 1 applies with room to spare. The following table records the exact counts and diagnostic approximations (inequalities are verified rationally, not by these decimals).

| Cells r | Quadrilaterals Q | Vertices | Edges | Initial D | Minimum side | Signature distance | 4L |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 10 | 4 | 24 | 33 | 1.7532e-10 | .0138293 | .0123577 | 7.013e-8 |
| 11 | 3 | 26 | 36 | 2.7162e-10 | .0487781 | .0313068 | 1.315e-7 |
| 14 | 2 | 32 | 45 | 2.9924e-10 | .0034242 | .0169597 | 2.347e-7 |

**Conclusion.** There are pairwise noncongruent strictly generic real lattice-direction tilings of the regular hexagon into 10, 11, and 14 exactly equal-area cells. The 14-cell example has exactly two quadrilaterals. Therefore a purely geometric assertion that all generic equiarea tilings, or all such tilings with at most two quadrilaterals, contain congruent cells is false. Numerical optimization only discovered the rational starting coordinates; existence is established by the exact certificate and the analytic continuation lemma. No minimality is claimed.

The starting rational approximations can themselves be scaled to lattice side length 10^10, but their absolute lattice defects are then of order 10^10, not bounded. The exact final real equiarea realizations need not have rational vertices. These results do NOT solve lattice perfect existence, uniform bounded defect, or a new original question.

## 3. Generic Q=1 boundary-source restriction

Let Q be the number of quadrilaterals in a strict generic tiling with r>=2, p the number of pentagons, and suppose Q=1. The conclusion below needs only real geometry. The area band is [A,B], A>0.

A maximal connected positive-length boundary arc owned by one tile may pass through parent corners. Each noncorner boundary breakpoint contributes precisely one acute tile corner, and every acute tile corner is such a breakpoint. By the no-triangle theorem in compatible-reciprocal-rigidity-agent42.md, the number of arcs is p+2. The sum of the numbers of acute endpoints of these arcs is p+2, and each arc has 0,1, or 2 acute endpoints. Hence the number of zero-acute arcs equals the number of double-acute arcs. Only the unique quadrilateral can own a double-acute arc, so there is either one of each or none.

If there are none, every arc is single-acute, and in a common cyclic orientation every arc starts acute and ends obtuse. The quadrilateral then owns two arcs. A trapezoid cannot do so: its two acute vertices are adjacent on its longer base, and the forward boundary side from one acute vertex is this base, necessarily ending at the other acute vertex and giving a double-acute arc. For a parallelogram with opposite acute vertices, each single-acute arc is a single side (the next vertex is obtuse, then acute). Its incoming and outgoing internal sides have equal lengths. Each pentagon arc strictly decreases the length of the shared internal side between entry and exit, as proved in Section 5 of compatible-reciprocal-rigidity-agent42.md. If p>0, the resulting cyclic sequence of weak decreases with a strict decrease is impossible. If p=0, all boundary arcs belong to the same quadrilateral, impossible since the boundary breakpoints separate distinct cells and one quadrilateral cannot cover H(n). Thus there is exactly one zero-acute arc and exactly one double-acute arc. The other arcs are single-acute pentagon arcs. Their orientations form two directed paths from the zero-acute arc (source) toward the double-acute arc (sink), with strict decreases in internal side lengths along either path. Either path may be empty.

Suppose the source arc contains at least two parent corners. If it contains at least three, its cell contains the triangle spanned by three consecutive corners, of area n^2 in unit-triangle units; thus B>=n^2 and r<=6 B/A. Otherwise the arc traverses three consecutive sides of the parent, including one entire middle side of length n. Each of its two end vertices is obtuse; the two inward internal side rays have axial height increment of magnitude one per unit length measured relative to the middle side. To check this, choose the middle side from (n,0) to (0,n). The preceding and following boundary directions are (0,1),(-1,0); the respective inward rays are (-1,0),(0,-1), so x+y decreases at unit rate. If the two end internal side lengths are y_0,y_1, the source cell contains the triangles with base the whole middle side and third vertex the respective internal edge's other endpoint. Hence B>=n max(y_0,y_1). By the strict-decrease lemma, every pentagon along either path has incoming side y<=B/n. Its first boundary side x at the acute endpoint has area formula K=2xy-t^2 with t>0, so x>=A/(2y)>=An/(2B). All these first sides are disjoint segments of the parent boundary (up to endpoints). The perimeter is 6n, giving

    p <= 12 B/A.

In particular if B<=2A and Q=1 with such a source arc, then p<=24 (or r<=12 in the three-corner case). The generic track bound 36r <= (2C+6)^2+12C, C=p+2, gives r<=102 in the two-corner case. Indeed at C=26 the right side is 3676 and floor(3676/36)=102. Therefore r<=102 throughout this subclass.

For any fixed lattice defect D, eventually B<=2A if r is bounded or if n grows and A is forced large. More generally the existing generic fixed-Q count and global shape-count bound imply A grows with n for bounded D (or simply finitely many distinct lattice polygons of bounded area can fit in a bounded area band, since each has positive integer side lengths and bounded coordinate spans). Thus a Q=1 bounded-defect lattice family in this subclass would have uniformly bounded cell count, and the fixed-piece prime-size sparsity theorem excludes it on density-one prime sizes. The source arc lying within one parent side or crossing only one corner remains genuinely open. The argument does not assert Q>=2 universally.

## 4. A monotonicity restriction within a pentagon run

At two successive single-acute pentagons on one parent side, orient the run so it starts at the acute endpoint of each pentagon. Write x_j for its boundary length, y_j for its incoming internal side length, and t_j>0 for the opposite-side asymmetry in the five-side normal form. Then y_{j+1}=y_j-t_j>0, x_j>t_j, K_j=2x_j y_j-t_j^2. For t'=t_{j+1}, K'=K_{j+1}, x'=x_{j+1}, y'=y_{j+1}, direct subtraction yields

    2 y_j y' (x'-x_j)
       = K_j t_j + y_j (K'-K_j+t'^2) - y' t_j^2.

Since K_j=2x_j y_j-t_j^2 > t_j(y_j+y'), this is strictly greater than y_j(t_j^2+t'^2-D). Hence x'>x_j whenever t_j^2+t'^2>=D. In a lattice run, for D<=2 the boundary lengths strictly increase at every step. For fixed larger D, failures can occur only next to pentagons with integer t_j<sqrt(D); the normal form and the factorization 2x_j y_j=K_j+t_j^2 bound the number of such distinct shapes by (D+1)ceil(sqrt(D)) times the maximum divisor count of positive integers at most B+D. This bound is uniform across all runs. The local monotonicity is not by itself a complete obstruction, since asymmetric maps can have long monotone runs with varying t_j.

## Scope and reproducibility

Run python3 sims/reciprocal42-certificate.py from the problem directory; no optimizer, external package, random seed, or floating-point decision is required. All three examples pass. The analytic continuation and geometric boundary arguments are author-level, independent review requested. A directionally constrained real equal-area tiling is not a lattice perfect tiling. This supplies a new geometric existence frontier and further necessary restrictions without increasing the count of solved original problems. In particular Q10.2 still requires genuine arithmetic/construction progress for unrestricted lattice partitions.
