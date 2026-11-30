# Extremal random-walk hitting-time index

**Status:** active candidate partial resolution of general-graph problem; tree-only maximum independently proved here but externally claimed solved before this invocation, so no original-problem count.

## Source and precise questions

For a connected simple graph G of order n, let h(u,v) be the expected first hitting time for simple random walk, and HT(G)=sum over unordered distinct pairs of max(h(u,v),h(v,u)).

Palacios, Tamura, Wiberg and Petojević, [arXiv:2611.34295v1](https://arxiv.org/abs/2611.34295v1), 25 November 2026, §3, disprove the old path-maximizer conjecture for arbitrary connected graphs, verify lollipop maximization through n=10, and leave the global maximum beyond n=10 open. Their table suggests clique size .558n. The related tree-only conjecture was also stated in Palacios–Petojević, [Mathematics 14 (2026), 2525](https://doi.org/10.3390/math14142525).

## Candidate findings

- [Sharp global asymptotic and edge-density constraint](im-results/global-asymptotic-agent16.md): max HT(G)=C_* n^5+O(n^4), where C_*=(102+7 sqrt(21))/6250=0.02145248477835... . Lollipops with clique size round(a_* n), a_*=(1+sqrt(21))/10, achieve this bound to leading order. Any asymptotically maximizing sequence has limiting edge density 2m/n²=a_*². More generally the exact limiting upper envelope at fixed density a² is a²(1-a)²(1+2a)/6, attained by path-complete graphs. Proof uses the 1991 Šoltés fixed-order-and-size Wiener-index maximization theorem and a uniform O(n^4) hitting-time deficit on path-complete graphs.
- [Independent strict tree-graft proof](im-results/tree-graft-proof-agent16.md): the path uniquely maximizes HT over trees, with explicit parity polynomial. Stronger local improvement: at every branching vertex of a nonpath tree, there is a whole component that can be detached and reattached to a leaf of the remaining tree, strictly increasing HT. A rank-weighted distance functional is convex along the chosen path.

The tree proof was derived independently before a novelty search identified Ying Chen's [November 29 registry entry](https://open-research-index.vercel.app/r/palomar/PALOMAR-2026-11-29-000007), claiming a machine-checked resolution of both tree extrema. Its underlying proof was not inspected. The exact tree theorem is therefore not claimed novel; even local-operation priority remains unadjudicated. No complete original finite-n general-graph solution yet. Independent review and broader priority search pending.

## Next targets

Prove or disprove exact lollipop maximization, sharpen structural stability beyond the density constraint, and compare nonlollipop path-complete graphs at adjacent clique sizes. No need to repeat the asymptotic calculation.
