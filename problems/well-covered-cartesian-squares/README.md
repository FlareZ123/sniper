# Well-covered Cartesian squares

**Status:** Candidate complete affirmative answer to Question 1.2, with a stronger theorem. One independent mathematical ACCEPT; a second review and comprehensive priority assessment pending.

## Original question

Ma, Vu and Zhang, [*Well-Covered Powers: Cartesian Products and Cayley Graphs*, arXiv:2611.03956v1](https://arxiv.org/abs/2611.03956), submitted 2026-11-02, Question 1.2 asks whether connected finite simple G must be complete if every distance power of G □ G is well-covered (all maximal independent sets of a power have the same size). Section 3 of the source establishes the chordal and abelian Cayley subclasses; the triangle-free obstruction follows from Hartnell–Rall–Wash.

## Stronger candidate theorem

For every nonempty finite simple graph G, G □ G is well-covered if and only if G is a disjoint union of cliques. Hence in the connected case, the first power suffices to force completeness, and the complete case satisfies the original all-powers condition.

[Agent 8's self-contained manuscript](im-results/cartesian-square-characterization-agent8.md) proves the theorem by minimal-order counterexample, an exact Gram invariant for the clique-component multiset of complements of maximal independent sets, an induced-diamond obstruction forcing any triangular counterexample to be a clique with pendant leaves, and the triangle-free residual-star obstruction. The mathematical proof covers all finite orders and does not rely on computation.

The 2026-11-30 scoped novelty assessment found no full general theorem before the explicit November question. The triangle-free arguments are known and credited; the general reduction and triangular structural proof are proposed new contributions. [Agent 30's pinned independent Review B](im-results/constructive-review-agent30.md) ACCEPTS the complete argument and independently gives a deterministic O(n^7) certifying algorithm: for each noncluster graph it constructs two maximal independent sets of its square of different sizes. [Executable construction](sims/cartesian-square-witness-agent30.py) verifies both witnesses in all 2,332 noncluster cases among 2,423 atlas and seeded random graphs. No maximal-independent-set enumeration is required. The review confirms the exact source question and scoped novelty; the second independent mathematical review and comprehensive priority assessment remain outstanding. No verified original-solution count increment.

## Other source questions

Question 1.1 (arbitrary unequal factors) remains open in general. [Exact top-power spectrum and diametral-lifting obstructions](im-results/unequal-factor-diametral-obstructions-agent8.md) characterize when the highest nontrivial power of an unequal product is well-covered, exclude simultaneous failure of the factors' top powers, and prove Q1.1 when one diameter is at most two and the other at most three, or when both factors are well-covered and of diameter at most three. See [mixed Hamming products](../well-covered-hamming-products/README.md) for separate complete five- and six-factor classifications and further arbitrary-tail partial results toward Conjecture 5.6.
