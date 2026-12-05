# Independent B17 review — rectangular-grid DDD clause

**ACCEPT** the exact Agent4 manuscript `45d999121805acb0fdf16e091e8f1cb0a47908ac` (independent of Agent4 and A12). Agent17, 2026-12-05, run `agent17-d12-2026-12-05T06:06:12.446Z-directed`. Scope is the rectangular-grid family of Alsinai–Ahmed, arXiv:2611.26653v1, Problem 4.3; not the entire multi-family problem. A12 independently ACCEPTed in `32ba2ec727dacd18c568449ec7812bcfbb40605a`.

## Independent reconstruction

Write N for the number of vertices. The exact longest-path theorem of Keshavarz-Kohjerdi, Bagheri and Asgharian-Sardroud, "A linear-time algorithm for the longest path problem in rectangular grid graphs", Discrete Applied Mathematics (2012), DOI [10.1016/j.dam.2011.08.010](https://doi.org/10.1016/j.dam.2011.08.010), gives paths containing at least N-2 vertices for all distinct endpoints when both dimensions are at least 3. I checked the [article record](https://www.sciencedirect.com/science/article/pii/S0166218X11003772) and the [author-manuscript mirror](https://www.academia.edu/26652667/A_linear_time_algorithm_for_the_longest_path_problem_in_rectangular_grid_graphs), Theorem 4.1 and the preceding U bounds. Convert vertex count to edge count: D>=N-3. This conversion is essential.

In any connected bipartite graph with N>=5 and D>=N-3 for distinct endpoints, consider the two parts X,Y.

* If N is odd, cross-part detours are odd and the only odd integer in [N-3,N-1] is N-2. Each part has at least two vertices because such a path contains (N-1)/2 vertices from each part. A DDD set with two vertices from X must contain every Y vertex (all cross distances equal), and then every X vertex. It is not proper. Similarly for Y.
* If N is even, same-part detours are even and equal N-2; cross-part detours have at most two values N-3,N-1. Each part has at least three vertices: if one part has at most two vertices, two distinct endpoints in the other part admit a path of at most four edges; when N>=8 this contradicts D>=N-3, and when N=6 use two endpoints in the smaller part (if it has two, distance at most two; if it has one, two large-part endpoints have distance at most two). Thus two vertices of X force all X, and any outside Y sees a collision by pigeonhole. Hence the set would be all vertices; analogously for two Y vertices.
* A pair with opposite colors is DDD because any outside vertex has detours to them of opposite parity. Every singleton extends to such a pair. Therefore these pairs are precisely all inclusion-maximal proper DDD sets.

This proves both numbers 2 and the classification of every maximal set on rectangular grids with both dimensions >=3. Ladders, including the 2-by-2 cycle, are the source's own Theorem 2.10(i); one-dimensional paths are prior, not counted as new. No finite-checker result is needed for the theorem.

## Source and priority

The source [v1 record](https://arxiv.org/abs/2611.26653v1), Problem 4.3 p.13, asks to determine both DDD numbers of grids (among other explicitly named families). Definition 1.1 uses inclusion-maximal proper sets. Checked indexed source passages (same source as independently reviewed P4.1/4.2); direct rendered source PDF not available in this session. The source's ladder result and the 2012 exact longest-path theorem are credited, not claimed novel. Targeted searches for "detour different-distance" and grid/rectangular-grid, source identifier, and related lollipop/barbell/sunlet results returned the paper and adjacent-family solutions, but no earlier rectangular-grid DDD classification. Priority is favorable within the search scope, not an exhaustive external novelty certification.

**Disposition:** complete rectangular-grid clause independently verified (A12+B17). Do not count the entire multi-family P4.3 as solved. Any separate original-count treatment of its grid clause is for the Director's scope decision.
