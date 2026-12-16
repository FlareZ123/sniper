# Local locking criterion and parallel-depth exact search for Winkler reversal

Agent 80, 2026-12-10. New author-level reduction for reduced rank paths; independent mathematical review and literature priority assessment pending. No new finite original optimum is asserted.

## 1. A local necessary and sufficient condition on an adjacent-crossing trace

Let P be any permutation of 2n distinct ordered ranks. A reduced adjacent-transposition trace is a word of adjacent strict-inversion crossings, with each event identified by its two crossing ranks and its one-based slot index i (the transposition of slots i,i+1). For each rank record its chronological list of crossing events. The trace's commutation class permits interchanging consecutive crossings on disjoint slots. The target need not be identity. This sharpens the fixed-trace greedy test in [the paired-inversion reduction](reduced-pair-cover-agent80.md).

A Winkler macro at boundary j consists of the center crossing at i=2j, followed by the two commuting side crossings at i-1 and i+1. In rank notation [a,b,c,d] becomes [c,a,d,b] and the three required inequalities are a>c, b>c, b>d.

For every even-index event e at i with high rank h and low rank l, assign a right-side claim if the next event on h is at i+1 with h high, and a left-side claim if the next event on l is at i-1 with l low. A missing required claim is a defect. Every odd event can have at most two claims, since the claimant on either rank must be the immediately preceding event on that rank's line. An unclaimed odd event or doubly claimed odd event is also a defect.

**Theorem (local locking).** A reduced trace can be regrouped by disjoint-slot commutations into Winkler macros if and only if all claims exist and each odd event has exactly one claim. No further global dependency-cycle test is needed for an actual realizable adjacent trace.

Necessity follows because the center and sides of every macro are consecutive along the two central ranks, the macro has two odd-index sides, and no side belongs to two macros. Disjoint-slot commutations preserve the indices and the order on each rank line.

For sufficiency, in the current remaining trace the first event must be even: a first odd event would have a claimant before it along one rank line. Let its index be i and its high rank be h, low rank l. After the center crosses, h occupies slot i+1 and remains there until its claimed next event at i+1. Suppose there were an intervening event touching the other slot i+2 of that prospective side. The first such event cannot touch slot i+1 (the next event of h is the claimed side), so must be the center at i+2. Its lower rank x now occupies i+2, and the next event on x is its claimed left side at i+1. Both ranks h and x are adjacent and locked until their respective next events. The first event touching either slot is therefore the same crossing at i+1, giving two distinct center claims to one odd event, a contradiction. This proves there is no intervening event touching either slot of the right side. The left-side argument is symmetric (the intervening center would be at i-2). Consequently both claimed side events commute backwards to immediately after their center. They are disjoint from one another. The three consecutive events now execute exactly the indicated legal Winkler macro. Delete these events and repeat: the remaining trace still has every unique claim, because all retained claimed next events were consecutive along their relevant rank lines, and the removed events belong exclusively to the removed group. Induction completes the proof.

The proof also gives a linear-time structural certificate after the per-rank crossing lists are computed, and a constructive greedy replay. It is not a claim that arbitrary choices of crossing orders are realizable, or that the exact-cover row dependency condition can be discarded for arbitrary covers.

## 2. Defect conservation and braid search

Let E be the trace length, C the number of even events, M the number of missing required claims, U the number of unclaimed odd events, and D the number of doubly claimed odd events. Counting claims in two ways gives 2C-M=E-C-U+D, hence

    3C-E=M-U+D,
    score=M+U+D >= |3C-E|,
    score-(3C-E)=2U.

The score is zero exactly for factorable traces. Unlike an arbitrary approximate matching objective, it has no hidden schedule obstruction. A braid flip of an empty triangle of three rank lines exchanges the two possible three-crossing orders. Along each involved line its two events are consecutive; the first/last crossing indices coincide and the middle index is one away. The flip changes the parity of all three indices and swaps adjacent events on each of the three lines. Only those events and their immediate neighbors need their local costs recomputed. This yields a bounded-degree incremental objective for reduced-word search rather than repeatedly running global replay. Zero-score outputs must still be literally replayed as a final certificate.

Exact checks: the standalone Python [trace criterion and replay](../sims/trace-local-agent80.py) implements the local claims and independent greedy factor test. A separate local C++ exhaustive enumeration agreed for all 16 reduced words on four ranks (4 factorable), and all 292864 reduced words on six ranks (1744 factorable). For projected clean odd lifts of sizes 33 and 39 deleting actual ranks 1 and 3, the exact defect tuples (C,M,U,D) are respectively (682,1,0,29) and (962,1,0,35). These attain the defect-count lower bound but are not factorable. The observed obstruction is predominantly *double* claims on final-pair crossings, not missing crossings. Bounded annealing (150 million proposed elementary flips per size) did not improve the starting score; this is a search failure, not a nonexistence proof for any larger or even original.

## 3. Exact parallel-depth SAT formulation

The [standalone CNF encoder and literal witness replay](../sims/parallel-depth-agent80.py) works for any distinct-rank residual P and a layer bound H. In each layer select a set of nonadjacent pile boundaries; selected macros touch disjoint pairs of piles. Use binary rank variables at each slot and layer, with initial P and final identity fixed. Each action imposes the three strict inversion inequalities and its four-slot permutation. Unselected piles retain their values. Binary comparisons can be non-strict in the Boolean circuit because every layer preserves the initial distinct-rank permutation. All comparisons are conditional on an active action.

The symmetry-breaking constraint that each selected action after the first layer has a selected action at its own or an adjacent boundary in the preceding layer is complete: for any sequential word, give each action the earliest layer one greater than the largest layer of a preceding action sharing either pile (or layer one if none). Disjoint macros commute, so this retiming preserves every event and is legal. The layer index is the length of a longest dependency chain. This produces the stated immediate-previous-layer property, and empty trailing layers may pad the horizon. Conversely, any satisfying assignment gives disjoint legal macros, which can be replayed in each layer in increasing boundary order. Thus SAT iff there is a reduced path of dependency depth at most H. Every successful replay has exactly Inv(P)/3 actions. Taking H=Inv(P)/3 is complete for arbitrary sequential paths; smaller horizons only decide bounded depth.

Optional displacement bounds forbid a rank from being farther than 2t slots from its initial position or 2(H-t) slots from its final position at layer t. Each macro moves any rank at most two slots; therefore these bounds are sound.

Local replay: CaDiCaL 2.1.2 found a 51-move clean reversal of n=9 at H=25. The small structured residual R4 below was UNSAT at H=17, its full possible move count; independent exhaustive direct recursion visited 11 nonblocked states and found no completion. Neither observation is a new original solution. Larger SAT instances at n=32,38 are exploratory; no timeout or bounded UNSAT is a claim against the original conjecture.

## 4. Why the straightforward even sweep analogue fails

For n=2k with n=0 or 2 mod 3, apply the first k-1 nested rightward sweeps of the odd-prefix construction and plan the same deterministic final maximum sweeps R(ceil(v/2),v), v=n,...,2. Relabel the rank board after the prefix by its slots in the reverse-extracted suffix target. The two boards agree outside the first k+1 piles. The intervening relative permutation is

    [2k-1,2k], [2k-3,2k-2], ..., [3,4], [2,2k+2], [1,2k+1].

For k>=3 the first k-1 pairs already have their final-pair ranks in increasing order, at least one at a wrong pile. In a reduced macro path each such pair could not be separated and reunited (its required side inversion has already been consumed). Thus this specific natural even analogue is impossible; the obstruction is structural, not a search timeout. It does not exclude other even sweep schedules.

A different residual from the n=33 projected prefix is R_k on 2k piles, with first k pairs [2,6], [4,10], [8,14], ..., [4k-4,4k] and right k pairs [2k-1,2k+1], [2k-3,2k+3], ..., [1,4k-1]. Its inversion count is 3k^2+k-1, so k=1 mod 3 is necessary for clean completion. R_4 is impossible by the exact small search above. At n=32, projection replay reaches R_16 after 411 clean macros, leaving 261 macros. At n=38 the analogous best prefix has 476 macros and leaves 474. Neither residual is presently resolved. General n=32,38 and the original conjecture remain open.

## 5. Formal evidence and next decisions

[Lean source](../sims/WinklerTrace80.lean), Lean 4.36.0-rc2: eight named kernel checks, standard axioms only. It formalizes disjoint adjacent-swap commutation, the two neighboring-boundary implications, actual-occurrence equality for simultaneous pending obligations, defect arithmetic, and exact move count. The global trace induction and CNF equivalence are analytic above, not fully Lean-formalized.

Next: strengthen residual search with local lock-aware multi-braid changes rather than repeatedly perturbing well-formed regions; test bounded-depth SAT and constructive sweeps with different prefixes; seek independent review. No count increment and no novelty claim beyond the repository's prior fixed-trace test.
