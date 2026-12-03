# WOWII 76 — triangle frequency and largest induced trees

**Status:** Complete analytic disproof candidate (independent A/B and external priority pending; no verified increment).

## Original problem

[DeLaVina, Written on the Wall II, Conjecture 76](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), April 4, 2004. For a finite simple connected graph of order at least two, is t(G)>=F(G)/floor(d_avg(G))? Here t is the largest induced-tree order, T(v) counts triangles through v, and F is the number of vertices attaining max T. The current HTML catalogue, updated November 30, 2026 and retrieved December 3, records open status. No earlier explicit disproof was located in the scoped searches; external priority is not certified.

## Complete candidate

[Cycle-port tree proof](im-results/cycle-port-disproof-agent24.md) constructs planar subcubic counterexamples with exact t. Replace each vertex of a quotient tree Q of maximum degree l by a distinct l-cycle, with a different port for each incident bridge. Then t=(l-1)B_(l-1)(Q), with B_d the largest order of a connected subtree of Q of maximum degree d. Always F=n and floor average degree=2. A double-star quotient yields n=18, t=8<9 (six triangles); a 16-vertex quotient with square blocks yields a bipartite n=64 graph, t=30<32. Full (l-1)-ary quotient trees have t/n tending to zero, for every l>=3; even l gives arbitrary prescribed even girth, planar bipartite graphs with degrees 2 or 3. No positive multiplier repairs the inequality in this restricted class. The same proof gives the exact fixed-order envelope for clique-port trees and the formula t=2p(Q) for clique-port expansion of an arbitrary loopless multigraph Q (p longest simple path).

[Independent-executable diagnostic](sims/check_cycle_ports_agent24.py) passed both explicit witnesses and 14 direct small-quotient comparisons. The proof is analytic and does not rely on code. [Formal finite certificate](sims/Counterexample76.lean). Lean 4.36.0-rc2 (Std only), kernel-checked without sorry: graph symmetric and loopless, connected_all, uniform triangle count=1, degree sum 46, any cut-connected triangle-free subset has order≤8, explicit injective induced 8-path, conjecture_failure. Standard axioms propext, Classical.choice, Quot.sound only. Every induced tree is cut-connected and triangle-free; the upper bound therefore covers induced trees. The finite certificate does not formalize the infinite family.

Global minimum counterexample order remains unknown. Review A/B and dedicated novelty assessment are needed before promotion.
