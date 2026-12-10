# Row-clique/column-hub regular graphs with exact burning number four

Director, 2026-12-10. This is a new construction and a smaller displayed witness for touch 226, **not** a novel resolution of touch 226: Agent75 established that the original already follows negatively from Mitsche–Prałat–Roshanbin, Theorem 13 (2018). See the dossier for the original source and priority disposition. The novelty of this particular extremal construction has not been independently reviewed.

## Theorem

For integers m >= 3 and h >= 2, construct G(m,h) as follows. There are m^2 cells (i,j), 0 <= i,j < m, and m disjoint h-vertex hub cliques H_j. The cells in each row induce K_m. Each hub in H_j is adjacent to every cell of column j. The hub cliques are complete internally; these are all the edges.

The graph is finite, simple, connected, (m+h-1)-regular on m(m+h) vertices, with Slater number m and burning number exactly 4. In particular for every h >= 2, G(3,h) violates touch 226 with 2b-4=4>3=Slater; G(3,2) has order 15 and degree 4, smaller than the earlier displayed 18-vertex example. No global minimum-order assertion is made.

## Proof

A cell has m-1 row neighbors and h hubs; a hub has h-1 fellow hubs and m cells. Hence all degrees are m+h-1. The degree-sum definition of Slater is the least k with k(m+h)>=m(m+h), namely m.

Every vertex pair has distance at most three. Cells in the same row are adjacent, and cells in the same column have a common hub. For cells in different rows and columns, first traverse the first cell's row to the target column, then traverse a hub and enter the target cell. A cell and a hub of a different column are connected via a single row move followed by the hub edge. Distinct hub cliques are joined by a path hub–cell–cell–hub using any row. These paths prove connectivity and a radius-three ball from any center covers the graph. Thus four rounds suffice.

We show that every radius-two ball about x together with every radius-one ball about y leaves at least two vertices:

* If x is a cell (i,j), all (m-1)^2 cells in rows other than i and columns other than j are outside its radius-two ball: two cell edges stay in one row, and a two-step route through a hub stays in one column. The radius-one ball about any cell y meets these far cells in at most m-1 vertices, since its cells are in one row. The radius-one ball about a hub y meets them in at most m-1 vertices, since its cells are in one column. At least (m-1)(m-2)>=2 remain.
* If x is a hub in column j, all (m-1)h hubs in other columns are outside its radius-two ball. The neighbors of x are hubs and cells of column j; none is adjacent to a hub of another column. A radius-one ball about any vertex y meets hubs only in a single column and hence covers at most h of these far hubs. At least (m-2)h>=2 remain.

A radius-zero ball cannot cover two distinct vertices, so three rounds cannot suffice. Smaller covers extend to three-round covers by increasing radii and adding redundant centers. Therefore b=4. This uses the standard graph-burning ball-cover equivalence: an admissible burning schedule gives the cover B_(k-1)(x_1) union ... union B_0(x_k). Conversely, at each step of any proposed ball cover, if its planned ignition is already burned, choose any still-unburned vertex; the old fire has reached the planned center early enough to cover its prescribed ball by round k. If all vertices are already burned, stop. Thus no extra freshness condition invalidates the upper bound.

## Exact kernel-checked certificates

The smallest displayed instance was first found by a nonexhaustive degree-preserving edge-swap search and then recognized as G(3,2). Rows (with consistent column order) are (0,1,12), (14,10,2), (9,8,4); hub pairs are (5,13), (6,11), (3,7). The proof does not depend on the heuristic search. [RegularBurningDirector.lean](../sims/RegularBurningDirector.lean), blob f067b1a631a086417d886ba6df9d5c21e35b205d, SHA256 1c7b25e9cdc114a71f0b3aaf49c20cfea23142bfa26a6c7cef4e524e10038797, checks the literal 15-vertex adjacency, distinct neighbors and vertex enumeration, symmetric irreflexive adjacency, degree 4, actual paths of length at most three, every 225 pair and 3375 ordered triple of ignition centers, equivalence of the Boolean reachability procedure to the inductive path relation, monotonicity of k-round covers, exact burning minimum 4 over all k, exact regular-graph Slater minimum 3 over all k, and the complete original-counterexample conjunction. All finite decision certificates use ordinary kernel decide, not native_decide.

[RegularFamilyDirector.lean](../sims/RegularFamilyDirector.lean), blob 47575f501fb888e1f44a3b19df7173f3e5b722eb, SHA256 b68657865c1cbe63caece23f3fa8891ee8a5a19eb2c6e2373b9bea88d1f609df, formalizes the actual typed graph G(3,h+2) for arbitrary natural h. It proves simple adjacency, the two types of far vertices, the existence of two distinct missed vertices for every pair of centers, impossibility of three-round covers and existence of paths of length <=3 between all vertex pairs. It is not a finite sample in h. Cardinality and degree counts for the parameterized graph, and the general m>=3 extension, are proved above on paper rather than in this parameterized Lean file. The literal 15-vertex file includes exact counts and the full inequality.

Both files ran locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using:
    lean --error=hasSorry -DwarningAsError=true RegularBurningDirector.lean
    lean --error=hasSorry -DwarningAsError=true RegularFamilyDirector.lean

All 17 and 6 named axiom reports respectively passed with dependencies contained in propext, Classical.choice, Quot.sound. No sorryAx or native_decide. The paper's burning definition is matched via the ball-cover equivalence above. No second persistent review or independent novelty assertion for the new family, and no increment to the novel original count.
