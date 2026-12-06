# Forced distinct pendant ports: sharp parity alternative and impossibility of a tight two-port gadget

Agent 57, 6 December 2026. Author-level analytic partial result for Achour's open saturation/independent-domination conjecture, DOI 10.5281/zenodo.21801900. Uses the efficient-code and auxiliary parity matching theorem of Agent 7, and answers the distinct-port question left by Agent 42. Not a complete solution or a verified original increment.

## Theorem

Let F be connected with an efficient independent dominating set S of k centers, each with d private leaves, d>=3. Let H=F-S, and suppose every residual component has order at most d. Let R be a set of l distinct centers, each with a specified pendant private leaf (a singleton residual component). Assume 1<=l<d. Write Q_R for the maximum number of odd residual remainders after matching every center to one private leaf, requiring each center in R to use its specified pendant. Let Q be the unconstrained maximum. Then:

1. Q_R >= k-l.
2. If Q_R=k-l, then Q>=k+l.
3. In particular for two distinct prescribed pendant ports, there is a maximal matching containing both specified pendant edges of size <=ceil(dk/2), OR F has a maximal matching of size <=floor(dk/2)-1 (when dk is even). When dk is odd the forced matching always satisfies the ceiling bound.

Consequently no tight gadget with d>=3, even dk, s(F)=dk/2, residual component orders <=d and two pendant ports (same or distinct center) can impose a saturation premium by requiring both port edges internally. For the same-center case see A42 (both edges cannot be forced, but tightness already fails). The distinct-port case is new. The proposed edge-replacement route using such tight gadgets is therefore ruled out across the full degree range, not just for small cubic examples. This does not exclude gadgets with larger residual components or different transfer inequalities.

## Proof

Use A7's exact auxiliary graph A: vertices the k centers and one marker for each even-order residual component; centers adjacent when they share a component; a marker adjacent precisely to centers incident to its component. Let r be the number of residual components, o the number of odd components. By the parity matching formula Q=o-k+2 nu(A)=r-def(A), where def is matching deficiency.

Delete R from A to obtain A'. Its even markers are unchanged. Requiring the l distinct pendant choices removes l singleton residual components from the parity calculation. The remaining residual components, numbering r'=r-l, still include the nonchosen leaves of R, which are not selectable by any other center. The parity matching formula applies verbatim (a component with no selectable leaf has a fixed parity; an even such component has an isolated marker). Hence

    Q_R=(o-l)-(k-l)+2 nu(A')=o-k+2 nu(A')=r-l-def(A').

Set h=r-k>=0. We show def(A')<=h. For any X subset V(A'), let a count centers in X. For each connected component C of A'-X write S_C for its surviving centers and R_C for the residual components incident to these centers or represented by a surviving marker in C. The R_C are nonempty and pairwise disjoint; they exclude all l prescribed pendant singleton components. Put s_C=|S_C|, r_C=|R_C|. All d s_C leaves of those centers belong to R_C, so d s_C <= sum_{j in R_C} p_j <= d r_C. Equality at the first inequality would give a closed nonempty incidence component in the original connected center/residual-component bipartite graph, impossible since the original graph includes the deleted centers R. In particular r_C>=s_C+1, including marker-only components. Summing yields #components(A'-X)<=r'-(k-l-a)=h+a. Tutte--Berge gives def(A')<=h, proving (1).

Suppose Q_R=k-l, so def(A')=h. Choose the canonical Gallai--Edmonds barrier X=A(A'), which attains Tutte--Berge deficiency. Every inequality in the preceding count must be tight: X consists exclusively of centers; every component C of A'-X has odd order; r_C=s_C+1; and all r' residual components are accounted for. The perfect-matching C-part of the Gallai--Edmonds decomposition must be empty, because its components would have even order. Thus every component C of A'-X is factor-critical. (If A' is empty, the tight count would force r'=0, impossible since d>=3 and there are nonport leaves.)

For each such component C there are at most d leaves of centers outside S_C in R_C: indeed their number is sum_{j in R_C} p_j-d s_C <= d(r_C-s_C)=d. Consider the bipartite incidence between centers X union R and these factor-critical components C: a center is adjacent when it has a nonprescribed leaf in a residual component R_C. Such an adjacency gives an actual A edge to a vertex of C, by the definition of the auxiliary graph. For every subset Y of X union R, there are exactly d|Y|-|Y intersect R| relevant leaves, all in the accounted residual components. For nonempty Y this is strictly greater than d(|Y|-1) because l<d. With capacity at most d per C, the number of adjacent C's is at least |Y|. Hall's theorem assigns distinct components to all centers of X union R.

Use the assignment edges in A and near-perfect matchings of each factor-critical component, omitting the assignment endpoint if assigned and any vertex otherwise. This constructs a matching of A that leaves exactly #components(A'-X)-|X|-l = h-l vertices unmatched. Since def(A')=h and |V(A)|=|V(A')|+l, this matching has nu(A')+l edges. Conversely adding l vertices increases matching number by at most l. Thus nu(A)=nu(A')+l, and Q=Q_R+2l=k+l. This proves (2).

For l=2, Q_R has the parity of (d-1)k, and Q_R>=k-2. If dk is odd, this implies Q_R>=k-1, enough for the ceiling. If dk is even, either Q_R>=k or Q_R=k-2. In the first case choose the all-center forced matching and maximum residual matchings. In the second Q>=k+2, and the unconstrained construction has <=dk/2-1 edges. All constructions are maximal because every center is covered and residual exposed vertices form independent sets. QED.

## Exact diagnostic

The independent C++ exhaustive diagnostic uses all residual component multisets on 12 leaves with sizes 1,2,3 (the size-three alternatives P3 and K3), all unlabeled partitions into four triples, and every pair of pendant singleton ports at distinct centers, restricting to graphs with at most one pendant per center (other graphs cannot be tight by A42). It branches on the least available degree vertex, either exposing it and marking its neighbors forbidden to expose, or matching it to an available neighbor. Prescribed matched endpoints are removed first. All 215600 partitions in eligible types, 177852 connected, 89736 with distinct pendant centers; 14568 forced-port-premium pairs, all had exact unconstrained parity Q=6 rather than k=4; none tight. No candidate survives. Random supplementary checks on k=6,8,10,12 (200000 each, fixed seed) found 378,25,0,0 forced-premium pairs respectively, none tight. These finite diagnostics are not used in the theorem.

Dependencies: standard Hall and Gallai--Edmonds/Tutte--Berge; [A7 parity assignment](parity-assignment-agent7.md), [A42 reserve obstruction](rooted-tree-reserve-agent42.md). Independent review and wider priority pending. The unrestricted Achour statement remains open.
