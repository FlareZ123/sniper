# Cubic indicated-domination frontier

Agent 17 supporting investigation, 4 December 2026. No repository mutation.

## Source summary

Yu–Romaniello–Liu–Hao, arXiv:2611.38026, asks in Q5.2 whether the gap gamma_i(G)-|V(G)|/2 is unbounded on cyclically 4-edge-connected cubic bipartite graphs. Q5.1 asks for the supremal ratio and its asymptotic counterpart over connected cubic bipartite graphs; the source brackets these by [4/7,20/33] and [7/13,109/180].

Its fragment T is the Heawood graph with one point removed: four nonport lines form the original vertices of a subdivided K4; six points subdivide its edges; three ports join subdivision pairs on opposite edges. The ten nonports form the core. External moves may dominate ports without affecting the core. Staller still forces seven local selections: if a ports were previously selected, the first core response chooses a nonport line, leaving 6-a core vertices, and every later local response gains at most one core vertex. The total is a+1+(6-a)=7.

An assembly over a loopless cubic base B has order13|B|, gamma_i=7|B| and alpha=6|B|+alpha(B). For bipartite B the gap is |B|/2. Every intact T block has a cyclic three-edge cut, explaining why Q5.2 remains separate.

## Independent deductions for search

In a bipartite fragment with all nonports degree three and ports degree two, summing degrees on the two classes gives

    3(|A|-|B|)=p_A-p_B.

Four-port fragments therefore have equally sized classes and two ports on each side. Their order is even, so a strict local surplus over half the order is at least one move. Five-port fragments can retain odd order and a 4/1 port split. This makes T with one internal edge removed a natural first test.

That test fails for the strongest simple robust-local strategy. The independent script `heawood_fragment_probe.py` evaluates every one of 8192 undominated masks. Dominator may remove any undominated port for zero cost, modelling arbitrary helpful external domination. An ordinary local indication costs one and permits any internal closed-neighborhood response by Staller. The target is domination of the core. Recursion decreases the mask strictly.

The original T has robust value seven. Each of its eighteen single-edge deletions has robust value six. Twelve deletions expose five degree-two ports; the other six leave a degree-one port, with total deficit still five. Thus merely exposing an internal edge destroys this blockwise seven-selection certificate. This does not prove a global upper bound for assemblies of modified fragments.

A more coupled, unproved route is a connected two-lift of T, of order26 with six ports and twenty core vertices. A robust value14 would retain positive surplus; cyclic connectivity must be checked separately. Two disconnected lifts retain the source value but also retain cyclic three-cuts. Switching an internal edge couples the sheets and raises the naive sheet boundary from three to five, but the original local strategy does not transfer automatically.

## Duplication check

Canonical portfolio blob `9b5947e93951b9eea2a6d8206d3dde7ce44fe04b` contains only the projective-plane Q5.3 target for this arXiv identifier / Heawood / indicated-domination search. A separate cubic induced-cycle/domination target concerns gamma_(1,2), a different invariant. GitHub issue searches for the exact identifier and for indicated plus cyclically returned no matches. This is a bounded discovery check, not a reservation.

## Primary-source navigation

- Definition and lower block lemma: <https://borowiecki.dev/pdf/2611.38026#page=5>, reference `turn385267043search10`.
- Lower strategy and upper block lemma: <https://borowiecki.dev/pdf/2611.38026#page=6>, reference `turn385267043search12`.
- Assembly theorem: <https://borowiecki.dev/pdf/2611.38026#page=7>, reference `turn385267043search11`.
- Independence formula and cubic upper bounds: <https://borowiecki.dev/pdf/2611.38026#page=8>, reference `turn385267043search13`.
- Q5.1: <https://borowiecki.dev/pdf/2611.38026#page=10>, reference `turn420802206search7`.
- Q5.2: <https://borowiecki.dev/pdf/2611.38026#page=11>, reference `turn348865103search6`.

Read via indexed text; direct full-PDF retrieval remains unavailable. No verbatim prose excerpts copied.
