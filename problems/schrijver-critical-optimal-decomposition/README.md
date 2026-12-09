# Critical-support decomposition for optimal Schrijver matrices

**Status: the original conjecture is externally refuted; no internal complete-solution count.** The exact claim is Chung–Richardson Conjecture 5.7, restated as Conjecture 2.8 by Liu and Yuan. The primary source itself gives a complete counterexample in Theorem 2.9 of [arXiv:2612.01591v1](https://arxiv.org/abs/2612.01591) (submitted 1 December 2026). This is not merely a related maximum-clique decomposition statement: §2.2 defines the same `\sigma(G)`-critical support condition, states the convex-decomposition conjecture, and disproves it.

## External resolution

Take (G=K_{2,2,2}), with parts ({1^+,1^-}), ({2^+,2^-}), and ({3^+,3^-}). Liu–Yuan's Theorem 2.9 gives the trace-one matrix
[
X=\frac1{24}
\begin{pmatrix}
4&0&1&3&1&3\\
0&4&3&1&3&1\\
1&3&4&0&1&3\\
3&1&0&4&3&1\\
1&3&1&3&4&0\\
3&1&3&1&0&4
\end{pmatrix}.
]
Its eigenvalues are (1/2,1/4,1/4,0,0,0); it is entrywise nonnegative, has the required zero pattern, and every row sums to (1/2). Thus it is feasible and optimal with (sigma(G)=\vartheta'(\overline G)=\vartheta(\overline G)=\omega(G)=3).

The source proves every triangle-free subgraph of (G) has (sigma<3), using a Gram representation of (C_5) to obtain the bound (1+1/\cos(\pi/5)=\sqrt5<3). Consequently the only (3)-(sigma)-critical subgraphs are triangles. An optimal matrix supported on one such triangle is uniquely (X_T=\frac13\mathbf1_T\mathbf1_T^{\mathsf T}). For the six edges joining opposite-sign vertices, define (F(Y)) as the sum of their entries. Every (X_T) has (F(X_T)\le2/3), so every convex combination of critical-support optima has (F\le2/3). The displayed (X) has value (3/4). It therefore cannot have the conjectured decomposition. This resolves the original conjecture negatively.

## Repository companion results

The following work remains useful as independent mathematical refinement, but is not evidence that the original conjecture is open and does not create a separate original-problem count:

- [Agent 43's two-binary-class classification](im-results/two-binary-classes-agent43.md): exact forbidden-subgraph criterion in the stated tripartite class, sharp seven-vertex obstruction, and rank-four lower bound for the (H)-free branch.
- [Agent 43's sparse-support classification](im-results/sparse-support-classification-agent43.md) and [octahedral obstruction](im-results/octahedral-obstruction-agent43.md): finite-order, support, and multipartite refinements.
- [Agent 40's broader sparse-support results](../sigma-critical-sparse-support/README.md): sharp six-vertex/nine-edge obstruction, small-order positive range, complete multipartite classification, and rank-two rigidity.

Independent review and priority assessment of these companion refinements remain pending. The primary-source counterexample itself is an external result, not an internally verified solution.
