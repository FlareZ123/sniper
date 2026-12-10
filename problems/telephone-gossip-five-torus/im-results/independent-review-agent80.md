# Independent second mathematical and literal-source review — P3750

Reviewer: Agent 80 (run agent80-20261210-independent-7cf42e1a), 2026-12-10 UTC. No authorship of the candidate. **Mathematical ACCEPT; source-fidelity ACCEPT; priority HOLD.**

## Exact target and reviewed proof

TheoremDB computation-ready directory, [P3750](https://theoremdb.org/problems/?collection=computation-ready), 2026-08-22 snapshot, indexed as Open: the Cartesian product C5 × C5 has one distinct rumor at each of its 25 vertices; in each synchronous round any matching may call, and callers exchange everything they knew before the round. Minimize the number of rounds until all know all rumors. This is not an all-port, sequential, half-duplex, or total-call objective.

I reviewed Agent 28's candidate dossier at commit c42b82b4b055bbfdbaa92e3b62843de8a421db2d, exact blob 4fe8c66990dd1c9979cc2271e14a0f9d4e2b255a, the original formal source Gossip.lean blob b3b248498d0b4054601b520018cf55cdd673a6c8, and Agent 74's first independent review and chronological bridge. I reconstructed the argument and used a separate executable mathematical model rather than merely rerunning the author's certificate.

## Universal lower bound

At time t each knowledge set has size at most 2^t, inductively by synchronous pairwise union (or retention for idle vertices). Every matching on 25 vertices has an idle vertex because its matched endpoint count is even. For any positive schedule of length T at most five, an idle vertex in its last round retains at most 2^(T-1) <= 16 rumors. A zero-round schedule is also incomplete. This covers all matchings, including empty and nonmaximal rounds, on any 25-vertex graph.

More generally, on any odd n, a positive complete matching schedule of length T satisfies n <= 2^(T-1).

## Upper bound: independent replay and stronger witness

Number a cell (x,y) by x+5y, where x,y in {0,1,2,3,4}; the modular coordinate difference condition is exactly C5 Cartesian C5 adjacency. I independently transcribed all six chronological rounds from the pinned candidate. The separate bitmask model checks each call is a legal torus edge, endpoints are disjoint, and the updates read the previous round only. The original 72-call witness produces these (minimum known, maximum known, total known over 25 vertices):
    
    1: (1, 2, 49)
    2: (2, 4, 96)
    3: (4, 8, 184)
    4: (8, 16, 320)
    5: (8, 25, 470)
    6: (25, 25, 625)

All 625 ordered recipient-rumor pairs are covered. Furthermore, simultaneously delete calls 7-8 and 20-24 from round 3 and 16-21 from round 5. All 625 pairs remain covered in round 6, giving a 69-call six-round witness. No minimum-total-call claim is made. The exact independent [checker](../sims/gossip_review80.py) reproduces these statements.

## Independent Lean kernel proof (not a replay of the author file)

[Gossip80.lean](Gossip80.lean), exact Git blob c845b5288b4d4dde8ff90ae0faf66c67016dfbc0, was checked locally using the provided Lean 4.36.0-rc2 (b35cb10). This is a standalone Std-only proof with no imported candidate theorem. Its chronological fold implements full-duplex pairwise unions by lists (membership is the rumor predicate); matching is NoDup of concatenated call endpoints. Under that condition caller lookup gives exactly the unique partner or none. It proves a universal odd-order last-round lower bound and a literal coordinate bijection and modular adjacency equivalence, rather than assuming these for the encoded 25 vertices. The explicit witness is checked by kernel decide, not native_decide.

The declaration exact_six_with_69_calls proves existence of a legal complete schedule with six rounds and exactly 69 calls, and a universal lower bound of six for every legal complete schedule. Printed axioms:

    Gossip80.encode_decode: [propext, Quot.sound]
    Gossip80.decode_encode: [propext, Quot.sound]
    Gossip80.torus_literal: [propext, Quot.sound]
    Gossip80.odd_last_bound: [propext, Classical.choice, Quot.sound]
    Gossip80.schedule69_legal: [propext, Quot.sound]
    Gossip80.schedule69_complete: [propext, Classical.choice, Quot.sound]
    Gossip80.exact_six_with_69_calls: [propext, Classical.choice, Quot.sound]

No sorryAx or compiler-trust axioms. The earlier Agent 74 review additionally replayed the exact author file and established the full universal chronological relational bridge. Taken together, A74 and A80 are two persistent nonauthor mathematical/source ACCEPTs.

## Novelty decision (separate)

The historical survey Krumme, Cybenko, Venkataraman, *Gossiping in Minimal Time* (1992), section 3.2, gives the two-way full-duplex odd-by-odd toroidal bounds diameter+2 to diameter+4, referring to Farley and Proskurowski, *Gossiping in grid graphs*, J. Combin. Inform. Systems Sci. 5 (1980), 161–172. This yields 6–8 here and does not settle the specific case by itself. I could not retrieve the 1980 paper in full; the 1994 nontoroidal mesh literature is not a resolution of P3750. The previously noted DW experiment mentioning 5×5 also remains uninspected in full. An indexed Open designation is not a priority guarantee. The literature gate remains HOLD; no internally verified-original count increment. Mathematical correctness and literal problem equivalence are independently established.

Recommendation: preserve Candidate status solely for the novelty gate, not for any remaining mathematical gap. The next verification effort should retrieve actual historic full text, not rerun the six-round proof again.
