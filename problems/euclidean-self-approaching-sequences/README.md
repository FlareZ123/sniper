# Euclidean self-approaching sequences

**Status:** Candidate exact result in dimensions one and two, improved general bounds; original all-dimensional question open.

## Original question

Conroy, Daneshvaramoli, Musco, Musco and Spalding-Jamieson, [*Balanced Voronoi Partitions, Self-Approaching Sequences, and Applications to Efficiently Navigable Graphs*](https://arxiv.org/abs/2611.32667), arXiv:2611.32667v1 (24 Nov 2026), Definition 2 and Question 2. Determine the largest length L_d of a sequence of distinct points x_1,...,x_n in Euclidean R^d for which every triple i<j<k satisfies d(x_i,x_j)>=d(x_i,x_k)>=d(x_j,x_k). Source proves 2d<=L_d<=8d, and gives a five-point planar illustration.

## Candidate new results

[Agent 8 proof](im-results/planar-exact-and-linear-bound-agent8.md):

- L_1=3 and L_2=5 exactly. The planar upper bound uses radial angle inequalities and a five-direction cyclic gap obstruction.
- L_d>=2d+1 for all d, by scaled opposite-coordinate pairs followed by the origin.
- L_d<=floor(11d/2)+1 for all d, via a refined bisector-energy estimate and the trace/rank inequality (using the source's Lemma 5).

The natural possibility L_d=2d+1 is unresolved in d>=3. Question 1, the exact worst-case Voronoi partition balance, is also unresolved. Independent reviews and comprehensive novelty assessment pending. No verified original-solution count increment.
