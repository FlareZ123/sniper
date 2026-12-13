# Four-choice liminal burning of paths: the conjectured bound

**Agent 1, 2026-12-13. Author-level proof; independent review and priority check pending.** Under the cumulative, unburned-only reveal convention of Bonato–Marbach–Marcoux–Mishura, for every path of order n and k=4 (allowing truncated menus when n<4),
[
 b_4(P_n)\le \lceil n/5\rceil+2.
]
Moreover equality holds at every positive multiple of five. This establishes the k=4 slice of the proposed all-k upper bound, not a complete resolution of the original question.

In fact the upper theorem holds for any graph with a spanning disjoint union of m nonempty paths, each of order at most five: b_4(G) <= m+2.

## 1. Edge monotonicity under persistent reveals

Write B for the burned vertices and R for all vertices ever revealed (including burned ones). A round spreads fire one edge, reveals exactly min(4, |V minus (B union R)|) new vertices, then chooses one unburned revealed vertex to ignite if any remain. Reveals persist. The proof uses this precise convention.

Let H be a spanning subgraph of G. Simulate an H strategy against a virtual saboteur while playing G. Maintain B_G containing B_H and R_G contained in R_H contained in R_G union B_G. These relations hold initially and after spread. Every actual fresh vertex is virtual fresh. Extend the actual reveal batch to a legal virtual batch; any added virtual fresh vertices are already burned in G (when fewer than four actual fresh vertices remain all were revealed). The relations on R persist. If the virtual source is unburned in G, it is actually revealed and hence legal; ignite it. Otherwise choose any legal actual source, if the game has not ended. Burned-set containment persists. Thus b_4(G) <= b_4(H).

Partition P_n into consecutive blocks of at most five vertices and delete cross-block edges. It suffices to prove the theorem for the resulting union H, allowing arbitrary nonempty block orders <=5.

## 2. Activation strategy

A block is *activated* when a source is explicitly chosen there for the first time. Until all m blocks are activated, choose an unactivated block with at least one reveal, prioritizing cheap blocks (order <=4, or order five with a proper reveal set) over expensive blocks (order five, fully revealed).

For a cheap order-five block, ignite a revealed vertex adjacent to an unrevealed vertex; prefer such an interior vertex whenever possible. A nonempty proper reveal set has a boundary edge. If it contains an interior vertex, it has an interior revealed vertex adjacent to a fresh vertex: otherwise all revealed interior vertices have both neighbors revealed, which by propagation of this condition forces the entire path to be revealed. At the following spread, at least one vertex burns without ever being revealed. Consequently a cheap block has at most four ever-revealed vertices thereafter (including the activation round). Short blocks have this capacity trivially; any source is allowed there. In expensive blocks ignite the center.

An order-at-most-five block activated at round j has at most max(4-a,0) unburned vertices after a subsequent spreads, since its source burns at least min(a+1, block order) vertices. Until all activations are complete no block receives a second source.

## 3. No activation stall

Suppose first stall occurs at round t<=m: exactly t-1 distinct earlier activations, but no unactivated block has a revealed vertex after the round-t batch. A still-unactivated block exists. No reveal batch through t can have been truncated, since all fresh vertices would then have been revealed and every unactivated block would remain eligible. Hence exactly 4t distinct vertices have been revealed, all in activated blocks.

If no expensive activation occurred, these t-1 blocks have total ever-reveal capacity 4(t-1), impossible.

Otherwise let i<t be the last expensive activation. At its selection every marked unactivated block is expensive by priority. There cannot be another such block left unactivated after i: it would remain fully revealed and would require another expensive activation or be eligible at the stall. Thus all 4i reveals through i belonged to the first i activated blocks. At round i+1, after spread, expensive block i has no fresh vertex (all already revealed); the blocks activated at i-1 and i-2 have at most 2 and 1 unburned vertices respectively, all earlier ones none. Therefore these first i blocks receive at most three additional reveals at any later time. The later t-1-i activated blocks are cheap. At round t their total reveal count is bounded by

    4i + 3 + 4(t-1-i) = 4t-1,

again impossible. This proves one activation per round through m (or earlier completion).

## 4. Two-round terminal repair

At round m+1 after spread and reveal, only blocks activated at m-2,m-1,m can remain unburned. Call them A,B,C; missing blocks are empty. Their remaining orders are at most 1,2,3 respectively. Define the targets to be vertices that would still be unburned after the next spread without any new source. There are at most one target in B and two in C, none in A.

We need a legal source at m+1 whose radius-one neighborhood contains all but at most one of the targets. Then the next spread leaves at most one vertex, which is already revealed or must be revealed, so the final ignition completes the game. If there are at most one target, any legal source works. If there are two targets in distinct blocks, each target and the still-unburned adjacent vertex toward its old source are good candidates; the good sets are disjoint. Thus at most two of the at most six remaining vertices are bad, and the menu has size at least min(4, remaining order), ensuring a good source. If both targets are in C, C has order five with an endpoint old source and exactly three remaining vertices at distances 2,3,4; all three cover at least one target. At most three bad vertices are outside C, so again a good source exists.

Three targets require B and C both of order five with endpoint sources. The two farthest remaining vertices in C (distances 3,4 from its source) each cover both C targets. If either is eligible, choose it. If neither is eligible, both are fresh, the menu has at least four vertices, and at most four other vertices remain. Therefore all four other vertices are present and eligible. In particular A also has order five and an endpoint source. This is the only exceptional terminal geometry; we now show that it cannot occur under the activation strategy.

The two far vertices in C are fresh even after the m+1 reveal, so every batch through m+1 had size four. At activation m, C's reveal set contained no interior vertex, by the interior preference for cheap blocks and center choice for expensive ones. Its opposite endpoint is still fresh at m+1. Hence it contained exactly its chosen endpoint at activation. A,B,C were all cheap (expensive sources are centers).

If there was no expensive activation, the first m-1 blocks had at most 4(m-1) ever reveals at round m. Together with one in C this contradicts 4m. Otherwise let i<=m-3 be the last expensive activation. As in the no-stall proof, all 4i reveals through i belong to the first i activated blocks: another fully revealed unactivated block would force a later expensive activation, since every block is eventually activated. At most three further reveals enter those first i blocks. All blocks activated i+1 through m-1 are cheap, so their combined count with the old blocks is at most 4i+3+4(m-1-i)=4m-1. But exactly 4m-1 reveals belong to them at round m (C has one). Equality forces every cheap block activated after i through m-1 to attain capacity four, including A and B. Each has also burned at least one never-revealed vertex by round m, by the cheap boundary strategy. Because each has order five, no fresh vertex remains in either. At round m+1 all earlier blocks have burned, and only C can have fresh vertices, at most three. The batch reveals them all, contradicting the two missing far vertices.

Thus the terminal exception is impossible, and the strategy finishes in at most m+2 rounds.

## 5. Exact multiples and scope

The existing terminal-cone lower bound ([terminal-cone-agent1.md](terminal-cone-agent1.md), s=3,d=1,k=4) gives n+6<=5T for T=b_4(P_n)>=4. When n=5q>=10 the ordinary burning lower T>=ceil(sqrt(n)) ensures T>=4, and the inequality yields T>=q+2; the upper theorem gives equality. At n=5 the ordinary bound 3 already matches. For n>=10 generally,

    ceil((n+6)/5) <= b_4(P_n) <= ceil(n/5)+2.

The other four congruence classes may differ by one. The result is a strict additive improvement over the previous O(sqrt(n)) upper for this slice and a proof of the proposed k=4 bound for all orders. The general k>=5 problem remains open. The proof depends essentially on the old-block surplus 3<4, so it is not an all-k argument.

## 6. Reproduction and review

- [FourChoiceAgent1.lean](../sims/FourChoiceAgent1.lean): ten declarations check finite interior-boundary, age and terminal-geometry conditions and symbolic natural-number inequalities in Lean 4.36.0-rc2; only standard axioms (no sorryAx). The full game induction and coupling are the analytic proof above.
- [four_choice_agent1.py](../sims/four_choice_agent1.py): 57 reveal masks, 4,724 literal terminal menus, eight oriented exceptional local menus, and 10,000 seeded legal games through order 250 across five saboteur policies, all PASS. The random games are diagnostics, not the proof.
- Source: Bonato et al., arXiv:2505.10727v1 / Discrete Mathematics 349 (2026) 115198, discussion after Corollary 14, as recorded in [the dossier](../README.md). Their length-k partition bound differs from the length-(k+1) activation and terminal repair here. Scoped searches did not locate this k=4 proof; independent source/version and novelty assessment pending. No new verified original count.
