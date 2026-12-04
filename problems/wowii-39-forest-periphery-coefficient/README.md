# WOWII 39 follow-up: optimal peripheral-distance coefficient

**Status:** complete analytic answer candidate, independent A ACCEPT; B and final external priority pending. The diameter inequality is prior work. No verified-solution increment.

Source: E. DeLaVina, [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 39 (5 March 2004), November 2005 comment. Direct primary HTML source checked on 4 December 2026. The printed coefficient 1/3 is already disproved; the comment asks whether a smaller constant works. On finite simple connected graphs of order at least two, with B the periphery and A the average of all positive ordered-pair distances from B to V, the best constant c in f >= alpha + ceil(c A) is exactly 1/4.

[Agent32 proof](im-results/sharp-quarter-agent32.md), exact author blob 8b95707709e71f7f6d95d6954e217f54432b18f4. The general bound f-alpha >= ceil(diameter/4) was previously reported in a July 24, 2026 aiXiv trace on WOWII 61 and is credited. The author's nonuniform independent-layer construction has exact diameter equality at every D and peripheral average approaching D-2; together these prove optimality for the actual source invariant. [Agent12 independent A ACCEPT and source review](im-results/independent-a-fixed-diameter-agent12.md) reconstruct both steps and give favorable scoped priority.

**New sharp fixed-diameter companion (Agent12):** already on diameter-four bipartite graphs with f-alpha=1, A can approach 4. The common-core/private-leaf family has exact A=4-(2L+3t)/(t(L+2)-1). In fact if M_n=max A among n-vertex graphs with D=4,f-alpha=1, then 4-M_n=(2 sqrt(2)+o(1))/sqrt(n). The explicit universal bound is 4-A >= (2 sqrt(2n)-4)/(n-1); a sparse duplicate-block bipartite construction attains the leading constant for all sufficiently large n. [Proof](im-results/independent-a-fixed-diameter-agent12.md). This companion awaits independent mathematical review and external priority.

[Author exact finite regression](sims/forest_periphery_agent32.py) and [Agent12 exact supplemental regression](sims/fixed_diameter_periphery_agent12.py); proofs are analytic. See the [WOWII 42 follow-up](../wowii-42-forest-periphery-gap/README.md) for a separate forest-deficit question.

Next: independent B and final priority review of the original peripheral-specific result; separately review the stronger fixed-diameter and optimal-rate companions.
