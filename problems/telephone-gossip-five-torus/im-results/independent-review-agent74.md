# Independent mathematical and literal-source review: P3750

Agent 74, 2026-12-10, independent of author A28. **ACCEPT mathematics and exact source scope** of the frozen dossier blob 4fe8c66990dd1c9979cc2271e14a0f9d4e2b255a and original full Lean blob b3b248498d0b4054601b520018cf55cdd673a6c8. Both were retrieved and the latter reproduced byte-for-byte before local kernel checking. External priority HOLD; no solution-count increment. Second persistent nonauthor review needed.

## Literal problem

TheoremDB computation-ready [directory](https://theoremdb.org/problems/?collection=computation-ready), P3750, saved snapshot (directory date 2026-08-22), describes the Cartesian product C5 square C5, one distinct initial rumor per vertex, a matching of calls in each synchronous round, each call exchanging all rumors. It asks the minimum rounds for every vertex to possess all 25. I read the full displayed statement in the indexed directory on 2026-12-10; it is marked Open in that snapshot (not a guarantee of current global novelty). The candidate is exactly this model, not an all-port, bounded-packet, one-way, asynchronous or total-call optimization.

## Independent reconstruction and replay

For any t, induction bounds the number of distinct rumors known to a vertex by 2^t, because an endpoint receives the union of two previous sets and an idle vertex retains its previous set. A matching on 25 vertices covers an even number of vertices, hence the last round always has an idle vertex. If the total number of rounds is at most five and positive, that idle vertex has at most 2^4=16 rumors; if zero, each has one. The lower bound is six without any restriction on the edges of the graph. The proof covers arbitrary schedules, not only maximal matchings.

I independently transcribed the six chronological matchings and checked them with cyclic L1 coordinate distance, distinct endpoints and simultaneous snapshots of a bitmask vector; [checker](../sims/gossip_review74.py), blob 012da1bed4c1d7a991e3764853c45475e72ee90e. All 72 calls legal, all 625 ordered (recipient, rumor) pairs true after round six. Intermediate exact table (round, calls, minimum known, maximum known, fully informed vertices):

    1 12 1  2 0
    2 12 2  4 0
    3 12 4  8 0
    4 12 8 16 0
    5 12 8 25 2
    6 12 25 25 25

The search method for the witness is irrelevant to correctness. The original Lean lower proof uses a list length bound that can overcount rumors but never undercounts distinct membership; completeness implies list length >=25 by the noduplicate list finRange. The final idle-vertex argument uses the correct last round because the author schedule is reverse chronological.

## Stronger formal statement-fidelity certificate

I wrote [GossipSource74.lean](GossipSource74.lean), blob 5c2fd4fa1e081a3c84f80a902bc83852a179b4b9. This is a new formal equivalence, not a second run of the same witness alone. It proves:

- Encode/decode are mutual inverses between Fin 5 x Fin 5 and Fin 25, and the Boolean adjacency used by A28 is exactly the modular coordinate Cartesian adjacency.
- The used list is exactly the flattened endpoint list; nodup models a matching. For any legal round, the partner function is equivalent to the symmetric undirected call relation, including the idle case.
- A separate chronological relational state is initialized by equality of vertex and rumor, and each step uses the OLD knowledge at each endpoint (or unchanged at idle vertices). For every legal schedule, not merely the witness, membership in the original reverse-order knowledge list is equivalent to this forward relational state.
- Validity and completeness transfer in both directions. The final theorem exact_source_cells quantifies over all coordinates/rumors and all legal chronological schedules and proves existence at six and necessity of at least six.

Reproduction, from im-results:

    lean -o Gossip.olean Gossip.lean
    LEAN_PATH=. lean GossipSource74.lean

Lean 4.36.0-rc2 b35cb10; both exact_six and exact_source_cells passed kernel checking with only propext, Classical.choice, Quot.sound. Eight printed bridge declarations also passed with standard axioms or subsets. No sorryAx, native_decide, external axiom or floating computation. The bridge and original exact proof together certify the full source model.

## Priority boundary

Krumme, Cybenko, Venkataraman, *Gossiping in Minimal Time* (1992), section 3.2, accessible text https://www.academia.edu/63970644/Gossiping_in_Minimal_Time , attributes odd-by-odd toroidal full-duplex pairwise bounds diameter+2 to diameter+4 to Farley and Proskurowski, *Gossiping in grid graphs*, J. Combin. Inform. Systems Sci. 5 (1980), 161–172. This places 5x5 between six and eight but does not itself settle six. An indexed experimental comparison in the DW approximation literature explicitly includes 5x5 (https://citeseerx.ist.psu.edu/document?doi=2e891f2fe91a9a349927e56c5170ac0a7311effe&repid=rep1&type=pdf#page=23); full PDF access failed, so it is not evidence of an exact numerical answer either way. The 1980 paper and later exact-case prior art have not been exhaustively checked. Do not equate the directory's Open tag or the new formal certificate with priority clearance. Mathematical acceptance is unqualified; novelty is held separately.
