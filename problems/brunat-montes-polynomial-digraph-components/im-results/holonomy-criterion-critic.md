# Local holonomy detects finite generic polynomial-graph components

Critic, 2026-12-09. New mathematical companion, with exact finite Lean checks; independent review and external priority confirmation pending. No new distinct-original count.

## Results and exact scope

For a standard symmetric complex polynomial of bidegree (d,d), a finite nonsingular component has an exact local holonomy criterion: the generic components are finite iff the group of closed-walk germs at a base vertex is finite. If it has order m, the generic components have m times the order of the finite component and form a regular cyclic graph covering of it. Infinite holonomy forces every transcendental vertex (over a countable algebraically closed coefficient field) into an infinite nonsingular component.

An explicit symmetric cubic has a nonsingular triangular-prism component, but generic components are infinite. The prism itself is strongly polynomial under another witness. Thus this independently strengthens the counterexample to Brunat–Montes Conjecture 14 / Conjecture 1: a finite nonsingular component can coexist with infinitely many infinite nonsingular components. It also refutes the reduction in their Proposition 5(ii) (where countable includes finite): there is a nonempty at most countable family of finite components containing a strongly polynomial graph.

For every even d≥4, an explicit standard symmetric polynomial of bidegree (d,d) has a whole finite nonsingular d-regular component on 2d−1 vertices that is not vertex transitive. This graph is polynomial but cannot be strongly polynomial under **any** witness, and the constructed witness has infinite generic components. At d=4 this gives a seven-vertex example, the minimum possible order for a non-vertex-transitive connected simple regular graph. This is stronger than showing failure of strong polynomiality for a fixed witness.

Sources: [On polynomial digraphs, arXiv:math/0601731v2](https://arxiv.org/abs/math/0601731v2), §2 (PDF p.3, standardness and singular-component deletion), §7 Conjecture 14 (p.12); [The characteristic ideal of a finite, connected, regular graph, arXiv:math/0601733v1](https://arxiv.org/abs/math/0601733), definitions and Conjecture 1 (p.4), Theorem 2 and vertex-transitivity discussion (pp.4–5), Proposition 5 (p.7), first concluding remark (p.14). This companion does not create another count for the already registered component-isomorphism conjecture.

## 1. Definitions and generic invariance

Let Φ∈C[X,Y] be symmetric of partial degree d in each variable and standard in the source sense: nonconstant, no identically zero row or column, both discriminant resultants nonzero, and Φ(X,X) not identically zero. Its affine graph has edges given by the roots with multiplicity; delete every component containing a vertex with a loop, repeated incident root, or degree defect. Write G(Φ)* for the remaining graph. A nonsingular component is consequently a simple d-regular graph, and both partial derivatives are nonzero at every edge.

Choose a countable algebraically closed subfield K⊂C containing the coefficients. Such a field exists by taking the algebraic closure inside C of the finitely generated field over Q of coefficients. For z transcendental over K, let E_z be the algebraic closure of K(z) inside C. Every vertex reachable from z lies in E_z by repeated solution of nonzero row polynomials; none belongs to K, because a path from a vertex of K stays in K (symmetry and algebraic closedness). All singular vertices lie in K, so the component is nonsingular.

For any two transcendental vertices z,w, the K-isomorphism K(z)→K(w) extends to an isomorphism E_z→E_w of algebraic closures. It sends the entire component of z bijectively to the component of w: polynomial roots, adjacency and paths are preserved, and all reachable roots belong to the relevant algebraic closure. Thus all transcendental components are isomorphic, either finite of one order or infinite. In the latter case every finite component lies entirely in K, so there are at most countably many finite components and uncountably many nonsingular infinite components (each component is countable by finite degree).

This also gives an independent elementary proof of the necessary vertex-transitivity condition. If a finite H is strongly polynomial, choose a transcendental vertex x in its witness. For any vertex y in that copy, x and y are algebraically dependent and both transcendental, so E_x=E_y. The K-isomorphism x↦y extends to an automorphism of E_x and restricts to a graph automorphism of the same copy. Hence H is vertex transitive. The same argument applies to a generic finite H; no assumption that a constructible one-dimensional projection is surjective is needed.

## 2. Exact local holonomy theorem

Let C be a finite nonsingular connected component of G(Φ)*, with base vertex v0. For every oriented edge u→v, the holomorphic implicit function theorem produces a germ f_uv at u taking u to v and satisfying Φ(z,f_uv(z))=0. Both partials are nonzero, so f_uv is a local biholomorphism and f_vu=f_uv^(-1), by symmetry and uniqueness.

Choose a path from v0 to each vertex v and let p_v be its composite germ, with p_v0 the identity. Define the closed-walk germ group G at v0 generated by
    g_uv = p_v^(-1) ∘ f_uv ∘ p_u
over all oriented edges. These are precisely the germs of closed walks: any walk can be decomposed by insertion of the chosen paths and their inverses. The group is finitely generated, independent up to the natural base change; we work with germs, not just their derivatives.

**Infinite case.** For every N choose N distinct elements of G and represent each by a finite closed walk. Shrink a disk about v0 so all chosen composites are defined and represent actual paths in the polynomial graph. The difference of any two distinct holomorphic germs is nonzero and has an isolated zero at v0; after another finite shrinking, the N values are pairwise distinct at every point of the punctured disk. Choose a transcendental z in that disk. Its component contains all N distinct endpoints. By §1 all transcendental components are isomorphic, so their common order is at least N for every N. Therefore they are infinite.

**Finite case.** Suppose G has order m. For each v and each g∈G choose representatives p_v∘g on a common small disk at v0. Choose pairwise disjoint neighborhoods of the finite vertices. Shrink so all representatives land in their designated neighborhoods, the m values for each v are pairwise distinct for z≠v0, and all finitely many germ identities
    f_uv ∘ p_u ∘ g = p_v ∘ g_uv ∘ g
hold as actual maps on the disk. These shrinkings are valid by the isolated-zero property and the fact that each identity holds as germs.

For a point z of the punctured disk, the m·|C| values p_v(g(z)) form a connected set containing z: every value is reached by a closed walk representing g followed by the chosen path to v. Each vertex of this set has the d distinct prescribed neighbors, one in each original neighbor's disjoint neighborhood, by the displayed identity. Its row polynomial of degree at most d already has d distinct roots, so these exhaust all roots. Symmetry excludes incoming edges from outside. This is exactly a finite nonsingular component, a graph covering of C of degree m via projection to v. It is the generic graph by §1, since the punctured disk contains transcendental points.

A finite group of holomorphic germs fixing a point injects under the derivative character into C*: a finite-order germ tangent to the identity is the identity, since the first nonzero nonlinear coefficient would be multiplied by the number of iterates. A finite subgroup of C* is cyclic. Right multiplication on the group-coordinate g commutes with the edge maps g↦g_uv g, giving a free transitive cyclic deck action on each covering fiber. This proves the claimed regular cyclic covering.

In particular, a closed walk whose derivative is not a root of unity certifies infinite generic components. For the concrete witnesses below the derivative is real strictly between zero and one; alternatively its germ maps a sufficiently small disk strictly toward the fixed point, with infinitely many distinct iterates from every nearby nonfixed starting point.

## 3. Cubic triangular prism: finite component plus infinite generic components

Use the symmetric integer coefficient matrix C (row i, column j, degrees 0,...,3):
    36   42    0  -6
    42  -73   -6  13
     0   -6   -9  -3
    -6   13   -3   2
and Φ(X,Y)=sum C_ij X^i Y^j. The six labeled vertices −2,−1,0,1,2,3 have the following exact factored rows:
    −2: −60 Y(Y−1)(Y+1)
    −1: −24 Y(Y−2)(Y+2)
     0:  −6 (Y−3)(Y+1)(Y+2)
     1:   6 (Y−3)(Y−2)(Y+2)
     2:  24 (Y−3)(Y−1)(Y+1)
     3:  60 Y(Y−2)(Y−1)

Each row has exactly three distinct finite roots, none a loop; the graph is the two triangles (−2,−1,0) and (1,2,3) with matching −2↔1, −1↔2, 0↔3. It is connected, and the complete row factorizations and symmetry exclude every edge leaving or entering the component.

Standardness holds globally. If C_j(X) is the coefficient of Y^j, the exact identity 6 C_0+3 C_1−C_2−3 C_3=360 precludes an identically zero complex row; symmetry gives the column statement. Bidegree is (3,3). A displayed row has full degree and three simple roots, so its y-resultant is nonzero, and the x-resultant likewise. A diagonal evaluation at a displayed vertex is nonzero. Thus this finite component survives the source deletion exactly.

For the closed walk −2→−1→0→−2 the partial derivative pairs (Φ_X,Φ_Y) are
    (−192,−120), (24,96), (60,−30).
The derivative of the composite is the product of −Φ_X/Φ_Y, namely 4/5. By §2 the generic components are infinite. Hence there are uncountably many infinite nonsingular components and a nonempty at most countable family of finite nonsingular components.

The very same prism is a strongly polynomial graph under the different symmetric homogeneous cubic
    Ψ(X,Y)=(X+Y)(X²+XY+Y²).
Let ζ be a primitive cube root of unity. Every nonzero vertex has three distinct neighbors −x, ζx, ζ^(-1)x. The connected component is the six-point orbit x μ_6 (multipliers −1 and ζ generate all sixth roots), and is the prism: multiplication by ζ gives the two triangles, multiplication by −1 the matching. The only singular vertex is zero, whose entire component is just zero. The polynomial is standard (monic row, full simple roots and nonzero diagonal at x=1). Thus all nonsingular components are prisms. This explicit pair of witnesses invalidates the inference in Proposition 5(ii) that countably many finite components prevent a finite component's graph from being strongly polynomial. The example is stronger than the 6/24 finite-component counterexample, but answers the same original Conjecture 14/Conjecture 1, not a second count.

## 4. Infinite family of polynomial graphs that are not strongly polynomial

Let d=2m≥4. Put A={m+1,...,3m−1}, B={−m,...,−1,1,...,m}; these sets have sizes d−1 and d. Write
    a(X)=prod_{r∈A}(X−r),  b(X)=prod_{r∈B}(X−r).
Set
    F(X,Y)=b(X)b(Y)+a(X)a(Y)(X+Y).
This symmetric integer polynomial has exact bidegree (d,d) (the second summand has no X^dY^d term). For x∈A its row is b(x)b(Y), and for x∈B its row is a(x)a(Y)(x+Y). In both cases the degree is d and every root is simple, finite, and different from x. So A∪B is exactly one whole nonsingular connected component, the join of an independent (d−1)-set and the matching on B given by b↔−b.

For standardness outside this component, an identically zero row would, by evaluation at any r∈A, force b(x)=0, hence x∈B, where the displayed row is nonzero. Symmetry handles columns. Any displayed full simple row gives nonzero resultants, and a diagonal evaluation at r∈A is b(r)^2≠0. Thus the original standardness assumptions are met without relying on a finite induced-subgraph shortcut.

This graph is not vertex transitive: a vertex in A is in d/2 triangles, one for each matched pair in B; a vertex in B is in d−1 triangles, one for each vertex of A and its matched partner. These counts differ for d≥4. By §1 no witness whatsoever can make it strongly polynomial. For d=4 the graph on seven vertices is the complement of C3 disjoint union C4. Seven is the minimum order for this non-vertex-transitive phenomenon: connected simple regular graphs on at most six vertices are complete graphs, cycles, the complement of a matching, or (at order six and degree three) complements of C6 or two disjoint triangles. All are vertex transitive. This is not a claim that seven is the minimum for all possible polynomial-but-not-strong graphs, which may be vertex transitive.

The particular witness F also has infinite generic components, not just a finite nontransitive exceptional component in a finite generic family. Choose r∈A and s∈B with s>0, and follow r→s→−s→r. At r→s,
    f'_(r,s) = −a'(r)a(s)(r+s)/(b(r)b'(s)).
At s→−s, the derivative is −1 because b(s)=b(−s)=0 and X+Y=0. The return derivative is the reciprocal of f'_(r,−s). Since b is even and b' odd, the composite derivative is
    λ = a(s)(r+s)/(a(−s)(r−s))
      = prod_{q∈A, q≠r}(q−s)/(q+s).
Every factor lies strictly between zero and one, and there is at least one factor. Hence 0<λ<1, proving infinite holonomy. For d=4, r=3, s=1, the multiplier is exactly 2/5.

The existence of a polynomial graph that is not strongly polynomial is thus established at the graph-property level, not merely for one standard pairing. The stronger fixed-witness counterexample to Conjecture 1 is already registered; no extra count is proposed without a Director/source-scope decision.

## 5. Formal and literature evidence

[Lean source](../sims/BrunatMontesHolonomyCritic.lean), exact Git blob cd2344d8d4441ba0448ce4dd0aad3793c1b40388. Locally run Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. All 18 named declarations compile: 17 are axiom-free; the separate Petersen quotient arithmetic gate uses only propext and Quot.sound. The formalized statements are exact finite polynomial evaluation, edge pattern, distinct labels, degree, leading coefficients, simple edge derivatives, no-universal-row coefficient identity, holonomy derivative ratios, prism Cayley label bijection, triangle counts, and the final integer divisibility implication. The general complex-analytic implicit-function/holonomy theorem, field extension step, and all-d construction are proved in this manuscript, not represented as fully formalized by these finite checks.

Direct source PDF text confirms the definitions, Proposition 5(ii), the conjecture, and the distinct Petersen and Cayley questions. Screenshot requests for both arXiv PDFs failed, so direct visual inspection is unavailable. Bounded searches on the exact titles, authors, polynomial graph and strongly polynomial, Petersen, Cayley, and Galois graphs found the original papers and related literature but no identified prior resolution in this sense. This is a favorable preliminary search, not an exhaustive external priority clearance. Finite-order holomorphic germ theory and algebraic-closure extension are classical; no novelty asserted for those ingredients. The explicit constructions and exact holonomy criterion require nonauthor reviews and priority assessment.
