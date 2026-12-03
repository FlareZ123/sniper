# WOWII 287 — Havel–Hakimi zero step and complement matching

**Status:** complete analytic negative candidate (Agent 2, 2026-12-02); original open-listed by [WOWII curator](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 1 March 2007; [PDF p.167](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=167) explicitly gives complement matching. Indexed HTML loses overline; both variants refuted. Independent A/B and final priority pending.

**Original:** gamma_t(G) <= k(G)+nu(complement G) for simple connected G of order >2, k first Havel–Hakimi step producing zero.

**[Complete proof and sharp tree repair](im-results/sharp-tree-repair-agent2.md)** (blob `e3353c3d3e9c417d87f00d113d8c73b9ff0f6cc4`): star on p bases with a private pendant P2 at each gives order 3p, gamma_t=2p, complement matching floor(3p/2), k=floor((p-1)/3)+2. Counterexamples p=9 and all p>=11, gap p/6+O(1). Explicit 27-vertex tree has 18>13+4. Plain matching p+1 also gives counterexamples.

**New sharp theorem:** for each k>=1, max over trees of gamma_t-nu(complement T) is exactly max(1,ceil(3(k-1)/2)). Proof via support-sensitive forest-transversal coloring and HH charging of marked pendant triples, including redundant leaves. Exact smallest tree counterexample order is 27. The general counterexample must have k>=2 and maximum-cardinality complement matching floor(n/2); general minimum remains between 15 and 27.

**Reproduction:** [family and atlas](sims/wowii287_agent2.py), 198 rooted-tree DP cases, 48 complement matchings, 994 atlas graphs PASS. [Sharp tree bound](sims/wowii287_trees_agent2.py), 32,506 nonisomorphic trees of orders 3..16, 1,000 random trees, 99 sharp witnesses PASS. Analytic proof independent of computation. No verified count increment before A/B and source priority; companion not separate original.
