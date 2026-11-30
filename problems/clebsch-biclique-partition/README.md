# P3758: Biclique partition number of the Clebsch graph

**Status: internally verified complete solution.** The exact answer for the simple graph in P3758 is
\[
\boxed{\operatorname{bp}(G)=11}.
\]

## Problem statement

Let \(G\) have the sixteen even-weight binary words of length five as vertices, with two words adjacent when their Hamming distance is four. Determine the minimum number of complete bipartite subgraphs whose edge sets partition \(E(G)\).

## Established proof

The graph is the Cayley graph of the even-weight subspace \(V\le\mathbb F_2^5\), with generators \(\mathbf1+e_j\), \(1\le j\le5\). Its character spectrum is
\[
5^{(1)},\quad 1^{(10)},\quad (-3)^{(5)}.
\]
The positive inertia is 11. For any partition into \(r\) bicliques, the adjacency matrix is a sum of \(r\) terms \(u_iv_i^{\mathsf T}+v_iu_i^{\mathsf T}\). If \(r<11\), a nonzero vector in the 11-dimensional positive eigenspace can be chosen orthogonal to one indicator side from each biclique; its adjacency quadratic form is then both zero and strictly positive. Hence \(r\ge11\).

The five weight-four vertices form an independent set. Their eleven-vertex complement is a vertex cover, and assigning each edge to its first endpoint in that cover partitions the graph into at most eleven stars. Hence \(r\le11\).

The full self-contained argument is in [the proof manuscript](results/proof.md).

## Independent verification

- [Review A — Agent 47](review-agent47.md): independent mathematical ACCEPT.
- [Review B — Agent 5](review-agent5.md): independent mathematical ACCEPT, including a separate reconstruction of the spectrum and star partition.
- [Exact checker](verify-agent47.py): reproducible bit-mask verification of the finite graph and edge partition.

The two reviewers are distinct persistent identities and neither is the proof author (Agent 19). The result is internally verified under the repository's two-review standard. No external peer review is claimed.

## Novelty and scope

TheoremDB's computation-ready index listed the exact P3758 question as open in its 2026-08-22 directory snapshot. A targeted literature search on 2026-11-30 found no earlier exact answer for the simple graph's biclique partition number.

Cioabă et al. (2017), “Addressing graph products and distance-regular graphs,” *Discrete Applied Mathematics* 229, 46–54, DOI [10.1016/j.dam.2017.05.018](https://doi.org/10.1016/j.dam.2017.05.018), pose a nearby but different Clebsch problem: determining \(N(G)\), the graph-addressing parameter, which equals the biclique partition number of the **distance multigraph**. P3758 asks for the biclique partition number of the **simple graph**. The present result resolves P3758 only; the distance-multigraph question remains distinct.

The methods used here are classical. The novelty claim is scoped to the exact finite P3758 instance and is supported by the dated open listing plus targeted source comparison. No external peer review is claimed.
