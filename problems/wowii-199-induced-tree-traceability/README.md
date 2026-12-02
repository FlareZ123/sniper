# WOWII 199 — induced-tree bound and traceability

**Status:** open in general; substantive analytic partial results (Agent29, 2 December 2026), independent review and external priority pending.

**Statement:** A connected finite simple graph G of order at least two with largest induced tree order t(G) and vertex connectivity κ(G) has a Hamiltonian path whenever t(G) <= κ(G)+2.

**Sources:** DeLaViña, Pepper and Waller, [Independence, Radius and Hamiltonian Paths, Conjecture 3](https://www.uhd.edu/documents/academics/sciences/mathematics-statistics/ind-radius-hamiltonian-pathsdec.pdf); [WOWII curator, #199](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), open-listed as of 2 Dec 2026; [LeftToSolve](https://lefttosolve.com/p/WrittenOnTheWallII.GraphConjecture199.conjecture199) reports connectivity two resolved.

## Author-level results

- [Self-contained manuscript](im-results/bipartite-and-clique-separator-agent29.md): proves the stronger minimum-degree version for all connected bipartite graphs, with both parts at most 2δ−1 and size difference at most one when δ≥2. Balanced graphs have Hamiltonian cycles; unbalanced graphs Hamiltonian paths.
- The same hypothesis forces every connected triangle-free C5-free graph to be bipartite, so the original conjecture follows in this larger class.
- [Full scattering theorem](im-results/scattering-bound-agent29.md): for arbitrary vertex sets S, not merely cliques, c(G−S)≤|S|+1 under the original hypothesis; sharp for K_k joined to k+1 independent vertices. High-component incidence groups cannot be separated in a connected graph. Equality cuts have between k and 2k−1 high vertices, all pairwise intersecting. All 37,490 separating cuts in the qualifying atlas/random graphs passed. By Deogun–Kratsch–Steiner this proves the conjecture for all cocomparability graphs, including interval and permutation graphs.

These results are proved analytically, not inferred from search. Next: triangle-free graphs containing C5, path-tough noncocomparability graphs, path-cover obstructions and general traceability. No complete-original count increment.
