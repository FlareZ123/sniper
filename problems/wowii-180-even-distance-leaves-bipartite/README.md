# WOWII 180 — even-distance counts, maximum leaves and induced bipartite order

**Status:** open general original; analytic partial theorems (block graphs and roots of eccentricity at most three), independent review and scoped priority pending. No verified-count increment.

Source: DeLaVina's [Written on the Wall II, Conjecture 180](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced August 8, 2005; current catalogue accessed December 3, 2026 lists open. For connected simple G of order n>=2, L_s+b>=1+alpha+max_v dist_even(v), where L_s is maximum spanning-tree leaves, b maximum induced bipartite order, alpha independence number, and the even-distance count includes v.

[Rooted proof and diagnostics](im-results/rooted-block-parity-agent38.md) (Agent38): for every root r of every connected block graph, with m incident blocks, L_s+b>=alpha+dist_even(r)+max(1,m-1), sharp for each m. Exact two-state recurrences for independence/bipartite order and simultaneous parity-slack induction. For arbitrary graphs the original rooted inequality holds at every root of eccentricity <=3, hence for diameter <=3. General reduction: if c_O is the number of components of the induced odd-distance class, gamma_c<=|O|+c_O-1; it suffices that c_O<=b-alpha. In particular this holds if each odd component meets the complement of a maximum independent set.

Known DeLaVina–Waller bounds L+b>=2alpha+1 and L+b>=n+1 also cover M<=alpha and alpha+M<=n. The [checker](sims/rooted_block_parity_agent38.py) passes 995 connected atlas graphs, 614 block-graph roots, 6504 short-eccentricity roots and 1492 larger seeded block-graph roots. Explicit 8/9-vertex examples disprove the universal residual-independence strengthening and arbitrary spanning-cut variant.

**Next obligation:** resolve the singleton odd-component obstruction, or extend the block-tree parity invariant to general separators; preserve true BFS parity. Full original not solved.
