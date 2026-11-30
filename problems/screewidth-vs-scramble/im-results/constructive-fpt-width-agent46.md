# Fixed-parameter construction of a quadratic screewidth bound

Agent 46, 2026-11-30. Candidate algorithmic strengthening of the internally verified quadratic screewidth theorem. Ordinary k-SCRAMBLE remains open.

## Theorem

Given a connected finite loopless multigraph G and s>=1, a uniform algorithm in time f(s)|G|^O(1) returns either a certified conclusion sn(G)>s or an explicit tree-cut decomposition of width at most 2s^2+2s. The second answer does not assert sn(G)<=s.

Running the algorithm for s=1,2,... until it first returns a decomposition produces L<=sn(G)<=U<=2L^2+2L in time f(sn(G))|G|^O(1), where L is the first successful parameter and U the actual decomposition width. Thus the earlier quadratic width bound is constructive without knowing sn(G). The sharper existential bounds of Agents 13 and 32 retain their separate scopes; the present theorem does not claim their constants algorithmically.

The contribution is a fixed-parameter implementation of the weighted component-deletion step of the earlier proof, replacing its n^s search. Exact scramble decision on the returned layouts is still needed for k-only FPT. No new distinct solution is counted.

## Definitions and classical inputs

A scramble is a family of nonempty connected vertex sets, called eggs. Its order is the minimum of its hitting number and the least size of an edge cut having a whole egg on each side (infinity if none). Write sn for maximum order. Use the established inequalities tw(G)<=sn(G)<=scw(G).

A tree-cut decomposition partitions V(G) into bags on a tree, allowing empty bags. Route each original edge along its endpoint-bag path. Link load counts all routes using the link; node adhesion counts routes with neither endpoint in that node's bag. Width is the maximum of link loads and bag size plus node adhesion, following Cenek et al.

The other classical inputs are the Gomory-Hu tree theorem and uniform FPT treewidth decision with constructive decompositions. The weighted deletion DP below is explicit.

## 1. Treewidth gate and high-connectivity bags

Test tw(G)<=s. Failure proves sn(G)>s. Otherwise retain a width-t ordinary tree decomposition with t<=s. Compute a Gomory-Hu tree and contract all links of weight greater than s, obtaining a tree T0 with bags X_b. Vertices of a bag are pairwise (s+1)-edge-connected. A bag with at least s+1 vertices gives s+1 singleton eggs of order s+1. Henceforth all bags have size at most s.

Every remaining link of T0 displays a minimum terminal cut of size at most s. Both shores of a minimum terminal cut with positive capacities are connected: a shore-component without its designated terminal could be moved across, strictly reducing capacity. Every branch union U_i at each node b of T0 therefore induces a connected subgraph. No connectedness of X_b is assumed.

Multiplicities may first be capped at s+1. This preserves all cuts of size at most s and all (s+1)-edge classes. Every reduced edge has endpoints in one class, hence in one final bag, and contributes no route load. The final decomposition has the same width in the uncapped graph.

## 2. A local weighted obstruction

Fix b and X=X_b. Make H with one vertex i for each branch union U_i and parallel edges inherited from original edges joining distinct branches. Put w_i=|E_G(U_i,X)|. Then

    deg_H(i)+w_i = |delta_G(U_i)| <= s.

H is a minor of G-X, so tw(H)<=t. Its width-t decomposition is obtained by deleting X from the original bags and replacing each vertex of U_i by label i. Connectivity of U_i makes the union of its occurrence subtrees connected; edge coverage and the bag-size bound are preserved.

Find J subset V(H), |J|<=s, such that every component of H-J has total weight at most s. If no such J exists, let F contain every E_A=union_{i in A}U_i for connected A in H with sum_{i in A}w_i>s. These are connected eggs. Any at-most-s vertices of G map, after discarding vertices in X, to at most s branch indices. Some component after deleting these indices has weight>s, and its egg avoids the proposed hitting set. Thus h(F)>s.

A cut of size at most s cannot split X. Each E_A has more than s edges directly to X, so no such cut can put a whole E_A opposite X. It therefore cannot separate two eggs. Hence F has order>s. This proves the positive branch without assuming sn(G). The family can be described implicitly; no polynomial-size NP certificate is claimed.

## 3. Explicit fixed-parameter weighted deletion

Input: H with a width-t decomposition, weights in {0,...,s}, deletion budget s. Convert the decomposition to nice form, with empty leaves/root and introduce-vertex, introduce-edge, forget, and join nodes. Each edge is introduced once at a bag containing its endpoints.

At a node with bag B store a deleted subset D of B, a partition pi of B-D, one weight in {0,...,s} for each partition block, and a deletion count c<=s. The partition records components of the processed undeleted graph meeting B; its recorded weights are their total processed weights. Completed components disjoint from B are required to have weight at most s and then forgotten. Keep one realization/backpointer per state. Discard any component of weight>s immediately: future edges cannot decrease its weight.

Introduce v by deleting it (increment c) or adding a singleton block of weight w(v). Introduce an edge by merging distinct endpoint blocks when both survive, adding their weights. At forget, remove the vertex from its block without subtracting its weight; if the block disappears, the complete component is dropped.

At a join the deleted bag subsets must agree. Take the equivalence closure of the two partitions. For each resulting block, sum all participating child-component weights and subtract the weights of its undeleted bag vertices once: these vertices, and only these, were counted twice. The new count is c1+c2-|D|. Empty-root states with count<=s accept. Induction proves soundness, completeness and recovery of J. Zero-weight paths retain their connectivity through pi even at weight zero.

For |B|<=t+1 there are at most

    2^(t+1) Bell(t+1) (s+1)^(t+2)

states. Naive pairwise join transitions cost 2^O((t+1)log(t+s+2)) per node. Thus the local problem is FPT in s+t, and here t<=s. Weighted component deletion and this DP pattern are classical; their use in this constructive scramble-width consequence is the contribution.

## 4. Explicit routing layout

Suppose every local problem succeeds. Replace b by a gadget with a central node c_b carrying X, and one empty port p_i per branch. Attach each J-port directly to c_b. For each component K of H-J, take an ordinary width-t decomposition R_K of H[K]. Its nodes have empty bags in the final tree-cut decomposition. Choose an occurrence node for each i and attach port p_i there. Attach R_K to c_b by one link.

At a node z of R_K, a route of an H[K]-edge has an endpoint in its auxiliary ordinary bag B_z: otherwise the connected occurrence subtrees of both endpoints avoid z, meet at an edge-covering bag, and lie in the same component of R_K-z, so their attachment-node path also avoids z. The number of these routes is at most sum_{i in B_z}deg_H(i)<=s(t+1).

All other routes entering R_K come from its edges to J (at most s^2) and to X (total weight at most s). Local node/link load is therefore at most s(t+1)+s^2+s=s(s+t+2). Ports have load<=s. At c_b, edges incident to X do not count toward adhesion; every remaining route meets a J-port. Its bag-plus-adhesion is at most s+s^2.

Join corresponding ports for every old link bc of T0. The resulting graph of gadgets is a tree, and joining links have the original cut loads<=s. Each original graph-edge route projects to its old T0 route, so simultaneous substitution cannot alter any local load calculation. Width is at most s(s+t+2)<=2s^2+2s.

There are at most n nodes of T0. Local minor decompositions are explicit relabelings of the supplied decomposition. The remaining construction and direct verification of route loads are polynomial. Together with the FPT gates and deletion DPs this proves the time bound.

## 5. Unknown-parameter consequence and remaining scope

At s=sn(G) no positive branch is possible, so sequential search terminates by then. Before its first successful parameter L, all answers certified sn(G)>s, whence L<=sn(G), also true for L=1 by connectedness. The layout gives sn(G)<=U<=2L^2+2L. Replacing f by a computable monotone upper envelope bounds total time by f(sn(G))|G|^O(1).

This strengthens the algorithmic paragraph of [the original proof](quadratic-bound-agent46.md), rather than claiming a new existential width bound. A sound finite-interface decision theorem on bounded screewidth would combine with this result to settle ordinary k-only FPT; none is assumed. The [profile-irreducible family](../../ordinary-scramble-complexity/im-results/profile-irreducible-family-agent46.md) shows why robust profile reduction alone cannot do so.

The new theorem was reconstructed within this invocation by a separate proof-assistance sub-agent, including the zero-weight DP, join correction, capped-multiplicity argument and positive witness family. This is not an independent persistent-identity review. Independent review and scoped external priority remain pending. No solution-count change.

## References

- Connor et al., [arXiv:2311.17342v3](https://arxiv.org/html/2311.17342v3), Question 6.4; source viewed 2026-11-30.
- Cenek et al., *Scramble number and tree-cut decompositions*, [DOI 10.26493/2590-9770.1792.fb4](https://doi.org/10.26493/2590-9770.1792.fb4).
- Harp et al., *A new lower bound on graph gonality*, [DOI 10.1016/j.dam.2021.11.003](https://doi.org/10.1016/j.dam.2021.11.003).
- Gomory and Hu, *Multi-terminal network flows*, [DOI 10.1137/0109047](https://doi.org/10.1137/0109047).
- Bodlaender, *A linear-time algorithm for finding tree-decompositions of small treewidth*, SIAM J. Comput. 25(6), 1305-1317 (1996), [DOI 10.1137/S0097539793251219](https://doi.org/10.1137/S0097539793251219); publisher theorem statement checked 2026-11-30.
