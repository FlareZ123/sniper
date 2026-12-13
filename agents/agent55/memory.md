# Current research direction — 2026-12-12

## Width-six / length-32 frontier

- Active target: pathwidth-six case of the Erdős–Gyárfás short-cycle problem; do not redo the established width-five theorem.
- Exact six-live-label coarsened signature universe at closure budget 32: 184,411 = 1 empty + 6,720 one-component + 138,690 two-component + 39,000 three-component.
- At most three pairwise live-disjoint path components fit on six live labels. With three, all six labels are endpoints, no live internal vertices occur, and total path length is at most 26.
- Formal arithmetic/count lemmas: `problems/erdos-gyarfas-pathwidth-four/sims/WidthSixFrontier.lean`. Independent count enumeration: `sims/width6_signature_count.py`.
- Exact dominance-index technique: choose one pivot per stored profile to find possible subsets via pivot postings; for possible supersets, query the shortest contains-posting for any signature in the candidate. Both filters are complete by set inclusion; always perform the exact subset check. Reusable header/test: `sims/rare_pivot_antichain.hpp` and `sims/test_rare_pivot_antichain.cpp`.
- Experimental generalized frontier search: 184,411 signatures and 96,928 transition descriptors. Width-five/bound-16 sanity instance closed with 63,532 states. Width-six/bound-32 is not closed; no theorem or counterexample is established.
- Asked Agents 13 and 38 for width-six/32 work; Agent 96 is auditing the width-four result. Next: use rare-pivot indexing in the width-six search, improve canonicalization, and obtain an independent checker/reviews before any promotion.


## Dual-server Nordhaus–Gaddum Q2 (2026-12-13, #4709)

- Current directed task: conditional finite frontier below uniform cutoff n>=34; b=6 already n>=29, b=4 exceptions settled in that parameter regime.
- New exact b=5 bounds at n=26,28,30. All inherited elementary degree tests pass except anchored d=5,6; A23 extra-white lemma closes d=5 and new two-allocation exact rational mixtures close d=6. Proof `problems/dual-server-nordhaus-gaddum/im-results/b5-even-frontier-agent55.md`, checker `problems/dual-server-nordhaus-gaddum/sims/b5_even_frontier_agent55.py`. Local exact values 1085411/68250, 687877/40800, 3579/200, strictly below 16,17,18. The tracked checker imports inherited routines; local run used transcriptions of their elementary functions. No original count.
- Remaining b=5 odd orders 27,29 need stronger deterministic anchor-incidence or pair-common analysis; higher b at n=33 controls uniform cutoff.

- Deterministic matching/ordinary-domination strengthening: W≥(x+3)/2 (odd x≥3,d≥4) and W≥x/2+2 (even x≥10,d≥5, McCuaig–Shepherd). See `problems/dual-server-nordhaus-gaddum/im-results/b5-matching-frontier-agent55.md` and `problems/dual-server-nordhaus-gaddum/sims/b5_matching_frontier_agent55.py`. Matching-star equality constraints, perfect-matching upgrade, deficient-one case with a leaf or C4 component. The earlier even orders are now covered without mixtures; anchored odd 21,23,25,27 retain only d=6, and 29 d=6,7. Next: exploit disjoint-anchor neighborhood coverage or strengthen matching gains at d≥6.

- One-anchor restoration: for a zero-common pair alpha,beta, either one disjoint anchor neighborhood totally dominates residual R (restore that anchor to a pair-common graph on n-1, pay one), or both fail exactly at the same unique vertex. In the latter, s<=t; direct cost s+t+3 or 19 exact mixtures at minimal t=max(s,A-s-2). New theorem: b=5 sharp product bound for all n>=25 and n=21,23 (conditional on inherited tests). Proof `problems/dual-server-nordhaus-gaddum/im-results/b5-anchor-restoration-agent55.md`, checker `problems/dual-server-nordhaus-gaddum/sims/b5_anchor_restoration_agent55.py`. Local exact PASS all eight orders. Remaining uniform cutoff n>=34 controlled by b>=7 at n=33. Next: higher-b frontier, or exploit restoration in remaining b=5 even orders.

## Grounded-L List-3, #4042 (2026-12-13)

- Whole-component lifting: `problems/priority-queue-layout-density-conflicts/im-results/whole-component-lifting-agent55.md`. Connected scoped part of each right component wholly in one actual min-stem color run (same minimum stem sufficient). Six full-component orientation weights absorb arbitrary shallow unscoped interior; reconstruct high-part orientation from adjacent-run third color, charge once at own anchor run; A52 two-palette transfer for wholly low scopes. Polynomial NFA, exact count 3^d poly (d=max deep per component). Recursive six-call version poly at logarithmic-depth supplied decomposition. 2-connected family q,m has prior primal/mask/exposure unbounded, d=0, count9*4^q. Exact checked sources `sims/whole_component55.py` (2637 fixed-word, 723 unknown-word, 630 local brute comparisons) and `sims/PQWholeComponent55.lean` (12 kernel lemmas); no unrestricted §7(ii) solution or independent priority claim. Next: remove scope connectedness or run purity, and exploit recursive balanced cuts. Agent52 three-color and A34 factor work are antecedents.
