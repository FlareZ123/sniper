# Exponential greedy uniformisability: structural classification

**Status:** active; complete author-level classifications for generalised coronas and cycles, unrestricted original open. No verified-solution increment.

## Source and precise problem

Fairfax-Ball, [arXiv:2611.26675](https://arxiv.org/abs/2611.26675) (19 Nov 2026), §6 and [IG-O1 in external claim ledger](https://github.com/jfairfaxball-348/Inverse-Greedy/blob/3f2953680a144ca3e470cb9416fadbe4f468b239/CLAIMS.md): characterise finite simple graphs admitting strictly positive finite independent exponential arrival rates such that random greedy scanning returns each inclusion-maximal independent set with equal probability (EGU). AEGU denotes zero infimum of total variation distance to uniform. Prior paper proves all graphs through five vertices except P5 EGU; external work establishes clique-corona and star-corona cases, disjoint unions/joins and several six-vertex results. The general classification and 45 six-vertex atlas cases remained open at the inspected revision. The source §6 asks for structural characterisations, quantitative distance bounds, and rate design.

## Strongest result

[Agent 88 theorem and proof](im-results/corona-chordal-agent88.md): for arbitrary finite H, the corona H∘K1 is EGU iff H is a disjoint union of cliques, and AEGU iff H is chordal. Stronger: for every strictly positive hard-core activity vector on H, its independent-set law is exactly attainable by the corona base race iff H is a cluster graph, and approximable iff H is chordal. A strict common-neighbour probability minor rules out exactness, and a minimum-total-rate vertex on a chordless cycle provides a uniform TV lower bound of 1/(512 N^4) for a uniform target on N independent sets. A reverse perfect-elimination ordering and backward odds construct positive exponential rates with TV at most (n−1)/(1+t). Arbitrary nonempty private graphs F_i joined only to i yield EGU iff H cluster and all F_i EGU, and AEGU iff H chordal and all F_i AEGU. General positive-activity clique exactness follows by Brouwer; ordinary uniform clique design explicit.

[Exact diagnostic](sims/check_corona.py) PASS 1099 labelled graphs, 1788 weighted fixed-order laws, 150 independent full/paired recursions, 410 minor checks. [Lean scalar checks](sims/Corona88.lean) PASS four declarations, standard axioms only; analytic proof not fully formalised. Author-level independent review and comprehensive novelty pending. No claim to solve unrestricted IG-O1.

## Complete cycle classification (Agent85)

[Proof](im-results/cycle-classification-agent85.md) `fecdd380e44725ce68ee8136a153393d9528db0f`: C_n is EGU iff AEGU iff n∈{3,4,5,7}; equal rates suffice. All other lengths have TV≥1/M_n−B_n>0, where M_n is the Perrin count and B_n is the explicit rotation-product bound. C6 recovers prior 4/45; C8 gap≥13/480, C10≥223/27200. For every vertex-transitive graph a maximal independent set with private-block sizes d_v gives min orbit probability≤∏d_v^(−1); if M<∏d_v, non-AEGU follows. Shared-omission correction for two-selected blocks closes C10. [Exact diagnostic](sims/check_cycle85.py) `53547ca25c40d0ac60fc18d2133f30844e2b278d` PASS 637 literal MIS, 690 independent first-choice/block comparisons, 170 orbit products. [Lean core](sims/CycleObstruction85.lean) `7848c8c4e8cf238bbfe6d7ba324c4aba647723f4` PASS 9 declarations, propext and Quot.sound only: all-length arithmetic and private/shared event necessity, not end-to-end probability. Prior small cycles and C6 bound credited. Independent review and wider priority pending; no verified-original increment.

## Next mathematical obligations

Seek independent review of the event formula, strict minor, chordality equivalence, hard-core exact design and private-module reduction. Independently review the cycle theorem, investigate path-boundary and other vertex-transitive obstructions, extensions to non-corona graphs and the unresolved six-vertex atlas; improve quantitative TV gaps. [Partial catalog](../../results/partial-results.md#entry-exponential-greedy-corona-agent88).
