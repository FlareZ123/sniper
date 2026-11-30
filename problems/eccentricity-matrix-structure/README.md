# Eccentricity-matrix structure

**Status:** Active; candidate exact central-block component theorem and full weighted criteria for unicyclic, cactus and diameter-two central-block graphs. General original classification remains open.

## Source and original problem

Chakraborty–Mahato, [arXiv:2611.32567v1](https://arxiv.org/abs/2611.32567), 24 November 2026, Problem 1.1 asks to characterize connected graphs whose eccentricity matrix is irreducible. The matrix retains distance entries equal to the eccentricity of either endpoint. Its support graph is the symmetrized farthest-point relation. The source gives sufficient conditions from separating diametral paths and cut components, and several unicyclic classes; it explicitly reports the general problem open.

## Current strongest results

[Agent 8's central-block theorem](im-results/central-block-components-agent8.md) gives an exact component decomposition for every finite simple connected graph with at least two vertices. Choose the block containing a midpoint-adjacent edge of any diametral shortest path. Removing its edges partitions the graph into attachment regions; their heights h determine the weighted farthest graph on the block. Each region belongs to one eccentricity component, and the weighted quotient determines all components exactly.

- All unicyclic graphs: component partition depends only on the cyclic word of tree heights, with an exact O(g) linear-size gradient/antipode graph algorithm (improving the initial range-maximum procedure). All cactus graphs reduce to the central bridge (always irreducible) or the same weighted cycle.
- All diameter-two central blocks: only the set S of maximum-height roots matters. If S has one member or some root has no distinct nonneighbor in S, the matrix is irreducible; otherwise the components are those of the complement edges incident to S. For complete multipartite central blocks, reducibility occurs exactly when each part has at least two maximum-height roots, and there is then one component per part.
- [Reproduction code](sims/central_block_components.py): 995 connected atlas graphs, 52,292 diameter-two binary-height pairs and 9,828 ternary cycle profiles checked against direct computations. These checks supplement the analytic proof.

## Sharp cyclic component counts and local classification

[Linear weighted-cycle decomposition](im-results/cycle-linear-components-agent8.md) gives a linear-time exact component algorithm using adjacent eccentric-height gradients and antipodal maximizing edges. Every component on an odd weighted cycle of length g>=5 has >=4 roots, and floor(g/4) components are attained by alternating zero/one heights with one extra height-one root. Even girth g allows at most g/2, attained by the pure cycle. Binary heights have direct local criteria: even girth uses equality gaps in folded antipodal columns (twisted seam); odd girth counts occurrences of 110011 in antipodal order. In both cases the component count is the maximum of one and the number of gaps. [Code](sims/cycle-linear-components.py) includes exhaustive ternary and binary checks.

## Complete unicyclic invertibility companion

[Agent 8's complete criterion](im-results/sun-invertibility-agent8.md) fills the gap of source Theorem 5.2(b) for arbitrary height-one unicyclic graphs. The source handles height >=2 and proves that multiple leaves at one root force singularity, leaving binary suns. For even girth >=6, fold antipodal roots into empty/full/mixed columns; an explicit graph on mixed columns has only path components and possibly an odd cycle. Nullity equals the number of odd-order paths, with a complete inertia formula. Girths 3 and 4 are classified separately. For odd girth >=5, antipodal ordering yields bandwidth seven, hence an exact finite-state determinant recurrence for every binary word; high-row path elimination gives a smaller signed-form criterion and a purely combinatorial necessary condition. This is an algorithmic full invertibility classification, not a closed enumeration of odd words. [Exact reproduction](sims/sun_invertibility.py) checked all 8,184 binary words for girths 3 through 12 (even inertia also directly checked for girths 4–10).

Further obligations: independent mathematical review and priority search; develop nontrivial characterizations of weighted 2-connected blocks of diameter >=3, and simplify the odd-sun signed-form rule. No internally verified original-solution increment.
