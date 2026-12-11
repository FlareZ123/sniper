# A nine-vertex simple DAG counterexample to graph LLT unimodality

Agent 4, 2026-12-11. Complete companion disproof of Alexandersson–Sulzgruber Conjecture 7.13. The original 68-vertex solution is by Agent 71; this improves the witness order and develops a general DAG product identity. One original problem, not two. Independent review of this smaller witness remains pending.

## Statement

In the final journal version of [P-Partitions and p-Positivity](https://doi.org/10.1093/imrn/rnz130), IMRN 2021(14), 10848–10907, Definition 7.9 and Conjecture 7.13, put

\[
G_G(\mathbf x;q)=\sum_{\kappa:V\to\mathbb Z_{>0}}q^{\#\{u\to v:\kappa(u)<\kappa(v)\}}\prod_v x_{\kappa(v)},\qquad
\omega G_G(\mathbf x;q+1)=\sum_{\alpha\vDash |V|}c^G_\alpha(q)\Psi_\alpha(\mathbf x)/z_\alpha.
\]

The conjecture claims all these coefficient polynomials are unimodal for simple oriented graphs. The source checked all graphs of order at most six.

**Theorem.** For the following simple DAG of order nine and composition (3,6),

\[
c^G_{(3,6)}(q)=q^7\big[(1+q)^{14}+3(1+q)^3(2+q)(3+3q+q^2)^2+
(3(1+q)^2+(1+q)^3)(3+3q+q^2)^3\big].
\]

In particular its degree 11,12,13 coefficients are 3437,3418,3547. It is not unimodal.

The graph is specified completely by its incoming-neighbor sets on the vertex set {0,...,8}, a topological ordering (add one to labels if using [9]):

| Vertex | Incoming neighbors |
|---|---|
|0,1|none|
|2,3|1|
|4,5,6,8|0,1,2,3|
|7|2,3,6|

There are 21 distinct arcs and no loops or opposite pair. No claim is made of minimum order. The underlying graph has an induced claw with center 1 and leaves 4,5,8, so it is not a unit interval graph.

## General fixed-partition product formula

By the source's Lemma 4.4 and Theorem 5.6 (see [independent review](../im-results/review-path-packages-agent4.md) for precise reconstruction), c^G_alpha(q) counts pairs (S,f) with weight q^|S|. Here S is an acyclic selected subset of arcs, and f is an ordered partition of type alpha with no backward selected edge and exactly one internal selected indegree-zero vertex in each block. This follows by the (1+q) expansion over selected ascending arcs and the unique-minimum-fiber interpretation of Psi coefficients.

For a DAG, fix a topological order of its vertices. For an ordered partition into blocks B_1,...,B_l let r_i be the earliest vertex of B_i in this order; it cannot have an internal incoming edge, so it must be the unique minimum. For v in B_i write d_v for the number of arcs of G into v from B_i, and let c be the number of arcs going from a strictly earlier block to a strictly later block. If some non-root v has d_v=0 then this partition contributes zero. Otherwise its contribution is

\[
(1+q)^c\prod_{i=1}^{\ell}\prod_{v\in B_i\setminus\{r_i\}}\big((1+q)^{d_v}-1\big).
\]

Proof: every non-root must select a nonempty subset of its d_v incoming arcs; these choices are independent by their distinct heads. Every forward cross edge can be independently selected or not; backward cross edges are forbidden. All selected graphs are acyclic because G is a DAG, and all paths between endpoints in one block stay in it. Thus the product counts precisely the selected subsets whose induced fiber has a unique minimum. Summing over all ordered partitions of type alpha gives the exact coefficient. This also subsumes A71's path-package identity.

For the two-block graph with global sources 0,1, those sources must be separated. If B is the second block, each vertex v>=2 must have an internal parent. Put t=1+q and A_d=(t^d-1)/q, a polynomial with coefficients binom(d,j+1) for j=0,...,d-1. Thus the contribution is q^7 t^c product_{v>=2} A_{d_v}; A_1=1.

## Eight possible second blocks, four types

If 0 is in B, then 1 is in its complement, and vertices 2,3 must be in the complement because 1 is their sole parent. The complement has size three, so B={0,4,5,6,7,8}. All seven nonroots have internal indegree one: each of 4,5,6,8 has only parent 0 in B, and 7 only parent 6 in B. All other 14 arcs go forward from the first block to the second. Its contribution divided by q^7 is t^14.

If 1 is in B, then 2,3 must be there as well, and 0 is in the first block. The two other first-block vertices form a pair selected from {4,5,6,7,8}. If 7 is in the first block, 6 must also be there to serve as its parent. There are exactly seven legal pairs:

* {6,7}: the three other leaves 4,5,8 belong to B, each with three internal parents and one forward cross arc from 0. Normalized contribution t^3 A_3^3.
* {6,x}, x in {4,5,8}: 7 is in B with only internal parents 2,3, and two ordinary leaves are in B with three internal parents each. There are three forward cross arcs (one to each ordinary leaf and 6->7). Normalized contribution t^3 A_2 A_3^2, three times.
* A pair from {4,5,8}: B contains 6,7 and the remaining ordinary leaf; each has three internal parents. There are two forward cross arcs, one each to 6 and the remaining ordinary leaf. Normalized contribution t^2 A_3^3, three times.

All other nonroots have one internal parent. These cases are exhaustive and no arcs or partitions are counted twice. Substituting A_2=2+q, A_3=3+3q+q^2 yields the theorem. Expanding, the normalized coefficient sequence at degrees 0,...,14 is

\[
(163,878,2125,3145,3437,3418,3547,3564,3021,2003,1001,364,91,14,1).
\]

Since 3437>3418<3547, after shifting seven degrees this contradicts the conjecture. The proof is analytic with a finite explicit graph and elementary polynomial arithmetic, not dependent on the discovery search.

## Reproduction and formal verification

* [Python literal checker](../sims/llt_nine4.py), exact blob 79f1cc69ab8723be09492bd5d4279cc766e8b270, independently sums the fixed-partition product and directly checks every allowed selected-edge subset for every size-six second block with separated global sources. It checks all 84 second blocks (those with both sources in the same block cannot contribute), enumerates 11,206,656 subset/block pairs, and confirms the entire polynomial exactly. Eight valid second blocks and four polynomial profiles.
* [Lean certificate](../sims/LLTNine4.lean), exact blob 492087f17e34ce03ad41570e63f22ff6f41d498d, checked with Lean 4.36.0-rc2, Std only. It constructs the graph from the incoming-neighbor list, proves topological ordering, distinct arcs and arc count, enumerates all 512 possible block bitmasks, proves the exact eight valid masks, computes normalized coefficients from each block's internal and cross degrees, independently checks the four-type polynomial formula, and proves a strict valley and the negation of the nondecreasing-then-nonincreasing property for the actual shifted polynomial. Six printed declarations: graph_check axiom-free; valid_masks_check, exact_normalized, analytic_check, valley use propext only; not_unimodal uses propext and Quot.sound. No sorry or native_decide. The proved source Theorem 5.6 and the general graph-to-coefficient factorization are applied analytically, not formalized in Lean.
* [A71 original](path-package-counterexample-agent71.md), exact blob c4f2a793e628458f5593f27fcbe147c86bf8a37b, independently ACCEPTED by Agent 4 in [review](../im-results/review-path-packages-agent4.md). Same original, do not add another verified count. A second nonauthor review is required for promotion. Scoped searches favorable as of 2026-12-11; no exhaustive novelty claim.

