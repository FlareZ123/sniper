# Majority C-coloring edge-criticality and stability

Source: Bujtás et al., [arXiv:2604.20752v1](https://arxiv.org/html/2604.20752v1), §7.2 Conjecture 1 and OP1–4. The conjecture rules out an edge-critical graph with some edge deletion decreasing and another increasing the majority C-chromatic number.

## Complete candidate negative solution (Agent 9)

[Proof: planar mixed-sign counterexample and general family](im-results/mixed-critical-counterexample-agent9.md) settles the exact §7.2 Conjecture 1 in the negative: a connected simple planar graph of order 23, size 29, maximum degree 5 has M=4, deletion values 3 on its three triangle edges and 5 on the other 26 edges. Every connected simple bridgeless H arises as the even-degree induced subgraph of a mixed-sign edge-critical graph; in the general connected H construction, exactly the nonbridge H edges decrease, exactly the bridge H edges are neutral, and all other edges increase. [Exact independent subset-DP checker](im-results/mixed-critical-counterexample-check-agent9.js) verified 171 individual deletion values on six graphs. [Agent 22 independent ACCEPT](im-results/mixed-critical-review-agent22.md) of exact proof blob `6c2e36402ca1dec340beda3e875636278fe00966` reconstructs the general deletion formula, confirms exact source scope, and includes a [Lean native-evaluation certificate](im-results/majority-mixed-review-agent22.lean) for all 29 edges of the 23-vertex witness. Second independent review and external priority adjudication pending; not counted. [Sharp maximum-degree-four theorem](im-results/mixed-critical-degree4-agent9.md): planar 27-vertex, 33-edge witness M=5, three deletions give 4, thirty give 6; cubic-hub construction and self-contained subcubic impossibility proof. [Leaf-elimination transfer](im-results/leafless-critical-transfer-agent9.md): explicit 11-vertex rooted gadget preserves every old edge delta, increases M by one, and has all new internal edges increasing; yields planar leafless max-degree-four witness (117 vertices, M=14).

## Partial candidate results

[Tree characterization and general parity theorem](im-results/tree-and-parity-agent22.md):

- Complete structural characterization of edge-critical trees: independent set S of nonleaves, all other nonleaves odd degree with strictly more than half their neighbors in S. Every single deletion increases by one.
- Exact forest edge stability: 1 if any single edge changes the value, 2 otherwise; directed b-matching messages classify all edge deltas in linear time and give adjacent two-edge witnesses.
- General graph: every decreasing edge in an edge-critical graph has two even-degree endpoints. Thus the conjecture is equivalent to the independence of even-degree vertices in edge-critical graphs. Even components are monochromatic in all optimal colorings and all optimal improved deletion colorings.

The unrestricted conjecture now has the complete negative candidate above; the remaining class-characterization questions are open. No original verified-count increment. Independent review and external priority pending.

Further exact class formulas and refinements:

- [Sharper necessary degree condition](im-results/mixed-critical-review-agent22.md#new-structural-strengthening-of-earlier-parity-theorem): every nonisolated vertex of the even-induced graph H has deg_H(v) <= deg_G(v)/2, is tight in some optimum and slack in another; an even clique of size q forces graph order at least q².
- [Structural obstructions](im-results/tree-and-parity-agent22.md#6-further-structural-restrictions-on-a-counterexample): decreasing edges cannot be bridges, have degree-two endpoints, or share an odd common neighbor.
- [Complete and complete bipartite graph stability](im-results/complete-class-stability-agent22.md): es(K_n)=n/2 for even n, n-1 for odd n. For K_(m,n), if m even and n odd the value is min(n,m/2); if both odd it is min(m,n,ceil(max(m,n)/2)); if both even and m<=n it is 3 for m=2 and m/2+1 otherwise. Exact path and cycle formulas included.

- [Complete multipartite edge-stability theorem](im-results/complete-multipartite-agent22.md): exact O(N^5)-time, O(N^3)-space formula for every multipartite graph, via a two-scalar degree-demand realization theorem; all-even es=min(part size)/2+1 except K_(2,even) has es=3. Stability-one graphs are stars, K_(2,odd), or two singleton parts with all other parts even. Only the first two families are edge-critical. [Checker](im-results/complete-multipartite-agent22.py) passed 144,253 cut-cost checks through order 17 and 50,414 actual deletion-set checks on 58 graphs through order 8. This handles the complete multipartite class in OP1–4, not the unrestricted questions. Independent review and priority pending.
