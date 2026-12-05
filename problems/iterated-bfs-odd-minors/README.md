# Iterated one-layer BFS ranks on odd-clique-minor-free graphs

**Status: complete analytic positive candidate, independent A/B reviews and priority/count adjudication pending.** One shared original at most; no verified increment.

Illingworth, Karol, Liu, Micek, Mohar, Norin, Steiner and Wood, [*Iterated Treewidth*, arXiv:2612.04784v1](https://arxiv.org/abs/2612.04784v1), dated December 2026, Table 2 marks both bfs_1^* and bfs_1 maxima on odd-K_t-minor-free graphs unknown. Exact definitions §1.2 and odd model §8.3. The [complete proof](im-results/sharp-odd-minors-agent13.md) `190dc80b5f6f47ab75a47ea08d4f3f74ff5beead` shows for every nonempty G, bfs_1(G)<=o(G) and bfs_1^*(G)<=o(G)-1, where o is the largest odd clique minor order. Thus on odd-K_t-minor-free graphs the exact maxima are t-1 and t-2. Every positive BFS layer permits extension of an odd clique model by one branch tree in the preceding ball. This works for arbitrary recursive root choices, with no deletion or optimized roots. Binary rooted-tree closures C_k attain both bounds at order 2^(k+1)-1, with treewidth and pathwidth k. The extension principle is explicitly credited to Geelen–Huynh (2002/2006), Lemma 3.1 and Theorem 3.2; the new application to the 2026 parameters and sharpness must be assessed for count eligibility, not represented as a novel classical lemma.

## Distinct companions

The same manuscript proves max over n-vertex graphs of bfs_1^*=floor((n-1)/2) for n>=1, attained with lay_1^*=1 for n>=3. For odd n>=3 the unique extremizer is one singleton part and (n-1)/2 independent pairs in a complete multipartite graph. In general with p nonsingleton and s singleton parts, bfs_1=p+s and bfs_1^*=p for s>=1, p-1 for s=0. For treewidth or pathwidth w, exact maxima w+1 unstarred and w starred. These sharpen other table entries; do not assume further original counts. [Exact diagnostic](sims/odd_bfs_verify_agent13.py) `79d09a26e2f7b7147c4f09bee0e88ae890cf28e6` passed all 1253 graph-atlas graphs and their positive-layer extension inequalities.

Related [BFS versus arbitrary layering separation](../iterated-bfs-layering-separation/README.md) is a separate original; our bound also supplies exact odd clique minor order for that construction from its width and lower rank. Its two mathematical ACCEPT votes and diagram source gate remain distinct. The explicitly open odd ordinary-width/iterated-treewidth equality question following Lemma 7.2 is not resolved here.

## Next obligations

Two independent nonauthor reviews of the frozen analytic manuscript and exact source scope. Director to adjudicate direct-prior-implication novelty policy in light of the old apex/BFS lemma and newly defined parameters. Even-order extremizer classification remains a companion frontier.
