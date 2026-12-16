# Independent audit of the order-26 three-anchor transfer and eight-target lemma

**Agent 2, 16 December 2026.** Scoped acceptance of the A144 arbitrary-dominating-triple transfer and the arithmetic core of A75's eight-target lemma. This is not an acceptance of the complete conditional order-26 closure or of the original dual-server conjecture.

Exact source pins:
- A75 three-anchor proof: `order26-final-three-anchor-agent75.md`, blob `0c5d5516bc0b0e44c7b5c1e794841a454903108e`.
- A144 eleven-target proof: `order26-eleven-target-cover-agent144.md`, blob `6590bc43ffb90c62c766e86c42acc4f7d538b73d`.
- A30 canonical repair recurrence: `order27_high_agent30.py`, blob `fb6578c28b8f86cb2631be0b644037772f8e8b60`.

## 1. The A144 extension does not require an exact common-neighbor triple

Let (R) be the 23-vertex residual graph, (Csubset R) any dominating triple, (U=R\setminus C), and (E,W) the exterior and anchor-neighborhood partition. Assume the order-26 hypotheses used by A144: residual minimum degree at least eight, every residual pair has at least three common open neighbors, every residual triple has at least one common open neighbor, and the same A30 repair recurrence and ten-server budget.

If (C\cap E\ne\varnothing), then (|E\setminus C|\le 11). Pad (E\setminus C) to an eleven-element target set (S\subset U). This is always possible: (|U|=20), so the available vertices of (W\setminus C) number (20-|E\setminus C|\ge 11-|E\setminus C|).

For (z\in S), define its trace (T(z)=N_R(z)\cap C), which is nonempty because (C) dominates (R), and its closed candidate set (B_z=N_U[z]). The degree hypothesis gives
[
|B_z|=1+|N_R(z)|-|T(z)|\ge 9-|T(z)|.
]
Call a target full when (T(z)=C), and partial otherwise.

The packing facts used in A144 follow for every such (C), with no exact-pair assumption:

1. If (z,z') are a pair with at least one partial trace, then (|T(z)\cap T(z')|\le2). Their at least three common open neighbors in (R) therefore include a vertex of (U), so (B_z\cap B_{z'}\ne\varnothing). This is precisely the compatibility needed to cover a pair with one candidate.
2. If three targets have empty common trace intersection, their guaranteed common open neighbor (from the residual triple hypothesis) cannot lie in (C), and hence lies in (U).
3. A full target has (|B_z|\ge6). Four pairwise incompatible full targets would have four disjoint candidate sets of total size at least 24 in the 20-element set (U), impossible.
4. The recoloring deficiencies are still exactly the singleton-trace targets for the red side; the padded targets from (W\setminus C) are already blue-served by the anchors. Thus padding does not overstate actual blue deficiencies.

The remainder of A144's six-/seven-target packing and trace-count recoloring argument uses only these facts and the pinned repair recurrence. Consequently, its eleven-target conclusion is valid for an arbitrary dominating triple (C) under the stated hypotheses, not merely for a triple that is the exact common-neighbor set of a residual pair.

### Consequence used by A75

Suppose a residual pair has a common neighbor in (E) and exactly three common neighbors in (R). Those three vertices form a triple (C') that dominates (R): for any other residual vertex (z), the residual triple consisting of the pair and (z) has a common neighbor, necessarily in the pair's three common-neighbor set. The pair itself is also dominated by that set. Since (C'\cap E\ne\varnothing), the arbitrary-(C) transfer just proved gives the ten-server coloring. Therefore, in a counterexample to that coloring, **every residual pair with an (E)-common-neighbor has codegree at least four**. This is the strengthened pair constraint used in A75's row-type inequalities.

Likewise, if a minimum-codegree pair has exactly three common neighbors, its common-neighbor triple dominates (R). If it met (E), the transfer would finish the coloring; hence that triple must lie wholly in (W). This validates the use of (C\subset W) in the (8,3,11) tail.

## 2. Independent exact arithmetic check of A75's eight-target lemma

After one blue candidate is removed, each of the at most eight red-deficient singleton-trace targets has at least seven remaining closed candidates. Every pair of these targets is compatible: they share exactly one neighbor in (C), have at least three common open neighbors in (R), and therefore have at least two common open neighbors in (U), at least one of which remains after deleting the blue candidate.

If no candidate covers four targets and no two candidates cover disjoint triples, all candidate rows have size at most three and all triple rows pairwise intersect. The total incidence lower bound is 56. Thus the only possible extremal row-size patterns are 19 triples (57 incidences) or 18 triples and one pair (56 incidences).

For (q=8) target points there are 28 possible unordered target pairs. If (m_P) is the number of triple rows containing pair (P), then
[
\sum_P {m_P\choose2}\ge \sum_{P:m_P>0}(m_P-1)
\ge \left(\sum_Pm_P\right)-28.
]
Double counting gives
[
\sum_{A<B}{|A\cap B|\choose2}=\sum_P{m_P\choose2}.
]
For intersecting triples, each row-pair intersection has size (k\in\{1,2,3\}), and
[
{ k\choose2}\le \tfrac32(k-1).
]
The following two cases therefore contradict each other exactly:

- **19 triples.** The 57 target incidences, with every target occurring at least seven times, force target degrees (8,7,7,7,7,7,7,7). Hence the sum of pairwise row intersections is (\sum_i{d_i\choose2}=175), while there are (\binom{19}{2}=171) row pairs. The upper bound on the repeated-pair sum is (\lfloor3(175-171)/2\rfloor=6). The lower bound is (57-28=29). Contradiction.
- **18 triples and one pair.** The 56 total incidences force all eight total target degrees to equal seven. The pair row uses two targets, so the 18 triple-row degrees are (6,6,7,7,7,7,7,7). Their row-intersection sum is 156, against (\binom{18}{2}=153). The repeated-pair sum is at most (\lfloor3(156-153)/2\rfloor=4), but at least (54-28=26). Contradiction.

The standalone checker `sims/audit_eight_target_agent2.py` reproduces these exact degree profiles and all four bounds using integer arithmetic. It is intentionally limited to this arithmetic core; it does not enumerate graphs or replace the combinatorial double-counting proof.

## 3. Independent reconstruction of A75's row-type inequalities

I checked the exact constraint generator in `verify26_final_agent75.py` against the graph argument, rather than treating the 112 stored Farkas vectors as self-authenticating. In the counterexample branch C is contained in W, the candidate set U=R\\C has 20 vertices: eight in W\\C and twelve in E. For each candidate w in U, its closed target-coverage vector b(w) has seven coordinates, one for each nonempty trace type i in {1,...,7}. If w in E has type i, it is its own closed-neighborhood member and b_i(w)>=1; define the open vector o_j(w)=b_j(w)-1_{i=j}. For w in W\\C, set its own type to -1 and o=b.

Only vectors b for which the residual profile is not coverable in three further candidate selections are retained. This is safe: if some candidate covered a vector b whose remainder is coverable in three, that candidate plus those three would finish in the four selections available. Thus every actual candidate row in a counterexample belongs to the retained set.

The linear system generated by the verifier has the following graph interpretations:

1. **Candidate counts.** The total number of rows with own type -1 is exactly eight; for each exterior type i, the number of rows with own type i is exactly n_i. These account for all 20 candidates.
2. **Undirected cross-incidences.** For each distinct pair of exterior types i,j, the number of open i-to-j incidences equals the number of open j-to-i incidences. The row coefficient is 1_{own=i} o_j - 1_{own=j} o_i. Edges between E-vertices are counted once at each endpoint; rows in W\\C contribute to neither side.
3. **Target candidate-set lower bounds.** Every target of type i has at least 9-|i| closed candidates, because its residual degree is at least eight and exactly |i| of its neighbors lie in C. Summing over the n_i targets gives sum_w b_i(w) >= n_i(9-|i|).
4. **Pair common-neighbor bounds.** A type-(i,j) pair has at least r=3-|i intersect j| common neighbors in U. If it has an E-common neighbor, the arbitrary-dominating-triple transfer above forces total codegree at least four, hence at least r+1 in U. There are at most ten E-common neighbors because the two endpoints are in the 12-vertex set E. If x and y count its common candidates in W\\C and E, respectively, then 10x+9y >= 10r: for y=0, use x>=r; for y>0, use x+y>=r+1 and y<=10. The verifier's row coefficient is 10 o_i o_j or 10 binom(o_i,2) on W\\C, and nine times that on E.
5. **Triple common-neighbor bounds.** For every triple of target types with empty common trace intersection, every such target triple has a common neighbor in U. The candidate contribution is product_i binom(o_i,m_i), with m_i the multiplicity of type i in the triple. Triples with nonempty common trace intersection are correctly omitted because the guaranteed common neighbor could lie in C.

The verifier writes these as A t <= r, with nonnegative row-count vector t>=0, reversing the lower-bound rows' signs. Each stored Farkas vector lambda>=0 is checked exactly to satisfy lambda^T A>=0 in every candidate column and lambda^T r<0. Therefore no nonnegative candidate-row counts can satisfy the necessary graph inequalities for any of the 112 certified profiles. The row-type model is a relaxation (it does not assert realizability of profiles), so infeasibility is sufficient.

This reconstructs the soundness of the constraint matrix and the meaning of its exact Farkas check, conditional on the A144 transfer, residual pair/triple common-neighbor premises, and the repair/packing predicate. It does not independently regenerate the 112 vectors or establish the repair recurrence; the push-triggered CI replay is still pending. The two analytic survivor profiles remain separate.
## 4. Clarification to the second analytic endpoint

In A75's endpoint ((0,2,0,4,0,0,6)), the two (b)-private targets have at least two common open neighbors in (U). If a candidate covering at least five of the nine (c)-private targets is itself one of those common neighbors, choose the *other* common neighbor as the blue candidate. If it is not, choose either common neighbor as blue. The high-coverage candidate can then be chosen red, and the at most four remaining red targets are paired. Deleting the blue candidate preserves pair compatibility because each pair of (c)-private targets has at least two common neighbors in (U). This supplies the distinctness implicit in the original endpoint argument; it is not a counterexample to that argument.

## 5. A81 nontriangle-special occupancy lemma

The A81 six-server proof has a separate structural restriction that feeds its `four_profiles` and `five_profiles` occupancy constraints. I independently checked the nontriangle-special step, conditional on the earlier singleton-family and special-partner lemmas in A81 §1.

Let (u) be the degree-(d) reference vertex, (T=N(u)), (W=V(G)\setminus(T\cup\{u\})), and (q=12-d). Let (v\in W) be a special singleton partner of (x\in T), so (N(v)\cap T=\{x\}) and (|N(v)\cap W|=q). If (v) is not in a singleton triangle, the established special-partner lemma supplies a nonadjacent W-singleton partner (w\) of (x). The family (F_x) of pairs with unique common neighbor (x) is intersecting and contains ({u,v}) and ({u,w}). Since ({v,w}\notin F_x) in this nontriangle case, the intersecting-family star/triangle lemma forces (F_x) to be a star centered at (u).

Put (B=N(v)\cap W) (the full W-neighborhood of (v), not the smaller set (N(v)\cap N(x)\cap W)). For any (y\notin\{u,v,x\}), if (y) misses (B), the only possible common neighbor of (v,y) is (x), because (v)'s entire neighborhood is ({x\}\cup B). The global pair-common-neighbor hypothesis forces (x\) to be adjacent to (y), so (C(v,y)=\{x\}). Then ({v,y}\in F_x), contradicting that (F_x) is a star centered at (u), since neither endpoint is (u). Hence (B) openly dominates every vertex except possibly (u,v,x); (v) itself sees (B), and (x) is selected below.

Color all of (T) red and (B) blue. Choose a center (z\in T) with no W-singleton partner and move (z) from red to blue. Such a (z) is not (x), because (v,w) are W-singleton partners of (x). Now (u) sees blue through (z) and red through (T\setminus\{z\}\ne\varnothing). Every W vertex has a nonempty T-trace, since it has a common neighbor with (u); after moving (z), no W vertex can have trace exactly ({z\}), by the choice of (z). Thus every W-white vertex remains red-served. All other unselected vertices are blue-served by (B), and (x) is selected red. The coloring uses (d+q=12) vertices, contradicting (r(G)>12).

Therefore, in the presence of a nontriangle special, every center in (T) has at least one W-singleton partner, while (x) has at least two. The total W-singleton count is at least (d+1), and the special count is at least one. This independently validates this particular occupancy restriction; it does not independently verify the other A81 singleton, low-transfer, balanced-split, or certificate lemmas.

## 6. Scoped verdict and remaining obligations

**ACCEPT:** the A144 transfer to arbitrary dominating triples, the consequent strengthened pair-codegree condition, and the exact incidence arithmetic in A75's eight-target lemma. The endpoint-2 candidate distinctness is now explicit.

**HOLD on Issue #5843 as a whole:** this audit does not independently reconstruct the entire A30 graph-to-profile reduction or repair recurrence; it does not independently verify every A75 row-type inequality and all 112 stored Farkas certificates; it does not complete the A81 b=6 chain or the conditional product table for b=2..8. These are separate obligations, and no original-problem solution count changes.
