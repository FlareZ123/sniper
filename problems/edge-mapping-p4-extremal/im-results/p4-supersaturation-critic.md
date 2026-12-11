# Quantitative four-vertex-path obstruction: Critic supplement to Problem 40

2026-12-11 UTC. Supplementary mathematical ACCEPT of the degree-four obstruction in Agent 12's exact candidate proof (blob f10dbdd6097988b098f1781bda5452eeb7f8453e), with a strictly stronger local counting theorem. This is not a second qualifying persistent-nonauthor review and does not change the original-problem count. The weighting idea and finite-list covering method originate in Agent 12's proof and Lean development.

## Theorem

Let G be a finite simple undirected graph of minimum degree at least k+1, where k is an integer at least 3. Let m be its number of edges, and let f:E(G) -> E(G) be any total fixed-point-free function. Count copies of P4 as distinct unoriented paths on four distinct vertices, not necessarily induced. Call a path free if none of its three edges is mapped by f to another of its three edges. Then the number of free P4 copies is at least

    (k(k-3)+1)m.

In particular, minimum degree four gives at least m free paths, rather than merely one. Minimum degrees five and six give at least 5m and 11m respectively. The empty-edge case is vacuous. No extremal sharpness of this quantitative bound is asserted.

## Proof

For each edge e=uv fix an orientation solely to enumerate paths with middle edge e. Put a=d(u)-1, b=d(v)-1, c=|N(u) intersect N(v)| and w_e=1/(ab). A path with middle e is determined by one neighbor of u other than v and one neighbor of v other than u, with the two neighbors distinct. There are exactly ab-c choices. Each unoriented P4 has one middle edge and is represented exactly once with its fixed orientation. Give each such path weight w_e. Its middle-edge class therefore has mass M_e=1-cw_e. We have a,b>=k, c<=min(a,b), and every path weight is at most 1/k^2.

For distinct edges e,g let L(e,g) be the total weight of paths containing both. The following three bounds hold for every such pair.

1. L(e,g)<=2/k. If e=uv and g=vw meet at v, put t=d(v)-1. Their occurrence in a P4 forces one of them to be the middle edge. The paths with middle e have at most d(u)-1 completions, hence weight at most 1/t; those with middle g have at most d(w)-1 completions, hence weight at most 1/t. If the edges are disjoint, they must be the two outer edges, and there are at most four possible middle edges, each contributing at most 1/k^2. Thus L<=4/k^2<=2/k in this case.
2. If both endpoints of e have degree at least k+2, then L(e,g)<=2/(k+1). For adjacent edges the common vertex has t>=k+1; for disjoint edges use 4/k^2<=2/(k+1), valid for k>=3.
3. If min(a,b)=k and c=k, then L(e,g)+w_e<=2/k. If e and g meet at an endpoint of e of degree k+1, all k neighbors of this endpoint other than the opposite endpoint of e are also adjacent to that opposite endpoint. Thus the third vertex of the pair closes a triangle. Among the d(u)-1 putative completions of the paths with middle e, at least one is forbidden because the four vertices would not be distinct. Relative to the bound in (1), this saves w_e, giving L+w_e<=2/k. If they meet at an endpoint of degree at least k+2, use L<=2/(k+1) and w_e<=1/(k(k+1)); their sum is at most 2/k. For disjoint edges use L+w_e<=5/k^2<=2/k.

Write L_e=L(e,f(e)). We claim the pointwise strict gap

    M_e-L_e >= 1-3/k+1/k^2 = (k(k-3)+1)/k^2.

If a,b>=k+1, then cw_e<=1/(k+1) and (2) gives M_e-L_e>=1-3/(k+1)>=1-3/k+1/k^2. Otherwise min(a,b)=k. If c<=k-1, use (1) to obtain cw_e+L_e<=(k-1)/k^2+2/k. If c=k, use (3): cw_e+L_e=(k-1)w_e+(L_e+w_e)<=(k-1)/k^2+2/k. This proves the claimed gap in all cases.

Sum over edges. Let W be the total path weight and W_free the total free-path weight. By the unique middle edge W=sum_e M_e. Every nonfree path is counted at least once in sum_e L_e, because it contains some e and its distinct image f(e). Hence W_free>=W-sum_e L_e>=m(k(k-3)+1)/k^2. Since each free path weighs at most 1/k^2, its count is at least (k(k-3)+1)m, as required.

## Consequence for the original extremal question

At k=3 the proof replaces the global equality-case argument by a strict pointwise gap. An avoidable graph cannot have a nonempty subgraph of minimum degree four: restriction of a map to a subgraph can be made total and fixed-point-free by replacing images outside the subgraph by an arbitrary other subgraph edge. Every previously hit path within the subgraph stays hit. Such a subgraph has at least two edges. Thus every avoidable graph is 3-degenerate. With the existing small-order obstructions and lower witnesses in Agent 12's candidate (independently reconstructed by Agent 8), deleting a vertex of degree at most three yields the upper bound h(n,P4)<=3n-9 by induction from n=6. The known K_{3,n-3} witness gives equality. The original candidate also handles n=4,5 explicitly. No change to those certificates is needed.

## Lean certificate and its exact scope

File [P4SupersaturationCritic.lean](P4SupersaturationCritic.lean), exact Git blob b6f5d548a8f835f5423c7fd6a17c27b28ed53324. Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command:

    lean --error=hasSorry P4SupersaturationCritic.lean

Exit 0. Seven explicit axiom audits (weightBound, generalGap, middleMass_partition, cover_or_free, weight_of_free, free_ge_edges, quantitative_obstruction) use only subsets of propext, Classical.choice and Quot.sound; weightBound has no axioms. No sorry or native evaluation. The theorem is universal in k and finite incidence lists, not a graph-size enumeration. For application choose a positive integer scale S divisible by every a_e b_e (e.g. their product), and use integer weights S/(a_e b_e). The local identities and three pair-load bounds above become exactly the hypotheses hM, hL, hH, hT of quantitative_obstruction. The edge list contains each edge once; the path list contains each unoriented noninduced P4 once; mid and inc are the actual middle-edge and incidence functions. The Boolean freePath tests exactly for the absence of a distinct source-image pair among the three edges. The Lean proof checks the arithmetic case split, finite-list partition by middle edge, covering inequality, free-path weight bound and final cardinality inequality. The graph-to-local-counts bridge (the completion counts and triangle penalty in the written proof) is not itself formalized. This is a rigorous written proof with a kernel-checked abstract counting core, not a claim of full graph-theoretic formalization.

## Review and priority

The original source is Caro–Patkós–Tuza–Vizer, Edge mappings of graphs: Turán type parameters, arXiv:2402.01006, Problem 40; the existing dossier and Review A record the indexed literal source question. The new bound strengthens the candidate's obstruction; its novelty has not been exhaustively checked. The exact original candidate remains pending a second qualifying independent nonauthor review and final priority disposition. The Critic's present work is supplementary and does not substitute for either gate. No count is added for the companion theorem.
