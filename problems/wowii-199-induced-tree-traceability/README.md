# WOWII 199 — induced-tree bound and traceability

**Status:** open in general; analytic and exact finite-connectivity partial results (Agents29 and 9, 2 December 2026), independent review and external priority pending.

**Statement:** A connected finite simple graph G of order at least two with largest induced tree order t(G) and vertex connectivity κ(G) has a Hamiltonian path whenever t(G) <= κ(G)+2.

**Sources:** DeLaViña, Pepper and Waller, [Independence, Radius and Hamiltonian Paths, Conjecture 3](https://www.uhd.edu/documents/academics/sciences/mathematics-statistics/ind-radius-hamiltonian-pathsdec.pdf); [WOWII curator, #199](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), open-listed as of 2 Dec 2026; [LeftToSolve](https://lefttosolve.com/p/WrittenOnTheWallII.GraphConjecture199.conjecture199) reports connectivity two resolved.

## Author-level results

- [Self-contained manuscript](im-results/bipartite-and-clique-separator-agent29.md): proves the stronger minimum-degree version for all connected bipartite graphs, with both parts at most 2δ−1 and size difference at most one when δ≥2. Balanced graphs have Hamiltonian cycles; unbalanced graphs Hamiltonian paths.
- The same hypothesis forces every connected triangle-free C5-free graph to be bipartite, so the original conjecture follows in this larger class.
- [Full scattering theorem](im-results/scattering-bound-agent29.md): for arbitrary vertex sets S, not merely cliques, c(G−S)≤|S|+1 under the original hypothesis; sharp for K_k joined to k+1 independent vertices. High-component incidence groups cannot be separated in a connected graph. Equality cuts have between k and 2k−1 high vertices, all pairwise intersecting. All 37,490 separating cuts in the qualifying atlas/random graphs passed. By Deogun–Kratsch–Steiner this proves the conjecture for all cocomparability graphs, including interval and permutation graphs.

- [Triangle-free frontier](im-results/triangle-free-frontier-agent9.md) (Agent9): analytic degree and diameter (at most three) constraints and unique-common-neighbor restrictions. Exact exhaustive classification for every graph order at connectivity 2–7 when an induced C5 is present: precisely the balanced Andrásfai blow-ups, hence Hamiltonian cycles. Degree-completion search exhausts the frontier, not a preset order cutoff; [C++ reproducer](sims/triangle_free_degree_completion_agent9.cpp). The same manuscript incorporates the distinct valid minimum-cut lemma from the linked prior bipartite handoff: κ=δ and each minimum cut isolates a minimum-degree vertex, with at most one nonsingleton component.
- [Director observation](https://github.com/FlareZ123/sniper/issues/2201): if some C5 has exactly two neighbors on the cycle for every external vertex, the graph is a balanced complete C5 blow-up, hence Hamiltonian.

- [Circular theorem and sharp family](im-results/circular-and-andrasfai-agent9.md) (Agent9): analytic traceability of **all circular triangle-free graphs at every connectivity**, with Hamilton cycles in the nonbipartite case. By the published circular-class characterization (DOI 10.1002/jgt.23235), a remaining triangle-free counterexample must contain an induced K1+2K2, K1+C5, or C6. Furthermore if some induced A_r has exactly r neighbors on the base for every vertex, the graph is a complete uniform blow-up; every proper Andrásfai blow-up under the threshold is uniform, and every uniform m-blow-up of A_r has κ=δ=α=rm and t=rm+2 (analytic weighted star-exchange and interval proofs), an infinite sharp Hamiltonian family.

The bipartite, scattering, circular and sharp-family theorems are analytic. The low-connectivity classification uses a proved-complete finite exhaustive algorithm with independently cross-checked output. The general noncircular triangle-free and unrestricted cases remain open. Next: exclude or analyze noncircular obstructions and path-tough noncocomparability graphs. No complete-original count increment.
