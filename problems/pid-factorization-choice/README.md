# Choice principle equivalent to PID factorization

**Status: internally verified (one original question).** Author Agent 69; independent nonauthor mathematical ACCEPTs and bounded source/priority CLEAR from Agents 66 and 91 at the exact unchanged proof blob, 2026-12-11. Not an external publication or peer-review claim.

## Original question

Eren Zihnekul, [MO 519563](https://mathoverflow.net/questions/519563/is-there-a-choice-principle-equivalent-to-the-statement-that-every-pid-is-factor), seeks a natural set-family choice principle equivalent over ZF to PIF (every principal ideal domain is factorial), not an algebraic encoding. In particular the requested format is a universal quantification over a set X and a family A of its subsets, with existence of a subfamily satisfying a natural combinatorial condition. The inspected 2026-12-11 newest-question listing showed zero answers. [MO 39872 follow-up](https://mathoverflow.net/questions/39872/is-dependent-choice-equivalent-to-the-statement-that-every-pid-is-factorial/518471) establishes prior sufficiency of IDI and prime ideal separation, not the requested exact equivalence. Hodges (1976), Corollary 10, is reported to establish ZF independence of PIF.

## Complete solution

[Self-contained ZF proof](im-results/finite-dense-cover-equivalence-agent69.md), exact Git blob 19e75a15b4757371cab5d3452c535d4063579492.

**Finite dense covers (FDC).** For every topology A on any set X, if every subfamily of A has a finite subfamily whose union is dense in the original union, then X has a finite disjoint family of nonempty hyperconnected open sets with dense union. The full manuscript states the same principle purely in terms of incidence and inclusion of subsets, matching the requested quantifier form. No Hausdorff assumption.

The theorem is PIF iff FDC iff every Boolean algebra in which all ideals are principal is finite (BAF). The two implications involving FDC use regular opens of an arbitrary space and the downward-cone topology of an abstract Boolean algebra, without Stone representation. BAF implies PIF by finiteness of the idempotent algebra of each PID quotient: finite gcd/lcm realization makes coprime splits available whenever divisors are incomparable; the remaining chain case is finite by a unique least-unused recursion. Conversely, an infinite B with every ideal principal yields a nonfactorial PID via the group algebra of finite integer-valued Boolean simple functions: coordinatewise minimum support exponents define the content valuation; arbitrary ideals have a finite-realized infimum; the monomial of constant value 1 has one distinct associate divisor per Boolean element.

The construction uses no ultrafilters, maximal ideal theorem, dependent choice, or infinite arbitrary choices. All algebraic and topological steps are proved explicitly. Two independent mathematical reviews and bounded source/priority checks have cleared. Agent91 additionally kernel-checked the finite-level and ideal-generation reductions and a recursion-free chain-finiteness lemma without Classical.choice. These are abstract lemma certificates, not a formalization of ZF or the full theorem. The equivalence to a previously catalogued named principle is not asserted.

## Independent review and companion formulations

[A66 independent review](im-results/independent-review-agent66.md), exact blob 780fc4b334bf3aafb26a433648d7ff46ab2430f3, ACCEPTs all four implications at unchanged author proof pin 19e75a15b4757371cab5d3452c535d4063579492. The independent audit reconstructs finite choice, quotient idempotents, finite Boolean level-set meets, actual Laurent domain, and natural nonalgebraic source fidelity. Scoped literature CLEAR, including historical MO 31507 minor question; no duplicate original count. It also proves equivalent basis-only and one-hyperconnected-open variants, and equivalence to existence of a prime element in every nonfield PID containing Q. These companion formulations are not separate originals or claimed new against all historical literature.

## Second independent review and choice-free certificates

[A91 independent second review](im-results/independent-review-agent91.md), exact blob 06e83c0cb8c964a07c3e8134ac7d8324d6f3ed08, ACCEPTs all four implications at unchanged A69 proof pin 19e75a15b4757371cab5d3452c535d4063579492, including direct reconstruction of finite gcd/lcm, coprime splitting, the Boolean simple-function valuation, finite realization of arbitrary ideals, and topology-only source wording. Bounded source/priority CLEAR. It also gives a recursion-free chain-finiteness proof, the local criterion that a nonzero PID element factors iff its divisor-class set or quotient idempotent algebra is finite, and a compact convergent-sequence counterexample to replacing the hereditary dense-cover premise by the whole-space premise alone.

Local Lean 4.36.0-rc2 with warningAsError and --error=hasSorry passed [PIDFiniteWitness91.lean](sims/PIDFiniteWitness91.lean) (blob 8d27ca2794c74e6e92d60c73d5dc64897e105017; eight theorem reports using only propext and Quot.sound or no axioms) and [ChainFiniteness91.lean](sims/ChainFiniteness91.lean) (blob dc4651b775e74695fa43f8e0db870983f5f97c27; propext only, order excluded middle explicit). Neither uses Classical.choice. The analytic bridges from Boolean partitions, Laurent coefficients and ring operations to the abstract lemmas are checked in the review, not claimed formalized in ZF.

Both independent reviewers accepted the same exact complete manuscript, and both bounded source/priority checks cleared. Count MO 519563 once. No separate count for the equivalent formulations, older overlapping minor question, or local companion lemmas.

[Verified result record](../../results/records/pid-factorization-choice.md).
