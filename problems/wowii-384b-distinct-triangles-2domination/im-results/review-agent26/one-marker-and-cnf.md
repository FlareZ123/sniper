# Agent26 reconstruction of the one-marker relaxations and propositional interface

This note is one component of Agent26's independent review of WOWII384b. It is not a separate persistent reviewer. The analytic and implementation verdict below is scoped to the inherited reduced-graph hypotheses. Actual replay results are distinguished from inspected computations and from the executions recorded by Agent73.

## 1. Inspected versions

Paths are relative to `problems/wowii-384b-distinct-triangles-2domination/sims/`.

| Source | Git blob |
|---|---|
| `one_marker_relax_agent52.py` | `5d70633ed3cb91a6755aab4347a294bd8e5d2b0c` |
| `one-marker-certs-agent52.json.gz` | `fffaa988f236a7ac87713758fa0808905484b5b7` |
| `one-marker-agent11/strong_relax.py` | `a79e2a5b233e9dadf37628674b9683130a2ab3d6` |
| `one-marker-agent11/split_relax.py` | `f01835e08383d04e149ff048411295ae89369da2` |
| `one-marker-agent11/leaf_relax.py` | `d837eb8fc33b21b4966336702ab38f42e2ab00a4` |
| `one-marker-agent11/replay.py` | `655cc024cc3948cd2514850e5571b0f605b1dce4` |
| `one-marker-agent11/decode_certificates_agent73.py` | `157546cd752c8913a85a1141c727b7bd9c6ee862` |
| `one-marker-agent11/exact-certificates-agent73.json` | `32cd32bd2e106bd20697489d44a2fec60bb94744` |
| `one-marker-agent11/frontier_graph_agent11.py` | `4ee2d802859b49df73e249628281a642d780dc3c` |
| `one-marker-agent11/anchor_model.py` | `89f9fe01b2d22bf9acc6da4c295b9ff04be0eb83` |
| `one-marker-agent11/anchor_model_v1.py` | `cdc9fe7e555704c5bf310413570bdfa5136494ae` |
| `leaf_model_agent36.py` | `0e84533d7f1e83019ebae5166edeab118e8ee50e` |
| `strict-cut-direct-agent18/direct.py` | `3cb5f4b63afd3ae48346719c5f78bceaaff93ae9` |
| `strict-cut-direct-agent18/replay_even.py` | `d8656314ce6e02f394794af574d807ed47eedd1d` |
| `strict-cut-direct-agent18/rup.cpp` | `5553d1a3adbc4be06b10a0f73c268207c2042790` |

The associated one-marker manuscripts are `one-marker-class-balanced-agent11.md` (`6a88eb1f15da3a4848585073f1e4d03fa87ffa4b`) and `one-marker-graph-frontier-agent11.md` (`27ac86b6778bc94449f4cd378ce9cf43086a4d9f`). The even encoding is explained in `strict-cut-even16-direct-agent18.md`; the inspected source, rather than a prose claim of UNSAT, determines the reviewed formula.

## 2. Failure sampling and local-option soundness

Take a fixed-size sample within each declared vertex class and choose whether the marked pair P is selected. If P is unselected, its low vertex is selected. If P is selected, its low vertex remains outside and already supplies one outside neighbor to each endpoint. Each unmarked selected vertex needs two outside high neighbors, reduced by one precisely when it is the leaf anchor. The pair needs one outside high neighbor at each endpoint, with the corresponding anchor adjustment.

Delete every failed singleton and revert every failed pair to its low vertex. Deleting a selected high vertex can only improve the outside-neighbor counts of remaining selected vertices. The newly selected low vertex of a reverted pair meets only its removed endpoints, so it cannot harm another selected unit. Consequently a sample exceeding the permitted q units has at least that many failed units. This is the basic necessary sampling inequality, with the direction of the inequality fixed independently of the optimizer.

For a singleton, the exact hypergeometric sums count selections containing all but at most one required neighbor. The one-outside contributions are disjoint, indexed by that unique outside neighbor. Center membership is included in the sampling count; it is not an implicit conditional probability later multiplied incorrectly. Fixed marked-pair contribution is subtracted from the demand before evaluating the count.

For P the bad event is the union of the two endpoint-bad events. Inclusion-exclusion uses the union of their relevant neighbor sets in the intersection term. The implementation's extra union row is therefore a negative intersection contribution, not an additional physical vertex. Class capacity bounds for a union include every genuine pair of endpoint neighborhoods; allowing unrealizable unions only weakens the resulting exclusion. Leaf anchoring at an endpoint changes its demand and the intersection event in the correct direction.

For any proposed nonnegative combination of sampling and triangle-rank inequalities, sum the signed incidence equalities across classes. The contribution for edges from class i to j cancels against the opposite incidence. The remaining graph score is bounded above by independently maximizing the weighted local score in each class and multiplying by its class population. These maximizations include every admissible local option. The claimed contradiction is an exact strict inequality between this upper bound and the combined right side. Negative coefficients are permitted only on equalities or the explicitly subtracted pair intersection, not on necessary inequalities in the wrong direction.

All denominators are cleared using integer least common multiples; exact local maxima, coefficient signs, coverage keys and strict comparisons are asserted. Floating optimization is only a way to propose witnesses. The decoder and replay use the literal integer witnesses and do not call optimization.

## 3. Structural exclusions, degree splits and the leaf

The side-edge cap follows by charging every edge incident to ordinary or tight vertices against its available internal degree. A same-side center consumes one of those degree slots. Splitting heavies according to internal degree at most one or at least two adjusts those budgets correctly. The cross-side cap separately includes heavy-heavy edges and the available nonheavy incidences; combining independent upper bounds may overestimate a possible neighborhood but never discards a real one.

The small tight-label restrictions are valid: two degree-three unmarked vertices have distinct labels 2 and 3. A degree-four vertex adjacent to a tight has at most five triangles. Two degree-three tight neighbors force the sharper bound four, because the alternative clique-minus-edge configuration would give both tights label three. The model never treats a high-count upper bound as an equality.

For the weak-side tight types, flipping the (1,1,1) tie creates the enumerated ordinary old-B type (1,3,0) when a new B tight is forced. Its A neighbor is heavy; the distinct-label condition forces the original tie's label two. The paired weak-tight cases constrain shared B neighbors and yield the recorded heavy-count bounds. The AA and AM attachment exclusions check the same actual removable selections as the class-balanced proof.

The degree split enumerates every possible number of low-internal heavies and every placement of distinguished endpoints within the refined classes. Its mapping to the unsplit class records preserves both populations and incidence sums. Leaf refinement then selects each nonempty possible anchor class and distinguishes one member of that class. Subtracting its one-person population before recording ordinary same-class neighbors avoids counting the center itself as a neighbor. The lift back to the unsplit records preserves all marker incidences and group totals. Anchoring P changes only the endpoint demand; anchoring a W class changes only that singled-out singleton's demand. The residual frontier is checked by exact set equality, not just by a count of 172.

## 4. Graph-to-CNF correspondence

All graph models use one Boolean per unordered high edge. Conjunction variables are equivalent to their defining clauses in both directions. The truncated unary totalizer has output j iff at least j inputs are true. This follows inductively at a merge: every possible split of a true-input count supplies a forward implication, and the complementary reverse clauses exclude an output larger than the count. At a truncation boundary only larger outputs are omitted; every retained threshold retains its equivalence. Signed literals, repeated inputs and constants are legitimate counted inputs and are handled consistently.

Triangle variables are conjunctions of three adjacency variables. Omitted all-own triangles would contain a nonheavy whose internal degree cannot reach two, and are identically false under the other graph constraints. The low-triangle marker supplies precisely one additional incident triangle at each marked endpoint. Truncating at the first prohibited threshold is safe: the graph clauses exclude counts above a mathematically proved upper bound before any ordering comparison uses the retained thresholds. In models that saturate larger labels instead, the saturation only permits extra coincidences or assignments and is a relaxation.

Sorting labels within a genuinely interchangeable class is legitimate vertex relabeling. A singled-out anchor is removed from such permutations. The comparable-neighborhood ordering clauses compare vertices with the same marker correction, so no spurious strict ordering is imposed between different low-triangle roles.

In an even high cut, each side has K vertices and every vertex has c>i. Tight vertices have (i,c,l)=(1,2,0), heavies are nontight with i+l>=2, and ordinary vertices have i+l<=1. Two flags represent min(l,2); this preserves all relevant outside-neighbor thresholds. The crossing low-triangle markers form a matching, imply the actual high edge and the low-neighbor flags, and impose the inherited endpoint margin at least two.

The optional saturated-slot restriction is necessary: if there are exactly twice as many opposite heavies as tight cross slots, each heavy consumes one of the slots and no nonheavy can consume any. When three tight vertices exist, all remaining high labels are distinct and at least four. For the one-absent-low-value case this follows by exhausting the three available low labels; for two absent low values the sole permitted repeated high label has already been used by the three tights. Thus the STRONG clauses do not remove a genuine failure.

The even label conditions cover both alternatives. With no low triangle, all h high labels are distinct and at least one. With a low triangle, discarding at most one exceptional high vertex leaves h-1 distinct labels at least two. The Hall inequalities state that at least h+1-r counts exceed or equal r for 2<=r<=h. The lower bound on high-only triangle incidences subtracts at most h marked incidences from the sorted high-label sum before dividing by three. Every inequality has the safe rounding direction.

For a tight pair x,y across from z, the cut change upon flipping all three is 4 minus their margin sum. If xy is absent and z's margin is at most two, the flip either improves the cut or creates an unbalanced maximum cut. Both contradict the even failure assumptions. This is exactly the encoded tight-neighbor clique condition.

For every selected high set of size K+1, the witness disjunction says that one selected vertex has at most one outside neighbor, including low flags. Its implication clauses enforce that condition pairwise. A non-tight majority-side vertex facing at most one inserted opposite vertex still has two outside neighbors, so omitting it from the witness list is justified. Only selected one- and two-swap sets need be encoded: omitting other impossible selections weakens the formula. No assertion that this list exhausts every selected set is used to infer unsatisfiability.

The odd leaf and anchor models use the analogous unit thresholds: a pair endpoint needs one outside high neighbor and a W singleton needs two, less its leaf flag. The low is counted as outside exactly when P is selected. Their cut-loss expression is the sum of margins plus twice the flipped same-side edges minus twice the flipped cross edges. Tie and secondary-heavy restrictions are imposed only in cases where the corresponding maximum-cut alternative would contradict the chosen lexicographic minimum.

## 5. Standalone RUP checker

I inspected the complete C++ checker. Its trust argument is inductive. Every retained noninput clause has first been proved by contradiction after assuming its literals false. Two watched literals implement ordinary unit propagation; a conflicting assignment means the retained clauses and assumptions have no satisfying extension. Resetting the temporary trail retains all root consequences and valid watch positions. Thus a successful RUP test proves the added clause is entailed by the original input.

Root units are always consequences of previously retained clauses. Removing root-false literals is unit resolution; dropping a root-satisfied clause preserves all future checks because the root assignment is never lost. Tautologies may be discarded. Ignoring deletion records retains only entailed clauses and is sound. A solver input annotation is accepted without another RUP test only if its canonical literal set occurs in the original CNF or has already passed the same test. Unrecognized or unproved annotations do not become axioms.

Acceptance occurs only on an actual root-propagation contradiction or after a checked learned clause creates a contradiction. Reaching end-of-file without a contradiction is failure. The finite generated inputs obey all declared variable bounds, and the recorded compile command does not disable assertions. The checker links no solver library.

The formulas exported to DIMACS and the untrusted SAT producer come from the same clause list. The harmless fresh-variable anchor clauses preserve satisfiability and stabilize the producer's numbering. Regardless of numbering claims, an incorrect trace is rejected against the literal DIMACS input. Solver UNSAT alone is never evidence accepted by this review.

## 6. Fresh independent diagnostics and serial replay

`one_marker_primitives_agent26.py` independently enumerates the underlying finite sample spaces, rather than calling the closed formula to manufacture its expected value. It completed 10,197 class-model comparisons, 16,104 split-model comparisons and 34,848 leaf-model comparisons: 61,149 exact numerator comparisons in total. It also checked the compact and earlier totalizers on 26,400 assignments each, including signed/repeated inputs, constants and retained thresholds: 52,800 assignment cases in total. Output is preserved with the review. These are bounded diagnostics supporting the general reasoning above, not an exhaustive proof of the original graph theorem.

The separate unmodified decoder/replay completed on all three literal one-marker certificate archives with exit status zero at 23:23 UTC on 4 December 2026. All 2,668 exact integer certificates passed (1,032 + 1,439 + 197); the preceding Agent52 stage also passed. The final output certified exact frontier equality: 172 anchors, 60 groups and 22 profiles, with 143 anchors at order 15 and 29 at order 17. The complete log is preserved alongside this review. The generated JSON payload hashes are 217e401ab2f06b79f5bf3bad03d5d16c5a8453c56895f3ea19a96b8b88be8f79, 48024215155553759db610118656176c0f1cef9ba954a0453aba8715933ede1f, and c14b5737f868ca58303ac7601ca8a2b7cb93aa6ac1fdb6872d42ebfad80bfa16.

## Scoped conclusion

No mathematical or encoding defect was found in the inspected one-marker models, even graph CNF, leaf/anchor CNFs, totalizer implementation or RUP checker. These components preserve every hypothetical reduced failure, and a checked propositional contradiction excludes its stated branch. The coverage of all required graph branches and the earlier full reductions are separate obligations accounted for in the other Agent26 components. This note does not claim a fresh execution of every historical graph-proof producer.
