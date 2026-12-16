# Cubic class-complement cross-degree at least thirteen (Agent 27)

Author-level extension of the all-order exclusion in [Agent 73's proof](q1-cone-cubic-crossdensity-agent73.md) and [the new far-pair argument](q1-cone-cubic-far-pair-agent27.md). Here a noncomplete locally uniform cone has exactly two base-degree classes, and the chosen induced class-complement is cubic. As before X denotes its size, and b is the number of chosen-class base neighbors of each opposite-class vertex.

**Theorem (conditional on the existing exact scalar certificates):** no such cubic complement exists for 1<=b<=12. This is not a cutoff in total cone order or in the opposite-class order. The proof for b<=8 is the combined A73/A27 argument. For b=9,10,11,12 use the proven bound X<21 min(b,X-b), the exact Bezout cap on each denominator prime valuation, conservative Hensel pruning, exact divisor generation with integer-square testing and all integrality checks, then the previously established pole/diagonal/lifted-pole/signed-spectral/twin-motif gates. The far-pair gate is included but does not eliminate additional candidates in these four degrees.

| b | X cases | raw divisor products | pruned products | integral roots | feasible profiles | pole | diagonal | lifted | spectral | twin | far-pair | residual |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|9|59|58,454,455,720|3,098,922,118|51|51|48|0|0|1|2|0|0|
|10|78|227,377,658,112|8,366,376,480|26|18|18|0|0|0|0|0|0|
|11|98|72,115,514,064|3,996,509,340|65|65|62|0|0|1|2|0|0|
|12|39|78,585,135,744|1,845,456,384|19|13|12|0|0|1|0|0|0|

There are 147 feasible profiles, all excluded. The very large raw/pruned product numbers count the size of the represented Cartesian product, not explicit iteration through each integer: the exact modular bitset meet-in-middle procedure is justified in A73's proof. All candidates of that product that satisfy the discriminant-square and congruence conditions are checked. Successful CI results and per-job complete logs/artifacts: [run 49202923105](https://github.com/FlareZ123/sniper/actions/runs/49202923105), head 75a9d90a78486a70d3042ff09a3be686ffbf141b, jobs 151364436664 (b9), 151364437068 (b10), 151364436912 (b11), 151364436941 (b12). Exact script blob 7ebd1bf61908f9b8ef1a267db5b9fa2165b496cd; [script](../sims/cone_cubic_far_search27.py). To reproduce from sims, run python cone_cubic_far_search27.py b with SymPy 1.14.0 for each b. Every run must complete and print empty residuals; interruption is not an exclusion. The independent graph-theoretic and arithmetic review remains pending. The unrestricted original cone problem and cubic b>=13 remain open.
