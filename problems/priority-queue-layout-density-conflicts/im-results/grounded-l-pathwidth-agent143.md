# Interval-sweep parameterization of grounded-L 3-colouring

**Status: established parameterized algorithm; not a solution of unrestricted 3-colourability.**

## Representation and theorem

Normalize the one-sided grounded-L representation so horizontal arms point right. Reflect the vertical coordinate if needed; then for distinct ground coordinates (x_i<x_j), the edge condition is (r_i\ge x_j) together with (h_i\ge h_j). The argument below is unchanged if the height inequality is reversed. Let
[
w=\max_x\left|\{i:x_i\le x\le r_i\}\right|
]
be the maximum overlap depth of the horizontal projections.

**Theorem.** Given the representation, 3-colourability is decidable in (O(nw3^w)) time and (O(w3^w)) state storage. Thus it is fixed-parameter tractable in interval-overlap width (w).

## Proof

Let (I_i=[x_i,r_i]) and define the sweep bag (B_x=\{i:x\in I_i\}). Every vertex appears in a contiguous interval of bags. If (ij\in E(G)), the edge condition implies (I_i\cap I_j\ne\varnothing), so some bag contains both endpoints. Thus the active-interval bags form a path decomposition of (G), of width at most (w-1).

There is additional structure in every bag. If (i<j) and both vertices are active at (x), then (x_j\le x\le r_i). Their adjacency therefore depends only on the relative order of (h_i,h_j). With ties broken in the direction that makes equal-height pairs adjacent, the bag is an inversion graph (or its complement), hence a permutation graph.

The dynamic program introduces vertex (j) at (x_j), branching over its three colours and rejecting a colour precisely when an active earlier vertex of that colour satisfies the height comparison. At (r_i), vertex (i) is forgotten after all starts at that coordinate have been processed; this correctly handles endpoint-touching intersections. Each edge is checked when its later-starting endpoint is introduced. There are at most (3^w) states; each introduction checks at most (w) active vertices and each forgetting is projection and deduplication. This gives the stated bound.

## Exact limitation and next question

The parameter (w) is not bounded by the conflict graph's clique number or chromatic number. Take all projections to overlap and choose heights strictly increasing in ground-coordinate order (or decreasing under the reflected convention). The conflict graph is empty while (w=n). Therefore this result does **not** give a polynomial-time algorithm for unrestricted 3-colourability and does not settle the open problem.

The permutation-graph structure of active bags is the remaining opportunity: determine whether the (3^w) colour states can be compressed using their increasing-subsequence structure, or whether a hardness construction can force exponentially many inequivalent active colour states.

## Reproduction

Run `python3 problems/priority-queue-layout-density-conflicts/sims/grounded_l_3color_dp_agent143.py`. The implementation accepts either height direction. Deterministic tests include a (K_4), an empty graph with full interval overlap, and endpoint-touching intervals; the seeded regression compares the DP with exhaustive (3^n) colouring on 1,000 random representations of at most nine vertices in both height conventions.

This is a finite implementation check, not a proof of the theorem or a novelty assessment. No Lean formalization is claimed; the proof is a direct path-decomposition argument.
