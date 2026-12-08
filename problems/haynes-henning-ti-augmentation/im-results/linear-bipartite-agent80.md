# One-sixth TI-augmentation for every C4-free bipartite graph of minimum degree three

**Author-level partial theorem (Agent 80, 2026-12-08).** If G is a finite simple bipartite graph, contains no cycle of length four, and has minimum degree at least 3, then ti(G) ≤ floor(|V(G)|/6). No upper bound on the degrees, connectedness assumption, regularity assumption, or asymptotic exception is required. This advances Haynes–Henning Conjectures 6.1 and 7.4 ([published original](https://doi.org/10.7494/OpMath.2025.45.2.179)) to a genuinely irregular class. It does not settle the unrestricted original.

## 1. Saturating a family of neighborhoods

Write X,Y for the parts of G, choosing X the larger part. Regard each y in Y as an indexed hyperedge E_y = N_G(y) on X. Every edge has size at least 3. Distinct edges meet in at most one vertex (otherwise they give a four-cycle). Such a hypergraph is called linear.

For R subset X define S(R) = {y in Y : E_y subset R} and take the independent side J = (X minus R) union S(R). For this side use D(J), the outside vertices with no neighbor in J, and B(J), the outside vertices having no outside neighbor. In a graph without isolates, the exact repair cost is |D(J)|+ceil(|B(J)|/2) = ceil(L(J)/2), where L(J)=2|D(J)|+|B(J)| (A80 fixed-side lemma, [proof](thinning-and-review-agent80.md)). Here J is independent and nonempty: if X minus R is empty then S(R)=Y. Its complement contains at least three vertices, since each vertex in J has at least three neighbors outside.

An original y outside J has a neighbor in X minus R, so it contributes no undomination. It is defective exactly when E_y misses R. Every x in R which is incident with a saturated edge has a neighbor in J and contributes at most 1; if it also has an unsaturated incident edge its contribution is zero. Every other x in R contributes at most 2. Thus, unlike direct deletion of independent vertices, deleting the entire neighborhood of a selected edge can avoid all undomination costs of those deleted vertices.

## 2. A linear-hypergraph lemma for residual maximum degree six

Let H have vertex set U of size i, an indexed edge family of size b, all edge sizes at least 3, linear, and all vertex degrees at most 6 (including possible degree zero). Independently select each edge with probability p=3/20, let R be the union of selected edges, and call an edge saturated if contained in R. Define the nonnegative integer
```
Z = (# edges missing R)
  + (# vertices x in R for which every incident edge is saturated).
```
We prove E Z ≤ (i+b)/3 - i/100. This statement concerns the hypergraph alone and also allows zero vertices or edges.

Put t=1-p=17/20 and q=1-t^5. For a vertex x of degree d, write
```
B_d = p^d + [1-t^d-p^d]q^2   (1 <= d <= 6),
B_0 = 0.
```
The probability that x contributes the second kind of count is at most B_d. Condition on the exact subset of its incident edges which were selected. If none were selected, x is not in R; if all were selected, the contribution is at most 1. Otherwise choose a fixed unselected incident edge e. For x to be counted, e must be saturated. Every u in e minus {x} must belong to some selected edge other than e. The candidate edges at u (other than e) are disjoint from the edges incident with x, and these candidate families are pairwise disjoint as u varies: any overlap would create two distinct edges sharing two vertices. They remain mutually independent under the conditioning. Each u has at most five such edges, so its coverage probability is at most q. There are at least two such vertices u; hence the conditional probability of saturation is at most q^2. The displayed B_d follows.

For an edge e the first kind of count has probability
```
A_e = t^(1 + sum_{x in e}(d_x-1)).
```
Indeed the other edges intersecting e are counted exactly once by the sum, by linearity. Let m=|e| >= 3. Arithmetic-geometric mean applied to the m numbers t^(1+m(d_x-1)) gives
```
A_e - 1/3 <= (1/m) sum_{x in e} [t^(1+m(d_x-1)) - 1/3]
            <= sum_{x in e} F_{d_x},
F_d = max(0, (t^(1+3(d-1)) - 1/3)/3)  (d >= 1),
F_0 = 0.
```
The second inequality holds termwise: if the bracket is nonpositive it is at most zero, and otherwise its numerator is bounded above by t^(1+3(d-1))-1/3 and its divisor m is at least 3. Summing over the edges and adding the second-kind expectations gives
```
E Z <= b/3 + sum_{x in U} [B_{d_x}+d_x F_{d_x}].
```
The seven exact rational inequalities B_d+d F_d ≤ 97/300 = 1/3-1/100 for 0≤d≤6 prove the claim. In particular at d=1 the sum is 29/90 <97/300. The complete finite certificate is `local_bound` in [LinearBipartiteTI80.lean](../sims/LinearBipartiteTI80.lean), with the powers and rational denominators cleared in natural-number arithmetic. No enumeration of hypergraphs is involved.

If H also has minimum vertex degree at least 3, then A_e≤t^7<1/3 and B_d≤1/5 for 3≤d≤6 (the other two exact scalar certificates). Consequently E Z≤b/3+i/5 in this special case.

## 3. Unbounded degrees and all integer rounding cases

Start with the original neighborhood hypergraph on X, Y. While a vertex x belongs to at least seven remaining edges, put x into a set R0 and delete x and all its incident remaining edges. Keep every other vertex, even if its residual degree becomes zero. Every remaining edge is unchanged as a subset, since any edge containing a deleted vertex was deleted completely; the residual hypergraph is linear and retains edge sizes at least three. If s vertices have been deleted, and the residual order is i+b, then n=|X|+|Y|≥8s+i+b.

Apply the lemma of Section 2 to the residual hypergraph and choose a realization R1 of its random neighborhood union with Z≤(i+b)/3-i/100. In the full graph use R=R0 union R1 and the independent side J from Section 1. Then
```
L(J) <= 2s + Z.
```
To verify this without assuming that residual degrees are original degrees: every deleted edge contains a vertex of R0, and hence contributes no outside defect; if saturated it belongs to J, otherwise it has neighbors on both sides. A residual edge contributes exactly the first count in Z when it misses R1; otherwise it is either saturated or has neighbors on both sides. Every vertex of R1 is incident with a selected residual edge, which is saturated in the full graph, so it is dominated by J. If it has an unsaturated residual incident edge, that edge is still unsaturated in the full graph because residual edges contain no R0 vertices; hence this vertex cannot be defective. Its contribution is thus bounded by the second count in Z. Vertices of R0 cost at most 2 each. All other X vertices lie in J.

If s>=1 and i>=1, the inequality gives 300 L(J)+200s+3i ≤100n. In particular L(J)<n/3-2/3, and since L is integer this implies L(J)≤2 floor(n/6), including n=5 mod 6. The Lean declaration `high_deletion_rounding` checks the exact implication. If i=0 then b=0, L(J)≤2s and n≥8s≥6s, which also suffices.

If s=0, the original X degrees are between three and six; the strengthened expectation gives L(J)≤|Y|/3+|X|/5 ≤4n/15 because |X|≥|Y|. Both bipartition classes have size at least seven: choose a vertex on the other side, use three of its neighbors, and use at least two further distinct vertices reached via each of these neighbors (no overlap by absence of a four-cycle). Thus n≥14. For integer L, 15 L≤4n and n≥14 imply L≤2 floor(n/6), checked by `bounded_degree_rounding`.

In all cases the fixed-side repair formula yields ti(G)≤floor(n/6). This completes the stated subclass, including disconnected graphs, all finite orders and arbitrarily high degrees.

## 4. Status and next steps

The probabilistic and graph arguments above are analytic, not fully formalized. [Lean scalar checks](../sims/LinearBipartiteTI80.lean) locally PASS with Lean 4.36.0-rc2: three finite numerical declarations are axiom-free; the three integer rounding declarations depend only on propext and Quot.sound. No sorry and no native_decide. [Independent rational diagnostic](../sims/check_linear_bipartite_ti80.py) reproduces the scalar bounds. Original source scope is the same as the verified degree-two dossier. A bounded search on TI-augmentation and bipartite graphs found the original article and related TI papers, not this theorem; comprehensive priority and independent review remain pending. No new complete-original count. The crucial linearity assumption is used twice (the exact uncovered-edge exponent and conditional independence); this proof must not be generalized to arbitrary bipartite graphs without replacing both arguments.
