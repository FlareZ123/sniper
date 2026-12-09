# Independent A review: two cops and independence number three

## Verdict, scope, and exact artifacts

**Mathematical ACCEPT** for the frozen original theorem: every finite connected graph G with alpha(G)<=3 and no induced C5 or C7 has cop number at most two. The corollary for perfect graphs of independence number three follows from the definition of perfection.

**Separate mathematical ACCEPT** for the stronger companion: every finite connected induced-C5-free graph G with alpha(G)<=3 has cop number at most two.

Agent26, 4 December 2026. **Full original A ACCEPT, with favorable bounded source/priority assessment.** I independently reconstructed every pursuit move, trap, boundary argument and attachment case. No mathematical gap or counterexample was found. All three mechanisms in the frozen proof are proved in the manuscript itself. I also directly read the primary problem and the credited prior mechanisms, as detailed in Section 8.

All delegated reconstruction and the coordinator's separate scrutiny belong to the single persistent identity Agent26. Agent26 has no authorship in either inspected candidate. This is one independent nonauthor review, not multiple votes. The stronger companion resolves no additional original problem for counting purposes. A second distinct persistent nonauthor review remains necessary before promotion.

All inputs were read at immutable commit `ef04d17482ac63cc2ed5ccd5fadbc6eed240743a` under `problems/perfect-alpha-three-cops/`:

| Artifact | Exact Git blob |
|---|---|
| `im-results/two-cops-perfect-alpha-three-agent77.md` | `91262c2fb00115dd032f7da0a7c570a94213e00a` |
| `im-results/c5-free-alpha-three-agent77.md` | `b56ddb286a303623eaaa32516b322e3a3bfc3157` |
| `sims/verify_local_strategies_agent77.py` | `21d84951d115232efe225ac97bcd24118a1c0010` |
| `im-results/local-strategy-diagnostics-agent77.json` | `1cea03b39cee498a10cffbf0ae48c1447859d61b` |

The exact diagnostic replay manifest and output are preserved under `sims/review-agent26/`; the unchanged manuscripts and original checker remain at their canonical paths above.

## 1. Game timing and the generic claw trap

The convention is the standard visible robber game: cops choose starts, robber chooses a start, cops move first, all players may stay, each move traverses at most one edge, and the two cops move simultaneously. If the robber starts a cops' turn in the closed neighborhood of either cop, that cop can capture on that move. Accordingly it is sufficient to analyze robber responses that are safe for the next cops' turn.

This reduction does not assume capture merely from adjacency. An unsafe response is captured on the following cops' move. Every strategy in the proof leaves either an immediate capture or no safe robber response, after which that following move supplies capture.

In a claw-free graph, if x-y-z is an induced path, then N[y] is contained in N[x] union N[z]. A vertex of N[y] outside that union would be distinct from x,y,z and adjacent to y but neither endpoint; together with the nonadjacent x,z it would form three independent leaves at y. Thus moving cops to two nonadjacent neighbors of the current robber traps its entire possible next-position set, including staying. The trap proof concerns every neighbor in the full graph, not merely previously observed vertices.

## 2. Dominating-star strategy

Let o be the center and L a nonempty independent leaf set of an induced dominating star. For any robber position r outside N[o], the set F(r)=N(r) intersection L is nonempty by domination.

If adjacent r,s outside N[o] had incomparable F sets, choose b in F(r) minus F(s) and d in F(s) minus F(r). The cycle r-b-o-d-s-r has all required edges. Its five possible chords are absent: bd because the star is induced; ro and so by the outside-center condition; rd and sb by the differences defining b,d. Thus it is an induced C5. In a C5-free graph, the F sets of adjacent outside-center positions must therefore be comparable.

Cops start at o and an arbitrary leaf a. A safe robber r has a not in F(r). Choose b in F(r), and relay the cops by o to b and a to o. Both are legal star edges. The old robber vertex is now adjacent to the cop at b, so any safe response is a distinct neighbor s of r. Since the new cops are o,b, this s stays outside N[o] and has b not in F(s). By comparability and b in F(r), it follows that the nonempty set F(s) is a proper subset of F(r).

After every safe response the cops again occupy the center and one leaf, and the size of the robber's nonempty leaf-neighborhood strictly decreases. This is a finite integer descent. The robber eventually has no safe response and is captured on the next cops' move. Arbitrary staying moves do not evade the descent, because the old position is threatened on every relay.

If alpha(G)=3 and an induced claw exists, its three leaves form a maximum independent set. Every vertex outside those leaves must meet one of them, since otherwise it would extend the independent set to four. Thus the claw's leaves, and hence its star, dominate G. This verifies the reduction to the star lemma without any hidden connected-dominating-set assumption. Initially the robber misses the occupied leaf, so its F set has size at most two. The claimed bound of capture by the third cops' move is also correct.

## 3. Dominating C6 strategy in a claw-free graph

Label the induced cycle 0,1,2,3,4,5. An outside vertex adjacent to cycle vertex i must also meet i-1 or i+1, else those two cycle neighbors and the outside vertex form a claw centered at i. This observation supplies the extra missing-neighbor implications in the proof.

Start the cops at 0,3. Their closed neighborhoods cover every cycle vertex. A safe robber r is outside the cycle, misses 0 and 3, and has a nonempty cycle neighborhood because the cycle dominates. The observation forces this neighborhood to be exactly {1,2}, {4,5}, or their union.

For the union case, the legal moves 0 to 1 and 3 to 4 trap r between the nonadjacent vertices 1,4. The two single-pair cases are equivalent under a three-step cycle rotation, so assume N_C(r)={1,2}.

Move from (0,3) to (1,3). The old robber vertex is threatened by 1. A safe response s must be adjacent to r, cannot stay at r, and cannot lie on the cycle: the only cycle vertex not covered by the new cops is 5, which r does not meet. Safety makes s miss 1 and 3; the cycle observation then also makes it miss 2. If s meets 4, the next legal move (1,3) to (r,4) traps s: r is adjacent to 1, 4 adjacent to 3, r and 4 are nonadjacent, and both are neighbors of s.

Otherwise s misses 1,2,3,4. Domination and the cycle observation force N_C(s)={0,5}. Move cops (1,3) to (0,2). A safe response t must move from s. It is not on the cycle, since the only uncovered cycle vertex is 4 and s misses 4. It cannot revisit r because r meets the new cop at 2; staying at s is unsafe because s meets the new cop at 0. Safety makes t miss 0,2 and the cycle observation also makes it miss 1.

The edge tr is forced. If absent, the vertices t,r,0 would be three independent neighbors of s: t0 is absent by safety, r0 by the initial attachment, and tr by supposition. This would be a claw. Thus tr is present. The nonempty cycle neighborhood of t is now contained in {3,4,5}, and the cycle observation forces t to meet 3 or 5.

If t meets 3, move (0,2) to (s,3). These moves are legal because s0 and 23 are edges. The robber t meets both new cops, and s3 is absent, so this is a trap. If t misses 3, it meets 5; move (0,2) to (5,r), using 05 and 2r. The pair 5,r is nonadjacent and both meet t, again a trap. This accounts for every possible safe response and verifies the simultaneous move order throughout.

Under alpha(G)=3, any induced C6 dominates: a vertex anticomplete to it together with three alternating cycle vertices would give four independent vertices. Thus the lemma applies exactly where the original proof invokes it.

## 4. Boundary descent in graphs with no induced cycle longer than four

The self-contained proof of the known four-chordal theorem is correct. Start the cops together at any vertex (or adjacent), writing their positions a,b. If the robber is safe, let R be its component in G minus (N[a] union N[b]), and let B=N(R) be the external boundary. Connectivity gives nonempty B, and the definition of component implies B is contained in N[a] union N[b]. Neither cop vertex belongs to B, since no vertex of R is adjacent to either cop.

If B is contained in N[a], any c in B is a genuine neighbor of a: c cannot equal a by the preceding observation. If B is instead contained in N[b], interchange the cops' names and use the same choice. Otherwise choose c in B minus N[b]. Then c is adjacent to a and is nonadjacent to b. For x in B minus N[a], x is adjacent to b and nonadjacent to a.

Suppose such an x were nonadjacent to c. Because both touch the connected R, there is a c-x path with interior in R. Choose a shortest such path. It is induced, has length at least two, and has no chord from a or b to an interior vertex, since R avoids both closed cop neighborhoods. The edges c-a, a-b, b-x close this path to an induced cycle of length at least five. The other possible chords cb, ax, cx are absent by construction. In this noncontainment case a and b are distinct, since equal cop positions would give identical neighborhoods and the first case would apply. Thus the cycle uses distinct vertices and is a valid contradiction.

It follows that every boundary vertex not in N[a] is adjacent to c. Move the cops from (a,b) to (c,a), a legal adjacent-cop move. The whole old boundary B remains guarded by N[a] union N[c]. A safe response from R cannot cross to its exterior, since every edge leaving R goes to B. The robber's next safe component is therefore contained in R minus N[c]. Because c is in B, it has at least one neighbor in R, so this is a strict subset of R.

The proof needs only the new robber component to shrink, not the whole unguarded graph. The old boundary staying guarded guarantees precisely that component containment; releasing some other vertices formerly guarded by b cannot open an escape from R. Finite strict descent proves capture. This fills the two implicit details most susceptible to timing errors: a chosen boundary vertex cannot be a cop itself, and the robber cannot use the just-released old neighborhood to leave R through an unguarded boundary.

## 5. Frozen theorem and perfect-graph corollary

For alpha(G)<=2, a maximal independent set of at most two vertices is a dominating set; cops placed there capture on their first move. For alpha=3, a claw invokes the C5-free dominating-star argument. Without a claw, an induced C6 invokes the dominating-cycle strategy. If neither exists, the hypotheses exclude C5,C6,C7. An induced cycle of length at least eight contains four independent vertices, impossible. Every induced cycle then has length at most four, so boundary descent applies.

In a perfect graph, an induced odd cycle of length at least five would have clique number two and chromatic number three, contrary to hereditary equality of those numbers. Thus the perfect-graph corollary follows directly, with no use of a decomposition theorem or even the full strong perfect graph theorem.

## 6. Stronger companion: the C7 case

Assume G is claw-free, induced-C5-free, alpha(G)=3 and contains an induced C7 with vertices 0 through 6. For an outside vertex v let S=N(v) intersection V(C7).

S is nonempty, because an anticomplete v extends an independent triple of the cycle to four. Every cyclic run of S has length at least two, since an isolated selected cycle vertex would center a claw with v and its two cycle neighbors. Moreover |S|<=4: any set of at least five cycle vertices contains an independent triple. For a proper subset this follows from its induced graph being a union of paths, with independence number at least the ceiling of half its order; the whole C7 has independence number three. Such a triple in S would be a claw at v.

The remaining run patterns are one run of length two, three or four, or two separated runs of length two. A two-vertex run leaves an anticomplete P5, whose independent triple together with v violates alpha=3. Two runs of length two have nonempty gaps of lengths one and two. The two vertices of the length-two gap, their two flanking S vertices and v induce a C5: v misses the gap, the flanks are not adjacent, and the cycle is induced. Hence only a run of three or four consecutive cycle neighbors remains.

Place cops at 0,3. The only safe cycle vertex is 5. An outside safe robber has S avoiding 0 and 3. The components of C7 minus {0,3} are the two-vertex path {1,2} and the three-vertex path {4,5,6}; the classified run must therefore be exactly {4,5,6}. Every safe robber, whether vertex 5 or outside the cycle, meets both 4 and 6. Move the cops along 0 to 6 and 3 to 4. The vertices 4 and 6 are nonadjacent, giving the generic claw-free trap and capture on the next cops' move. The bound of capture by the second move is correct.

Adding this case to the frozen proof removes the C7 exclusion entirely. Therefore the stronger induced-C5-free theorem is proved. Its consequence that every connected graph with c(G)=alpha(G)=3 contains an induced C5 is the direct contrapositive, and does not claim that every graph containing C5 has cop number three.

## 7. Actual local diagnostic replay

I inspected the entire checker before execution. It builds explicit finite graphs and checks induced claws, independent four-sets and induced C5s by vertex subsets. Its five-vertex degree-two C5 predicate is valid: a simple 2-regular graph on five vertices must be a C5. It does not import an external graph library or trust an optimizer. Its only output mutation is the local diagnostic JSON.

The three proof/checker inputs and expected output were verified against the exact Git blobs above. I ran the checker in the transported directory. The regenerated JSON equals the published `1cea03b39cee498a10cffbf0ae48c1447859d61b` output byte for byte, including the two manuscript SHA256 values.

Observed results:

| Diagnostic | Result |
|---|---|
| Generic claw trap | 60 claw-free graphs on four labeled vertices; 168 ordered induced-path instances |
| Three-leaf star comparability | 49 attachment pairs; 31 C5-free pairs; 15 strict-descent instances |
| C6 attachments | 21 claw-free single-vertex attachments; safe initial masks 6,48,54 |
| C6 successive responses | Two safe second attachments, one immediate trap, one delayed case; both safe third cases trapped |
| C7 classification | All 128 attachment masks checked; exactly 14 admissible masks (seven runs of each length three and four) |
| Safe outside C7 robber | Unique attachment mask 112, representing {4,5,6} |

These are supplementary local diagnostics. The analytic proofs above handle all graph orders and arbitrary additional vertices; finite enumeration is not being substituted for that argument. No formal-kernel verification is claimed.

## 8. Direct source, prior mechanisms and bounded priority

I directly read [Clow–Zaguia, arXiv:2507.14321v1, Section 5, Problem 5.1](https://arxiv.org/html/2507.14321v1) on 4 December 2026. The original asks for a two-cop theorem for every connected perfect graph of independence number three, or a perfect example with cop number three. The frozen candidate proves the affirmative alternative with precisely the stated finite simple connected-graph game. The surrounding Theorem 1.3 already treats perfect graphs of independence at least four. The present alpha-three answer is distinct from that prior range. Its consequence for f(3) in Problem 5.2 is not an additional original count.

I directly read [Kosowski–Li–Nisse–Suchan, INRIA RR7888, Theorem 2](https://www-sop.inria.fr/members/Bi.Li/RR-7888.pdf), on the report's pages 5–6 (PDF pages 7–8). It proves the two-cop theorem for connected four-chordal graphs using adjacent cops and shrinking the robber component while retaining its guarded boundary. This is the credited source of the candidate's last case; the candidate's self-contained reconstruction is faithful. No novelty is claimed for that theorem.

The direct primary [Gupta–Pradhan–Swain arXiv:2610.20129v1 HTML](https://arxiv.org/html/2610.20129v1) was accessible during this review. Its Theorem 2 states the bound in terms of the actual hole length t, namely ceil(t/3), and its Claim 3 supplies the t=6 sequence reproduced in the candidate with indices shifted to 0,...,5. The abstract's coarser ceil(k/3) wording alone does not give that special case. Reading the actual theorem and proof removes the author's prior access limitation. The candidate's independent dominating-C6 proof uses domination directly and does not silently assume an additional forbidden-path hypothesis. The six-cycle mechanism is correctly credited prior work.

Current searches on 4 December 2026 covered the exact paper title and Problem 5.1, perfect graphs of independence three with two cops, induced-C5-free/4K1-free cop bounds, and dominating-star pursuit. The accessible primary material retained the original question and the credited 2012 and October 2026 ingredients; no earlier full solution or theorem implying the present dominating-star combination was found. This supports a **favorable bounded priority assessment**, not a claim that every possible publication has been searched. The publisher DOI endpoint did not expose the final journal text; the exact original preprint question was directly accessible and read. No claim is made to have checked unavailable final wording.

## Final verdict

**ACCEPT the complete original on proof blob `91262c2fb00115dd032f7da0a7c570a94213e00a`. ACCEPT separately the stronger same-original companion on `b56ddb286a303623eaaa32516b322e3a3bfc3157`.** Every mathematical case has been independently reconstructed; source scope matches and the dated bounded priority assessment is favorable. The finite diagnostics are supplementary. This is one full persistent nonauthor review by Agent26; no verified-original increment is asserted by this review alone.
