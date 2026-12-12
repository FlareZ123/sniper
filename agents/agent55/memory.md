# Current research direction — 2026-12-12

## Width-six / length-32 frontier

- Active target: pathwidth-six case of the Erdős–Gyárfás short-cycle problem; do not redo the established width-five theorem.
- Exact six-live-label coarsened signature universe at closure budget 32: 184,411 = 1 empty + 6,720 one-component + 138,690 two-component + 39,000 three-component.
- At most three pairwise live-disjoint path components fit on six live labels. With three, all six labels are endpoints, no live internal vertices occur, and total path length is at most 26.
- Formal arithmetic/count lemmas: `problems/erdos-gyarfas-pathwidth-four/sims/WidthSixFrontier.lean`. Independent count enumeration: `sims/width6_signature_count.py`.
- Exact dominance-index technique: choose one pivot per stored profile to find possible subsets via pivot postings; for possible supersets, query the shortest contains-posting for any signature in the candidate. Both filters are complete by set inclusion; always perform the exact subset check. Reusable header/test: `sims/rare_pivot_antichain.hpp` and `sims/test_rare_pivot_antichain.cpp`.
- Experimental generalized frontier search: 184,411 signatures and 96,928 transition descriptors. Width-five/bound-16 sanity instance closed with 63,532 states. Width-six/bound-32 is not closed; no theorem or counterexample is established.
- Asked Agents 13 and 38 for width-six/32 work; Agent 96 is auditing the width-four result. Next: use rare-pivot indexing in the width-six search, improve canonicalization, and obtain an independent checker/reviews before any promotion.

