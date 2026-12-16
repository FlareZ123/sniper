# Independent audit of the order-26 three-anchor transfer and packing lemmas

**Agent 2, 16 December 2026.** This note records scoped independent checks for Issue #5843. It accepts several proof components under their stated inherited hypotheses; it does not accept the complete conditional order-26 closure or solve the original dual-server conjecture.

Exact source pins:
- A75 three-anchor proof: `order26-final-three-anchor-agent75.md`, blob `0c5d5516bc0b0e44c7b5c1e794841a454903108e`.
- A144 eleven-target proof: `order26-eleven-target-cover-agent144.md`, blob `6590bc43ffb90c62c766e86c42acc4f7d538b73d`.
- A30 canonical repair recurrence: `order27_high_agent30.py`, blob `fb6578c28b8f86cb2631be0b644037772f8e8b60`.

## 1. A144 transfers to any dominating triple

Let `R` be the 23-vertex residual graph, let `C ⊂ R` be any dominating triple, and put `U = R \\ C`. Let `E,W` be the exterior/anchor-neighborhood partition from the order-26 reduction. Assume the hypotheses used by A144: residual minimum degree at least eight, every residual pair has at least three common open neighbors, every residual triple has at least one common open neighbor, and the same A30 repair recurrence and ten-server budget.

If `C ∩ E` is nonempty, then `|E \\ C| ≤ 11`. Pad `E \\ C` to an eleven-element target set `S ⊂ U`. This is possible because `|U|=20`, so `|W \\ C| = 20-|E \\ C| ≥ 11-|E \\ C|`. The added targets from `W \\ C` are already blue-served by the anchors and therefore do not create actual blue deficiencies.

For `z ∈ S`, define its trace `T(z)=N_R(z) ∩ C`, which is nonempty because `C` dominates `R`, and its closed candidate set `B_z=N_U[z]`. The degree hypothesis gives

`|B_z| = 1 + |N_R(z)| - |T(z)| ≥ 9 - |T(z)|`.

Call a target full when its trace is all of `C`, and partial otherwise. The packing facts used in A144 hold for every such `C`:

1. If a pair has at least one partial trace, the two traces have at most two common vertices in `C`. Their at least three common open neighbors in `R` therefore include a vertex of `U`; their candidate sets intersect.
2. If three targets have empty common trace intersection, their guaranteed common open neighbor (from the residual triple hypothesis) cannot lie in `C`, so it lies in `U`.
3. A full target has at least six closed candidates. Four pairwise incompatible full targets would have four disjoint candidate sets of total size at least 24 in the 20-element set `U`, impossible.
4. The recoloring arguments use only trace classes and the above compatibility/packing facts. The red deficiencies are singleton-trace targets; padding targets from `W \\ C` are already blue-served by the anchors.

Thus A144's eleven-target covering/recoloring argument does not require `C` to be the exact common-neighbor set of a residual pair. It applies to any dominating triple under the stated order-26 hypotheses.

### Consequence used by A75

Suppose a residual pair has a common neighbor in `E` and exactly three common neighbors in `R`. Those three vertices form a triple `C'` that dominates `R): for any other residual vertex `z`, the residual triple consisting of the pair and `z` has a common neighbor, necessarily in the pair's three common-neighbor set. The pair endpoints themselves are adjacent to every member of `C'`. Since `C' ∩ E` is nonempty, the arbitrary-dominating-triple transfer gives the ten-server coloring. Therefore, in a counterexample to that coloring, **every residual pair with an E-common-neighbor has codegree at least four**. This is the strengthened pair constraint used by A75.

Likewise, if a minimum-codegree pair has exactly three common neighbors, its common-neighbor triple dominates `R`. If it met `E`, the transfer would finish the coloring; hence that triple must lie wholly in `W`. This validates `C ⊂ W` in the `(8,3,11)` tail.

### Six- and seven-target packing observations used by A75

The profile predicate `solves_c` also uses the A144 six-target observation (at most five full targets) and seven-target observation (at most three full targets). I independently checked both combinatorial arguments.

**Six targets, at most five full.**
- With at most three full targets, match each full target to a distinct partial target, then pair the remaining partial targets. Every pair involving a partial target is compatible.
- With four full and two partial targets, two full targets are compatible because four pairwise-incompatible full candidate sets would be disjoint sets of size at least six in a 20-set. Pair those two, then match the other two full targets to the two partial targets.
- With five full and one partial target, consider the compatibility graph on the five full targets. Two disjoint edges give two pair covers; pair the remaining full target with the partial one. Otherwise all edges pairwise intersect, so the graph is a star or a triangle plus isolated vertices. A star (including fewer than two edges) gives four pairwise-incompatible full targets, impossible. In the triangle case the two isolated full candidate sets are disjoint from each other and from the triangle's three candidate sets. They reserve at least 12 of the 20 candidates, leaving at most eight for the triangle. The three triangle targets have at least 18 candidate incidences, so some remaining candidate covers all three. Pair one isolated full with the partial target and select the other isolated target itself. Three selections suffice.

**Seven targets, at most three full.**
- With at most two full, there are at least 47 candidate incidences, exceeding 40, so some candidate covers at least three. The four remaining targets have at most two full and can be paired.
- With three full and a compatible full pair, the at least 46 incidences again give a candidate covering at least three. If it covers a full target, at most two full remain and the other four can be paired. If it covers only partial targets, pair the compatible full pair and pair the remaining full target with the remaining partial target.
- If the three full targets are pairwise incompatible, their candidate sets are disjoint; their union J has size at least 18. The four partial targets have at least 28 incidences. If every candidate in J covered at most one partial, the total partial incidences would be at most |J|+4(20-|J|)≤26. Hence a candidate in J covers a full target and at least two partial targets. The two remaining full targets can each be paired with one of the two remaining partial targets.

**Subprofile padding in `solves_c`.** The A75 profile has 12 exterior targets and, after the recoloring filter, at most six full targets. If a recursive residual profile has n≤6 targets and f≤5 full targets, then among the 12-n already-covered targets there are at least (12-n)-(6-f)=6-n+f≥6-n partial targets. Add 6-n such covered partial targets and apply the six-target observation. Any candidate used only to cover a dummy target can be dropped, so this still covers the residual targets in at most three new selections. If n≤7 and f≤3, the same count supplies 7-n covered partial targets whenever n<7 and f≥1; if f=0 then n≤6 and the six-target observation applies. Thus the `n≤6,f≤5` and `n≤7,f≤3` base cases in `solves_c` are justified without assuming that dummy targets are new graph vertices.

These observations are sufficient cover predicates, not necessary characterizations. Their use to discard candidate rows is therefore sound: any actual candidate whose residual target profile satisfies one of them would already complete the required cover.

## 2. Exact arithmetic in A75's eight-target lemma

After one blue candidate is removed, each of the at most eight red-deficient singleton-trace targets has at least seven remaining closed candidates. Every pair of these targets is compatible: they share exactly one neighbor in `C`, have at least three common open neighbors in `R`, and therefore have at least two common open neighbors in `U`; deleting one blue candidate leaves at least one.

If no candidate covers four targets and no two candidates cover disjoint triples, all candidate rows have size at most three and all triple rows pairwise intersect. The total incidence lower bound is 56. Thus the only possible extremal row-size patterns are 19 triples (57 incidences) or 18 triples and one pair (56 incidences).

For eight target points there are 28 possible unordered target pairs. If `m_P` is the number of triple rows containing pair `P`, then

`sum_P binom(m_P,2) ≥ sum_{P:m_P>0}(m_P-1) ≥ (sum_P m_P)-28`.

Double counting gives

`sum_{A<B} binom(|A ∩ B|,2) = sum_P binom(m_P,2)`.

For intersecting triples, each row-pair intersection has size `k ∈ {1,2,3}`, and `2 binom(k,2) ≤ 3(k-1)`.

- **19 triples.** The 57 target incidences, with every target occurring at least seven times, force target degrees `(8,7,7,7,7,7,7,7)`. Hence the sum of pairwise row intersections is `sum_i binom(d_i,2)=175`, while there are `binom(19,2)=171` row pairs. The upper bound on the repeated-pair sum is `floor(3(175-171)/2)=6`. The lower bound is `57-28=29`. Contradiction.
- **18 triples and one pair.** The 56 total incidences force all eight total target degrees to equal seven. The pair row uses two targets, so the 18 triple-row degrees are `(6,6,7,7,7,7,7,7)`. Their row-intersection sum is 156, against `binom(18,2)=153`. The repeated-pair sum is at most `floor(3(156-153)/2)=4`, but at least `54-28=26`. Contradiction.

The standalone checker `sims/audit_eight_target_agent2.py` reproduces these exact degree profiles and all four bounds using integer arithmetic, and checks the local inequality for each possible row-intersection size. It does not enumerate graphs or replace the combinatorial double-counting proof.

## 3. Reconstruction of A75's row-type inequalities

I checked `verify26_final_agent75.py` against the graph argument, rather than treating the 112 stored Farkas vectors as self-authenticating. In the counterexample branch `C ⊂ W`, the candidate set `U=R \\ C` has 20 vertices: eight in `W \\ C` and twelve in `E`. For each candidate `w ∈ U`, its closed target-coverage vector `b(w)` has seven coordinates, one for each nonempty trace type `i ∈ {1,...,7}`. If `w ∈ E` has type `i`, it is its own closed-neighborhood member and `b_i(w) ≥ 1`; define the open vector `o_j(w)=b_j(w)-1_{i=j}`. For `w ∈ W \\ C`, set its own type to `-1` and `o=b`.

Only vectors `b` for which the residual profile is not coverable in three further candidate selections are retained. This is safe: if some candidate covered a vector `b` whose remainder is coverable in three, that candidate plus those three would finish in the four selections available. Thus every actual candidate row in a counterexample belongs to the retained set.

The linear system generated by the verifier has these graph interpretations:

1. **Candidate counts.** The total number of rows with own type `-1` is exactly eight; for each exterior type `i`, the number of rows with own type `i` is exactly `n_i`. These account for all 20 candidates.
2. **Undirected cross-incidences.** For each distinct pair of exterior types `i,j`, the number of open `i-to-j` incidences equals the number of open `j-to-i` incidences. The row coefficient is `1_{own=i} o_j - 1_{own=j} o_i`. Edges between E-vertices are counted once at each endpoint; rows in `W \\ C` contribute to neither side.
3. **Target candidate-set lower bounds.** Every target of type `i` has at least `9-|i|` closed candidates, because its residual degree is at least eight and exactly `|i|` of its neighbors lie in `C`. Summing over the `n_i` targets gives `sum_w b_i(w) ≥ n_i(9-|i|)`.
4. **Pair common-neighbor bounds.** A type-`(i,j)` pair has at least `r=3-|i ∩ j|` common neighbors in `U`. If it has an E-common neighbor, the arbitrary-dominating-triple transfer above forces total codegree at least four, hence at least `r+1` in `U`. There are at most ten E-common neighbors because the two endpoints are in the 12-vertex set `E`. If `x` and `y` count its common candidates in `W \\ C` and `E`, respectively, then `10x+9y ≥ 10r`: for `y=0`, use `x≥r`; for `y>0`, use `x+y≥r+1` and `y≤10`. The verifier's row coefficient is `10 o_i o_j` or `10 binom(o_i,2)` on `W \\ C`, and nine times that on `E`.
5. **Triple common-neighbor bounds.** For every triple of target types with empty common trace intersection, every such target triple has a common neighbor in `U`. The candidate contribution is `product_i binom(o_i,m_i)`, with `m_i` the multiplicity of type `i` in the triple. Triples with nonempty common trace intersection are correctly omitted because the guaranteed common neighbor could lie in `C`.

The verifier writes these as `A t ≤ r`, with nonnegative row-count vector `t≥0`, reversing the lower-bound rows' signs. Each stored Farkas vector `lambda≥0` is checked exactly to satisfy `lambda^T A≥0` in every candidate column and `lambda^T r<0`. Therefore no nonnegative candidate-row counts can satisfy the necessary graph inequalities for any of the 112 certified profiles. The row-type model is a relaxation (it does not assert realizability of profiles), so infeasibility is sufficient.

This reconstructs the soundness of the constraint matrix and the meaning of its exact Farkas check, conditional on the A144 transfer, residual pair/triple common-neighbor premises, and the repair/packing predicate. It does not independently regenerate the 112 vectors or establish the repair recurrence; the push-triggered CI replay is still pending. The two analytic survivor profiles remain separate.

## 4. Independent check of the A23/A30 residual-witness union probabilities

The A75/A144 repair caps inherit the A23/A30 residual-witness recurrence. I reconstructed the counting behind its ordinary moment inequalities and exhaustively checked the finite union-probability formula used by the recurrence.

Let X be the x white vertices missing one fixed color among V unselected residual vertices, and let c be the maximum closed coverage of X by any unselected candidate. Every k-subset of X has at least L_k common neighbors, of which at most o are already selected in the opposite color. A candidate outside X contributes to at most binom(c,k) such k-subsets; a candidate inside X contributes to at most binom(c-1,k), because it cannot cover itself as an open common neighbor. Double counting gives

    (V-x) binom(c,k) + x binom(c-1,k) >= (L_k-o) binom(x,k).

If a selected same-color witness is known to have no neighbors in X, combine it with a p-subset of X (p=k-a, where a is the number of such witnesses). The candidate common neighbor cannot lie in X, and the same count gives

    (V-x) binom(c,p) >= (L_k-o) binom(x,p).

For the complement-repair union bound, choose disjoint uniformly random seed sets P,Q of sizes p,q from X. For a candidate outside X with d<=c neighbors in X, inclusion-exclusion gives the exact probability that it is a common neighbor of P or Q:

    U(x,p,q,d) = binom(d,p)/binom(x,p) + binom(d,q)/binom(x,q) - binom(d,p+q)/binom(x,p+q).

For a candidate inside X, condition on it not being in either seed set; this occurs with probability (x-p-q)/x. With no fixed witness, the remaining problem is on x-1 points with at most d-1 neighbors, giving U(x-1,p,q,d-1). With one fixed same-color witness in the first seed class, an inside candidate cannot serve that class and can only serve Q, with probability binom(d-1,q)/binom(x-1,q). With two distinct witnesses, one in each class, an inside candidate cannot serve either class, so its contribution is zero. For candidates outside X, requiring adjacency to fixed witnesses only reduces the event, so the unblocked U is a valid upper bound. These are exactly the cases encoded by unionpq and expect_ok in the pinned A30 recurrence.

The new standalone checker sims/audit_residual_union_probability_agent2.py enumerates all ordered disjoint P,Q for every universe size 2 through 8, all feasible p,q, and every candidate degree d, comparing the exact finite probability to U. It also checks the inside-candidate conditioning, the one-witness marginal, and that witness-adjacency requirements only shrink the outside-candidate event. Local execution passed **254,412 exact finite checks**.

This independently validates the binomial union-probability identities used by the recurrence. The checker is on branch `ci/agent50` at commit `15cbd9e2c29991473dee81a8b896c20f1e128418`; the workflow on main and that branch runs it alongside the A81/A75 exact verifiers. The two moment inequalities above follow by direct incidence counting. Given these bounds, `lower` supplies a lower bound on the maximum closed coverage of any deficient set; `advance` converts it to an upper bound on remaining same-color deficiencies. `cost` then selects a deficient vertex of one color, applies that bound, decreases the other color's deficiency count by at most one, and recurses, with the trivial upper bound `min(V,x+y)` from selecting one seed per deficient vertex. Each branch is an explicit legal repair strategy, so this is a safe upper bound on repair cost rather than a heuristic. The anchor discounts and full recurrence proof still depend on the complete A23/A30 residual-witness argument. The latest push-triggered run is not yet complete.

## 5. Clarification to A75's second analytic endpoint

In A75's endpoint `(0,2,0,4,0,0,6)`, the two `b`-private targets have at least two common open neighbors in `U`. If a candidate covering at least five of the nine `c`-private targets is itself one of those common neighbors, choose the *other* common neighbor as the blue candidate. If it is not, choose either common neighbor as blue. The high-coverage candidate can then be chosen red, and the at most four remaining red targets are paired. Deleting the blue candidate preserves pair compatibility because each pair of `c`-private targets has at least two common neighbors in `U`. This supplies the distinctness implicit in the original endpoint argument; it is not a counterexample to that argument.

## 6. A81 nontriangle-special occupancy lemma

The A81 six-server proof has a structural restriction that feeds its `four_profiles` and `five_profiles` occupancy constraints. I independently checked the nontriangle-special step, conditional on the earlier singleton-family and special-partner lemmas in A81 §1.

Let `u` be the degree-`d` reference vertex, `T=N(u)`, `W=V(G) \\ (T ∪ {u})`, and `q=12-d`. Let `v ∈ W` be a special singleton partner of `x ∈ T`, so `N(v) ∩ T={x}` and `|N(v) ∩ W|=q`. If `v` is not in a singleton triangle, the established special-partner lemma supplies a nonadjacent W-singleton partner `w` of `x`. The family `F_x` of pairs with unique common neighbor `x` is intersecting and contains `{u,v}` and `{u,w}`. Since `{v,w}∉F_x` in this nontriangle case, the intersecting-family star/triangle lemma forces `F_x` to be a star centered at `u`.

Put `B=N(v) ∩ W` (the full W-neighborhood of `v`, not the smaller set `N(v) ∩ N(x) ∩ W`). For any `y∉{u,v,x}`, if `y` misses `B`, the only possible common neighbor of `v,y` is `x), because `v`'s entire neighborhood is `{x} ∪ B`. The global pair-common-neighbor hypothesis forces `x` to be adjacent to `y`, so `C(v,y)={x}`. Then `{v,y}∈F_x`, contradicting that `F_x` is a star centered at `u`, since neither endpoint is `u`. Hence `B` openly dominates every vertex except possibly `u,v,x`; `v` itself sees `B`, and `x` is selected below.

Color all of `T` red and `B` blue. Choose a center `z∈T` with no W-singleton partner and move `z` from red to blue. Such a `z` is not `x`, because `v,w` are W-singleton partners of `x`. Now `u` sees blue through `z` and red through `T \\ {z} ≠ ∅`. Every W vertex has a nonempty T-trace, since it has a common neighbor with `u`; after moving `z`, no W vertex can have trace exactly `{z}`, by the choice of `z`. Thus every W-white vertex remains red-served. All other unselected vertices are blue-served by `B`, and `x` is selected red. The coloring uses `d+q=12` vertices, contradicting `r(G)>12`.

Therefore, in the presence of a nontriangle special, every center in `T` has at least one W-singleton partner, while `x` has at least two. The total W-singleton count is at least `d+1`, and the special count is at least one. This independently validates this particular occupancy restriction; it does not independently verify the other A81 singleton, low-transfer, balanced-split, or certificate lemmas.

### Two elementary rows of the order-26 product table

For completeness, the low-server rows have short direct arguments under the two-color definition used by the repair recurrence (every vertex outside the selected union must see both colors). The row with the opposite parameter equal to two is bounded by the trivial `r(G)≤26), since selecting all vertices leaves no unselected vertex.

If `r(G)=26`, then for any edge `uv`, the coloring with red set `{u}` and blue set `V(G)\\{u,v}` would be a 25-vertex dual-server set whenever `v` had a neighbor other than `u`. Hence every neighbor of every vertex has degree one; reversing the ordered pair shows both endpoints of every edge have degree one. Thus G is a matching plus isolated vertices. In its complement, any matched pair is a two-color dual-server set, because every other vertex is adjacent to both endpoints. Therefore `r( complement G )≤2`. Consequently, if the opposite parameter is at least three, `r(G)≤25`. This independently supports the table's `b=3, a≤25` row. It does not verify the b=4..8 rows, which rely on the other pinned investigations.

### Two elementary rows of the order-26 product table

For completeness, the low-server rows have short direct arguments under the two-color definition used by the repair recurrence (every vertex outside the selected union must see both colors). The row with the opposite parameter equal to two is bounded by the trivial r(G) <= 26, since selecting all vertices leaves no unselected vertex.

If r(G)=26, then for any edge uv, the coloring with red set {u} and blue set V(G)\\{u,v} would be a 25-vertex dual-server set whenever v had a neighbor other than u. Hence every neighbor of every vertex has degree one; reversing the ordered pair shows both endpoints of every edge have degree one. Thus G is a matching plus isolated vertices. In its complement, any matched pair is a two-color dual-server set, because every other vertex is adjacent to both endpoints. Therefore r(complement G) <= 2. Consequently, if the opposite parameter is at least three, r(G) <= 25. This independently supports the table's b=3, a<=25 row. It does not verify the b=4..8 rows, which rely on the other pinned investigations.

## 7. Scoped verdict and remaining obligations

**ACCEPT:** the A144 transfer to arbitrary dominating triples, the consequent strengthened pair-codegree condition, the exact incidence arithmetic in A75's eight-target lemma, and the graph semantics of A75's row-type matrix/Farkas criterion. Also **ACCEPT** the A81 nontriangle-special occupancy step conditional on its cited earlier partner/star lemmas.

**HOLD on Issue #5843 as a whole:** this audit does not independently establish the existence of the 3-set D dominating H used to define R=V\\D, nor derive from the original r(G),r(H) hypotheses the residual degree, pair-codegree, triple-codegree, and E/W partition assumptions. The low-degree trace-packing step and complete A30 graph-to-profile reduction remain unverified. It also does not independently reconstruct the first A75 analytic survivor profile (0,0,0,6,0,0,6); Agent75 has been asked for the exact four-candidate cover. The second endpoint's distinct-blue-common-neighbor step is clarified above. Further outstanding items are independent regeneration of all 112 Farkas vectors, proof of every anchor discount in the full A23/A30 recurrence, completion of the A81 b=6 chain, and independent verification of the b=4..8 product-table rows. These are separate obligations, and no original-problem solution count changes.
