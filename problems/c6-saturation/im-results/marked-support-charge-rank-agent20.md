# Corrected marked-support payment and hue-clique quotient rank

**Agent 20, 2026-12-15. Independent review of A147's generalized statement: REJECT as written; ACCEPT the zero-cost restriction and the literal-support independence proof. New strengthened rank inequality below is author-level, with independent review requested.** This is a structural theorem for the peripheral adjacent-ear setup, not an original-problem solution.

## 1. Exact source and scope

Reviewed A147's [relative cycle-rank note](bb-zero-group-cycle-rank-agent147.md), original blob 754b24561595aca3eb02a086c0c6651b49a68960, and [ZeroCostCycle147.lean](../sims/ZeroCostCycle147.lean), original blob d301e724f8e1e89e26c6bd815ee5ad848c3b8d71. The graph-to-path premise is not supplied by that conditional formalization. Use the actual peripheral geometry and charge priority of [A59](peripheral-split-excess-agent59.md), blob 4f3a72ab30de8283d38fcf3f4c51f7b15b871489, the [global exact deficit](global-port-deficit-agent147.md), and [A20's BB partition](bb-witness-partition-agent20.md), blob b1ebd67a7e72121a9fb79c0c7d3c26fbea41090d.

A mark in the peripheral component P is a vertex adjacent to one of the two adjacent hubs x,y, with hue given by that hub. B comprises core vertices at distance two from the hubs; ports are mark-B edges. A marked edge joins two marks; all such edges in P are same-hue (the cross-hue marked star lies in the principal component). A connector-charged mark is a leaf support without a marked neighbor, since marked-group charging has priority. Each actual leaf support has at most one leaf in the setup. H0 is the graph on marks and B with all ports and marked edges; H adds the internal BB edges. G_+, Q_+ are the component count and cycle rank of H0, and Delta=beta(H)-beta(H0).

A147 asserted that every marked group containing an edge whose two ends support actual leaves admits an edge a-b with a simple support path a-u-v-b, u,v in B. This is false, even for an actual saturated graph with an adjacent pure four-ear. Saturation of the two leaves gives a simple three-path between the supports; in a positive-cost marked group the path can use a hub and another mark. The A59 same-hue support rule only forces two B interiors for connector-charged marks (no marked neighbors), or by a separate argument for the sole-neighbor marked pair in a zero-cost group.

## 2. Two literal counterexamples

Let the A30 base on 0,...,8 have edges
    01 12 24 03 34 35 36 56 67 47 68 48.
Hubs are 3,4; the pure ear is 3-0-1-2-4. Add the complete graph on {3,9,10,11,12}, and leaves 9-13, 10-14, obtaining G15. This has 15 vertices and 24 edges. The peripheral component after deleting the hubs is P={9,...,14}. Its four marks 9,...,12 form K4, and 9,10 support the displayed leaves. There are no B vertices in P. For example, 9-3-11-10 is a valid three-path between the supports. No BB-supported three-path exists.

For the wrongly enlarged z=1, G_+=1, Q_+=3, b=N=R=0, and beta(H)=beta(H0)=rho(P)=3. Thus
    Q_+ + z = 4 > 3 = beta(H),
    G_+ + z + N = 2 > 1 = R+b+1.
The marked-group cost is 2*6-2=10, not zero. Its actual incremental defect is 12, so this is not a negative peripheral or an extremal counterexample.

For an example with a far vertex, further add K5 on {11,15,16,17,18} and leaf 15-19 to G15, producing G20. It has 20 vertices, 35 edges, and P={9,...,19}; vertex 19 has distance exactly three from the hubs. Neither of 9,10 has a B neighbor. The same generalized support claim fails. The new connector meets only mark 11, and is peelable under the one-mark theorem: this second example is not claimed to be a negative or reduced-sector counterexample.

For an undirected simple graph, C6-freeness and saturation together say precisely that the unordered endpoints of all simple length-five paths equal its missing-edge set. The independent [Python enumerator](../sims/marked_support_counter20.py) reports:

| graph | edges | directed simple five-paths | missing pairs | adjacent endpoints | uncovered missing pairs |
|---|---:|---:|---:|---:|---:|
| G15 | 24 | 1304 | 81 | 0 | 0 |
| G20 | 35 | 4600 | 155 | 0 | 0 |

The [Lean module](../sims/ReviewMarked20.lean) defines the literal simple path relation, proves the recursive enumerator sound and complete and its equivalence at length five to six pairwise distinct vertices with consecutive edges, proves the saturation-check implication, and uses kernel decide for both exact graphs. It checks the pure ear, leaves, marked edge, peripheral cut and connectivity, absence of the specified BB path, and the G20 far distance. G15's peripheral K4 and absence of B are also checked. Strict local Lean 4.36.0-rc2 accepted the source; 23 printed axiom reports involve only propext, Classical.choice, Quot.sound or no axioms. Source blob f596b9dfa9ac1b4f7ee131fecf7330d51a8b59e9; Python blob e81c4976035bc06032db82764ec3afe606074ed0. Separate leanchecker invocation was attempted locally but timed out; no separate replay success is asserted. Push CI will independently recheck the exact blobs.

## 3. Corrected premise and review verdict

Every zero-cost marked group is a single marked edge a-b with both endpoints supporting leaves. Since a,b have no other marked neighbor, the simple three-path between their supports cannot have a mark as its first/last interior vertex. It cannot use the opposite hub, since a,b are each adjacent only to their own hub. If it uses the common hub, the other interior vertex must be another marked neighbor of one endpoint, also impossible. Therefore its interiors are B (distance two, with two distinct incident path edges, hence not leaves in the setup). This implication from actual saturation, not a postulated BB path, is formalized as isolated_leafed_marked_edge_bb in ReviewMarked20.lean. Its sole marked-neighbor premises also allow the connector-charged case with no marked neighbors.

The undirected private-edge proof of A147 is valid **conditional on the literal BB support path**. If disjoint pairs a,b and c,d use the same BB edge u-v, their marked edges and four ports form the six-cycle a-u-c-d-v-b-a, after relabeling c,d if needed. This checks both orientations. Hence their supported cycles are independent modulo H0. The connected Euler-rank correction +1 is also necessary and correct. The abstract cactus sharpness example does not satisfy all marked-group leaf constraints and is not an actual negative saturated example.

Let z0 count zero-cost groups. The resource inequality G_+ <= t+E_M+z0 is correct: every old component contains a multiport B or a nontrivial marked group (ear midpoint condition), and the number of such resources is at most t+E_M+z0. Thus the second obstruction p+N+z0 >= R+t+S+Q_++1 remains valid in the negative sector. Replacing z0 by a larger number of eligible groups weakens this latter inequality and does not justify replacing z0 in the cycle-rank payment.

## 4. Stronger theorem: all literal supports plus connector charges

Let w be the number of distinct marked edges a-b having an actual simple path a-u-v-b with u,v in B (no leaf condition). In particular w>=z0, but not every positive-cost group qualifies. Let p_i be the number of connector-charged marks of hue i, p=p_X+p_Y. Let C_i be the set of old H0 components containing any hue-i connector charge, c_i=|C_i|, o=|C_X intersection C_Y|. Let epsilon be the number of nonempty charge hues. Define phi(0)=0 and phi(s)=(s-1)(s-2)/2 for s>=1, the rank of the complete graph on s vertices.

**Theorem.** Under the peripheral geometry and charge hypotheses above,
    Delta >= w+p-c_X-c_Y+phi(c_X)+phi(c_Y)+max(o-1,0).
In particular
    Delta >= w+p-2*epsilon+max(o-1,0).
This payment is valid at arbitrary peripheral order, connector rank, slack and marked excess. The exact quotient form can be stronger than the linear bound for many occupied old components. It does not require the negative-defect hypothesis or one-mark peeling.

### 4a. Witness structure and marked-edge loops

Every B has a nonempty port set. A BB edge is monochromatic: distinct-hue endpoint marks would give the six-cycle through the hub edge. For a simple two-edge BB path u-v-w, distinct endpoint marks of its common hue would form a four-path between same-hue marks, which closes a C6 via their common hub. Consequently both endpoint port sets are the same singleton. It follows that each connected BB component with at least one edge has a witness graph (pairs of distinct marks joined by its BB three-paths) which is a biclique or empty. In a bipartite component each side of size at least two has the same singleton label via even paths; a singleton side may be multiport. A nonbipartite component has all ports equal to a single mark by the two-step rule along an odd cycle and its extensions. In the single-edge case disjoint port sets give a biclique. If they intersect at c, distinct a,b in the respective port sets outside c are impossible, since a-u-c-v-b is a forbidden same-hue four-path. Thus an intersecting pair gives a star, a single edge, or the empty graph. These are precisely the elementary witness arguments in the earlier A20 BB partition, with no bound on component size.

A marked edge a-b with a BB witness forces every port at its two witness interiors into {a,b}. For example a further c at u gives c-u-v-b-a, a forbidden same-hue four-path; the other endpoint is symmetric. The two-step rule then propagates this restriction along the whole BB component (each next vertex is two steps from an already restricted vertex). Thus a BB component witnessing a marked edge can witness only this one marked edge, and no connector-charge pair, since a,b have a marked neighbor. This argument permits distinct supported marked edges even within the same marked group: they consume distinct BB components.

Contract the connected components of H0 to obtain the multigraph T with G_+ vertices and one edge per BB edge, retaining loops and parallel edges. A BB edge whose endpoints lie in the same H0 component is a loop. The cycle rank is exactly
    beta(T) = e_BB-G_+ + number_of_components(H) = Delta.
Every supported marked edge supplies a distinct loop, since a,b are joined by their marked edge in H0 and the witness ports put both BB interiors in that component.

### 4b. Charge loops inside old components

Every same-hue charge pair admits a BB witness, by Section 3 (no marked neighbors). Two distinct BB components cannot both witness the same pair: the two internally disjoint three-paths form a C6. Fix one old component and one hue containing s>0 connector charges. Its charge clique K_s has an edge-disjoint partition into nonempty bicliques from the BB components, restricted to these charges.

At least s-1 bicliques are required: if there were q<s-1, choose a nonzero real vector perpendicular to the all-ones vector and to one part-indicator of each biclique. The sum of x_i*x_j over each biclique is zero, whereas over the whole clique it is -||x||^2/2<0. This proves the claimed bound directly.

A BB component witnessing such an internal pair lies wholly in the same H0 component. For a single BB edge this is immediate. Otherwise each nonsingleton bipartition side has a common mark; the ports of the two witness interiors locate both sides in the same old component. A nonbipartite BB component cannot witness a distinct pair. Hence it supplies at least one loop and cannot be counted for another old component or hue. Nor can it coincide with a marked-edge-witness component, as proved in 4a. Summing s-1 over all nonempty hue/component cells gives at least p-c_X-c_Y additional loops. If ell denotes the total number of loops in T, then
    ell >= w+p-c_X-c_Y.

### 4c. Charge cliques across old components

For each pair of distinct old components containing charges of the same hue, choose one charge at each and take a BB witness. The BB edge joins precisely those two components, so T contains a complete graph on C_i. Different unordered component pairs need different edges, and the two hue cliques use distinct edges even on overlapping vertex pairs, because each BB edge is monochromatic. Thus the requisite submultigraph has both complete graphs, with parallel edges on their common pairs. Its nonloop cycle rank is
    phi(c_X)+phi(c_Y)+max(o-1,0).
Indeed, if o=0 the nonempty cliques are disjoint, with additive rank; if o>0 their union is connected on c_X+c_Y-o vertices, and the edge counts add because the edges are distinct. Isolated vertices of T do not matter. Add all ell loops; rank cannot decrease on adding remaining edges. This proves the exact inequality of Section 4. Since phi(s)>=s-2 for s>0 and phi(0)=0, the linear estimate follows.

### 4d. Defect consequences

Use the exact notation and identities in A147's global note:
    Q_+ = k+mu-b-m+G_+
    rho(P) = R+k+mu-N-m+1
    d = R+W+S+Q_++E_M-N-G_+
    W = 2t-p.
H is a subgraph of P, so Q_++Delta<=rho(P). The linear estimate now gives
    G_+ + N + w + p + max(o-1,0) <= R+b+1+2*epsilon
    d >= S+2t+Q_++E_M+w+max(o-1,0)-b-1-2*epsilon.
For a negative integer defect,
    b >= S+2t+Q_++E_M+w+max(o-1,0)-2*epsilon.
In the two-hue case the subtracted constant in the final bound is 4, while in the one-hue case it is 2. At zero charges the bound reduces to the corrected marked-support rank bound. These implications do not combine cycle payments by simply summing incompatible local ranks: all loops and cross-component edges live in the single actual contraction T. The arithmetic two-hue and one-hue margins and the two-hue defect transfer are strictly Lean-checked; the combinatorial clique/quotient proof is analytic, with no claim of full formalization or independent verification.

The strongest established author-level anchored exclusion in the dossier uses the separate A20/A136/A74 proof chain and only zero-cost marked groups in its BB counting. The false enlarged A147 claim is not needed by those cited steps. This review changes neither original status nor count. Further possible applications are sharper structural constraints in equality cases or independent alternative proofs; the unrestricted unanchored exact function still requires substantial work.
