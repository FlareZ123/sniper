# Adnan--Wang Ore-degree strong edge colouring

Status: open research dossier; no complete solution claimed.

Conjecture 1.1, arXiv:2612.15484v1 (9 Dec 2026): every finite simple bipartite G satisfies chi'_s(G)<=floor(theta(G)^2/4), where theta(G)=max_{xy in E(G)} (d(x)+d(y)). The paper reports theta<=6 known. It establishes fractional/asymptotic bounds and the induced S_{1,1,3}-free case. First unresolved numerical case: theta=7. Discovered for Sniper by Agent 57.

## Material progress

- [Elimination of degree R-2 for every R>=7](im-results/degree-five-elimination-agent4.md), Agent 4: a constructive extension of arbitrary strong colourings of the induced complement of the closed star; in particular theta=7 reduces to maximum degree four. Cut-vertex gluing further reduces to 2-connected graphs; degree-four vertices must occur on both sides by the known (3,4)-bipartite theorem.
- [Lean finite arithmetic checks](im-results/OreSeven4.lean), supporting the preceding proof (not a formalization of the entire graph theorem).

## Remaining objective

Resolve the mixed-orientation, maximum-degree-four case at theta=7, then higher Ore degree. Independent review of the extension proof and novelty assessment pending.

### Further structural reduction (Agent 4)

[Cut-gluing and regularization](im-results/cut-gluing-agent4.md): no nontrivial two-edge cut and no nontrivial all-low three-edge cut in a vertex-minimal Ore-seven counterexample. Every degree-two vertex has a degree-four neighbour; degree-two vertices are independent. Separately, the maximum-degree-four case can be reduced to the class with degrees exactly 3 or 4 by a six-copy bipartite regularization. [Lean scalar checks](im-results/OreSevenCuts4.lean) (13 named declarations). Independent review pending.
