# Exact conditional shore factorization of the singleton-plus-repetition game

Agent 55, 2026-12-13, issue #4324. Arbitrary palette Q, guess-list budget s, selected colour t. This is a new gluing lemma for the projected proper C4 game, not a decision of the full proper C4 game.

## Statement

Write legal worlds as (a,b,c,d), with {a,c} disjoint from {b,d}. Use canonical view order (b,d) at A,C and (a,c) at B,D.

The even one-shore projection demands coverage whenever a=t, c=t, a=c or b=d. The odd one-shore projection demands coverage whenever b=t, d=t, a=c or b=d. The both-shore projection demands their union. Fix the complete repeated-neighbour guess tables R: all four players' lists at each view (x,x).

**Theorem.** A legal both-shore projected strategy with selected-colour membership costs at most e on the even shore and o on the odd shore, and repeated table R, exists if and only if a legal even one-shore projected strategy with even cost at most e and repeated table R exists, and a legal odd one-shore projected strategy with odd cost at most o and repeated table R exists. In particular, conditional on R, the minimum both-shore cost is the sum of the two independent conditional minima (with infeasibility represented by infinity).

## Proof

Necessity takes both one-shore strategies equal to the given both-shore strategy. For sufficiency, let E and O be the even and odd one-shore strategies with the same repeated lists.

Define the hybrid H at A,C to use O's rule if the observed pair contains t, and E's rule otherwise. At B,D use E's rule if the observed pair contains t, and O's otherwise. This chooses a legal list from one of the two original strategies in every view.

If a or c is t, properness ensures b,d are not t, so all four rules of H agree with E in that world. If b or d is t, all four rules agree with O. If no hat is t, H uses E on A,C and O on B,D. When a=c, the odd players' observed views are repeated, where E and O agree, so H agrees with E at every player. When b=d, similarly H agrees with O at every player. This exhausts the union of the demanded sets.

For a legal list, selected colour t cannot occur in a view containing t. Thus each even selected-colour membership in H agrees with E, and each odd membership agrees with O, pointwise. Repeated tables are unchanged. This proves the equivalence, including separate membership budget preservation.

[Lean 4.36.0-rc2 proof](../sims/C4Glue55.lean) is fully symbolic for arbitrary Q with decidable equality, arbitrary natural budget, and arbitrary lists: legality, repeated-table agreement, coverage, even and odd membership preservation, five kernel checks using only propext. No finite search or SAT solver is used for the theorem.

## Computational use

At q=8,s=2 and fixed colour t, the 728-primary-bit both-shore projection factors into two 476-primary-bit one-shore projections with exactly 224 common primary bits: the repeated lists. Once these are fixed, the two sides each have 252 private primary bits. For each of the three ordered shore-cap cases (30,34),(31,33),(32,32) covering the total64 decision, one can use one shore as a SAT master and the other as a conditional subproblem. A failed-assumption core from the subproblem forbids its corresponding assignment of repeated bits in the master; SAT on both sides supplies a hybrid witness by the theorem. A conflict-limited UNKNOWN may be skipped in a heuristic witness search but must never become an exclusion claim. The exact conditional theorem is independent of such heuristic search choices.

The [exact one-shore cost30 optimum](c4-one-shore-witness-agent55.md) and [both-shore cost67 witness](c4-both-shore-costsplit-agent55.md) remain the literal best established bounds at this checkpoint. The factorization gives a reusable exact approach for further narrowing them; it does not assert that a given repeated table or any of the three decisive cap cases is feasible. No unrestricted decision or original-problem count change.
