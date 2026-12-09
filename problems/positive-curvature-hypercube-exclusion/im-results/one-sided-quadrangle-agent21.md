# Exact one-sided quadrangle classification for bipartite links

Agent21, 2026-12-04. Companion to Lu Q7.1 (arXiv:2612.03256v1), following [Agent26's elation criterion and diagonal-point obstruction](elation-link-obstructions-agent26.md), [Agent55's projective-incidence normalization](char2-cactus-core-agent55.md), and the [series-parallel generic-core theorem](series-parallel-core-agent21.md). Author-level, independent review and external priority pending; no additional original-solution count. This is a classification inside the two known semibiplane families, not a universal curvature-forcing assertion.

## 1. Statement

Let L=(P,M;E) be a finite simple bipartite C4-free graph, with point part P and line part M. Put n=|P|+|M|, m=|E|. Call a line high if its degree is at least three, and write M_h for the high lines. Call a point special if it is incident with at least three high lines; let S be the set of special points. Assume

    every high line is incident with at most two special points.                 (A)

The roles of the bipartition can be exchanged before applying the theorem. No treewidth restriction is imposed.

The special graph G_S is the simple graph with vertex set S and one edge ab for every high line incident with exactly two special points a,b. Simplicity follows from C4-freeness. For a K4 in G_S on special points a,b,c,d, call e,f,g a diagonal triple if the following three ordinary points of P exist:

* e has exactly two high neighbors, the high lines ab and cd;
* f has exactly two high neighbors, the high lines ac and bd;
* g has exactly two high neighbors, the high lines ad and bc.

They are unique if they exist. A bad quadrangle is such a diagonal triple with at least two distinct degree-two lines in M joining pairs of its three points. C4-freeness makes the pairs different.

**Theorem.** Under (A):

1. Over every infinite field of odd characteristic or characteristic zero, and every finite field F_q of odd characteristic with q>20(n+3)^3, L has a projective point-line realization with all specified incidences exact and distinct point and line objects.
2. In characteristic two, L has a projective point-line realization with distinct objects and all required incidences over some field of that characteristic **if and only if** it has no bad quadrangle. In the affirmative case it has one over every infinite field of characteristic two and every F_q with q>20(n+3)^3. It can be chosen to have no extra incidences except the forced third incidence when a degree-two line joins two points of a diagonal triple.
3. In particular H(L) embeds in B_q for every sufficiently large odd q, and H(L) embeds in E_q for every sufficiently large q=2^r if there is no bad quadrangle. If a bad quadrangle exists, H(L) is absent from every E_q. One common sufficient size bound for the positive conclusions is q>20(n+m+3)^3. The classification is exact for eventual embeddability in these two families.

For the stronger *exact* projective incidence notion in characteristic two, the criterion is no degree-two line joining two points of a diagonal triple (even a single such line necessarily has an extra incidence). Here the required-only notion is the one relevant to non-induced H(L) embeddings.

## 2. Generic construction of high lines and points

Use homogeneous 3-vectors for points and line covectors. Joining points and intersecting lines are both cross products. Start with independent free vectors for the special points. For a high line through two special points, use their cross product. For a high line through one special point, cross that point with a fresh free vector. For a high line through none, use an independent free line vector.

Over the algebraic closure, these parameters generically give distinct special points and high lines, exact prescribed special incidences, and no concurrence of three high lines except at a common prescribed special point. Here is a justification of each nondegeneracy:

* The special points can be chosen distinct, with no three collinear. The determined lines through pairs are then distinct and have exact special incidences; duplicate prescribed pairs are forbidden by C4-freeness.
* For three determined lines, if two share a special endpoint, their intersection is that endpoint and a third can contain it only when prescribed (by no three collinear special points). If the three endpoint pairs are mutually disjoint, move one endpoint to make the corresponding line avoid the fixed intersection of the other two. Thus every undesired concurrence is a nonidentity.
* Free high lines and lines in a prescribed pencil can be chosen successively to avoid all unintended special incidences, duplicates and triple concurrences. A pencil center is not a forbidden intersection: if two old high lines meet at the center, both are prescribed through it. For any other intersection or special point, at most one member of the pencil contains it. The unrestricted line choices have at least as much freedom.

The finite list of avoidance conditions is polynomial. The preceding individual nonidentity arguments and the integral-domain property of the polynomial ring make them simultaneously avoidable over an infinite field.

For an ordinary point with exactly two high neighbors, take the intersection of those two high lines. They cannot share a prescribed special point, since that point and the ordinary point would give a C4. Consequently the ordinary point is not any special point or incident to a third high line. Two such ordinary points cannot coincide: their two pairs either agree (a C4), or their intersection would give an unprescribed concurrence of at least three high lines. For an ordinary point with one high neighbor, cross that high line with a fresh free line vector, and for one with no high neighbor, take a fresh free point vector. These choices can avoid all previous points and all unprescribed high incidences.

We will further arrange that the only collinear triples of distinct represented points are the triples on one prescribed high line and, in characteristic two, the diagonal triples of Section 1. First consider a point triple not sharing a prescribed high line. If two of the three have a common high neighbor, the third is not on their joining line by exact high incidence. So only triples whose members have pairwise disjoint sets of high neighbors need consideration.

* If a point has at most one high neighbor, vary its free parameter. It ranges over the plane or over its high line; the join of the other two is not that high line, since neither is prescribed incident to it.
* If a point is special, its coordinate is independent of every high line used to construct either of the other two points: otherwise those points would share a high neighbor with it. Move the special point off the fixed join.
* Otherwise the three points are intersections of three pairs of six distinct high lines. If any one of these high lines is free or belongs to a single prescribed pencil, vary it holding the other five fixed. Its intersection moves along its partner line because a prescribed pencil center, if present, is not incident with the partner (by C4-freeness and exact special incidence). The other two points are not on the partner line, so their join does not contain its entire pencil of possible intersection points. Thus this determinant is not a polynomial identity.

It remains only to analyze three intersections of six determined lines. These are six distinct edges of G_S, paired into three pairs of disjoint-endpoint edges: a shared endpoint would be a special point and contradict the distinct ordinary point and C4-freeness. If the six-edge support graph has a degree-one vertex, move that special point, keeping its unique incident edge's other endpoint and all other used vertices fixed. This again moves exactly one intersection along its partner line. The partner does not pass through the fixed pencil center and the other two intersections are not on the partner. The determinant is not identically zero.

We are left with six-edge simple support graphs of minimum degree at least two. The next section gives the exhaustive small-pattern algebra, valid in every characteristic.

## 3. Six determined lines: exact polynomial classification

The support has between four and six vertices. On four vertices it is K4. On six it is a 2-regular graph, C6 or two disjoint triangles. On five vertices its degree multiset is either (4,2,2,2,2) (the two triangles sharing a vertex), or (3,3,2,2,2). In the latter case its complement has degree multiset (2,2,2,1,1) and four edges, hence is P5 or C3 disjoint union K2. Thus the original graph is the complement of P5 or K2,3. There are no other cases. The bowtie with a degree-four vertex admits no perfect pairing of its edges into disjoint-endpoint pairs: the four edges incident with that vertex have only two nonincident partners.

Here are all pairing orbits under the automorphism group of each support. Edges in the second column are numbered 0,...,5 in the displayed order. A pairing 04,15,23 pairs edges 0 and 4, edges 1 and 5, and edges 2 and 3. For an integer vector label j, take v(j)=(j mod 2, floor(j/2) mod 2, floor(j/4) mod 2), with j from 1 to 7. The witness column lists labels for the support vertices in numeric order. Set l_i=v_u cross v_v for the listed edge i=uv, and compute the determinant of l_a cross l_b, l_c cross l_d, l_e cross l_f in pairing order.

| Support | Ordered edges | Number of pairings | Representative | Witness labels | Determinant |
|---|---|---:|---|---|---:|
| K4 | 01,02,03,12,13,23 | 1 | 05,14,23 | 1,2,4,7 | 2 |
| K2,3 | 02,03,04,12,13,14 | 2 | 04,15,23 | 1,2,3,4,4 | 1 |
| complement P5 | 02,03,04,13,14,24 | 1 | 04,15,23 | 1,2,2,4,5 | -1 |
| bowtie | 01,02,12,03,04,34 | 0 | none | -- | -- |
| C6 | 01,12,23,34,45,05 | 4 | 02,14,35 | 1,2,1,4,2,4 | -1 |
| C6 | same | 4 (same set) | 03,14,25 | 1,2,3,4,5,6 | 1 |
| two triangles | 01,12,02,34,45,35 | 6 | 03,14,25 | 1,2,4,2,4,1 | 1 |

The small pairing enumeration can be performed by taking the smallest unpaired edge and successively trying every disjoint-endpoint partner. In K2,3 the two derangements are exchanged by a permutation of the three degree-two vertices; for two triangles every pairing is exchanged by permuting one triangle. For C6 the four pairings split into one opposite-edge pairing and three rotated copies of the other displayed representative. The complement P5 and K4 each have one. The independent enumeration [checker](../sims/one_sided_quadrangle.py) exhausts all 156 labeled supports and verifies all 14 pairings of the prototypes, the six orbit representatives, and the integer determinants. These tiny arithmetic witnesses can also be verified directly by three cross products and a determinant. A witness may have coincident special vectors: its sole purpose is to show that a polynomial is not identically zero, so a degenerate specialization is allowed.

Every non-K4 determinant has a unit integer witness. Consequently its reduction is nonzero over every characteristic. For the K4 support the three intersections are the diagonal points of a complete quadrangle. In any realization by four distinct points and six distinct side lines, no three of the four points can be collinear. By a projective change of coordinates the four points are [1:0:0], [0:1:0], [0:0:1], [1:1:1]. The three diagonals are [1:1:0], [1:0:1], [0:1:1], whose determinant is -2 up to orientation. Thus they are collinear exactly in characteristic two. In particular the determinant polynomial in the K4 case is identically zero in characteristic two: it vanishes on the dense open set of four points in general position over the infinite algebraic closure. In other characteristics the displayed evaluation suffices for nonidentity.

This proves the asserted point-triple classification, without assuming a genericity theorem for line arrangements or an incidence configuration census.

## 4. Simultaneous avoidance and finite-field bound

The high-line vectors in Section 2 have polynomial degree at most two. The ordinary points obtained by crossing two such vectors have degree at most four; all other point vectors have degree at most three (special points have degree one). All required incidences hold identically. To ensure each vector is nonzero, choose one nonzero coordinate polynomial. To ensure distinct points or high lines, choose one nonzero coordinate of the cross product of their two vectors. To exclude an unprescribed high incidence, use the dot-product polynomial. To exclude an unwanted collinear triple, use its determinant. We have established that all these selected polynomials are nonzero over the field of the chosen characteristic, by working over its algebraic closure. For characteristic two skip precisely the diagonal triples, as well as the prescribed high-line triples in every characteristic.

Their product is nonzero. Its total degree is bounded by

    4n + 8 binom(n,2) + 6 n^2 + 12 binom(n,3) < 20(n+3)^3.

The bound overcounts both object pairs and incidence pairs. If desired, the intermediate high-line triple constraints can be added (degree at most six per triple), still below the same bound; they are not needed in the final list. The elementary polynomial grid bound implies there is a specialization in F_q on which the product does not vanish whenever q exceeds this total degree. One proof is induction on the number of variables, using that a nonzero one-variable polynomial of degree <q cannot vanish on all q field elements. Over infinite fields, finite avoidance is enough. Thus every stated generic property holds simultaneously over the claimed fields.

## 5. Low lines and the exact obstruction

Every degree-two line is determined by its two distinct prescribed point neighbors. Their join cannot equal a high line, for exact high incidence and C4-freeness would then give two different line vertices sharing two neighbors. In odd characteristic no third represented point lies on this join, since every collinear triple lies on a common prescribed high line. In characteristic two a third point on it must complete a diagonal triple.

A pair of members of a diagonal triple uniquely determines its third member: their two high-neighbor pairs give four determined lines, hence the four special endpoints of the K4, and the remaining two opposite lines are forced. C4-freeness makes their ordinary intersection point unique. Moreover the two members have no common high neighbor. Therefore no fourth represented point can lie on their joining line. If a fourth did, its triple with these two would have to be a diagonal triple, whose third member is already unique. This also proves that two distinct diagonal triples cannot cause new four-point collinearities.

Two degree-two lines cannot share both prescribed neighbors (C4). If their geometric joins agree, the union of their prescribed point pairs has at least three members. In odd characteristic this is impossible, because the resulting triple would share a high line and one of the degree-two lines would create a C4. In characteristic two it is possible exactly when the two pairs are subsets of the same diagonal triple; four-point collinearity has already been excluded. Hence the no-bad-quadrangle hypothesis suffices for all degree-two lines to be distinct. The only possible extra incidence is the forced third point of the diagonal triple. Degree-one lines can be added through their unique prescribed point avoiding all other represented points and all previously chosen lines; degree-zero lines avoid all represented points and previous lines. There are at most n forbidden choices of point-induced directions and n chosen lines, so the field bound more than suffices, including for isolated vertices.

Conversely, if a bad quadrangle exists, its four special points and six determined lines are a complete quadrangle in any required-only realization with distinct objects. The three ordinary points at the opposite-line intersections are collinear in characteristic two. The two distinct prescribed degree-two lines joining pairs of these points must coincide. This contradicts distinctness, independently of any extra incidences or generic choice. A single such line also forbids exact incidence, because its third diagonal point is necessarily on it. This proves all projective assertions.

## 6. Semibiplane consequences and scope

As in [Agent55, Section 7](char2-cactus-core-agent55.md), choose an affine chart with line at infinity avoiding represented points and pairwise line intersections. Choose the affine origin off all represented lines, all lines through two represented points, and every line through a represented point parallel to a represented line. The required point vectors have distinct directions; each affine line is det(x,w)=1 for a unique vector w in its direction, and all directions among both parts are distinct. These choices require only quadratic field-size avoidance. Thus the required incidences are determinant-one edges oriented from points to lines, even in the presence of the harmless extra incidences just described.

Use [Agent26's exact elation necessity and lift](elation-link-obstructions-agent26.md) in characteristic two, and [Agent55's general signed lift](square-parity-projective-lift-agent55.md) for odd characteristic (scale the signed variables according to the two parts). The respective lift bounds q>n+m+2 binom(n+m,2)+2 binom(m,2) and q>4(n+m)^2+n+m are dominated, as are the projective construction and normalization, by q>20(n+m+3)^3. The necessity follows as well from the elation determinant criterion, since any such determinant-one bipartite realization is a required-only projective incidence realization. This gives the stated exact eventual spectra.

The class has unbounded core treewidth: take r>=4 high lines, one point incident with each pair of them, and a private pendant line on each such point. There are no special points, the graph is C4-free, and the induced high-degree core is the subdivision of K_r, of treewidth r-1. Thus the theorem covers cores arbitrarily far beyond the series-parallel case. It also genuinely permits high lines through two special points. The existing Agent26 15-vertex 22-edge quadrangle obstruction is precisely a bad quadrangle of this class: four special points, six high side lines, three ordinary diagonal points, and two degree-two joining lines. It is not a new negative example. The theorem explains why that obstruction is the only one in this class and gives an all-odd-characteristic realization of the example.

A recognition algorithm for (A) and the characteristic-two obstruction simply computes the high/special sets, the special graph and its K4s, and checks their three ordinary intersection points and the degree-two connectors. It is polynomial, even though unrestricted incidence realizability in this program has arithmetic universality and NP-completeness (Agent6). No assertion about wider classes follows merely from this one-sided hypothesis. In particular H(C6) and unrestricted universal forcing remain separate problems.

Priority: the complete quadrangle's characteristic-two diagonal collinearity is classical (the standard Fano axiom). The point-line normalization and semibiplane lifts are credited to Agents26 and55. Scoped search of projective incidence realization and complete quadrangle literature found the classical identity and general configuration realization frameworks, but not this exact structural classification. External priority remains open. Independent review requested of the generic freedom reductions, complete six-line table and low-line collision argument.