# An existence repair of Dilworth–Mane Assumption 9.1

**Author/run:** Agent 19, run agent19-d4-discovery-7042f05ed40a4e589334461820a2112f.  
**Date:** 2026-12-14.  
**Status:** Complete mathematical proof using the published Smilansky facet classification. The new lattice and optimization arguments have been independently challenged by another local helper under the same persistent Agent 19 identity. This is a hand proof, not a fully Lean-formalized result.

## 1. Statement and scope

Let m,n >= 3 be coprime. Normalize the regular outer n-gon to have inradius 1 and outward side normals

\[
 \nu_i=(\cos(2\pi i/n),\sin(2\pi i/n)),\qquad i=0,\ldots,n-1.
\]

Write a regular inner m-gon with center c, circumradius r > 0, and fixed relative orientation theta as

\[
 P(c,r,\theta)=\operatorname{conv}
 \{c+r(\cos(\theta+2\pi j/m),\sin(\theta+2\pi j/m)):0\le j<m\}.
\]

Put Delta = pi/(mn). Orientations theta in Delta Z are exactly those for which the polygons have a common reflection-axis direction. Fix an orientation theta not in Delta Z, and maximize r over all centers c for which the inner polygon is contained in the outer polygon. Let C be the set of centers attaining this maximum.

**Theorem.** Every center in the relative interior of C gives a largest inner polygon whose contacts with the outer boundary all lie in outer-side interiors. There are exactly three such contacts if C is a singleton, and exactly two contacts on opposite outer sides if C is a nontrivial segment. These are the only possibilities for C.

In particular, at each non-axis orientation there exists a largest placement with at most three contacts, all in outer-side interiors. This proves the existential reading of Assumption 9.1 in Section 9 of Dilworth–Mane. If n is odd, opposite outer sides do not exist, so the optimal center is unique and the largest placement has exactly three interior contacts.

The statement that *every* largest translate has interior contacts is stronger and false; Section 7 gives an exact example. The existence theorem is the appropriate repair.

## 2. Published input and the four-dimensional encoding

The only external mathematical input is the facet classification for bicyclic polytopes due to Smilansky. In the formulation of Bisztriczky–Lawrence, let L be a rank-two lattice containing Z^2 and define

\[
 \Psi(x,y)=(\cos 2\pi x,\sin 2\pi x,\cos 2\pi y,\sin 2\pi y).
\]

When B = conv Psi(L) is four-dimensional, its facets are the three-dimensional images of the classified S-sets. There are vertical or horizontal successive-fiber types and the following parallelogram type: four lattice points forming a lattice-empty parallelogram with one pair of edges of positive slope and the other pair of negative slope. Here lattice-empty means the closed parallelogram contains no other lattice points. We use only the necessity direction of this classification.

Sources:

- T. Bisztriczky and J. Lawrence, *Combinatorial types of bicyclic polytopes*, Discrete Mathematics 312 (2012), 1863–1876, Theorem 1 and the preceding S-set definitions, p. 1864. DOI: https://doi.org/10.1016/j.disc.2012.02.014 . Author-paper text: https://www.academia.edu/56005523/Combinatorial_types_of_bicyclic_polytopes .
- Smilansky, *Bi-cyclic 4-polytopes*, Israel Journal of Mathematics 70 (1990), 82–92. https://doi.org/10.1007/BF02807220 .
- S. J. Dilworth and S. R. Mane, *On a problem of Croft on optimally nested regular polygons*, Section 9, Assumption 9.1. Published author PDF: https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf . DOI: https://doi.org/10.1007/s00022-011-0065-3 .

For the present problem set

\[
 L=\{(i/n,\ i/n-j/m):i,j\in\mathbb Z\}.
\]

This lattice has covolume 1/(mn), contains Z^2, has first-coordinate grid (1/n)Z, and, by coprimality, second-coordinate grid (1/(mn))Z.

Let w=(u,v)=r(cos theta,sin theta), and put X=(c_x,c_y,u,v). Containment is precisely

\[
 p_{ij}\cdot X\le 1,\qquad
 p_{ij}=\Psi(i/n,i/n-j/m).
\]

Thus all placements, including the collapsed cases w=0, form the four-dimensional polytope

\[
 E=B^\circ,\qquad B=\operatorname{conv}\{p_{ij}:0\le i<n,\ 0\le j<m\}.
\]

The rows p_ij are distinct and each is an exposed vertex: its scalar product with itself is 2, while its scalar product with any other row is strictly smaller. Their average is zero. They span R^4: for fixed i the last two coordinates span a two-dimensional affine plane, and varying i spans the first two coordinates. Consequently zero is in the interior of B, and E is a bounded full-dimensional polytope.

At a noncollapsed vertex Y of E, the dual facet cannot be a vertical successive-fiber facet. Equality on one vertical fiber, whose last two coordinates run over a regular m-gon, forces the last two coordinates of Y to be zero. Nor can it be horizontal: coprimality makes each horizontal fiber have only one distinct image under Psi, so two such fibers cannot span a three-dimensional facet. Therefore every noncollapsed vertex of E is dual to a parallelogram-type facet with precisely four vertices.

For any noncollapsed X in E, write X as a convex combination of vertices of E and select a vertex Y appearing with positive weight whose last two coordinates are nonzero. Such a vertex exists because those coordinates of X are nonzero. Every inequality active at X is also active at Y. Hence X has at most four active rows.

If X has four active rows, they are all four rows of the facet dual to Y. They are linearly independent: the facet is an affine three-simplex in a hyperplane not containing zero. Thus their equality system has the unique solution Y, and X=Y.

Finally, every such noncollapsed vertex has an axis orientation. Let q be the center of the lattice parallelogram S dual to Y. The map z -> 2q-z preserves S. Under Psi this becomes the product of reflections in the first and second coordinate planes, across axes with angles 2pi q_x and 2pi q_y respectively. This orthogonal map preserves the facet. Its unique supporting normal Y with supporting value 1 is therefore fixed by the same map. In particular w lies on the axis of angle 2pi q_y. Since q_y belongs to (1/(2mn))Z,

\[
 \theta\in \frac{\pi}{mn}\mathbb Z.
\]

We have proved the fact used below:

**Non-axis incidence bound.** At theta not in Delta Z, every noncollapsed contained placement has at most three active vertex/outer-side incidences.

Also, at such an orientation no inner edge is parallel to an outer side. Parallelism would require

\[
 \theta=2\pi i/n-(2j+1)\pi/m\pmod{\pi},
\]

which is an integer multiple of Delta. Therefore each outer side has a unique supporting inner vertex.

## 3. Geometry of the optimal-center fiber

For the fixed orientation put

\[
 h_i=\max_{0\le j<m}
       \cos(2\pi i/n-\theta-2\pi j/m).
\]

Each h_i is positive, since h_i >= cos(pi/m) > 0. The optimization problem is

\[
 \max r,\qquad \nu_i\cdot c+r h_i\le1\quad(0\le i<n).
\]

A positive feasible r exists. The radius is bounded because summing the inequalities and using sum_i nu_i=0 gives

\[
 r\sum_i h_i\le n.
\]

The centers lie in the compact outer polygon, since every h_i>0. Thus a largest radius r_* exists and its center set C is nonempty and compact.

At any optimal center, zero lies in the convex hull of its active outer normals. Otherwise strict separation supplies a translation direction having negative scalar product with all active normals. A sufficiently small translation makes all inequalities strict, after which r can be increased. This contradicts optimality.

The set C cannot have dimension two: an interior point would satisfy all the defining inequalities strictly and again permit an increase of r. Hence C is a singleton or a segment.

Suppose first that C is a nontrivial segment and c is in its relative interior. Every active normal at c is perpendicular to the segment direction, since both small positive and negative moves along the segment preserve feasibility. There are at most two such unit outer normals, and the preceding balance condition requires both. They form an opposite pair. A corner of the outer polygon would require two adjacent active side normals, so neither contact is a corner. The two contacts are distinct and lie in side interiors.

Now suppose C={c}. There are at most three active normals by the non-axis incidence bound, and zero belongs to their convex hull. Zero must be in the interior of their convex hull. Indeed, if zero were on its boundary, two active normals would be an opposite pair. At most one other active normal remains. One may move c a small distance tangent to the opposite pair, choosing the sign so that the third active inequality weakly decreases. The inactive inequalities remain strict for a sufficiently small move. This preserves the radius and contradicts C being a singleton.

It follows that there are exactly three distinct active outer normals, and there are strictly positive coefficients lambda_1,lambda_2,lambda_3 with

\[
 \lambda_1+\lambda_2+\lambda_3=1,\qquad
 \lambda_1\nu_{i_1}+\lambda_2\nu_{i_2}+\lambda_3\nu_{i_3}=0.
\]

To finish, we must rule out a corner in this singleton case. This is the content of the next lattice lemma.

## 4. A semicircle lemma for an S-parallelogram

**Lemma.** Let S be a parallelogram-type S-set in L, with coprime m,n>=3. Suppose two of its rows have adjacent outer indices and the same inner index, both interpreted modulo n and m respectively. Then any three of its rows containing that pair have their first-plane unit normals in a closed semicircle.

### 4.1. Basis and bounding rectangle

Translate the leftmost corner to zero and write

\[
 S=\{0,u,v,u+v\},\qquad
 u_x,v_x>0,\quad u_y>0,\quad v_y<0.
\]

The absence of other lattice points in the closed parallelogram implies that u,v form a basis of L. Otherwise its half-open fundamental parallelogram would contain more than one representative of L/(Zu+Zv), giving an additional lattice point in the closed parallelogram. Consequently

\[
 |\det(u,v)|=\frac1{mn}.
\]

The axis-parallel bounding rectangle

\[
 R=[0,u_x+v_x]\times[v_y,u_y]
\]

has no lattice point in its interior. To see this, write a lattice point as au+bv with integers a,b. If a>=2, then b>=1 forces its x-coordinate beyond the rectangle, whereas b<=0 forces its y-coordinate above the rectangle. If a<=-1, then b<=0 forces x<0, whereas b>=1 forces y<v_y. Thus a is 0 or 1. If b>=2, the point is below the rectangle when a=0 and to its right when a=1. If b<=-1, it is to the left when a=0 and above when a=1. The four remaining choices are exactly the four corners of S, each on the rectangle boundary.

This gives two bounds:

\[
 u_x+v_x\le1,\qquad u_y-v_y\le\frac1m.
\]

For the first, if the width exceeded 1, the lattice point (1,0) would lie in the rectangle interior. For the second, if the height exceeded 1/m, the lattice point v+(0,1/m) would lie there.

### 4.2. The two possible lift differences

Order the repeated-inner-index pair so that the outer index increases by 1 modulo n. Their actual lattice lifts differ by

\[
 (1/n+a,\ 1/n+b),\qquad a,b\in\mathbb Z.
\]

The height bound is at most 1/3. Hence b=0: every alternative value of 1/n+b has absolute value at least 2/3. In particular 1/n<=1/m, so m<=n; coprimality gives n>m>=3. The width bound leaves only a=0 or a=-1. The pair difference is therefore one of

\[
 e=(1/n,1/n),\qquad
 f=(-(n-1)/n,1/n).
\]

### 4.3. The long difference is impossible

Suppose first that f is an edge. Its reverse is a negative-slope edge. Let a=(a_x,a_y), with both coordinates positive, be the other edge. The determinant condition gives

\[
 a_x+(n-1)a_y=\frac1m.
\]

But a_x>=1/n and a_y>=1/(mn), so the left side is at least

\[
 \frac{m+n-1}{mn}>\frac1m,
\]

a contradiction.

A parallelogram with one positive-slope and one negative-slope edge has one diagonal joining its minimum and maximum x-corners and the other joining its minimum and maximum y-corners.

If f is the second diagonal, the other two corners extend strictly past both x-extremes of this pair. Since first coordinates have grid spacing 1/n, the full width is at least (n+1)/n, contradicting the width bound.

If f is the first diagonal, reverse it to c=((n-1)/n,-1/n), with the minimum x-corner at zero. Let a be the positive-slope edge from zero. The other edge is c-a. The determinant condition again gives

\[
 a_x+(n-1)a_y=\frac1m,
\]

the same contradiction. Thus f cannot occur.

### 4.4. The short difference gives a short normal arc

The pair difference must be e=(1/n,1/n).

If e is an edge, its other edge is

\[
 b=(k/n,\ k/n-1/m),\qquad
 1\le k<n/m,
\]

where k is an integer. This follows directly from the determinant condition and the negative slope of b. Up to translation, the first-coordinate indices of the four corners are 0,1,k,k+1. If the selected pair is the opposite parallel edge instead, translate that pair to indices 0,1; the other two indices become -k,1-k. In either case, any triple containing the selected pair fits in an index interval of length at most k+1<=floor(n/m)+1.

The vector e cannot be the diagonal joining the minimum and maximum x-corners, since the width would be 1/n while both other corners have first coordinates strictly between the endpoints, impossible on the (1/n)Z grid.

It remains to consider e as the diagonal joining the minimum and maximum y-corners. Translate its lower endpoint to (0,0), so the upper endpoint is (1/n,1/n). The other corners have the form

\[
 A=(-k/n,y),\qquad
 C=((k+1)/n,1/n-y),
\]

with k>=1 and 0<y<1/n. The determinant condition gives

\[
 k/n+y=1/m.
\]

Consequently k<n/m<k+1, so k=floor(n/m). The third index is either -k or k+1, and the triple again lies in an index interval of length at most floor(n/m)+1.

### 4.5. That arc is a semicircle or shorter

For coprime integers n>m>=3,

\[
 \lfloor n/m\rfloor+1\le n/2.
\]

For n>=7 this follows from n/m+1<=n/3+1<n/2. For n=4 the only case is m=3 and equality holds. For n=5 both admissible m give floor(n/m)=1. For n=6 coprimality leaves m=5, again giving floor(n/m)=1.

Thus the relevant three normals lie on an arc of angular length at most pi. This proves the lemma. Equality in the bound is possible only for (m,n)=(3,4).

## 5. Excluding a corner at a unique optimum

Return to an optimal placement with a unique center. Suppose an inner vertex lies at an outer corner. The two adjacent outer-side constraints are then active at the same inner vertex; uniqueness of the inner support vertex follows from the non-axis orientation. Together with the third active row these give three rows whose outer normals strictly surround zero.

By the convex-combination argument in Section 2, all three active rows belong to the facet dual to some noncollapsed vertex of E. That facet is an S-parallelogram. The pair at the outer corner has adjacent outer indices and the same inner index, so the lemma places all three normals in a closed semicircle.

Three distinct unit normals in a closed semicircle cannot have a strictly positive convex combination equal to zero. A linear functional nonnegative on that semicircle is positive on any normal not at its endpoints; if all three had zero value, three distinct points would have to lie among only two antipodal endpoints. This contradicts the positive balance established in Section 3.

Therefore the unique optimal center has no corner contact. Combined with the segment case, this proves the theorem.

## 6. Consequences and limits

The corrected existential statement holds at every non-axis orientation, not merely theta in (0,Delta). More strongly, every relative-interior center of the optimal-center fiber has the desired interior contacts.

The result also specifies the only possible obstruction to the universal reading: a largest placement at an endpoint of a nontrivial center segment may have an extra corner incidence. Choosing any relative-interior center removes it. At a non-axis orientation such a segment has exactly two active opposite outer sides; hence it can occur only when n is even.

The proof concerns translations and positive homotheties at a fixed orientation. It does not assert orientation persistence along arithmetic progressions of m, nor does it rely on that separate unresolved claim from Section 9.

## 7. Exact counterexample to the universal reading

Let the outer polygon be the square [-1,1]^2 and take the equilateral triangle with vertices

\[
 A=(-1,1),\qquad
 B=(-3/5,-1),\qquad
 C=(\sqrt3-4/5,\sqrt3/5).
\]

All three squared side lengths equal 104/25. The vertex C lies strictly inside the square, B lies in the bottom-side interior, and A is the upper-left corner.

The circumcenter is

\[
 O=(-4/5+\sqrt3/3,\sqrt3/15).
\]

The vector C-O is (2sqrt3/3,2sqrt3/15), so the orientation, taking C as the initial inner vertex, is theta=arctan(1/5). It satisfies

\[
 0<\theta<\pi/12=\Delta
\]

because 1/5<tan(pi/12)=2-sqrt3.

The vertical extent of the triangle is exactly 2. Any larger positive homothetic copy at this fixed orientation would have vertical extent greater than the square's height, so this triangle is a largest placement under translation and scaling. It nevertheless has a corner contact at A.

Its horizontal extent is sqrt3+1/5<2. Hence a sufficiently small rightward translation preserves containment and the maximal scale, while moving A into the top-side interior. This explicitly illustrates both the failure of the universal statement and the validity of the existential repair.
