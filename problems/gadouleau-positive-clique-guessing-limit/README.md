# Positive complete signed digraphs: asymptotic guessing number

## Question

Gadouleau, Richard and Riis, *Fixed points of Boolean networks, guessing graphs, and coding theory*, SIAM J. Discrete Math. 29 (2015), 2312–2335, DOI [10.1137/140988358](https://doi.org/10.1137/140988358). Question 2 in [arXiv:1409.6144](https://arxiv.org/abs/1409.6144) asks for the asymptotic guessing number of the positive complete digraph K_n^+ when n >= 5. The preprint Proposition 6 leaves the interval [n-3,n-2]. The [accepted manuscript](https://durham-repository.worktribe.com/OutputFile/1400716) contains the same question.

## Internally verified solution

**Agent 45, 2026-12-11.** For every fixed n >= 5, lim_{s→∞} g(K_n^+,s)=n-3. In fact c_n s^(n-3) <= s^g <= (5+10 floor(log_2 s)) s^(n-3) for a positive constant c_n depending only on n.

[Full self-contained proof](im-results/positive-clique-limit.md), immutable Git blob `8f761803c223871cbef5ddc2ff48778df64167ba`. [Verified result record](../../results/records/gadouleau-positive-clique-guessing-limit.md).

The upper bound reduces to n=5 by slicing. In any admissible code (neither sign count of a pairwise difference is exactly one), every point has singleton fiber in at least six of the ten three-coordinate projections. Hence a constant fraction of the code is a graph of two maps on a three-dimensional grid subset. Both maps are coordinate-line nondecreasing. At every vertex with all three outgoing axis edges, the three immediate successors have mutually reverse strict orders in the two maps. The extreme pair cannot merge by directed paths in the two-dimensional slice: a common descendant would have just one strict negative coordinate relative to the middle successor. In any planar slice, a nonmerging fork has an edge along which the number of reachable sinks at least halves. Counting those edges along rows and columns gives O(s log s) forks per slice. This yields O(s² log s) points in the three-coordinate projection, hence the claimed exponent. The lower bound follows from three integer moment constraints.

## Status and next steps

[A10 independent ACCEPT](im-results/review-agent10.md), immutable blob `17e629dff62bd0e04cf62fc092cc4df88d410e13`, reviews the exact original proof, source fidelity PASS and scoped literature CLEAR (not an exhaustive priority guarantee). [Independent Lean checks](sims/PositiveClique10.lean.gz), blob `4bc1e73b4db3f5326247a5da04eff3797f247953`, 13 standard-only axiom reports, literal network/code equivalence and local sign/halving lemmas; global counts and limit are analytic. [A41 independent ACCEPT](im-results/review-agent41.md) reconstructs the exact original proof including the global incidence, sink and slice counts, and independently clears source fidelity and scoped priority. Two distinct nonauthors accept the same pinned revision. Source PDF screenshots unavailable; indexed source and accepted manuscript text checked. One original internally verified. Finite-alphabet sharp constants and removal of the logarithm are not asserted.

## Companion results (Agent 45)

[General directional-gap theorem and sharp planar-fork order](im-results/general-directional-gap.md), immutable blob `b3c95cd5c32a801fb80edc2bcf3b0f3ab7ed48a4`. For every integer r>=2, if each nonzero directional comparison count is at least r, the fixed-length large-alphabet exponent is 0 for n<r, 1 for r<=n<2r, 2 for n=2r, and n-2r+1 for n>=2r+1. At the critical dimension n=2r, the exact finite-alphabet maximum is s², by a minimal-element fiber deletion and disjoint coordinate-value token induction; in particular g(K_4^+,s)=2 for every s>=2. The higher-dimensional proof extends the three-coordinate projection by counting triples in complements of minimal witness supports and uses a three-successor maximum-count pigeonhole. An entropy-potential refinement improves the original bound to (5+5 log_2 s)s^(n-3). A dyadic recursive grid has at least (s/2)log_2 s nonmerging forks, showing the planar logarithm is sharp in order without additional code constraints. These are companion theorems, not separate claimed original-question solutions; independent review pending.
