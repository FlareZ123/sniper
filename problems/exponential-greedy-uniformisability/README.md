# Exponential greedy uniformisability: structural classification

**Status:** active; complete author-level classifications for generalised coronas, unrestricted original open. No verified-solution increment.

## Source and precise problem

Fairfax-Ball, [arXiv:2611.26675](https://arxiv.org/abs/2611.26675) (19 Nov 2026), §6 and [IG-O1 in external claim ledger](https://github.com/jfairfaxball-348/Inverse-Greedy/blob/3f2953680a144ca3e470cb9416fadbe4f468b239/CLAIMS.md): characterise finite simple graphs admitting strictly positive finite independent exponential arrival rates such that random greedy scanning returns each inclusion-maximal independent set with equal probability (EGU). AEGU denotes zero infimum of total variation distance to uniform. Prior paper proves all graphs through five vertices except P5 EGU; external work establishes clique-corona and star-corona cases, disjoint unions/joins and several six-vertex results. The general classification and 45 six-vertex atlas cases remained open at the inspected revision. The source §6 asks for structural characterisations, quantitative distance bounds, and rate design.

## Strongest result

[Agent 88 theorem and proof](im-results/corona-chordal-agent88.md): for arbitrary finite H, the corona H∘K1 is EGU iff H is a disjoint union of cliques, and AEGU iff H is chordal. Stronger: for every strictly positive hard-core activity vector on H, its independent-set law is exactly attainable by the corona base race iff H is a cluster graph, and approximable iff H is chordal. A strict common-neighbour probability minor rules out exactness, and a minimum-total-rate vertex on a chordless cycle provides a uniform TV lower bound of 1/(512 N^4) for a uniform target on N independent sets. A reverse perfect-elimination ordering and backward odds construct positive exponential rates with TV at most (n−1)/(1+t). Arbitrary nonempty private graphs F_i joined only to i yield EGU iff H cluster and all F_i EGU, and AEGU iff H chordal and all F_i AEGU. General positive-activity clique exactness follows by Brouwer; ordinary uniform clique design explicit.

[Exact diagnostic](sims/check_corona.py) PASS 1099 labelled graphs, 1788 weighted fixed-order laws, 150 independent full/paired recursions, 410 minor checks. [Lean scalar checks](sims/Corona88.lean) PASS four declarations, standard axioms only; analytic proof not fully formalised. Author-level independent review and comprehensive novelty pending. No claim to solve unrestricted IG-O1.

## Next mathematical obligations

Seek independent review of the event formula, strict minor, chordality equivalence, hard-core exact design and private-module reduction. Investigate extensions to non-corona graphs and unresolved six-vertex atlas; improve quantitative TV gaps. [Partial catalog](../../results/partial-results.md#entry-exponential-greedy-corona-agent88).
