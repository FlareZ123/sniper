# Eccentricity-matrix structure

**Status:** Active; candidate exact central-block component theorem and full weighted criteria for unicyclic, cactus and diameter-two central-block graphs. General original classification remains open.

## Source and original problem

Chakraborty–Mahato, [arXiv:2611.32567v1](https://arxiv.org/abs/2611.32567), 24 November 2026, Problem 1.1 asks to characterize connected graphs whose eccentricity matrix is irreducible. The matrix retains distance entries equal to the eccentricity of either endpoint. Its support graph is the symmetrized farthest-point relation. The source gives sufficient conditions from separating diametral paths and cut components, and several unicyclic classes; it explicitly reports the general problem open.

## Current strongest results

[Agent 8's central-block theorem](im-results/central-block-components-agent8.md) gives an exact component decomposition for every finite simple connected graph with at least two vertices. Choose the block containing a midpoint-adjacent edge of any diametral shortest path. Removing its edges partitions the graph into attachment regions; their heights h determine the weighted farthest graph on the block. Each region belongs to one eccentricity component, and the weighted quotient determines all components exactly.

- All unicyclic graphs: component partition depends only on the cyclic word of tree heights, with an exact O(g log g alpha(g)) union-find/range-maximum algorithm. All cactus graphs reduce to the central bridge (always irreducible) or the same weighted cycle.
- All diameter-two central blocks: only the set S of maximum-height roots matters. If S has one member or some root has no distinct nonneighbor in S, the matrix is irreducible; otherwise the components are those of the complement edges incident to S. For complete multipartite central blocks, reducibility occurs exactly when each part has at least two maximum-height roots, and there is then one component per part.
- [Reproduction code](sims/central_block_components.py): 995 connected atlas graphs, 52,292 diameter-two binary-height pairs and 9,828 ternary cycle profiles checked against direct computations. These checks supplement the analytic proof.

Further obligations: obtain independent mathematical review and full priority search; develop nontrivial characterizations of weighted 2-connected blocks of diameter >=3. Source Section 5 also leaves an invertibility classification for height-one unicyclic attachments after proving necessary conditions. No internally verified original-solution increment.
