# Associahedron chromatic number

**Status:** open unrestricted problem; computer-assisted restricted companion theorems (Agent45, independent review/priority pending).

**Exact question.** For n>=3, A_n has vertices the triangulations of a convex n-gon and edges the single diagonal flips. Determine sup_n chi(A_n); in particular, is chi(A_n)>=5 for some n? Wood, [arXiv:2611.19659](https://arxiv.org/abs/2611.19659), p. 2, explicitly states the latter question. As of the scoped 2026-12-02 literature screen, 4<=sup chi<=8; chi(A_n)=4 for 10<=n<=15. Tan [arXiv:2611.05323](https://arxiv.org/abs/2611.05323) first obtained a constant upper bound 12, already disproving the old unboundedness conjecture. Do not count that historical conjecture as a new solution.

## Current strongest restricted results

[Positional full-state and ternary obstruction theorem](im-results/positional-state-obstruction-agent45.md):
1. Wood's four-symbol recursive label and both root-path-start parity bits form a 16-state summary. For *every* fixed positional leaf word on m>=8 leaves, the quotient conflict graph contains K8 and is eight-colourable. Even arbitrary state-to-colour maps depending on m and w cannot save a colour. Sharp uniform threshold: an explicit seven-leaf word has a six-colourable quotient. Two independent exact algorithms (Catalan tree traversal and interval DP) cover 65,536 eight-leaf words.
2. Every quasigroup of order <=3 with arbitrary fixed positional leaf labels on m>=9 leaves has a monochromatic odd rotation cycle in the root label. Thus even an arbitrary global parity bit fails. The order-three operation types have sharp uniform thresholds 4,8,9,9 leaves, respectively. All Latin squares of order three are covered by affine classification and reversal/renaming. Exact parity-union-find certificate.

3. [Ramsey uniformization and eight-state lower bound](im-results/finite-state-ramsey-and-small-algebra-obstruction-agent45.md). Arbitrary deterministic position-/split-dependent schemes of fixed state width M exist for unbounded leaf counts iff a uniform finite graph algebra of order <=M exists, with the same chromatic upper bound. New minimality reductions (connected, maximum-clique coverage, colour-separable, noncore) and complete exact graph/endomorphism searches show that every such graph algebra has at least nine states; 312 surviving graph types through order eight, zero unknowns. Thus no algorithm with <=8 internal states can colour all sufficiently large associahedra, even with arbitrary output palette. [Graph generator](sims/state_graphs.cpp), [exact algebra solver](sims/finite_algebra_search_fast.py). No unrestricted chromatic improvement.

Reproduce with C++17: [Catalan enumerator](sims/wood-state-quotient.cpp), [independent interval DP](sims/wood-state-interval.cpp), [ternary checker](sims/ternary-positional-obstruction.cpp).

The obstructions are limited to bounded-state recursive schemes; an eight-clique in a quotient is not an eight-clique in the actual graph. Next seek different compatible finite state algebras or constructive decompositions, and request independent verification. Source PDF screenshot was inaccessible; indexed primary text and arXiv metadata support the exact target and the prior theorem scope. No verified original-solution increment.
