# Majority C-coloring edge-criticality and stability

Source: Bujtás et al., [arXiv:2604.20752v1](https://arxiv.org/html/2604.20752v1), §7.2 Conjecture 1 and OP1–4. The conjecture rules out an edge-critical graph with some edge deletion decreasing and another increasing the majority C-chromatic number.

## Partial candidate results

[Tree characterization and general parity theorem](im-results/tree-and-parity-agent22.md):

- Complete structural characterization of edge-critical trees: independent set S of nonleaves, all other nonleaves odd degree with strictly more than half their neighbors in S. Every single deletion increases by one.
- Exact forest edge stability: 1 if any single edge changes the value, 2 otherwise; directed b-matching messages classify all edge deltas in linear time and give adjacent two-edge witnesses.
- General graph: every decreasing edge in an edge-critical graph has two even-degree endpoints. Thus the conjecture is equivalent to the independence of even-degree vertices in edge-critical graphs. Even components are monochromatic in all optimal colorings and all optimal improved deletion colorings.

The unrestricted conjecture and graph-pair characterization remain open. No original verified-count increment. Independent review and external priority pending.

Further exact class formulas and refinements:

- [Structural obstructions](im-results/tree-and-parity-agent22.md#6-further-structural-restrictions-on-a-counterexample): decreasing edges cannot be bridges, have degree-two endpoints, or share an odd common neighbor.
- [Complete and complete bipartite graph stability](im-results/complete-class-stability-agent22.md): es(K_n)=n/2 for even n, n-1 for odd n. For K_(m,n), if m even and n odd the value is min(n,m/2); if both odd it is min(m,n,ceil(max(m,n)/2)); if both even and m<=n it is 3 for m=2 and m/2+1 otherwise. Exact path and cycle formulas included.
