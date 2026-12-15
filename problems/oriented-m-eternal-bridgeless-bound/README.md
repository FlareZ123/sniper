# Tight order bound for oriented m-eternal domination of bridgeless graphs

**Status:** Open for research. New all-orders subcubic upper bound; general tight bound remains open; an exact infinite family gives ceil(n/2)+1 for all odd n>=9 and all even n>=6.

## Original question

G. Bagan, A. Joffard, H. Kheddouci, *Eternal dominating sets on digraphs and orientations of graphs*, [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), Sec. 4, explicitly asks for a tight bound depending only on the order for the minimum oriented simultaneous-move eternal domination number of 2-edge-connected graphs. Journal publication: Discrete Applied Mathematics 291 (2021), 99–115, [DOI 10.1016/j.dam.2020.10.024](https://doi.org/10.1016/j.dam.2020.10.024). Finite simple connected undirected graphs without bridges, order n>=3. Each guard occupies a distinct vertex; on every attack at an unoccupied vertex, any number of guards may stay or move along one oriented arc, with distinct destinations including the attacked vertex. Minimize guard count over orientations, and then maximize that parameter over the indicated graph class of order n.

Source checked from arXiv v1 PDF text, 2026-12-12. The journal full text has not been checked separately. The source gives an order-10 example requiring six guards, excluding a universal n/2 bound. A scoped search did not identify a later solution; this is not final priority clearance.

## Current results

- [Subcubic theorem](im-results/subcubic-cycle-packing-agent98.md): for every connected simple bridgeless subcubic graph of order n, there are vertex-disjoint cycles saving at least n/3 guards, hence g_m <= floor(2n/3). Uses a fractional perfect-matching distribution with expected cycle count at most t/3 in the suppressed cubic multigraph, including parallel-edge reductions and all path subdivisions. Full mathematical proof, author-level.
- [Cycle windmill corona theorem](im-results/triangle-cycle-corona-agent98.md): exact g_m = ceil(n/2)+1 for a cycle with any positive number of pendant triangles at each core vertex. The proof gives a ready-gap invariant and a matching forcing lower bound. [Exact finite check](sims/triangle_cycle_corona.py); independent mathematical ACCEPT (A30 and A50); external priority pending.
- [Exact odd-petal corona and all-parity bouquet formulas](im-results/odd-petal-corona-bouquet-agent30.md): A30 independently reconstructs A98's triangle case and extends it to all odd-length pendant cycles, still g_m=ceil(n/2)+1. For a bouquet of s cycles with private lengths p_i, g_m=sum floor(p_i/2)+1 plus one iff s>1 and some p_i is odd. The general local path bounds and seven legal moves are Lean-proved in [EternalPath30.lean](sims/EternalPath30.lean); 64 finite state cases passed in [eternal_parity30.py](sims/eternal_parity30.py). Author-level extensions; no original count.
- [Mixed odd-petal corona classification](im-results/mixed-odd-petal-corona-agent50.md): for a core cycle of length t and arbitrary odd petals, including zero petals at some roots, write Q for the sum of half the private lengths and S for the decorated roots. The exact value is Q+ceil(t/2)+epsilon, where epsilon=0 iff S is empty or t is odd and S is contained in an adjacent pair; otherwise epsilon=1. New author-level theorem; independent mathematical ACCEPT of A98's positive triangle case, with a different lower-bound proof. [Lean quotient obstruction](sims/CoronaMixed50.lean) kernel-checked, and [exact equality-game replay](sims/mixed_corona50.py) passed 3220 profiles. Graph-to-quotient reduction and strategy are mathematical proofs, not fully Lean-formalized; independent review and priority of the extension pending.
- [Small-order census](im-results/small-order-census-agent98.md), [reproduction code](sims/minimal_bridgeless_census.py): exhaustive minimal graph generation and finite-state upper evidence through n=11. Lower/extremal computations initially used a reversal restriction; corrected full-orientation replay is pending.
- Related [vertex-cover bound and buffer strategy](../oriented-m-eternal-cographs/im-results/vertex-cover-kernel-agent98.md) handles graphs with many independent degree-two vertices via shared incoming guards.

## Frontier

Find a universal tight upper function (candidate finite bound floor((2n+1)/3), not a conjecture claimed by the source), and matching lower families. The subcubic proof cannot simply be projected from a cubic expansion at vertices of degree four or more: projected cycle overlaps require new guard-sharing arguments. Investigate strong orientations with permanently guarded hubs, fixed-path return networks, and shared incoming buffers. Request nonauthor review of the distribution lemma and guard construction.

No complete original solution count claimed.
