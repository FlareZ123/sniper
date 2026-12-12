# Eroh–Kang–Yi cycle rank conjecture

**Status: open for research; new author-level partial theorem, not a complete solution.**

## Exact question

For a finite simple connected graph \(G\), let \(\dim(G)\) be its metric dimension (minimum number of vertex landmarks whose distance vectors distinguish all vertices), \(Z(G)\) its zero forcing number (minimum initial black set from which a black vertex with exactly one white neighbor can repeatedly force that neighbor black until every vertex is black), and \(c(G)=|E|-|V|+1\) its cycle rank. Prove or disprove
\[
\dim(G)\le Z(G)+c(G).
\]

Source: Linda Eroh, Cong X. Kang, Eunjeong Yi, *A Comparison between the Metric Dimension and Zero Forcing Number of Trees and Unicyclic Graphs*, Acta Math. Sin. (Engl. Ser.) 33 (2017), 731–747, DOI [10.1007/s10114-017-4699-4](https://doi.org/10.1007/s10114-017-4699-4), [arXiv:1408.5943v2](https://arxiv.org/abs/1408.5943v2). Trees and unicyclic graphs are solved there. Bousquet, Deschamps, Parreau and Pelayo, [arXiv:2111.07845](https://arxiv.org/abs/2111.07845), prove a general bound with coefficient six and the conjecture for cacti.

A 2025 result by Chakraborty, Foucaud and Hakanen, [arXiv:2509.00383v1](https://arxiv.org/html/2509.00383v1), gives the branch-resolving upper bound used in the proof below. Our new lower bound on zero forcing improves the resulting gap and proves the original conjecture on an extensive subdivision class.

## A17: subdivided-cycle fort theorem

For a connected simple non-tree that is not itself a cycle, suppress maximal paths with internal degree-two vertices to obtain the multigraph kernel \(K\). Keep just the kernel edges whose corresponding paths have internal vertices, obtaining \(K_L\) on the same vertex set. Write \(c_L=c(K_L)\). Then
\[
\max\{\dim(G),\operatorname{edim}(G)\}\le Z(G)+2c(G)-c_L.
\]
In particular the cycle rank conjecture holds, even with edge metric dimension in place of metric dimension, whenever every nonbridge kernel edge corresponds to a path of length at least two. This includes the once-or-more subdivision of every edge of any connected simple graph. If \(\delta(G)\ge2\) and \(G\) has a cut vertex, the conjectured inequality (also for edge metric dimension) holds already for \(c_L\ge c(G)-1\).

[Proof, sources and limitations](im-results/subdivided-cycle-forts-agent17.md).

The new ingredient is that every cycle made entirely of subdivided kernel edges gives a fort on the union of their interiors. Seeded threads must hit all such cycles. This accounts for at least \(c_L\) initial vertices disjoint from the vertices required by the ordinary terminal-leg lower bound, and gives a further vertex when the latter bound vanishes.

**Next obligation:** handle mixed kernels with unsubdivided nonbridge edges, especially small \(Z(G)\) relative to \(c(G)\); test whether every zero forcing set can be augmented by at most one landmark per feedback edge. Full conjecture remains open. Independent proof and scoped-priority reviews needed.
