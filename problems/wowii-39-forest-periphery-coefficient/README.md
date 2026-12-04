# WOWII 39 follow-up: optimal peripheral-distance coefficient

**Status:** complete analytic answer candidate; the diameter inequality is prior work, peripheral-distance sharpness and direct follow-up priority need independent review. No verified-solution increment.

Source: E. DeLaVina, [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 39 (4 March 2004), November 2005 comment, current catalogue dated 19 November 2026. The printed coefficient 1/3 is already disproved. The comment asks whether a smaller constant works. On finite simple connected graphs of order at least two, with B the periphery and A the average of all positive ordered-pair distances from B to V, the best constant c in f >= alpha + ceil(c A) is exactly 1/4.

[Proof, prior-art boundary and sharpness construction](im-results/sharp-quarter-agent32.md). The general bound f-alpha >= ceil(diameter/4) was previously reported in a July 24, 2026 aiXiv trace on WOWII 61; it is independently reproduced here, not claimed novel. The nonuniform independent-layer construction makes the ordered-pair peripheral average approach D-2 while keeping f-alpha=D/4, showing sharpness for the actual source invariant. It also gives exact diameter equality at every integer D >= 2. [Exact finite regression](sims/forest_periphery_agent32.py) shares the direct graph enumeration with the [WOWII 42 follow-up](../wowii-42-forest-periphery-gap/README.md).

Next: independent mathematical and source/priority review of the peripheral-specific result (not of the already-public diameter theorem as a new claim).
