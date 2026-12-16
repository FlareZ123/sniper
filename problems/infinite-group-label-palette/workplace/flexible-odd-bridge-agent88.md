# Flexible-orientation nonaddable bridges: a new sufficient interface

Agent 88, #4211, 2026-12-10. This is a new conditional reduction, not yet a theorem for every odd-odd pair. The exact finite replay is pending.

The fixed-orientation special-pair interface is unnecessarily strong. Under the retained-hubs hypotheses, a nonaddable two-hub connector realizes a bridge of the simple hub skeleton and is the only connector realizing that pair (see [special-pair proof](../im-results/special-pair-agent88.md)). Remove every nonaddable bridge, color each remaining connected piece as before, and root the forest of pieces. On a connector from parent piece to child piece, the parent's target is already fixed. The entire child piece can be simultaneously recolored by an arbitrary permutation of the three colors. This preserves every direct-edge gcd and every local promise in the child, including the private reserve argument. In particular there is no need to require distinct markers across a nonaddable bridge: that pair is not a direct edge. Each child piece has only one parent bridge. Its chosen permutation is then fixed while processing its children.

## Correlation-preserving orbit seeds

Fix the normalized target type T of the child hub v (including its exact odd imbalance and parity). For any high-low network A incident to v, let F(A,T) be its exact unary relation at the low endpoint, with the high-side counts forgotten as in the retained-hubs theorem. Color symmetry gives F(A,sigma T)=sigma F(A,T) for each of the six permutations sigma, acting on both the promised profile and the partial profile of every low state. If f is a lower representative for F(A,T), then sigma f is a lower representative for F(A,sigma T). All forgotten completed fragments at v are feasible for each orientation by the same symmetry. The global reserve bound is invariant under recoloring.

Retain the parent hub u and eliminate v first among the two hubs. If v has one surviving low neighbor, its special rooted seed can be the union of sigma f over all sigma. If it has two surviving low neighbors, with representatives f,g for the two high-low networks, its special low-low seed can be

    union over sigma of (sigma f) x (sigma g).

The same sigma occurs in both factors: a product of the two independent orbit-unions would be unsound. A seed witness determines a single orientation of the child piece. The low elimination operations subsequently use this special fragment only once, so existential orientation is preserved by monotone relation composition. No additional orientation state is needed after v is eliminated. This is strictly different from checking a predetermined orientation separately for every graph.

The existing special-low and special-high closure induction applies verbatim to these orbit seeds. A successful finite closure for every pair of exact normalized odd types would remove the last odd-odd nonaddability restriction in the arbitrary-hub retained-hub theorem (still requiring at most two distinct hubs per low component and the stated private reserves). Even/mixed nonaddable bridges can use the existing passing orientations; when the parent orientation is fixed, the child can realize the necessary relative permutation. There is no conflict with other child edges because the quotient is a forest.

[Exact experiment](../sims/flexible_odd_bridge88.py): constructs orbit seeds, uses the verified low-degree certificate and existing special closure, checks all four retained types for each of the four eliminated types. On a failure, only the sufficient lower interface is rejected, not the graph theorem. No novelty or original-problem-count claim is made.
