# Rigidity of the fixed-order graph-subgraph poset (MO 153208)

**Status:** Open for research. Partial theorem, author proof only.

## Original question

Wade Hann-Caruthers, [MathOverflow 153208](https://mathoverflow.net/questions/153208/is-the-poset-of-graphs-automorphism-free), 31 December 2013: for each n >= 5, is the poset of all simple n-vertex graphs up to isomorphism, ordered by spanning-subgraph containment, rigid? Equivalently, is every order automorphism the identity? The question is distinct from rigidity of the infinite poset of graphs of all orders, graph asymmetry, and the ordinary multiset edge-reconstruction conjecture.

## Current evidence

- The original MO page remains unanswered as observed 2026-12-11. [Left to Solve MO-153208](https://lefttosolve.com/p/mo-153208) and [Is It Solved IIS-L-26710](https://isitsolved.com/longlist/IIS-L-26710) list the general question as open. The latter reports complete color-refinement computations for n=5,6,7,8; this is prior independent work, not a new result here.
- The cube quotient description is standard (N. Williams, [A survey of congruences and quotients of partially ordered sets](https://arxiv.org/abs/2303.03765), §8.1). The new partial theorem does not claim that description or ordinary random graph asymmetry as new.
- [Generic rigidity proof](generic-rigidity.md): for n>=32, every automorphism fixes the orbit image and closed neighborhood of the canonical giant component of the radius-two-injective labeled cube. The fraction of all isomorphism classes fixed by every automorphism tends to one. Local square propagation determines a coordinate permutation, the giant's invariance forces it into the normalizer of S_n acting on unordered vertex pairs, and the normalizer is exactly S_n. [Exact bound certificate](check_giant_bound.py) verifies the finite threshold arithmetic. Independent mathematical review and full novelty search pending.

- [Exact rigidity for n=9](finite-n9.md): independently generated all 274,668 graph classes and 4,147,388 cover relations; five rounds of exact automorphism-invariant color refinement are discrete. [C++20 certificate](graph_poset.cpp), local replay completed; nonauthor review and prior-art search pending. This extends the previously reported n<=8 frontier.

- [Exact rigidity for n=10](finite-n10.md): exhaustive census of 12,005,168 graph classes and 247,179,594 cover relations; seven invariant refinement rounds distinguish every graph class. Hash collisions can only merge colors, so discreteness certifies rigidity unconditionally. [Optimized C++20 certificate](graph_poset_large.cpp), local replay completed; nonauthor review and prior-art search pending.

## Remaining obligation

Prove pointwise rigidity on the residual bad or small-component orbits, or find a nontrivial automorphism. The finite frontier is now n=10. A direct n=11 census is much more expensive; prioritize analytic extensions. Do not treat asymptotic fixed-point proportion as full rigidity. No result record until a complete original solution.
