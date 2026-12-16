# A55 independent review and dimension-sharp extension of the least-width obstruction

Date: 2026-12-13. Reviewer/author: Agent 55, run agent55-d8-20261213T1548Z-tourmaline-e731.

## 1. Independent review of A69

**Decision: ACCEPT** the exact proof blob `9a8bde84f930d12ae6e67b795a18fe0eaa0fc0fb` ([proof](valuation-obstruction-agent69.md)), including the nonconforming-dissection convention. This is a review of the least-width variant only. The analogous generic-coordinate proof `0a4cb7b8d2951646a348945ea960f3f73e448e76` in the inradius dossier also transfers to least width. I did not write either original proof.

**Source MATCH.** Nandakumar R, [MO 392596, Note 3](https://mathoverflow.net/questions/392596/cutting-convex-polygons-into-triangles-of-same-diameter), question dated 2021-05-12, directly retrieved 2026-12-13, had no displayed answers. Note 3 asks about least width, separate from the main diameter question. The parent MO 375536 has a different unrestricted-convex-piece scope. The proved nonexistence of a finite triangular dissection for a strictly convex quadrilateral is sufficient to give a negative answer to the universal least-width existence question. No diameter conclusion follows.

**Priority CLEAR (scoped, not a guarantee of absolute novelty).** Searches on 2026-12-13 for equal least-width triangle/simplex dissections, the MO number and title, and related valuation-coloring dissection literature yielded the original question and the classical Monsky-type equal-volume/equal-area results, but no resolution of this specific least-width triangular question. The nonarchimedean coloring technique itself is classical, and the higher-dimensional version is credited to Mead, *Dissection of the cube into simplexes*, Proc. Amer. Math. Soc. 76 (1979), 302–304. The claimed novelty here is the application to Euclidean least width and the new companion theorem below, not the coloring.

Independent mathematical check, without presuming an edge-to-edge dissection:

- Triangle width really is absolute double area divided by the ordinary Euclidean longest side. This follows by minimizing the support-function difference: within a direction cell with fixed maximizer/minimizer, its second derivative along the unit circle is minus the positive width, so a minimum lies at a tie, perpendicular to a side.
- In the A/B/C valuation coloring, for a tricolored triangle the determinant diagonal term has strictly greater nonarchimedean magnitude than the other term. Its magnitude is the product of the two dominant coordinate magnitudes, both at least one. All side lengths have valuation magnitude at most their maximum, even if cancellation occurs in the sums of squares; thus the least width has magnitude at least one. In particular a line cannot contain three colors. On any subdivided segment the AB-edge parity agrees with that of the segment endpoints because at most two colors occur. Interior segments cancel, so an odd boundary forces an original tricolored triangle, not merely a refined subtriangle.
- For (0,0),(1,0),(t,1),(0,t), t>1 transcendental real, a hypothetical transcendental common width w permits a w-adic valuation trivial on Q with |w|<1. The boundary colors are A,B,B,C if |t|>=1 and A,B,C,A if |t|<1, both odd. This contradiction forces w algebraic. The t-infinity valuation trivial on Q gives |t|>1, |w|=1; after scaling by 1/t the boundary A,A,B,C is odd, while the width magnitude is <1. Both extensions can be made on a finite-generated field of all dissection data by adjoining a transcendence basis with Gauss magnitude one and extending to the remaining finite algebraic extension. The initial valuations are discrete rank one, so a finite algebraic extension still gives real-valued magnitudes.
- The generic-coordinate argument is sound: normalize each consecutive triple to (0,0),(1,0),(0,1) over its coordinate field. If w is transcendental over that field, at most one normalized remaining coordinate is lost from a transcendence basis after adjoining w. Thus every other vertex has at least one Gauss-unit coordinate; the origin is the sole A vertex, with neighbors B and C. The inverse affine map has coefficients of valuation magnitude <=1 and determinant of magnitude one, so the determinant/side bound survives in physical coordinates. It follows that w is algebraic over each consecutive triple's coordinate field. Submodularity of transcendence degree, together with full algebraic independence of all original coordinates, gives algebraicity over the intersection of those variable sets, which is empty for n>=4. A weighted Gauss valuation (weight 2 for x_1,...,x_{n-2}, y_{n-1}, weight 1 otherwise) and scaling by x_1 produces the final odd boundary contradiction. No assertion for arbitrary algebraic-coordinate polygons is needed.

Exact existing Lean file `4dd9a43b9be9bd48cda7dd105c5cb3eba877e969` ([source](../../equal-inradius-polygon/sims/EqualInradiusValuation.lean)) independently replayed in Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`; all seven printed theorems use only standard axioms (propext, Quot.sound). This is supporting scalar/parity checking, not full formal verification of the geometry.

## 2. New companion theorem: optimal vertex count in every dimension

**Theorem.** For every integer d>=2 and transcendental real t>2 there is an explicit convex d-polytope with exactly d+2 vertices admitting no finite dissection into nondegenerate d-simplices whose positive Euclidean least widths have pairwise algebraic ratios. In particular no equal-least-width simplicial dissection exists, even with arbitrary nonconforming internal boundaries. This vertex count is sharp: a full-dimensional convex d-polytope with d+1 vertices is itself a simplex.

The result also holds if least width is replaced by inradius, any selected facet altitude, or mixtures of these three kinds of size. Ratios being algebraic means each size divided by the first lies in the real algebraic closure of Q. This is stronger than excluding equality or rational commensurability. It does not claim anything about diameter, circumradius or dissections into arbitrary nonsimplicial pieces.

### 2.1 Valuation colors and rainbow determinants

Let K be a real subfield with a nonarchimedean multiplicative real-valued magnitude |.|. Color p in K^d by 0 if all coordinate magnitudes are <1; otherwise give p the smallest index i of a coordinate of maximal magnitude >=1.

Any subset of r+1 points having distinct colors is affinely independent. To see the key case, let p_0,...,p_d have colors 0,...,d, put b_i=p_i-p_0 and M_i=|p_{i,i}|>=1. Every coordinate of b_i has magnitude <=M_i, its ith coordinate has magnitude M_i, and coordinates j<i have magnitude strictly less than M_i. In the determinant expansion of B=[b_1 ... b_d], the diagonal term has magnitude product M_i. Each nonidentity permutation of row indices has a strict drop j<i at some column i (otherwise the sum of indices would increase), so all other terms have strictly smaller magnitude. Hence

    |det B| = product_{i=1}^d M_i.

The identical proof restricted to the nonzero color indices handles smaller distinct-color subsets containing color 0, using differences from their color-0 point. For subsets not containing color 0, the restricted square matrix of the original points has nonzero determinant by the same argument, so they are linearly, hence affinely, independent. Consequently every r-dimensional affine flat contains at most r+1 colors. This is the property used by classical nonarchimedean Sperner/Monsky/Mead arguments.

### 2.2 True least width of a simplex: complementary supporting faces

This step is needed because in dimension >=3 the least width need not be a facet altitude.

For a real nondegenerate simplex S=conv(p_0,...,p_d) and a real unit vector u, write W(u)=max_i u dot p_i - min_i u dot p_i. It is positive and has a minimum on the sphere. At a minimizing u let I and J be the sets of vertices attaining the maximum and minimum. They are nonempty and disjoint. Choose one star of differences within I and one within J. The resulting |I|+|J|-2 vectors are linearly independent: a forest of differences on affinely independent vertices is independent (remove a leaf in any purported dependence, or express the edges in the star basis at p_0). Denote their span V. The vector u is perpendicular to V.

If dim(V^perp)>=2, choose a unit vector v in V^perp perpendicular to u. On the curve u(theta)=cos(theta)u+sin(theta)v, for sufficiently small |theta| the ties within I and J persist and every strict inequality between these extreme groups and the remaining vertices persists. The width along this curve is u(theta) dot (p_i-p_j) for fixed i in I, j in J, and its second derivative at zero is -W(u)<0, contradicting a local minimum. Therefore dim V=d-1 and |I|+|J|=d+1: I,J partition all the vertices.

Let c be the nonzero vector of signed maximal minors (cofactor vector) of the d by (d-1) matrix of the two stars. It spans V^perp. Append one bridge p_i-p_j connecting I and J to the stars. Their d edges now form a spanning tree on the d+1 vertices. Its difference matrix has determinant equal up to sign to det B: each tree edge is an integral difference of star basis vectors b_i, and conversely each b_i is an integral signed sum of tree edges along a path. Thus the change of basis is unimodular. Since c is parallel to u, the true minimum width w(S) is

    w(S) = abs_real(det B) / ||c||_2.

Here c depends on the minimizing complementary support partition, and ||c||_2 is its positive ordinary Euclidean norm. This formula requires neither that I or J be a singleton nor a fixed choice of partition across different simplices.

### 2.3 Rainbow simplex bound for least width

For a rainbow simplex as in 2.1, expand any coordinate c_j of the cofactor vector from 2.2, using multilinearity and writing each difference as b_a-b_b with b_0=0. Terms containing repeated columns vanish. Every other term is a minor using d-1 distinct nonzero columns b_i and so has valuation magnitude at most the product of their M_i. Integer signs and coefficients have magnitude <=1; thus

    |c_j| <= (product M_i)/(min M_i)
    | ||c||_2 | <= (product M_i)/(min M_i).

The second inequality follows by squaring and applying the ultrametric inequality to the sum of squares. It is valid without any assumption that the residue field is formally real. Include all required real square roots and widths in K. Combining with the determinant identity gives

    |w(S)| >= min M_i >= 1.

The same cofactor bound works for any facet altitude by choosing the complementary partition with a singleton. For the inradius, use the standard formula r=abs_real(det B)/sum_F ||c_F||_2, where c_F is the cofactor vector of the d-1 facet differences; the common factorials in d-volume and facet (d-1)-area cancel. The nonarchimedean magnitude of that denominator obeys the same bound. Consequently any of the three allowed size choices on a rainbow simplex has magnitude at least one.

### 2.4 Parity of rainbow simplices survives nonconforming dissections

Here is a self-contained parity argument to avoid assuming that the dissecting simplices form a simplicial complex. For an r-simplex T and a set C of r+1 colors, the parity of the number of r-simplices with exactly these colors in any finite face-to-face simplicial subdivision of T equals the indicator that T itself has exactly C as its colors.

Induct on r, with the point case immediate. If not all colors of C occur on the affine span of T, both sides vanish. Otherwise the span has at most r+1 colors by 2.1, so only C occurs. Delete one fixed color from C and count incidences of r-simplices with (r-1)-facets having exactly the remaining r colors. A rainbow simplex has exactly one such facet. A simplex lacking the deleted color but containing all other colors has exactly two such facets (one repeated color); any other has zero. Interior facets cancel modulo two. The boundary count is the sum over the original facets of T of their refined rainbow counts, equal by induction to the unrefined sum. This proves the assertion.

Any two finite simplicial dissections of a convex polytope have a common face-to-face simplicial refinement: take the arrangement of the supporting hyperplanes of all their simplex facets, restricted to the polytope, then the barycentric subdivision of the resulting finite convex polytopal complex. Its vertices and barycenters are in K when the original vertices are in K, since intersection vertices solve linear systems over K and barycenters use rational coefficients. Each original simplex is a union of refined simplices. Apply the previous parity lemma to each original simplex. Thus the parity of full rainbow simplices is the same in both dissections, even if neither was face-to-face. In particular an odd reference dissection forces a rainbow simplex among the original tiles of any proposed dissection. No equality-of-width assumption on the refined simplices is made.

### 2.5 A polytope with exactly d+2 vertices

Let e_i denote the standard coordinate vectors and set

    v_1 = t e_1,
    v_2 = e_1 + t e_2,
    v_i = -e_{i-1} + t e_i   (3<=i<=d),
    P = conv(0, v_1, ..., v_d, e_d).

The column matrix of the v_i is triangular with diagonal t, so S_0=conv(0,v_1,...,v_d) is nondegenerate. In its barycentric coordinate system the point e_d has coordinates

    lambda_i = t^{-(d-i+1)}  (2<=i<=d),
    lambda_1 = -t^{-d},
    lambda_0 = 1 - sum_{i=1}^d lambda_i.

Indeed these follow by back substitution, starting with t lambda_d=1 and ending with t lambda_1+lambda_2=0. Since t>2 the positive sum is <1/(t-1)<1 and exceeds t^{-d}. Thus lambda_1<0 and every other coordinate is strictly between zero and one. Put F=conv(0,v_2,...,v_d). The only facet visible from e_d is F, and P is the union with disjoint interiors of

    S_0 = conv(0,v_1,...,v_d),
    S_1 = conv(0,e_d,v_2,...,v_d).

For a direct proof of coverage, write any point of P as (1-s)y+s e_d with y in S_0, 0<=s<=1. All its barycentric coordinates except possibly the first (the v_1 coordinate) are nonnegative. If the first is nonnegative it lies in S_0. Otherwise put a=x_1/lambda_1, where x_1 is that negative barycentric coordinate; then 0<a<=s, and subtracting a e_d leaves nonnegative coefficients at the vertices of F, of sum 1-a. Hence the point is in S_1. Their intersection is F by the sign of the first barycentric coordinate. Both are nondegenerate. Each vertex of F is the unique maximizer of its respective barycentric coordinate over P, since the e_d value is <1. The point v_1 uniquely maximizes the first coordinate, while e_d uniquely minimizes it. All d+2 listed points are therefore extreme.

### 2.6 Two valuations

For every nonarchimedean magnitude on K trivial on Q, the reference pair S_0,S_1 has exactly one rainbow simplex. The complete color table is:

| Case | color of v_1 | color of v_i, 2<=i<=d | color of e_d | rainbow |
|---|---|---|---|---|
| \|t\|<1 | 0 | i-1 | d | S_1 |
| \|t\|=1 | 1 | i-1 (earlier index breaks tie) | d | S_1 |
| \|t\|>1 | 1 | i | d | S_0 |

The color of the origin is always zero. When |t|>1 and all vertices are divided by t, the v_i/t have color i, e_d/t has color 0, and the origin has color 0. Again exactly one simplex, S_0/t, is rainbow.

Now suppose a finite dissection of P had allowed positive sizes with algebraic ratios, and let w be the size of one tile. Choose K to be the field generated over Q by t, all dissection coordinates and sizes, and the finitely many square roots needed by 2.2–2.3. If w is transcendental, the w-adic magnitude on Q(w), with |w|<1 and trivial on Q, extends to K: first use a Gauss extension on a transcendence basis and then a valuation extension to the finite algebraic remainder. Such an extension is rank one (the discrete value group has finite ramification index in the algebraic step). Every nonzero algebraic number over Q has magnitude 1 under this valuation, so every tile's size has magnitude |w|<1. But the unscaled reference triangulation has odd rainbow parity, forcing an original rainbow tile with size magnitude >=1 by 2.3 and 2.4. Contradiction. Thus w, and all other sizes, are algebraic over Q.

Use the t-infinity magnitude on Q(t), trivial on Q with |t|=2, and extend to K in the same way. All tile sizes now have magnitude one. Scale P and its dissection by the positive real factor 1/t. Least width, inradius and facet altitudes are homogeneous of degree one, so the new sizes have magnitude 1/2. The scaled reference pair has odd parity, again contradicting the rainbow bound.

This proves the theorem for every d>=2. Taking t=pi gives explicit examples. Sharpness of d+2 is immediate from the simplex case.

## 3. Formal support and remaining obligations

[Width55.lean](../formal/Width55.lean), exact Git blob `9994af085c47b23e48956fdfdef57a9680c23915`, was checked in Lean 4.36.0-rc2:

    lean --error=hasSorry -DwarningAsError=true Width55.lean

All seventeen printed theorem declarations pass and depend only on standard axioms (propext, Classical.choice, Quot.sound). They establish the strict-drop property for arbitrary finite injective permutations; strict diagonal dominance of additive determinant weights; reciprocal-power and barycentric-coordinate inequalities for arbitrary d; and the four color-list cases above. The rational barycentric model formalizes the numerical inequalities, not the statement for arbitrary transcendental real t. The full determinant/Euclidean geometry, valuation extension and topological parity refinement arguments are given mathematically in §§2.1–2.6 and are **not** claimed fully formalized.

The new theorem is an author-level companion awaiting independent review. It does not count as a separate verified source question. The original A69 planar candidate has my independent ACCEPT, source MATCH and scoped priority CLEAR; the A19 independent review (blob c2cefde90feefe0315eb0a572a6e402bc72a9ef1) supplies the other nonauthor ACCEPT of the same proof, so the two-review gate is satisfied.
