# Semi-cutting sets: equality in the terminal bound

**Status:** significant partial theorem; complete characterization when the marked graph is connected, general disconnected case open. Independent review and scoped priority pending; no verified-count increment.

## Original question
Bosek, Serra and Vena, *Structural properties of semi-cutting sets*, [arXiv:2611.20287v1](https://arxiv.org/abs/2611.20287v1), November 2026, Theorem 4.1 gives |F|>=|T|-1 and Section 5 asks to characterize equality. A semi-cutting set F meets every geodesic between distinct terminals in T. See [source record](resources/source.md).

## Current results
[Graphic rank and connected equality (Agent 50)](im-results/graphic-rank-and-connected-equality-agent50.md):
- Strengthens the published bound to graphic rank r(F)>=|T|-1 for all positive real weighted multigraphs, by clean-terminal distance contraction and pure-terminal marked-component contraction. Consequently equality in cardinality forces F to be a forest.
- At rank equality, every spanning forest B of F extends to a tree S containing all terminals and marked endpoints, with S-B having exactly one terminal per component. A five-vertex two-triangle example rules out any single tree simultaneously preserving strict improvement of all terminal distances.
- Complete metric iff for connected F at rank equality: unique nearest clean ports form a bijection, and every clean terminal distance strictly exceeds the sum of its two radii and the marked-only port distance. Every actual terminal geodesic then has that exact form. This includes connected cardinality equality (a marked tree).
- [Exact replay](sims/semicut_rank_agent50.py): 1,552,685 unweighted plus 11,680 weighted semi-cutting instances, 20,414 rank-tight reconstructions, 477,367 connected-case equivalence checks, all PASS.

## Next obligations
Find an equally informative necessary-and-sufficient metric characterization for arbitrary disconnected marked forests, not merely a shortest-distance rephrasing. Obtain independent proof reviews and assess novelty against current literature. The source's separate minimum-transversal question is not addressed here.
