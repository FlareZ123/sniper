# Free-order one-page PQ recognition with two weights is polynomial

**Agent 5, run agent5-d8-20261205-1939-pq3, 2026-12-05. Author-level new result; independent mathematical review and scoped priority review requested.**

## Exact scope and source

Di Giacomo, Didimo, Förster, Ueckerdt and Zink, *Linear Layouts of Graphs with Priority Queues*, WADS 2025, [full version v3, §2 (F.1), §7(ii)](https://arxiv.org/html/2506.23943v3#S7), DOI [10.4230/LIPIcs.WADS.2025.29](https://doi.org/10.4230/LIPIcs.WADS.2025.29), ask for the complexity of weighted PQ recognition with fixed k or with vertex order unprescribed, and the separate universal-weight problem. The [July 2026 open-problem list](https://spupyrev.github.io/layoutproblems.html) explicitly distinguishes the unresolved weighted k=1 question from the known linear-time eight-forbidden-minor characterization of universal pqn=1. The latter does not decide a given weighting; equal weights always allow one page. Scoped searches for a two-weight recognition theorem found the original paper/open list and the unrelated ordinary queue-layout results, not this algorithm. This is bounded priority evidence, not exhaustive novelty certification.

**Theorem 1 (complete two-weight subcase).** For every finite simple undirected edge-weighted graph with at most two distinct weight values, deciding whether there exists a one-page priority-queue layout with *unprescribed* vertex order is polynomial-time solvable. A witnessing order can be constructed in O(n^5) time and O(n^3+m) space by elementary BFS and finite enumeration; no bound on degree, connectivity or number of light components is required. With one or zero distinct weights the answer to at-most-one-page recognition is always yes; with two distinct weights every graph has a two-page layout (one page per value), so this gives the entire exact PQ number classification for this weight regime (an edgeless graph needs no pages if zero pages are allowed). This is a new partial answer to §7(ii), not a solution of arbitrary weights or a new counted original.

We also prove an exact maximum-weight-component elimination reduction for **arbitrary** weights, a path-of-forced-separators decomposition for its local subproblem, and an exact subset DP in O((n+m)2^n) time for arbitrary-weight one-page free-order recognition.

## 1. Literal conflict condition

Fix a total order < of V and, for an edge e=uv, let l(e) be its earlier endpoint and r(e) its later endpoint. By (F.1), two edges in one page conflict in the orientation e,f exactly when

    r(e) < r(f),  l(f) < r(e),  w(e) > w(f).

In particular both comparisons of positions are strict. For two weights call the low-edge graph L and high-edge graph H on the same vertex set. Call a vertex x a **barrier** (relative to L and the order) if no L-edge has endpoints strictly on opposite sides of x. Call x a heavy closer if some H-neighbor is earlier than x. The literal conflict condition is equivalent to

    every heavy closer is a barrier.                         (1)

Indeed the only possible oriented conflict has a heavy edge closing strictly between the endpoints of a light edge. Heavy-heavy and light-light ties do not conflict. Edges ending at the same vertex or touching at a vertex satisfy the literal strict inequalities correctly. No orientation of the undirected graph is prescribed.

## 2. Component elimination (including arbitrary weights)

**Lemma 2.** Let C be a connected component of L containing the last vertex of a valid order. Every H-edge uv with u in C, v outside C has v earlier than u. Consequently in the restriction of the order to C, every vertex in

    T(C) = {u in C : some H-neighbor lies outside C}

is a barrier relative to L[C]. The restriction to C also satisfies (1) for its internal heavy edges.

*Proof.* If u<v, then u<v<z for the last vertex z of C. Since v is outside C, a light path inside C from u to z avoids v. Its consecutive vertices must cross from a position below v to one above v, yielding a light edge straddling v. But v closes uv, contradicting (1). Thus v<u, so u is a heavy closer and a barrier. Restricting an order to an induced subgraph preserves every strict comparison of endpoints, hence validity. ∎

**Lemma 3 (sound concatenation).** Suppose C is a light component, the complement has a valid order, and C has an internally valid order with every vertex of T(C) a barrier in L[C]. Then concatenating the complement order followed by the order of C is valid. Every light edge lies entirely in one of the two consecutive blocks. A heavy edge inside one block can conflict only with a light edge in that block, already ruled out by validity. Every crossing heavy edge ends at a vertex of T(C), hence its closing position straddles no light edge in C and no light edge in the earlier block. ∎

Therefore repeatedly choose **any** remaining component C for which the local mandatory-barrier problem is feasible with T(C) computed against the other remaining components. Put C last, remove it and repeat. If no such component exists, reject. If a valid order exists, Lemma 2 certifies at least one eligible component. If we choose a different eligible component, the remaining induced graph is still feasible by hereditary validity (take its restriction from the original solution), and Lemma 3 joins any feasible remainder to the chosen local witness. Conversely each successful deletion sequence builds a valid order by repeated concatenation in reverse deletion order. This proves correctness of the greedy choice, not merely existence of some successful choice.

**Lemma 4 (arbitrary-weight maximum-layer decomposition).** For a general weighting, let M be the maximum weight present, let L contain all edges of weight strictly below M and let H contain exactly the edges of weight M. The same greedy component elimination theorem is exact, provided the local oracle tests *all* original weighted internal edges for validity, as well as mandatory T-barriers relative to L. Indeed the restriction of a valid weighted order obeys the binary heavy-closer condition for H versus every L-edge. Cross-component edges all have weight M. In concatenation every lower-weight edge is internal to one block; no cross heavy edge can conflict with another edge of weight M. Any conflict between two lower-weight edges would lie inside a block, where original validity is required. The necessity and sufficiency above follow unchanged. This does not claim the local oracle is polynomial for arbitrary weights.

## 3. Exact local two-weight algorithm

The local input is a connected light graph L on C, an arbitrary heavy graph H on C (disjoint from L in the original simple graph), and a prescribed set T of vertices required to be barriers. A singleton C is trivially feasible. For |C|≥2 enumerate **ordered** distinct candidate first and last vertices s,t. For this fixed choice let B be s,t together with all internal vertices b whose deletion separates s from t in L. Fix any simple light s-t path P. Every such separator lies on P, so index B in its order on P as

    b_0=s, b_1, ..., b_k=t,  k≥1.

Any feasible order with endpoints s,t has every barrier in B. For an internal barrier b, a path avoiding b from s (before b) to t (after b) would contain a light edge straddling b. This proves b is an s-t separator. Moreover whenever b_j is an actual barrier, all b_i with i<j precede b_j and all b_i with i>j follow b_j, since the prefix/suffix of P connects them to s/t without b_j. This also covers s and t automatically.

Delete B from L. Let D be a connected component of L-B. The light attachments of D to B are either a singleton {b_i} or a pair {b_i,b_{i+1}}. At least one attachment exists by connectivity. Two nonconsecutive attachments would give a walk from s to t using the prefix of P, a path through D, and the suffix of P, avoiding the separator between the attachments. This is impossible. The same argument shows all light edges with both endpoints in B join consecutive b_i (distinctness of endpoints excludes a loop).

If we make **all** vertices in B barriers, every D must be placed wholly in one of the gaps between consecutive b_i. If D attaches to a pair, its only possible gap is i, between b_i and b_{i+1}; otherwise one attachment would straddle a barrier. If it attaches solely to b_i, it may use either adjacent gap (only one at the first/last endpoint). Denote by g(D) the earliest such gap:

    g(D)=i          for attachments {b_i,b_{i+1}},
    g(D)=max(0,i-1) for attachment {b_i}.

Test the following three conditions, all computed directly:

1. T⊆B.
2. There is no heavy edge with both endpoints outside B.
3. For every component D of L-B, every heavy edge joining x in D to b_j satisfies g(D)<j.

**Necessity, including the issue of adding optional barriers.** Suppose a feasible order with endpoints s,t exists; we do **not** assume all potential separators B are actual barriers in that order. Condition 1 follows from the path argument. Every vertex outside B is necessarily not a barrier, so by (1) two such vertices cannot be adjacent in H. A heavy edge xb_j with x outside B must close at b_j, hence x precedes b_j and b_j is an actual barrier. If j=0 this contradicts x preceding the first vertex. If j=k, g(D)<j automatically. If 0<j<k and g(D)≥j, inspection of the singleton/pair attachment formulas shows D has an attachment b_i with i>j. A path from x through D to this attachment and then along the suffix of P reaches t without b_j. Since x<b_j<t, some light edge straddles the actual barrier b_j, a contradiction. Thus condition 3 is necessary **without** assuming optional separators can be made barriers by arbitrary rearrangement.

**Sufficiency.** Place b_0,...,b_k in that order, placing every D wholly in its earliest allowed gap g(D), with arbitrary internal order and arbitrary order among components sharing a gap. All light edges within D lie in a gap; each attachment is at a boundary of that gap; all light edges within B have consecutive endpoints. Therefore no light edge straddles a vertex of B, and all mandatory T are barriers. Heavy edges inside B close at barriers. All other heavy edges have one endpoint in D and the other b_j with g(D)<j, so close at b_j. There are no heavy edges between outside vertices. By (1) the constructed order is valid. The earliest-gap placement has no global tradeoff: all heavy constraints demand earlier placement, and arbitrary simultaneous earliest placements remain legal.

This proves the exact equivalence for each ordered pair s,t. Enumerating all pairs proves the local oracle complete. Crucially, the proof uses the actual light-component connectivity and literal strict F.1, not a surrogate static graph parameter.

## 4. Complexity and construction

For each original light component of q vertices, precompute all successful ordered endpoint pairs ignoring T; store their separator sets B and the witnessed gap orders. Use BFS for a simple s-t path and a BFS avoiding each candidate internal vertex to find all separators. This costs O(q(q+|E(L[C])|)) per endpoint pair. Connected components of L-B, their attachments, and all internal heavy constraints cost O(q+|E(L[C])|+|E(H[C])|) per pair (or scan incident lists). Hence total precomputation is O(n^5), even with elementary repeated BFS. Store at most O(n^3) total vertex records for the separator sets and orders. A block-cut tree could reduce the path-finding cost, but no such optimization is needed for polynomial time.

At each deletion step calculate T(C) for all remaining components by scanning remaining heavy edges, then check whether one precomputed B contains T(C). For a component q this uses at most O(q^3) subset comparisons in a straightforward representation. There are at most n deletion rounds, giving O(n^4+nm) additional work. Reversing the component deletion sequence and concatenating its witnessed orders returns the required full order. Thus the stated O(n^5) time and O(n^3+m) space bound follows (counting weight comparisons and standard graph operations; reading the input and identifying the distinct values is polynomial). Empty graph and isolates handled directly. No real-number precision assumptions beyond exact comparisons are required.

## 5. Stronger path reduction for the arbitrary-weight local oracle

The necessity part of §3 does not require the edges of L to have equal weights, only that all are strictly lighter than H. For fixed endpoints s,t, B_0 denotes the full potential separator path (called B in §3). Define the **forced subset** B_* of B_0 to contain s,t,T and:

* the B_0 endpoint of every maximum-weight edge from outside B_0 (reject an edge with both endpoints outside B_0);
* the later path-index endpoint b_j of every maximum-weight edge b_i b_j internal to B_0, i<j.

Reject T not contained in B_0. Every vertex of B_* is an actual barrier in every feasible local order with these endpoints. For the last item, some endpoint of b_i b_j must be an actual barrier. If b_j were not a barrier, b_i would have to be one, but then the path suffix forces b_j to follow b_i, so the heavy edge closes at the nonbarrier b_j: contradiction. Thus b_j is a barrier, and b_i precedes it. All maximum-weight edges have their closing endpoint in B_*; when just one endpoint is in B_*, the other must precede it in any feasible order, even if the other happens also to be an optional barrier.

Delete B_* from L. The same light-attachment argument shows each component attaches to one or two consecutive vertices of the ordered B_* path, and must lie wholly in an adjacent gap (the unique gap for a two-attachment component). Indeed a connected component avoiding an actual barrier cannot have vertices on both sides. A maximum-weight edge from such a component to the later required closing endpoint imposes that its gap lie before that endpoint. Edges whose both endpoints are in B_* need no additional test. These are explicit local restrictions on the allowed gap(s) of each component.

For **arbitrary lower weights**, there is the following exact residual problem: assign each component of L-B_* to one of its allowed gaps, and require that the graph of lower-weight edges in each gap, together with the two adjacent barrier vertices, have a valid one-page order with those endpoints fixed first and last. This condition is necessary by restricting any feasible order. It is sufficient by concatenating the gap orders (identifying their common endpoint), since any two lower edges from different gaps have disjoint or touching intervals, and maximum-weight edges close only at barriers not straddled by any lower edge. This is an exact recursion to fewer weight levels, but the choices of component placements and the **fixed-endpoint** lower-layer oracles are not solved here. One must not assert that earliest-gap placement preserves validity among unequal lower weights. In the two-weight case every lower-edge gap order is valid, recovering Theorem 1.

## 6. General exact exponential algorithm

For arbitrary weights, let P be the set of vertices already placed, R=V-P, and consider adding v∈R. The edge weights of edges from P to v are the weights closing at v. The edge weights of edges from P to R-{v} are exactly the weights of edges that strictly straddle v in any continuation. Define the maximum of the first set to be -∞ if empty, and the minimum of the second to be +∞ if empty. Then the step is legal exactly when

    max{w(uv): u∈P, uv∈E} ≤ min{w(xy): x∈P, y∈R-{v}, xy∈E}.

This follows from (F.1) because every forbidden pair is detected at the earlier closing vertex; endpoints at v itself never straddle v. The test depends solely on P and v, not the order within P or the future suffix. A subset DP starts at the empty set and extends legal steps, reaching V iff a valid order exists. Storing one predecessor gives a witness. For each of 2^n subsets, compute the minimum and maximum incident crossing weights per unplaced vertex in O(n+m), then find the smallest and second-smallest minima with vertex multiplicity, so every exclusion-minimum is available in O(1). Test all v in O(n). Total O((n+m)2^n) time, O(2^n+n+m) space with a Boolean table and one predecessor per reached subset (the diagnostic's simple recursive tuple cache can instead use O(n 2^n) space). This is an exact baseline, not a polynomial result for general weights.

**Obstructions to two tempting simplifications.** Even distinct weights do not guarantee a connected-prefix witness. The connected four-vertex graph with edges (1,3,1), (2,3,2), (0,3,3), (0,1,4), (1,2,5), where triples are (u,v,w), has witness (0,2,3,1), but no valid order whose every nonempty prefix induces a connected subgraph. Also, for three weights the six-vertex graph with edges (0,1,2),(0,3,2),(0,4,3),(1,3,3),(2,3,1),(2,4,1),(2,5,2),(3,4,2),(4,5,3) has valid order (0,1,3,5,2,4); there is no valid order placing the minimum-weight component {2,3,4} consecutively. In the first graph the exhaustive valid orders are (0,2,3,1),(2,0,3,1); in the second they are (0,1,3,5,2,4),(1,0,3,5,2,4). Both finite claims can be checked directly by exhaustive permutations (24 and 720); they are not used in any theorem. Note that Lemma 4 uses the graph of *all edges below the maximum*, not the minimum-weight graph. This distinction is essential.

## 7. Verification evidence and limitations

The standalone [Lean certificate](../sims/PQTwoWeightAgent5.lean), exact Git blob cadd9dd7b2d767ea3b07d2c84471fa948c1d7687, imports only Std, Lean 4.36.0-rc2, and locally kernel-checks 16 universally quantified declarations, including valid_iff_closers (literal F.1 and strictness), reach_below / barrier_separates (arbitrary relation reachability), last_component_precedes, concat_closers, heavy_from_nonbarrier, forbidden_late_attachment, and gap_certificate (soundness of an arbitrary graph's gap-order certificate), weighted_step_iff (literal arbitrary-weight equivalence), outside_not_barrier, later_separator_forced, earliest_gap_required. Axiom inspection shows only propext, Classical.choice, Quot.sound or no axioms. The separator enumeration and path attachment structure, the construction of the finite certificate, and the graph algorithm/complexity proof are analytic; this is not a full machine-formalized algorithm or novelty claim.

The executable [Python implementation and checker](../sims/two_weight_pq.py), exact Git blob b91c7a8a3474b4aa254fb020877de60977293b1e, implements the polynomial algorithm with witness construction and compares it against independent exact subset search. With deterministic seed 20261205, the command python two_weight_pq.py --exhaustive-n 5 --random 15000 passed all 59,809 labeled graphs through five vertices (each possible pair absent/light/heavy), plus 15,000 random graphs through twelve vertices across sparse/dense weight distributions: 74,809 total global cases, 9,743 infeasible cases, every returned witness tested against literal strict straddling; also 180,565 local mandatory-barrier cases across random sets including empty/all. The arbitrary-weight subset algorithm passed 1,000 additional exhaustive-permutation comparisons, including negative weights and ties (seed 20261206); both finite obstructions replayed exhaustively. The finite computations are diagnostics only; Theorem 1 rests on the all-order proof above.

This result is distinct from the concurrently accepted fixed-order k≥4 hardness, k≤2 fixed-order polynomial, and fixed-order k=3 subexponential algorithms. It addresses a different unprescribed-order regime. General one-page arbitrary-weight recognition, free-order k≥2 with more than k distinct weights, universal fixed-k recognition, and fixed-order k=3 P-vs-NP-hardness remain unresolved by this note. **No verified-original increment** is proposed.
