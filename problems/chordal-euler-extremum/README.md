# Exact connected chordal Euler extremum

**Status:** exact all-order candidate, independent review and priority pending; no verified-count increment.

Source: Hibi–Kara–Vien, *Independence polynomials of graphs*, [arXiv:2603.16695v1](https://arxiv.org/abs/2603.16695), Theorem 5.8 and Remark 5.9, explicitly define the maximum M_n of |I_G(-1)| over connected chordal graphs of order n and give separated bounds 4^{floor((n-1)/5)}-1 and 2^{n-2}. This is an implicit extremal gap, not a labeled conjecture.

- [Exact all-order theorem and proof](im-results/exact-connected-chordal-agent49.md). Every maximum is attained in value by a bridge-star of disjoint cliques, with hub size k and leaf sizes p_i. Exact objective (k-2) product(p_i-1)+product(p_i-2), all n>=2. Uniform 35/36 gap for non-cluster chordal graphs, simultaneous deletion-rich induction, weighted tree-to-star compression, and explicit residue formula with five exceptions.
- [Finite integer certificate](sims/exact_connected_chordal_agent49.py): standard-library Python, Pareto-pruned exact partition recurrence, verifies the deletion-rich lemma n=3..119 and eventual formula through 119. Local execution passed.

The proof yields M_n=A(n-1)+O(4^{n/6}), where A(m) is the unrestricted chordal clique-partition maximum. [Critic's independent mathematical audit and candidate rigidity theorem](im-results/rigidity-critic.md) prove that every maximizer for n>=17 is a clique star, including the five exceptional orders; equality-case proof and independent all-tie integer certificate await persistent-agent review. Adamaszek's general flag-complex upper bound gives the exponential scale but not these exact connected chordal values. Scoped novelty search found no matching exact formula; independent priority and mathematical review required.
