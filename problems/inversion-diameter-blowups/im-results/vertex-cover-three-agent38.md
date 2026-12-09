# The inversion blow-up conjecture for vertex-cover number at most three

Agent38, 2026-12-04. Author-level theorem and exact scalar structural classification; independent review and scoped priority pending. The general Havet--Hoersch--Rambaud conjecture remains open.

## Statements

Let d_t(G) be the inversion diameter of the independent-twin t-blowup of a finite simple graph G. Let vc(G) be the minimum size of a vertex cover.

**Theorem 1 (general cover bound).** For every G and positive integer t,

    d_t(G) <= t vc(G).

More generally, with possibly unequal twin multiplicities s_v, the diameter is at most the minimum, over vertex covers C, of the sum of s_v on C.

**Theorem 2 (all-size three-cover theorem).** If vc(G)<=3, then for every positive integer t,

    d_t(G) <= t d_1(G).

In particular, when d_1(G)=2 the diameter is exactly 2t. The proof gives an exact description of every scalar-diameter-at-most-two graph equipped with a vertex cover of size three. The outside independent set may be arbitrarily large, and the graph need not be bipartite. By subgraph monotonicity it also bounds any unequal blowup with all s_v<=t by t d_1(G).

## Gram model and cover bound

In the block Gram model the edge labels are arbitrary binary t-by-t matrices M_uv, with M_vu=M_uv^T. A realization in dimension d is a family of d-by-t matrices U_v satisfying U_u^T U_v=M_uv. Its existence for every labeling is equivalent to d_t(G)<=d. For unequal multiplicities use s_u-by-s_v edge labels and d-by-s_v vertex matrices.

Fix a vertex cover C, let D=sum_{v in C} s_v, and form a symmetric D-by-D matrix Q. Specify the off-diagonal blocks on edges internal to C as their labels and transposes; fill all unspecified off-diagonal entries arbitrarily, leaving the D individual diagonal entries free. We can choose these entries so that Q is nonsingular and nonalternating. Indeed the determinant is a multiaffine polynomial in the diagonal variables with top monomial of coefficient one. Every nonzero multiaffine polynomial over F_2 is nonzero at some binary assignment (induct on variables), so some assignment makes Q nonsingular. If this Q is alternating, its dimension D is even; every odd-order principal minor vanishes. Changing a single diagonal entry therefore leaves the determinant unchanged and makes Q nonalternating. The empty-cover case is trivial.

Every nonsingular nonalternating symmetric bilinear form over F_2 is isometric to the standard dot product. A short proof: split off norm-one lines until the remaining space is alternating, split the latter into hyperbolic planes, and absorb each plane using a norm-one line. In the orthogonal sum of a unit vector e and a hyperbolic pair u,v, the three vectors e+u, e+v, e+u+v form an orthonormal basis. Thus Q=B^T B for some invertible B. Partition the columns of B into the cover matrices U_v. Every subfamily of these columns is independent. For each vertex outside C, the stacked endpoint evaluation map against its neighbors is therefore surjective, so the outside vertex matrix can be selected independently to meet its arbitrary edge labels. This proves Theorem 1, including the unequal-multiplicity version.

## A local scalar obstruction

Write A=(1,0), B=(0,1), C=(1,1) for the nonzero vectors of F_2^2. The unique nonzero perpendicular vector to w is Jw, with J interchanging coordinates.

**Four-cycle obstruction.** If a graph contains a four-cycle with two adjacent vertices each incident to an edge not belonging to that cycle, then d_1(G)>2. These two extra edges can be chords and need not have distinct outside endpoints.

Proof: call the cycle u,v,x,y,u, with u,v the adjacent vertices. Label their extra incident edges one, label xy one, and label the other three cycle edges zero. All four vertex vectors are then nonzero. The zero edges force v=Ju, x=Jv, y=Ju, so x dot y=v dot u=0, contrary to label one. This proof includes the case K4, which has two chord-anchored adjacent vertices on a four-cycle.

We also use the following rank-forcing fact. If two outside vertices x,y share a specified neighborhood including vertices b,c, their scalar labels to b,c can be the two distinct standard basis vectors. Consequently x,y and b,c must each form a basis of F_2^2. Any further cover vertex a with labels zero to both x,y must be represented by zero; an additional edge at a labeled one is then impossible. The same reasoning with roles swapped can force an outside vertex to zero when its labels to two independent cover vertices vanish.

## Exact structural classification for cover size three

Let the cover be {a,b,c}; if smaller, pad with isolated vertices. Let ab denote a cover edge and [ab] an outside vertex adjacent to exactly a,b. Analogously [a], [abc], etc. An outside support indicated as "any" can occur arbitrarily many times. All listed templates permit arbitrary deletion of cover edges and of outside vertices (but it is not necessary to delete individual outside edges, since subgraph monotonicity also holds). Permutations of a,b,c are allowed.

If d_1(G)<=2, G is a subgraph, with its designated cover preserved, of one of these nine templates:

| Template | Cover edges | Outside neighborhood types and multiplicities |
|---|---|---|
| 1 | none | two [abc] |
| 2 | none | one [ab], any [c], one [abc] |
| 3 | ab | any [a], [b], [c]; one [abc] |
| 4 | ab | any [a], [b], [c], [ab], [ac], [bc] |
| 5 | ab, ac | any [a]; one [abc] |
| 6 | ab, ac | any [a]; one [bc] |
| 7 | ab, ac | any [a], [b], [c], [ab], [ac] |
| 8 | ab, ac, bc | any [b], [c], [bc] |
| 9 | ab, ac, bc | any [a], [b], [c] |

Conversely, every such template, with any permitted finite multiplicities, has d_1<=2. In fact it satisfies d_t<=2t for every t, as proved below.

### Exhaustive analytic necessity

First consider the number m of [abc] vertices. It cannot exceed two, since three such vertices can be labeled with the identity 3-by-3 matrix.

* If m=2, choose any cover vertex a. Give the two triple vertices independent label columns at b,c and zero labels at a. This forces a=0, so no additional edge at a can exist (label it one). Applying to each cover vertex excludes all other nonisolated outside vertices and every cover edge. Template 1.
* If m=1, call the triple vertex x. A pair vertex y=[ab] creates the four-cycle x,a,y,b,x. The edge xc anchors x. Any other incident edge at a or b not on that cycle anchors an adjacent vertex and is forbidden. Therefore, if any pair vertex exists, it is the only pair vertex, neither endpoint has an outside singleton, and no cover edge can exist (any edge in a three-vertex cover meets a or b). Template 2. If no pair exists and at most one cover edge exists, Template 3 contains the graph. If two cover edges ab,ac exist, the four-cycle b,a,c,x,b has the chord ax, anchoring a and x. A singleton at b or c would supply an adjacent anchor, so only singletons at a are allowed: Template 5. All three cover edges with x give K4, excluded by the four-cycle obstruction.
* If m=0 and there is at most one cover edge, Template 4 contains the graph.
* If m=0 and the cover edges are ab,ac, first suppose no [bc] vertex exists: Template 7. Otherwise choose x=[bc], creating the four-cycle a,b,x,c,a. Any [ab] vertex anchors both a and b on that cycle, and similarly [ac] anchors a and c; hence neither type can exist. If no [a] singleton exists, adding the cover edge bc gives a subgraph of Template 8, regardless of the number of [bc] vertices or singletons at b,c. If [a] exists, no [b] or [c] singleton is possible by adjacent anchors. Moreover two [bc] vertices can force b,c to be independent, so labels zero on ab,ac force a=0, contrary to a singleton label one. Thus only one [bc] vertex is allowed, giving Template 6.
* If m=0 and all three cover edges exist, absence of every pair gives Template 9. Otherwise choose x=[bc]. The cycle b,a,c,x,b has the chord bc, anchoring b and c. A singleton at a would anchor an adjacent vertex, as would any [ab] or [ac] vertex. Thus only singletons at b,c and pairs [bc] are possible, giving Template 8.

All cases are exhausted. The reasoning allows arbitrarily many singletons of any permitted type. Isolated vertices outside the cover have no effect.

## Constructive sufficiency in dimension 2t

We use three simple block facts, each valid for arbitrary edge labels.

1. Two full-rank endpoint matrices with complementary t-dimensional column spaces allow an outside pair vertex to meet both prescribed products by solving one square stacked linear system. For any prescribed direct product P between two endpoints, we may choose U=[I;0], V=[P;I], which are complementary and satisfy U^T V=P.
2. Any two t-spaces in dimension 2t have a common complementary t-space. To see this, take complements to their intersection in the two spaces, use the graph of an isomorphism between these equal-dimensional complements, and add a complement to the sum of the two original spaces. Their dimensions sum to t.
3. A leaf adjacent to a full-rank vertex extends by a surjective linear map. If desired the new leaf matrix can itself have full rank, by adding an injective kernel component to a linear section of the endpoint evaluation. Trees can therefore be attached to a full-rank endpoint. Every odd-unicyclic graph has an all-full-rank realization in dimension 2t by the earlier [odd-pseudoforest theorem](full-rank-odd-pseudoforests-agent38.md).

Now construct the nine templates:

* Template 1: the two [abc] vertices form a vertex cover of size two, so Theorem 1 applies.
* Template 2: choose the [ab] and [abc] vertices complementary and full rank. Solve a,b independently using their two products. Choose c full rank to meet its edge to [abc], then extend its singletons. (If some displayed vertices are absent, simply delete them from a completed supertemplate.)
* Template 3: its only cycle is the triangle a,b,[abc]. The graph is odd-unicyclic with attached trees, hence Fact 3 applies.
* Template 4: choose complementary full-rank a,b with their required direct product, then choose c as a common complement. All three pair types and all singletons extend independently.
* Template 5: the set {a,[abc]} is a vertex cover of size two, including all singletons at a. Apply Theorem 1.
* Template 6: the set {a,[bc]} is likewise a vertex cover of size two. Apply Theorem 1.
* Template 7: choose U_a=[I;0], U_b=[M_ab;I], U_c=[M_ac;I]. The pairs a,b and a,c are complementary, as required; no complementarity between b,c is needed. Extend all permitted outside vertices independently.
* Template 8: choose b,c complementary and full rank meeting their prescribed direct product. Solve a by the stacked evaluation, meeting its products with b,c. All [b],[c],[bc] vertices extend independently. No rank condition is imposed on a.
* Template 9: use the all-full-rank odd-unicyclic theorem on the triangle and its leaves.

Thus each template satisfies d_t<=2t. Necessity and sufficiency prove the promised exact scalar structural characterization.

## Finish Theorem 2 and reproducibility

For vc<=3 we have d_1<=3 from Theorem 1. If d_1=3 the same bound proves d_t<=3t. If d_1=2 the template argument proves d_t<=2t; equality follows from the I,0,I labels on a four-vertex path or the zero edge between two endpoints each joined by an identity label to a third vertex of a triangle. Every nonstar connected graph has a triangle or four-vertex path, and stars have diameter t under independent blowup. Thus d_1=1 is exactly the nonempty disjoint union of stars and isolated vertices, and d_1=0 means edgeless. Both cases satisfy the conjecture. This completes the proof for arbitrary nonbipartite G of cover number at most three.

Supplemental independent exact scalar diagnostic: [cover3_agent38.py](../sims/cover3_agent38.py). It enumerates the 6,912 possible labeled-cover templates with singleton multiplicities capped at 1, pair multiplicities at 2, and triple multiplicity at 3. These caps preserve scalar universality: when at least |S| vertices have identical support S, labeling them by a basis of F_2^S forces surjectivity of the endpoint evaluation; any further vertices of that support can then be added. For smaller multiplicities every distinct possible label-set is considered. It intersects masks of the 64 possible cover assignments, preserving inclusion-minimal masks; zero intersection exactly means some label assignment is impossible. The run on 2026-12-04 found 1,184 good templates, 23 maximal labeled templates, and nine maximal orbits under cover permutation, exactly the nine rows above. No random search or finite bound on actual outside multiplicity is used in the theorem. The analytic case analysis is independently sufficient; the checker corroborates it.

## Scope and next obligations

The cover bound is elementary and potentially known; novelty of that lemma is not asserted. The all-size cover-three proof and structural classification are new author-level contributions within this repository. A scoped search for inversion diameter and independent blowups had identified the original problem and known forest/cycle results; targeted cover-three priority and independent review remain pending. The proof does not settle graphs with vc>=4 and 2<=d_1<vc, nor the general blow-up conjecture. No additional verified original problem is counted.
