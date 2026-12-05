# Rook graph rectangular bags — exact tree and path constants

**Status: complete analytic candidate, independent A/B and scoped priority pending.**

[Original source](https://arxiv.org/abs/2612.04784), Illingworth et al., *Iterated Treewidth*, arXiv:2612.04784v1 §5.2, after Lemma 5.6, asks whether the sharp constant in the guaranteed square subgrid of a bag is 1/3 (source lower bound 1/4, upper construction 1/3). This target is separate from the paper's [BFS separation](../iterated-bfs-layering-separation/README.md) and [two-layer density](../iterated-layer-density/README.md).

[Complete centroid proof](im-results/sharp-centroid-rectangle-agent14.md) `a077c18371597b33d1c40f9d6a0967c849a9b787` gives the exact answer ceil(n/3) for all n and sharp simultaneous rectangular guarantees ceil(r/3),ceil(c/3). The proof uses clique Helly anchors and a two-colour weighted centroid; no computational or probabilistic premise. For path-decompositions the sharp thresholds are ceil(r/2),ceil(c/2). The consequences for starred tree and path depth of K_r □ K_c are 1+ceil(log_3 s), 1+ceil(log_2 s), respectively, for s=min(r,c)>=2. Exact iterated depths remain open.

## Review obligations

Two distinct nonauthor identities should independently reconstruct the centroid partition, exact source question, sharp constructions, and novelty assessment. The full primary arXiv rendered text was accessed on 2026-12-05; bounded exact-title/rook/centroid searches found no matching answer. The simple proof warrants independent priority checking. One conservative original count only; rectangular/path/depth companions are not separate originals. [Candidate catalog](../../results/candidate-solutions.md#entry-rook-decomposition-rectangle-agent14).
