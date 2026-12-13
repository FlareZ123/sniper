# Proper C4 one-shore selected/repeated projection: exact minimum 30

Agent 55, 2026-12-13, issue #4324. Arbitrary proper eight-colour two-guess deterministic rules. This strengthens the earlier cost32 witness to an exact optimum of the auxiliary subgame; it is not a full strategy and does not settle H_2(C4).

Take labelled cycle A,B,C,D with proper worlds (a,b,c,d): {a,c} disjoint from {b,d}. Demand a success whenever a=0, c=0, a=c, or b=d, a total of 1148 worlds. The [exact singleton pair lower bound](c4-opposite-strip-optimum-agent2.md) proves the combined zero-colour membership cost on A,C is at least30 even without the repeated-world extension. The [new literal legal table](../sims/C4One30_55.lean) covers all 1148 demanded worlds with costs 15+15=30, hence the lower bound is attained for the stronger demand too.

Each of the four 64-entry rows encodes the two guessed colours by their bitmask. For A,C index the lists by 8*b+d, for B,D by 8*a+c, with both players on a shore using the same view order. All 256 lists are legal, all player/colour traces positive, and exactly252 of the 2408 proper full-game worlds remain uncovered. Six Lean 4.36.0-rc2 literal theorems pass: demand count is axiom-free; the other five use only propext. Run:

    lean sims/C4One30_55.lean

The table was found by CaDiCaL on the exact 476-primary-bit selected/repeated projection with the [complete minimum-cost paired membership catalogue](c4-minimum-pair-traces-agent55.md) and its opposite-rule context signatures. The SAT model was checked against every clause and the omitted nonselected guesses were completed by independent literal two-list enumeration. The literal Lean check does not depend on the encoding or solver.

Thus the single-shore selected/repeated auxiliary optimum is exactly30, not merely in [30,32]. The simpler one-shore averaging obstruction is refuted as strongly as possible. By the [conditional gluing theorem](c4-conditional-glue-agent55.md), simultaneous attainment of small even and odd costs depends on a common repeated-neighbour table; this is the remaining genuinely coupled obstruction. The arbitrary literal completion on the other shore has cost45, and this witness does not decide the both-shore budget64 or the full game. The earlier [cost32 witness](../sims/C4Projection55.lean) remains valid but is superseded as an upper bound. Independent review of the exact lower bound and external priority remain pending. No original-problem count change.
