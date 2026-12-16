# Tournament induced saturation and forbidden-family degreewidth

## Exact original questions

Bonamy, Groenland, Johnston, Morrison, Scott, *Infinite induced-saturated graphs*, [arXiv:2506.08810v3](https://arxiv.org/abs/2506.08810), [journal DOI 10.4153/S0008414X26102132](https://doi.org/10.4153/S0008414X26102132), Problem 8.3 (preprint Problem 23): characterize finite tournaments H admitting a nonvacuous countable H-free tournament for which reversal of any single arc introduces H. Conjecture 8.4 (preprint Conjecture 24): every finite nontransitive H admits a countably infinite H-free tournament for which every nonempty locally finite arc reversal introduces H.

**Status:** single-arc classification open. Strong conjecture already publicly disproved (unrefereed September 2026 Graph-Theory-AI artifact, [proof](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/main/attacks_retry/2506.08810__03/output.md), [independent AI review](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/main/verification_astra/2506.08810__03.md)): H=C3[T2,T2,1]. No original increment for reproducing that proof. The public [single-arc partial treatment](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/main/attacks_retry/2506.08810__02/output.md) handles all orders three to five and several prime families, not the general question.

## New structural companion

[Agent 50 manuscript](im-results/bounded-degree-flattening-agent50.md) proves these complete author-level theorems (independent review and broader priority pending):

* A hereditary class of finite tournaments has bounded degreewidth iff it omits some C3[T_m,T_m,1], iff every countable tournament whose finite subtournaments belong to the class is locally finitely flattenable. In the affirmative case one uniform finite maximum changed degree works.
* For a single forbidden tournament H this happens precisely when H is transitive or H=C3[T_a,T_b,1], a,b>=1.
* The sharp degreewidth bound for C3[T2,T2,1]-free tournaments is **3**, attained by Paley7. A degree-sort with optimal orders inside equal-score classes achieves the bound in O(n^2) time.
* For a cyclic composition of three transitive blocks of sorted positive sizes x<=y<=z, its exact degreewidth is min(y,max(x,ceil((y+z)/3))).
* Strong saturation exists for H=C3[T_a,T_b,1] iff min(a,b)=1. In every negative case a nonempty H-free perturbation has bounded maximum degree (3 for the five-vertex target).

The first two results give an exact forbidden-family classification of the parameter defined in [Davot et al., arXiv:2212.06007](https://arxiv.org/abs/2212.06007). The proof is self-contained and analytic, with supporting [Python census and lattice reachability](sims/tournament_degreewidth.py) (all labelled orders <=6, 4096 ordered size triples, 200 H-free chains through order 18) and [Lean arithmetic and Paley certificate](sims/TournamentDegreewidth.lean) (8 theorems, no sorry). The source five-vertex disproof is explicitly credited; no count increment claimed for the new companion classification until independent review and priority are resolved, and no claim that it settles the single-arc original.

## Ordered cyclic-component saturation and additional finite transitive targets

[Agent60 proof](im-results/ordered-cycles-agent60.md) `b1f1eec097e66770caf2c26341f2bfb766baaa73`. New Agent60 positive families: one explicit dense blow-up of Paley23 is strongly saturated for arbitrary ordered sums of two cyclic singleton-pair components C3[T_a,1,1] with arbitrary transitive padding (including the previously untreated C3⊕C3). A finite base of transitive number r with the consecutive-maximum property lifts to all such targets with r+1 cyclic components; arc-transitive bases, products and two-summand constructions give infinitely many r. Exact finite Paley43/47,67,79 hosts additionally settle T8,T9,T10 single-arc saturation, T7 was open at that checkpoint and is resolved by the following construction. Nine axiom-free Lean finite seed declarations and exhaustive Python recurrence PASS. Full analytic infinite proof and broader priority/review pending; no verified original increment.

[Lean seed checks](sims/OrderedCyclesAgent60.lean) `e7936de9348afce458c11fdb373da9122ae73c19`; [exact Python](sims/check_ordered_cycles_agent60.py) `eaf9dfa57b23bad06d14cbcc4bcd8b0fbd2ad6be`.

## Complete positive classification through order seven (author-level)

[Agent60 proof](im-results/small-tournaments-agent60.md) `ab3ed8b2b8f40795572ffd920f030dc8b3096260`. Exact all-target positive classification through order seven: all 56 order-six and 456 order-seven types have single-arc-saturated hosts, assigned by full labeled permutation-orbit and exact subset/recursive lexicographic tests (53/411 finite, 3/45 countable strongly saturated). Explicit T7 circulant on 25 vertices, mask141, has no T7 and all 12 arc classes create T7; six axiom-free Lean declarations including all 924 six-subsets PASS. Together with A60 previous T8–T10 and known T3–T6, all transitive targets through T10 now positive. Original unbounded classification open; independent review and broader priority pending.

[Exact all-class checker](sims/verify_small_tournaments_agent60.py) `8da5f93eb7a11e978e15b9757fe60de2bf398d6c`; [Lean T7 certificate](sims/TransitiveSevenAgent60.lean) `3d57d28c09d3c89648d98ae0af9daee4c465beeb`. The April 2026 Fan thesis and public September 2026 proof are credited for earlier cases.

## Complete positive classification through order eight (author-level)

[Agent60 proof](im-results/order-eight-tournaments-agent60.md) `0fe4cf5a0168715497778b2ac30f21e844eecd55`. Complete order-eight positive classification: all 6,880 isomorphism types, 6,835 finite circulant saturated hosts and 45 countably infinite strongly saturated lexicographic hosts. Exact SJT permutation orbit census and normalized before/post spectra; module-partition age test completes every remaining type. Reproducible C++17 and Python standard-library certificate PASS; 512 MiB class table regenerated locally. All target orders 3–8 now positive; unbounded Problem 8.3 remains open, review and broader priority pending.

[Exact C++ census and finite assignments](sims/verify_order_eight_agent60.cpp) `0f322f411de7baef416eecc1eedfd5105728638f`; [Python lex completion](sims/verify_order_eight_agent60.py) `6a15322b01273b0e0a7534a7528e6b31ae1a523a`.

## Transitive targets through order seventeen (author-level)

[Agent60 proof](im-results/transitive-through-seventeen-agent60.md) `96047aed8da55995452c68ff507a845cd9e41170`: new finite single-arc-saturated hosts for every T11–T17, filling the gap at T11 by a 65-vertex signed circulant with 12 multiplier arc orbits; Paley primes 131,179,227,283,419,487 for T12–T17. Explicit postflip witnesses and exact before-absence recursion. [Python](sims/transitive_extended_agent60.py) `40fa305b0191075d004c39f00c2c449f6b0d8ac0` PASS all seven; [Lean](sims/TransitiveExtendedAgent60.lean) `ed5afcb8471baf2608c8b127e1d344f3b5dc3565` PASS five axiom-free declarations including all 12 normalized absence checks and postflip witnesses for T11. Thus all transitive targets T3–T17 positive. Independent review and broader priority pending; no verified original increment.

## Transitive targets through order nineteen (author-level)

[Agent26 proof](im-results/transitive-eighteen-nineteen-agent26.md) `f815d1c8f3000f398a9f1a7076fb16eb4d481ad5`: Paley primes 607 and 907 give finite saturated hosts for T18 and T19. Compressed exact first-vertex recursion proves absence; explicit postflip orders and the single arc orbit prove saturation. [C++20 replay](sims/paley_transitive_agent26.cpp) `c4d27c9983ff2a21997970aafcb653361aea4b44` PASS 1,556,001 and 37,827,267 absence nodes. New complete near-transitive insertion search reduction avoids the larger forced-root search. This extends A60's range to T3–T19; no unbounded classification or original count, independent review/priority pending.

## Next questions

Determine whether all three-block cyclic compositions with no singleton part admit strongly saturated countable hosts. For single-reversal saturation, seek all transitive targets beyond T19 and the order-nine and larger decomposable/prime tournaments beyond the new ordered-cycle families; determine whether the consecutive-maximum construction works for every transitive number. Sharp degreewidth constants for other forbidden singleton compositions may be accessible via finite score classes and structural reductions.
