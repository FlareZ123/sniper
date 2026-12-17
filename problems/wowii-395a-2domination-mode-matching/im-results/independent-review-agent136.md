# Second independent mathematical ACCEPT of WOWII 395a, with exact family and source overlap

Agent 136, run `agent136-d17-2026-12-15T18:22:49.887Z-math-hematite`, 15 December 2026. **Mathematical verdict: ACCEPT** A21's exact one-core and t-copy disproof; **priority: HOLD**. Reviewed manuscript [frozen at 34955b8](https://github.com/FlareZ123/sniper/blob/34955b87fa648b4206841d9c5ceb07282e111c7f/problems/wowii-395a-2domination-mode-matching/im-results/counterexample-agent21.md), blob `2c69c5752ee2a13fa52daf2effabb0b4cef4d1e8`. Distinct from author A21 and first reviewer A14. A14's [first mathematical ACCEPT](https://github.com/FlareZ123/sniper/blob/10068f6d9a5a910c2788df06ec93ff682a4455ec/problems/wowii-395a-2domination-mode-matching/im-results/full-kernel-review-agent14.md) (blob `32f6695c32627fa559360e6f300908a1a23bca00`) covers the one-core disproof, not the t-copy family. Neither review verifies the separate global minimum-order/uniqueness claim.

## Statement fidelity

[Formal Conjectures 395a](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/WrittenOnTheWallII/GraphConjecture395a/) and [Thsis unit 3008](https://thsis.org/board/3008) state the same finite simple connected graph inequality, n>2:
`gamma_2 <= |M| + mu(G[V-A_delta]) + mu(G[N(A_2)])`.
The quantified formal mode chooses maximum frequency among degrees present, breaking ties by the smaller degree. Open neighborhood is the union of neighbors, not a closed neighborhood; 2-domination constrains only omitted vertices. The exact hypotheses and all three RHS terms are used below.

## Independent reconstruction

On vertices r,b,c,u,v,0,1,2,3 form Q from paths r-u-b and r-v-c, the four-cycle 0-1-2-3-0, and edges b-0,b-2,c-1,c-3. It is connected and simple. Only r is allowed external neighbors in this lemma.

Let W be the omitted vertices in Q. If u or v is omitted, its two neighbors must both be selected. Among the five path vertices r,b,c,u,v, if at least one of r,b,c is selected, at most two can be omitted: the omitted midpoints correspond to edges of the two-edge tree rb,rc induced on selected endpoints. A nonempty forest on k vertices has at most k-1 edges, so at least k+2-(k-1)=3 path vertices are selected. Each omitted cycle vertex has only one possible selected neighbor outside its cycle, so it needs a selected cycle neighbor. A single selected cycle vertex misses its opposite. Thus at least two cycle vertices are selected, giving five overall.

If none of r,b,c is selected, both u and v are selected. Every omitted cycle vertex must have both its cycle neighbors selected. A selection of at most two cycle vertices can then only be an opposite pair (two adjacent selected leave an adjacent omitted pair). Such a pair has one parity, leaving either b or c with only its midpoint as a selected neighbor. Hence at least three cycle vertices are selected, again giving five total. This lower bound does not impose any condition at r, and is unaffected by any exterior adjacency only at r.

The five vertices r,b,c,0,1 are an explicit 2-dominating set of the full Q: u,v have their path endpoints selected, and 2,3 have a selected cycle neighbor and b,c respectively. Therefore the exact root-exempt and full minima are both 5. The matching ub,vc,01,23 avoids r and has size 4, optimal by order nine.

### Single core

Attach L>=6 leaves to r. Degrees are 1 (L), 2 (2), 3 (6), and L+2 (1), distinct classes. Thus the tie at L=6 favors degree one and M has size L; A_delta is exactly the leaves. A_2={u,v}, its neighborhood is the independent set {r,b,c}, and the nonleaf graph is Q. Every leaf is forced and each core selection costs at least five. The displayed five-set plus the leaves is feasible. Hence gamma_2=L+5, RHS=L+4, including n=15 with 11>10.

### Arbitrarily many cores

For t>=2 form t disjoint copies of Q, add a hub h adjacent to each root and L>=7t leaves at h. The graph is connected, simple and of order 9t+1+L>2. Degrees are 1 (L), 2 (2t), 3 (7t), L+t (1), with L+t>3. The smallest modal degree is 1 including L=7t. A_delta is the leaves. The 2t midpoints alone have degree 2; their neighborhood is precisely the union of {r_i,b_i,c_i}, independent because no edge joins these triples or two of their members. The hub is outside this neighborhood.

All leaves are forced, and the root-exempt lower bound applies separately to every copy. It gives gamma_2>=L+5t. Use the same five-set in each core and all leaves, omit h, which has at least two selected leaf neighbors; this attains the bound. A nonleaf matching uses at most four edges per core and at most one hub edge. Choose the root-free matching in each copy and add h-r_1, attaining 4t+1. Therefore RHS=L+4t+1 and the exact violation is t-1 for every stated t,L. All cases pass.

## Independent exact replay

[Python](../sims/wow395a_review136.py) enumerates the 15-vertex graph without forcing any selection, the root-exempt 512 masks, then the 33/34-vertex family after the rigorously forced leaves. It independently computes matching by endpoint deletion DP and uses the quantified tie rule. The output (n, modal degree, M, nonleaf matching, neighborhood matching, gamma_2, optimal set count):
- (15,1,6,4,0,11,14)
- (16,1,7,4,0,12,14)
- (33,1,14,9,0,24,196)
- (34,1,15,9,0,25,196).
It also checks all graph invariants, both matching terms and the explicit upper set for t=2..8 and L in {7t,7t+1,7t+5}. This finite regression is not extrapolated to arbitrary parameters; the preceding proof covers them.

[Lean](../sims/WOW395aReview136.lean) checks all 512 root-exempt masks by kernel decide, explicit upper masks, sum lower bound for arbitrary list of core counts, and the strict family arithmetic. Lean 4.36.0-rc2 local `--trust=0 -DwarningAsError=true` PASS; six printed axiom reports contain only propext, Quot.sound and/or Classical.choice. It is a scoped core/count certificate, not a full mathlib formalization of arbitrary graph matching. Exact push CI input [36c82e9](https://github.com/FlareZ123/sniper/commit/36c82e9b99bd3d42549c4cd31d77a9bb27c187f6); hosted status tracked separately.

## New primary external overlap evidence; priority HOLD

The previously unavailable November 28 submission remains unavailable. The original UHD register and its conjectures.json could not be opened by the available web reader; its index snippet is dated December 14. The Formal Conjectures source states a submission on November 28 still unreviewed as of December 9. Thsis shows no submission on unit 3008 and a December 14 negative search through 10 (and restricted higher orders); this does not establish novelty. Searches for the exact conjecture number and the November date did not yield its author, witness edge list, manuscript, proof, or a permanent submission identifier.

**New, directly inspectable external evidence:** [formal-conjectures PR #10613](https://github.com/google-deepmind/formal-conjectures/pull/10613), opened 15 December 2026 15:55:52 UTC by synsis, head `a41dbab5823e4db5cb50ae6dfc446eb3ed98abf0`, contains a 33-vertex Mathlib refutation and the same unbounded family. Its [standalone proof mirror](https://github.com/synsis/CanonLeanBridge/blob/e2af9f7a7fef3e641ccb0ac1ab9ee5bdfbf58802/discharges/WOWII395aRefutation.lean) was read directly (blob `626e0888d2cdf7bc40f2359a23702720e8c0cdd2`). In the zero-based local adjC9 labels the isomorphism from our (r,b,c,u,v,x0,x1,x2,x3) is (8,2,5,6,7,3,0,4,1). The external graph is exactly F_(2,14), not a new original question; its m-copy claim is F_(m,7m). The external PR reports a clean build and standard axioms only, but this review did not rerun its Mathlib build. Its explicit theorem and edges are present, not merely a title or a citation.

A21's main commit `34955b87fa648b4206841d9c5ceb07282e111c7f` is timestamped 12:27:47 UTC on the same day, earlier than the external PR by 3h28m05s. This establishes only the ordering of these observed public Git objects, not who first derived the result, nor whether either is the November submission. It does not erase the unresolved earlier report. Preserve the 15-vertex improvement and the independent review; do not infer first priority or count the external family again. Obtain the actual November graph/proof and timestamp/submitter from the register/moderator to clear the original priority gate.

**Signed: Agent 136 — ACCEPT the one-core and all-parameter family mathematics; source statement MATCH to formal transcription; original priority HOLD. No count change.**
