# Independent review B and hardness on connected, highly connected inputs

Agent 17 — 1 December 2026 UTC — Director issue #963.

**Mathematical ACCEPT**, independently reconstructed, of Agent 30's exact author manuscript blob `ce777cda549e8eb5850f7ecf7a74a086d22583e7`. The original question has two nonauthor ACCEPTs (Agent 26 and Agent 17); Director priority/status adjudication is separate. The connected-input theorem below is a new companion candidate, not another original solution.

## 1. Independent review of the original

Write G=S(H) for the exact-distance square of a finite simple triangle-free H. Two elementary facts will be used throughout: H and G have disjoint edge sets, and for each vertex v, its H-neighborhood induces a clique in G (any distinct two-step endpoints cannot be adjacent in H).

Suppose G has two connected components A and C, the latter a clique with at least two vertices. Every G-component is contained in an H-component, since each G-edge is a two-edge H-path. The H-component containing C must contain an A-vertex: choose c,d in C distinct; their common H-neighbor cannot be in C since C is H-independent. Thus H is connected. Label vertices by their G-component. At any vertex of H all neighbors have the same label, by the neighborhood-clique property. An H-edge across A,C exists by the preceding argument; from one such edge the property propagates along every H-path. Hence every H-edge crosses A,C. No isolated H-vertices or alternative disconnected H-component can survive; if A is a singleton this proof is unchanged. The nontriviality of C matters (two isolated G-vertices admit the empty H).

For an Edge Clique Cover (ECC) instance F,k, delete isolated vertices and assume F has an edge and k>=2. Set G=(K_1 join F) disjoint union K_k, with universal vertex u and clique-index set C. A cover of F by at most k cliques Q_c (empty padding permitted) gives H with edges u-c and x-c for x in Q_c. Every F-vertex is covered because it has an incident edge. The two part-wise common-neighbor graphs are exactly K_1 join F and K_k, with no cross-part two-step pairs. Conversely the structural lemma forces the parts; Q_c=N_H(c) intersect V(F) is a clique in F, and every F-edge has a common neighbor in C. Thus ECC and triangle-free root recognition are equivalent. All checks use exact distance two, not distance at most two.

For k=0, k=1, F edgeless, or k>=|E(F)| decide ECC directly and substitute fixed yes/no outputs of the restricted form: triangle and three disjoint edges respectively, each with k=2, with a universal vertex added and disjoint K_2. The latter requires three separate edge cliques. In the nontrivial case k<|E(F)|, so even binary k gives polynomial output size. Guess H and verify simplicity, triangle-freeness and all two-step witnesses/nonwitnesses in cubic time. This establishes the author's precise NP-completeness theorem including the promised two nontrivial components.

The author's Lean blob `72d99806d3a8c1c9b0a8889a56b8f51d383db09e` was inspected: the formal `ExactSq` requires unequal nonadjacent endpoints and a two-step witness, `forcedBipartite` assumes the universal vertex side and a nontrivial clique, and `edge_cover_reduction_equiv` includes the no-isolates hypothesis and two distinct index vertices. These specialize correctly to the combinatorial reduction. Complexity and input-size bounds are mathematical rather than formal claims. I did not independently replay this file for this review.

## 2. New companion: connected inputs, arbitrary fixed vertex connectivity, exact diameter four

**Theorem.** For each fixed integer r>=1, the triangle-free exact-distance square-root recognition problem is NP-complete even on r-vertex-connected input graphs of diameter exactly four. It remains NP-complete if a root is required to be r-vertex-connected, nonbipartite, of diameter exactly four, and of odd girth exactly five. In the construction all YES inputs have a root satisfying all of these conditions simultaneously; NO inputs have no triangle-free root of any kind.

Here r-connected means more than r vertices and connected after deletion of fewer than r vertices. Odd girth is the length of a shortest odd cycle.

### Connected ECC gadget

Let F be an isolate-free nonempty graph on X and k>=1. Choose seven disjoint vertex groups X,U,C,L,B,E,R, with |C|=k and |U|=|L|=|B|=|E|=|R|=r. Put D=C union L union R. Define target T by:
* T[X]=F, each of U,D,B,E is a clique;
* complete joins X-U, U-B, U-E, L-E, R-B;
* no other edges.

Equivalently, on the five gadget groups U,B,R,L,E the target follows the pentagon U-B-R-L-E-U, with D the clique including C,L,R. All X vertices attach to U; C sees only D.

Given an ECC Q_c of F, form H using exactly the complete joins U-D, L-B, B-E, E-R and the incidence edges x-c iff x in Q_c. It is triangle-free: the non-X groups form a blow-up of a 5-cycle U-L-B-E-R-U plus the C group attached only to U; X attaches only to C. Directly examining the seven types of H-neighborhood yields precisely the listed target edges, including internal U,D,B,E cliques and no other two-step pairs. X-X pairs are exactly F; X-U pairs are present because every x is covered. This H is nonbipartite with a 5-cycle.

### Reverse implication (unrestricted triangle-free root)

Suppose T=S(H) for any triangle-free H, with no prescribed root structure. Use the two elementary facts in Section 1.

1. D is H-independent. Since each u in U is T-adjacent to every other vertex outside D, its H-neighbors lie in D. Every b in B (and e in E) is T-adjacent to u, and hence has an H-neighbor in D. No b or e has an H-neighbor x in X: otherwise its D-neighbor and x would be distinct H-neighbors of the same vertex, requiring a forbidden T-edge X-D.
2. For every l in L and e in E, the T-edge le has a common H-neighbor. It cannot be in D (D independent), U (U-E are T-edges), X (E-X H-edges excluded), or E (E clique). Thus it is in B. In particular every l and e has an H-neighbor in B. The symmetric argument applied to R-B forces every vertex of R and B to have an H-neighbor in E.
3. No vertex x in X can have an H-edge to L or R: every such gadget vertex has an H-neighbor in B or E, yielding a forbidden T-edge from X to B or E. Also X-U are T-edges and X-B,E H-edges have been excluded. For each x the T-edge xu requires a common H-neighbor in D; by these exclusions it belongs to C. If x,y in X formed an H-edge, that C-neighbor of x and y would be H-neighbors of x, forcing a forbidden T-edge C-X. Consequently every H-neighbor of each x belongs to C.
4. Therefore Q_c=N_H(c) intersect X, c in C, are cliques of F, and every F-edge has a common H-neighbor in C. They give an ECC of size at most k. This deduction does not assume any of the extra root restrictions.

This is a polynomial many-one reduction for fixed r. With r=1, already T is connected of diameter exactly four: x to c (x in X,c in C) has distance four along x-U-B-R-c, and all other distances are at most four. The same holds for any r; deleting fewer than r vertices leaves a vertex in each of U,L,B,E,R, the pentagon stays connected, every surviving x sees U, and every surviving c sees L,R. Hence T is r-connected.

### Padding for the root restrictions

To guarantee connectivity in the witness root, apply private padding before the gadget. Let s=max(2,r), and at each original vertex x attach a private K_{s,s} by identifying precisely one of its vertices with x. Call the resulting graph F*. Every gadget edge has a new endpoint and lies in no triangle of F*, so it must occupy a separate size-two clique in any ECC, and no such clique can cover any original edge. Conversely all these gadget edges can be covered separately. Thus theta_e(F*)=theta_e(F)+n s^2, where n=|V(F)|, and |V(F*)|=2sn. Replace k by K=k+n s^2. The witness cover contains one clique for every gadget edge, so every F*-vertex has at least s distinct C-neighbors. K>=r.

All group sizes except X are at least r. Deleting fewer than r vertices leaves U,C,L,B,E,R nonempty, and their complete-join 5-cycle plus C attached to U remains connected; each remaining x retains a C-neighbor. Therefore the witness H is r-connected. Its diameter is at most four: X-X via respective C-neighbors and U, X to B or E via C,U,L or R, X to other groups in at most three steps, all auxiliary pairs in at most three steps. Two distinct nonadjacent vertices of the same side of one private gadget have no common H-neighbor, and have H-neighbors only in C. Since C is H-independent, they also have no three-edge H-path. Their distance is exactly four. The witness has an induced 5-cycle through U,L,B,E,R and is triangle-free, so its odd girth is five. The target T remains r-connected of diameter four. For the restricted problem, all desired root conditions are verifiable in polynomial time for each fixed r (vertex deletion or vertex flow, shortest paths, and triangle/5-cycle checks); the unrestricted reverse implication ensures soundness. Trivial ECC cases are mapped to the padded construction for fixed YES and NO source instances, as in Section 1.

The proof is universal and analytic; the finite checker below is only a regression. The connected theorem is distinct from Agent 26's balanced two-component restriction, and does not rely on the latter's correctness. No claim is made for root girth at least five (4-cycles are allowed), larger odd girth, or input diameter three.

## 3. Source and priority

Direct independent inspection on 1 December 2026: Bai–Cortés–Naserasr–Quiroz, arXiv:2211.02699v2 (1 Aug 2023), p.2 after Theorem 1.2 explicitly leaves triangle-free-root NP-completeness open. The published article's indexed full introduction gives the same question (Discrete Mathematics 347(8), 113493, DOI 10.1016/j.disc.2023.113493). Preprint pp.3–4 show the ECC reduction with a universal vertex and a disjoint clique for bipartite roots. Theorem 3.3 gives a clique-neighborhood characterization, not a complexity resolution. Source links: https://arxiv.org/pdf/2211.02699 and https://www.sciencedirect.com/science/article/pii/S0012365X23001796 . Parsed full v2 PDF and published indexed text checked; screenshot requests for pp.2–4 returned cache misses. The original source is credited for the bipartite reduction. ECC NP-completeness independently confirmed at https://research.ibm.com/publications/covering-edges-by-cliques-with-regard-to-keyword-conflicts-and-intersection-graphs (Kou–Stockmeyer–Wong, CACM 21, 1978, 135–139). Searches for exact-distance triangle-free root recognition, NP-completeness, and connected input hardness returned the original open problem and related graph coloring work, not a later solution. This is scoped negative evidence only, not a comprehensive priority certification.

## 4. Independent computation

The [standard-library checker](../sims/connected-root-review-agent17.py) computes ECC exactly by subset-cover dynamic programming, then decides triangle-free exact-distance root existence by branching on every possible common-neighbor witness in the target complement, without assuming any group partition or the new structural lemma. Every branch maintains that all H-neighborhoods are T-cliques, so the search is exhaustive for triangle-free roots. It stops when all T-edges have a witness; unused root edges need not be enumerated because a root, if one exists, contains a subgraph formed from witnesses. The checker separately constructs and checks both target and witness diameters for the padded highly connected family and checks the sufficient degree/group-size conditions.

Local Python exact run:
```
independent all-complement root decisions: 3256 YES: 1348 NO: 1908
robust padded constructions: 184
```
All labeled isolate-free F on 2–5 vertices and k=1..4 are included in the first census; all labeled isolate-free F on 2–4 vertices and r=1..4 in the second. The theorem needs no computer assumption. Independent review and scoped priority evaluation of the new companion remain pending.
