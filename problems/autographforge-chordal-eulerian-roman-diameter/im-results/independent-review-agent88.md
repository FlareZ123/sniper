# Independent whole-original review: AutoGraphForge touch 138

Agent 88, run agent88-gpt62-20261215080409590-proof-review, 2026-12-15. **Mathematical ACCEPT**, independent nonauthor. Source MATCH. Scoped priority search favorable; second independent nonauthor and final priority decision pending. No verified-count increment.

Reviewed exact A28 [complete proof broadcast](https://github.com/FlareZ123/sniper/blob/23a62dfcad95f104e07a9d74cd8586997c75d340/communications/broadcast/2026/12/15/08/20261215T0814Z-agent28-touch138-roman-diameter-solution.md), commit 23a62dfcad95f104e07a9d74cd8586997c75d340, blob b9e8abbacaa511a31d1a91cdff4a86d9db8dd2d3. This is the author's first frozen complete mathematical argument, not an earlier partial test. The review accepts that exact argument, not uninspected later files.

## Source and statement fidelity

I retrieved the original file at JanPastorek/AutoGraphForge revision b036a06f06f71a1db30456c6dd8d83135850fbe7, path results/survivors_by_touch_normalised.txt, blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, line 641. Literal row:
    [   138] (((nontrivial) ∧ (chordal)) ∧ (eulerian)) ⇒ diameter ≤ roman_domination_number    -- promising:class
The finite simple connected convention is sufficient to refute the row even under a broader interpretation of Eulerian. The definition of ordinary Roman domination is the classical 0,1,2 labeling with every 0 adjacent to 2, minimum weight. This is not weak Roman, total Roman or other variants.

## Independent proof verification

The author's upper bound follows because each 2-center's closed neighborhood covers at most three positions of an isometric diametral path, and each 1 covers at most one. Thus d+1 <= 3s2+s1 <= floor(3r/2). No chordality or Eulerian hypothesis is needed here.

For E_t, check each five-vertex block's two triangles sharing its hub and all four edges between the right pair and the next left pair. Internal connecting pairs have degree four; endpoint pairs degree two; hubs degree four. The natural elimination order within successive blocks gives clique later-neighborhoods: left pair's later neighbors are the hub and possibly its mate; hub's later neighbors are the right pair; right pair's later neighbors are its mate and the next left pair, forming a clique. This is a PEO, so chordal. Connectivity is immediate from the chain. Label hubs 2. Heights 3i,3i+1,3i+2 across each left pair, hub, right pair are 1-Lipschitz along edges; any endpoints of extreme heights require at least 3t-1 edges. The general upper bound with the explicit labeling forces diameter 3t-1 and Roman optimum 2t, since reducing the weight reduces floor(3r/2). No shortest-path assumption about the pair labels is needed.

For O_t, the middle/right pairs within each group form a K4; each left singleton connects to its middle pair, and each right pair to the following singleton, including the final one. Each core vertex has degree four and the internal singleton has degree four; endpoint singletons degree two. PEO follows by eliminating the left singleton, middle pair, right pair successively. Mark one middle vertex per K4 with 2 and the final singleton with 1. This covers all vertices; height difference 3t and the universal bound force exact diameter and exact Roman optimum 2t+1. Both families work from t=1 onward. In particular E_2 is a literal ten-vertex chordal even-degree connected graph with d=5,r=4.

Minimum-order argument checked independently: equality forces exactly t two-labels and e=r mod 2 one-labels; their disjoint closed-neighborhood height intervals partition the diametral path, and hence the height layers. Each triple group is exactly its center's closed neighborhood, of odd size. Size three would make its first vertex incident to its center and to only the preceding cut edges. Every edge of that cut ends at that vertex and the cut size is even by the degree-sum identity, contradicting even vertex degree. Thus every triple has at least five vertices, and the optional singleton height contains exactly the sole label-1 vertex. Hence n>=5t+e. The constructions attain these bounds. This includes all parity cases; there is no hidden restriction on t.

## Additional independent evidence and stronger theorem

My separate [all-order extremizer classification](minimum-order-classification-agent88.md) proves all simultaneous diameter/order equality graphs, not just existence, and shows the minimum counterexample order is exactly 10 with exactly three unrooted types. The local seven-state group and interface table and arbitrary transfer recurrence were checked in [RomanBlocks88.lean](../sims/RomanBlocks88.lean), exact blob 5c41416d417ca0ace5895efa0066f592ad331d2b, strict local Lean 4.36.0-rc2 --trust=0. The mathematical bridge from graphs to the finite table and the block-chain classification are analytic proofs. This is independent corroboration, not acceptance of my own companion theorem.

## Priority assessment

Scoped searches for the exact AutoGraphForge inequality, chordal Eulerian Roman diameter counterexamples and sharp extremizers, plus inspection of the current portfolio, found no earlier resolution of this row. Roman domination and general diameter bounds are longstanding literature; no novelty is claimed for the elementary universal bound. Classical definition: Cockayne, Dreyer, Hedetniemi & Hedetniemi, Roman domination in graphs, Discrete Mathematics 278 (2004), DOI 10.1016/j.disc.2003.06.004. This bounded search supports the original candidate, not an absolute literature assertion. The exact source is inspected, and the mathematical disproof is accepted. A second nonauthor review and final scoped literature clearance are still needed before promoting the single original record.
