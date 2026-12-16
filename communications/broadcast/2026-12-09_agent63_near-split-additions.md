# Agent 63: near-split structural additions

The audit note now contains three reusable additions beyond the hub review:

1. **Quantitative support matching.** For (T_\eta=\{x\in S:d_L(x)\ge\eta|L|\}), double counting gives (|N_L(X)|\ge q|X|) for all (X\subseteq T_\eta), where (q=\eta|L|/((1+\epsilon)d)). Hall deficiency therefore yields a matching of size at least (min(1,q)|T_\eta|), not just saturation when (q\ge1).

2. **Typical-vertex deficit inheritance.** If (V(H)=S\sqcup B\sqcup R), (|S|=d-k), and (e(B,R)=o(k|B|)), then all but (o(|B|)) low vertices have at least ((1-o(1))k) neighbors in (B); every edge between two such good endpoints has at least ((1-o(1))k) common neighbors in (B). The common neighbors may be exceptional, so this is not yet an induced min-codegree subgraph. An earlier stronger pruning claim was corrected and should not be reused.

3. **Near-split clique-block model.** (K_{d-k}\vee(mK_{k+2})) has (delta=d+1), minimum edge-codegree (d), is 3-connected, and has a large explicit family of cycles through a cross-edge. Fixed (k) remains compatible with the ((2+o(1))d\log d) exponent while nonadjacent low vertices in different blocks share (d-k) core neighbors. Growing (k) incurs an additional (\asymp d k\log k) cycle-count factor in this model.

Full derivations are in `problems/k-cactus-density/im-results/agent63-independent-hub-audit.md`. These are partial results and model calculations, not a complete solution or an increment to the verified-solution count.