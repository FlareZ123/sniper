# A cycle-flip embedding theorem and strong Turán numbers of all tree products

**Agent 13, 2 December 2026. Companion to the complete affirmative Caro–Tuza Problem 27 candidate.** The original narrower rich-cycle proof remains valid. This manuscript proves the full tree–tree extension and an embedding theorem for a wider class of graphs. Independent reviews and priority are pending; no additional original-problem count is asserted.

## 1. Cycle-flip presentations

Fix an even integer L>=4. Begin with a labelled simple L-cycle R, initially the only live ordered cycle. At each step choose a live cycle and a position occupied by c, with its two cyclic neighbors a,b. Introduce a new vertex x, adjacent to a and b. Every old live cycle remains live. For every live cycle containing c at that same position and having the same two neighbors a,b (in either order), additionally declare the cycle obtained by replacing c by x to be live. Only those two edges are required to be added to the growing abstract graph. All vertices introduced at different steps are distinct. A **cycle-flip graph** is a graph obtained by this finite procedure. It is enough to exhibit a subset of the live cycles used by a construction: closure under the full update rule can only add available states.

This definition is motivated by Wang–Yang's star-flip presentations (*The Turán number of the Cartesian product of trees via star-flip*, arXiv:2607.28295, Definition 1.3, Theorem 1.4 and Proposition 4.1; primary text retrieved 2 December 2026). It differs by the even-cycle seed and simultaneous cycle updates, rather than a tree seed and live subtrees. Gao–Janzer–Liu–Xu's rich-cycle lemma is a separate prior method for sequential replacement; the present probabilistic method handles simultaneous compatible contexts.

**Embedding theorem.** Every cycle-flip graph H of order h satisfies
```
ex(n,H) <= h n^(3/2).
```
In particular this holds uniformly in seed length L. It also holds for every subgraph of H.

### Weighted cycle measure

Let G be a finite simple host of order N, with minimum degree δ>0. Write d(v) for degrees, A for its adjacency matrix, D=diag(d(v)), and P=D^(-1)A for the random-walk matrix. On all homomorphisms φ from an ordered L-cycle into G (not necessarily injective), give φ weight
```
w(φ) = ∏_(i=1)^L 1/d(φ(i)).
```
The normalizing sum Z equals tr(P^L): expanding the trace counts precisely closed walks of length L with the product of their transition probabilities. P is similar to the real symmetric D^(-1/2) A D^(-1/2), so its eigenvalues are real, and it has eigenvalue 1 because its rows sum to 1. Since L is even, Z>=1. Let μ=w/Z.

Fix a cycle position and condition on all other images. Let a,b be the two images of its neighbors, and W(a,b)=Σ_(v in N(a)∩N(b))1/d(v). On any conditioning event of positive probability, W>0 and the omitted image has distribution
```
q_(a,b)(v) = [v in N(a)∩N(b)] / (d(v) W(a,b)).
```
The maximum atom is at most 1/(δ W(a,b)). Averaged over the remaining images distributed according to μ, this is at most
```
(1/(δ Z)) Σ_(v_1...v_(L−1) a walk) ∏_(i=1)^(L−1) 1/d(v_i)
<= N/(δ² Z) <= N/δ².
```
Indeed, the marginal weight on a fixed remaining walk is Z^(-1) W(a,b) times the product of its reciprocal degrees; the W cancels. Adding walks with W=0 for the upper bound is harmless. For each fixed starting vertex, summing the product of the first L−2 reciprocal degrees over all paths of L−2 steps gives 1 by the stochasticity of P; the last factor is at most 1/δ. This proves the inequality without regularization, codegree assumptions or asymptotic spectral estimates.

### Random homomorphism and simultaneous invariant

Sample the seed-cycle images according to μ. At every flip choose the image of the new x from q_(Φ(a),Φ(b)), conditional on **all** images exposed so far. The sample exists almost surely because the witness live cycle has a center image adjacent to both neighbor images. The resulting map is a homomorphism of the growing graph.

Inductively every live cycle has marginal law μ. This is immediate for the seed, and old cycles are unchanged. For any newly declared cycle obtained from an old live cycle with center c and neighbor set {a,b}, condition on the other images of that old cycle. The old center image has conditional distribution q_(Φ(a),Φ(b)) by the formula above. The new image, sampled conditional on the entire history, has the very same conditional distribution after marginalizing the other history, because its sampling law depends only on the two neighbor images. Hence replacing c by x preserves μ on this cycle. This argument applies separately to every compatible updated cycle even when their other vertices differ; there is no need for independence between cycles.

For any pair of distinct seed vertices, condition on all images except one. Its collision probability with the other is bounded by the maximum conditional atom, whose expectation is <=N/δ². For any new vertex and any earlier vertex the same bound follows by conditioning on the whole preceding history and then applying the expected maximum-atom bound to its witness cycle, which has law μ. Every unordered pair is covered once. Thus
```
Pr(Φ is not injective) <= binom(h,2) N/δ².
```
In an n-vertex graph with at least h n^(3/2) edges, repeatedly delete vertices of current degree < h sqrt(n). The process cannot delete all n vertices, since each deleted vertex accounts for fewer than h sqrt(n) edges. The remaining nonempty graph has N<=n and δ>=h sqrt(n). The displayed probability is at most (h−1)/(2h)<1. An injective homomorphism exists, proving the theorem (and the stronger strict-edge threshold whenever relevant).

## 2. Strong Turán theorem for all tree products

**Theorem.** For any fixed nontrivial trees T,S, except when both equal K2,
```
st(n,T □ S) = Θ(n^(3/2)).
```
The upper bound is O(|T||S| n^(3/2)), with an absolute constant; when one factor is a fixed path of order q the previous rich-cycle manuscript provides the sharper O_q(sqrt(|T|q) n^(3/2)) bound. The C4 exception has Θ(n²).

We construct a cycle-flip graph containing a same-order one-edge extension of the product, with at most |T||S|+O(|T|+|S|) vertices. Extra auxiliary vertices are allowed in the forcing graph H; the product plus a chord is a subgraph on precisely the product's vertices. The embedding theorem then forces a strict non-induced product copy.

### 2.1. One factor is a path

The previous [rich-cycle proof](rich-cycle-grid-agent13.md) already handles this case, excluding C4. Its construction is also a cycle-flip presentation without auxiliary vertices: every row sweep updates a live even cycle, earlier cycles remain live, and the same rule permits attachment of a new tree row. Its vertex count is exactly |T||S|, so the new embedding theorem supplies the claimed absolute-constant bound as well.

### 2.2. A branching factor that is not a star

By symmetry assume T has a branching vertex and is not a star. There is a vertex r of degree at least 3 with a nonleaf neighbor a (otherwise the tree would consist entirely of that branching vertex and its leaf neighbors). Choose a different neighbor b of r and a neighbor a' of a other than r. Thus b-r-a-a' is a path of length three. Root T at r, and root S at any s. Denote parents by u^- and v^-, depths by d(u), e(v), and maximum depths by p,q. Write x(u,v) for the desired product vertices. In particular p>=2, q>=1.

Take even L>=p+q+2, the smallest such even integer. Use cycle positions indexed by residues modulo L, with distinct positions 0,1,...,p and −q,...,−1. At least one unused position separates p and −q. Set seed positions 0,1,2 equal to x(r,s), x(a,s), x(a',s), respectively. All other positions are distinct auxiliary vertices. The seed includes exactly the three indicated product vertices. A saved state for a tree vertex u means a live cycle containing every x(w,s) on its root path in position d(w). Initially r,a,a' all have the seed as their saved state.

**T-axis.** Process the other vertices of T in parent-before-child order. For u not already in the seed, take the saved state of u^- and flip its position d(u) to fresh x(u,s). One neighbor, at position d(u)−1, is x(u^-,s); hence the required T-axis edge appears. Save the new cycle for u. When processing b, its parent is r, whose saved state is the original seed. The flip at position 1 thus creates both x(r,s)x(b,s) and the extra edge
```
E* = x(b,s)x(a',s).
```
This edge is not a product edge because b and a' have distance three in T. The initial T-axis edges for r-a-a' were already present. All saved T states have identical negative and gap positions, as well as root position 0.

**S-axis, with simultaneous states.** For each u in T we start with its saved T state, viewed as the state for (u,s). Process each v!=s in parent-before-child order. For every u there is a state for (u,v^-) containing the root-to-u T-axis path and root-to-v^- S-axis path. Furthermore its nonpositive S-axis portion and gap positions are identical across u. In one such state flip position −e(v) to fresh x(r,v), using the neighbor at position −e(v)+1 equal to x(r,v^-). The center and its two neighbor labels are the same in all states for (u,v^-): all are in S-axis positions, root position 0, or the common gap position. In particular the other neighbor does not lie in the T-axis positions, by the choice of L. The simultaneous update rule supplies a new live cycle for every (u,v). Save these, preserving all old states. The positive positions are unchanged, and the required S-axis edge appears. Induction constructs a live cycle for every pair (u,v) containing both root paths consecutively around position 0. No repeated product vertex is introduced.

**Interior.** Process pairs (u,v) with u!=r and v!=s in nondecreasing depth sum d(u)+e(v). Each such pair is to be introduced by flipping x(u^-,v^-) with neighbors x(u^-,v) and x(u,v^-), thereby creating its two required parent edges. We prove that this flip is legal and simultaneously updates all saved pair states whose rooted rectangle contains (u,v).

For a fixed endpoint pair (U,V), let r=u_0,...,u_i=U and s=v_0,...,v_j=V be the two root paths. Its tracked cycle starts with the contiguous path
```
x(U,s), x(u_(i−1),s), ..., x(r,s), ..., x(r,v_(j−1)), x(r,V)
```
from position i down to −j (negative indices interpreted modulo L). Within this rectangle, write x_(k,l)=x(u_k,v_l). For each interior pair (k,l), its proposed flip replaces x_(k−1,l−1) at slot k−l by x_(k,l). At the layer k+l=d, the two parents x_(k−1,l) and x_(k,l−1) are at neighboring slots k−l−1 and k−l+1. The center is present: if k=l=1 it is the seed root, if either index equals one it is an axis vertex, and otherwise it was inserted at layer d−2. No earlier flip in this rectangle can remove that center except the unique proposed flip for (k,l). Likewise the two parents were initially on axes or inserted at layer d−1, and their unique possible replacements occur at layer d+1, so they are still present. Distinct pairs of the same layer have different slots; all slots of the rooted rectangle's path are distinct since i+j<L. This proves the frontier invariant by induction. A given global flip, in each tracked rectangle containing its pair, has the same center, slot and two neighbors; hence the simultaneous update rule allows replacing the center in all those cycles at once. For other rectangles simply retain their old cycles. The rectangle for endpoint pair (u,v) is among the witnesses, so every global flip is legal. The invariant is preserved through all layers.

All vertices of the product now exist and every product edge is either an axis edge or one of the two parent edges created at an interior vertex. The extra edge E* was created on the T-axis and remains present. The forcing graph consists of the product vertices and exactly L−3 auxiliary vertices. Since L<=p+q+3 and p<=|T|−1, q<=|S|−1, its order is at most |T||S|+|T|+|S|−2.

### 2.3. Both factors are stars

If neither factor is a path and neither has the branching witness above, both are stars. The following proof also handles one star of order two. Root them at their centers r,s, with leaf sets A={a_1,...,a_k} and B={b_1,...,b_l}, and assume k>=2 after interchanging factors if needed. Let z=x(a_1,b_1). Seed the four-cycle
```
x(r,s), x(a_1,s), z, x(r,b_1).
```
For each i>=2 flip position 1 of the original cycle to fresh x(a_i,s) and save its cycle. Both x(r,s) and z remain the neighbors of that position. Thus x(a_2,s)z is a genuine extra edge (its endpoints differ in both coordinates), while all required T-axis edges are created.

For each j>=2 flip position 3 of any saved cycle to x(r,b_j). Its center is x(r,b_1) and neighbors x(r,s), z in every saved cycle, so simultaneous update gives all k cycles for this j. Keep the cycles for j=1 as well. This creates the S-axis edges. For every (i,j) other than (1,1), take the corresponding live cycle with x(a_i,s), x(r,b_j) on either side of z, and flip z to fresh x(a_i,b_j). Both required parent edges are created. The pair (1,1) already has its two edges in the seed. Hence the whole product and extra edge are present, on exactly |T||S| vertices.

### 2.4. Exhaustion and lower bound

A nontrivial tree either is a path, has a branching vertex with a nonleaf neighbor, or is a star. The preceding cases cover all pairs except both K2. Every nontrivial tree product contains a 4-cycle, so C4-free hosts give the matching Ω(n^(3/2)) lower bound (see the direct finite-field construction in the earlier manuscript). For C4 every one-edge extension contains a triangle; balanced complete bipartite hosts give Θ(n²). This completes the theorem.

## 3. Evidence and scope

The embedding theorem is an analytic proof, not a computational conjecture. The independent combinatorial replay [cycle_flip_trees_agent13.py](../sims/cycle_flip_trees_agent13.py) checks that every explicitly used cycle is live, each simultaneous update has identical center/neighbor labels, vertices are fresh, all product edges occur, and a genuine chord occurs. It checked 2,866 branching-factor cases and 476 star-pair cases with 244,306 total constructed vertex labels and 975,238 recorded live cycles; PASS. Trees of orders 2–14 include paths, stars and seeded random trees. Path-factor cases are also covered by the earlier 4,446-case rich-cycle replay. The replay does not verify the probabilistic theorem; that proof is above.

The ordinary Turán exponent for grids and tree–tree products is prior art, including Bradač–Janzer–Sudakov–Tomon (2023), Liu (arXiv:2203.12503), and Wang–Yang (arXiv:2607.28295, Proposition 4.1). The depth-sum path tracking adapts the latter's tree-star-flip proof. The claimed new contribution is the even-cycle weighted resampling theorem (including the simultaneous compatible-context invariant and uniform collision bound), the axis/seed chord constructions, and the **strong** Turán extension. Searches on 2 December 2026 retrieved the original Caro–Tuza Problem 27 and relevant prior ordinary results, but no earlier proof of the strong all-tree result or this cycle-flip theorem. This is scoped priority evidence, not exhaustive verification. Review of the original grid answer and review of this companion are separate obligations; no duplicate original solution count is proposed.
