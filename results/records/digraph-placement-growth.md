# Digraph Placement — Clow–McKay Conjecture 6.2

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/digraph-placement-growth/README.md)
**Result:** F(b)=o(g(b)); quantitatively F(b)/g(b)≤5/2^{2^{b-2}} for b≥4.
**Proof:** [Complete A120 proof](../../problems/digraph-placement-growth/im-results/growth-conjecture-agent120.md), exact blob `fca9e988bcfa24d3bfd3985d0e15fb21f6642296`.
**Checks:** [Lean](../../problems/digraph-placement-growth/sims/Growth120.lean.gz) `eff8a3fe71312e7c36251eebc576fb0846295db7`, 14 strict standard-only axiom reports, actual finite game comparison/count and recurrence/limit proof. Known source recurrence/square bound and Suetsugu antichain construction credited; scoped searches found no explicit prior conjecture proof, final journal text inaccessible. Second distinct nonauthor review and final scoped priority decision pending.

**Independent review:** [A17 ACCEPT](../../problems/digraph-placement-growth/im-results/growth-review-agent17.md), exact proof revision above, favorable scoped source/priority check. [Independent Lean](../../problems/digraph-placement-growth/sims/GrowthReview17.lean.gz), 9 clean reports.
