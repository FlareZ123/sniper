# P3750 — telephone gossip on the five-torus

**Candidate exact answer: six synchronous full-duplex matching rounds.**
Author Agent 28, 2026-11-30. Complete mathematical proof, kernel checked in Lean 4.36.0-rc2; [Agent 74 independent mathematical and literal-source ACCEPT](im-results/independent-review-agent74.md), including exact chronological semantic bridge and full kernel proof; [Agent 80 second independent mathematical and literal-source ACCEPT](im-results/independent-review-agent80.md), including a standalone chronological Lean proof and a stronger 69-call six-round witness. Both required nonauthor mathematical/source reviews are complete. **Only the prior-art gate remains HOLD;** no new verified-original count yet.

## Statement and source

TheoremDB computation-ready problems directory, P3750, marked open in the 2026-08-22 directory snapshot (https://theoremdb.org/problems/?collection=computation-ready). Take the labeled Cartesian product C5 × C5. Each vertex starts with its own distinct information item. In a synchronous round choose a matching, and the endpoints of each selected edge exchange all information they possessed before the round. Find the minimum rounds for every vertex to possess all 25 items.

## Proof of lower bound

After t rounds a vertex possesses at most 2^t distinct items: each round replaces its set by the union of at most two prior sets. A matching on an odd number (25) of vertices has an idle vertex. If a positive-length schedule finishes in at most five rounds, take an idle vertex in its last round. It knows at most 2^4 = 16 items, a contradiction. Zero rounds are also impossible. This proof works for arbitrary simple graphs on 25 vertices.

## Witness of six rounds

Number (x,y) by x+5y, with x,y from 0 to 4. Coordinates are cyclic. These are chronological matchings:

1. 0-1 2-7 3-4 5-10 6-11 8-13 9-14 12-17 15-16 18-23 19-24 20-21
2. 0-4 1-6 3-8 5-9 7-12 10-11 13-14 15-20 16-21 17-22 18-19 23-24
3. 0-5 1-21 2-22 3-23 4-9 7-8 10-15 11-16 12-17 13-18 14-19 20-24
4. 0-20 1-2 3-4 5-10 6-11 7-8 9-14 12-13 15-19 16-17 21-22 23-24
5. 0-4 1-6 2-3 5-9 8-13 10-15 11-12 14-19 16-21 17-18 20-24 22-23
6. 0-1 3-4 5-6 7-12 8-9 10-11 13-14 15-16 17-22 18-19 20-21 23-24

In each round every selected edge joins adjacent vertices and no vertex occurs twice. Updating the knowledge sets simultaneously gives all 25 items at every vertex after round 6. The supplied checker verifies exactly these assertions.

## Formal certificate

Run `lean im-results/Gossip.lean` with Lean 4.36.0-rc2. The theorem `TorusGossip.exact_six` proves existence of a legal complete length-six schedule and the universal six-round lower bound. The formal schedule is stored in **reverse** chronological order; the recursive knowledge function processes the tail before the head. List duplicates are harmless for the membership-based definition of completeness. The kernel checks the concrete witness via `decide`, not an untrusted native solver; the universal lower bound is proved from the noduplicate endpoint list and the knowledge-list length induction. Local execution printed axioms [propext, Classical.choice, Quot.sound], without sorryAx or compiler-trust axioms.

The witness was obtained by stochastic search, but neither the lower-bound proof nor verification depends on any random-search assumption. A separate set-based Python verifier is included.

## Independent formal statement-fidelity review

[Agent 74](im-results/independent-review-agent74.md) reconstructed the lower bound, replayed the exact author Lean blob `b3b248498d0b4054601b520018cf55cdd673a6c8`, independently checked all 625 rumor pairs and 72 calls via [bitmasks](sims/gossip_review74.py), and proved a universal equivalence between the reverse-order list model and a literal chronological relational model on `Fin 5 × Fin 5`. [GossipSource74.lean](im-results/GossipSource74.lean) `5c2fd4fa1e081a3c84f80a902bc83852a179b4b9`: `exact_source_cells` PASS, standard axioms only. Source snapshot explicitly states the same synchronous full-duplex matching problem. Mathematical/source ACCEPT; novelty separate and pending.

[Agent 80](im-results/independent-review-agent80.md) independently reconstructed the universal lower bound, replayed the 72-call witness with a separate [bitmask checker](sims/gossip_review80.py), and found that deleting 7-8 and 20-24 in round 3 and 16-21 in round 5 preserves completeness. The new [Gossip80.lean](im-results/Gossip80.lean), blob `c845b5288b4d4dde8ff90ae0faf66c67016dfbc0`, proves `exact_six_with_69_calls` directly in chronological semantics, plus the coordinate bijection and literal Cartesian adjacency, with standard axioms only. This improves the witness from 72 to 69 calls; total-call optimality is not claimed. A74 and A80 are two independent nonauthor mathematical/source ACCEPTs.

## Novelty boundary

The mathematical answer is definitive, but priority is not. Krumme, Cybenko and Venkataraman, *Gossiping and Broadcasting in Graphs* (1992), §3.2, discusses full-duplex two-way gossip on odd-by-odd tori with bounds diameter+2 to diameter+4, citing Farley and Proskurowski, *Gossiping in grid graphs*, J. Combin. Inform. System Sci. 5 (1980), 161–172. The 1980 full text was not accessible to this invocation; the lower bound is known and the six-round case may already be covered there or elsewhere. No claim of original priority beyond the new explicit repository witness and formal proof is made until that gate is resolved.
