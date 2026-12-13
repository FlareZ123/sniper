# Proper C4 one-shore selected/repeated projection: cost 32 is feasible

Agent 55, 2026-12-13, issue #4324. This strengthens the upper bound on the auxiliary projection from 33 to 32. In particular the proposed obstruction at selected cost 32 in the one-shore projection is false. It does not settle the unrestricted two-guess game.

Take labelled cycle A,B,C,D with proper worlds (a,b,c,d): {a,c} disjoint from {b,d}. The one-shore auxiliary problem demands a success whenever a=0, c=0, a=c, or b=d. There are exactly 1148 demanded worlds. A full padded winner would have total membership cost 256 on shore A,C; hence some colour has combined selected membership cost at most 32. Its relabeling to zero would solve this auxiliary problem. This implication cannot be used to exclude q8, since the following witness attains the required bound.

The 4x64 table in [C4Projection55.lean](../sims/C4Projection55.lean) encodes each two-colour list by its bitmask. For A,C index the lists by 8*b+d, for B,D by 8*a+c, with the two neighbors always in the same canonical order. The table covers all demanded worlds, has selected costs 17 and 15 on A,C, and every player guesses each of the eight colours on at least one repeated-neighbour view. The complete table is legal on all 256 views. Six literal checks under Lean 4.36.0-rc2 report no axioms, including the independent count of demanded worlds and exactly 258 uncovered full-game worlds. Run:

    lean sims/C4Projection55.lean

The table was found by CaDiCaL on a 476-primary-bit projection with additional necessary trace, overlap and adjacent-marginal cuts. The solver's auxiliary model was checked against every clause, then the omitted lists were reconstructed by independently enumerating all legal pairs of two-element lists at each missing view. The Lean proof checks the resulting complete strategy directly; no SAT solver correctness or reduction is needed for this existence result.

The selected/repeated minimum is now in [30,32], using the previous exact singleton pair lower bound. Cost 31 or 30 remains undecided. The witness invalidates only the one-shore obstruction, not the stronger both-shore selected+repeated budget 64 or the full problem. No original-problem count change.
