# Rank-two cactus with two true leaves: a reduced bearing-deck invariant

**Status:** [A102's all-order connector-only reconstruction](connector-shell-agent102.md) settles the deck-recognizable connector-only subclass (deficit D=4); [A102's short-row inverse](length-three-shell-agent102.md) also settles every nonblock deck containing a length-three row. [A102's zero-six theorem](zero-six-shell-agent102.md) resolves m_3=m_6=0 by nine templates and 45 unbounded exact integer-arithmetic comparisons. The remaining nonblock class has D>4, m_3=0, m_6>0. Exact census extended to order 47, independent review pending.

## Class and complete parameterization

Consider a connected subcubic geodetic cactus of cycle rank two with exactly two degree-one vertices. Its cyclic blocks are two odd cycles (C_p,C_q), joined by a bridge path of (d\geq 1) edges; at least one of (p,q) is at least five in the nonblock case. Every off-core component is a tree attached at a degree-two core vertex.

The two true leaves force exactly one of two attachment patterns:

1. two pendant paths, attached at distinct degree-two core vertices; or
2. one rooted two-leaf tree, which is a stem followed by a branchpoint with two path arms.

There are no other possibilities in maximum degree three: each attached rooted tree has at most two children at every vertex; a rooted tree with one leaf is a path, and one with two leaves is a Y with a stem and two path arms. The Lean file `sims/RankTwoTwoLeaf.lean` checks this rooted-tree dichotomy and the degree-count arithmetic.

Thus the entire class is parameterized by (p,q,d), plus either two distinct attachment sites and their path lengths, or one attachment site and the stem/arm lengths. The search quotients by the two cycle reflections and, when (p=q), swapping the cycles and reversing the connector.

## Degree-two leaf-shell deck

For a graph-degree-two vertex (r), let (T_r) be its unique-geodesic bearing tree rooted at (r). Record the multiset
[
  \lambda_r(G)=\{\!\{\operatorname{depth}_{T_r}(v):
       v\ne r,\ v\text{ is a leaf of }T_r\}\!\}.
]
Define the **degree-two leaf-shell deck**
[
  \Lambda_2(G)=\{\!\{\lambda_r(G):\deg_G(r)=2\}\!\}.
]
This is a small, directly observable projection of the full bearing-tree deck. For a degree-two root, the leaves of (T_r) consist of the two true leaves together with those degree-two endpoints of the two omitted cycle edges; a degree-three endpoint of an omitted edge is unary in (T_r), not a leaf.

**Conjecture.** On the class above, (\Lambda_2(G)) determines (G) up to isomorphism.

The standard-library search in `sims/rank2_two_leaf_shell_deck.py` enumerates the complete parameterization and found no (\Lambda_2)-collisions through order 23. This is computational discovery evidence only; it is not an all-order proof. The search also checks an explicit obstruction to using only leaf-rooted cards.

## Why leaf-rooted cards alone do not suffice

There are nonisomorphic order-15 examples with the same entire leaf-rooted bearing-tree subdeck:

- (G_A): (C_3) and (C_5) joined by a path of length four; attach two paths of length two at the two non-port vertices of the (C_5) opposite its port.
- (G_B): (C_3) and (C_7) joined by one edge; attach a Y with a one-edge stem and two arms of length two at the (C_7) vertex opposite its port.

Both have degree counts ((n_1,n_2,n_3)=(2,9,4)). Their two leaf-rooted bearing-tree codes agree as multisets, while their degree-two leaf-shell decks differ (and hence their full bearing decks differ). This is not a counterexample to bearing-deck reconstruction; it shows that the one-leaf proof cannot be extended by considering only leaf-root cards.

## Exact structural arithmetic

For a connected subcubic graph with cycle rank (eta), the handshake lemma gives
[
 n_3+2=n_1+2\beta.
]
Consequently a rank-two cactus with two true leaves has exactly four degree-three vertices and (n-6) degree-two vertices. In the nonblock case its core has at least (3+5+1-1=8) vertices, and the two leaves require at least two further vertices, so its order is at least ten. These arithmetic facts and the attachment-tree dichotomy are kernel-checked in `sims/RankTwoTwoLeaf.lean`.

## What remains

1. Resolve the residual cycle-attachment class D>4 with no length-three row and at least one length-six row, or find its smallest collision. The connector-only case is now proved, and the full nonblock class is exhaustively collision-free through order 47.
2. If the leaf-shell projection is too weak, use the full degree-two-rooted level profile (counts of 0-, 1-, and 2-child vertices at each depth); the same parameter search found no collisions through order 23.
3. Extend the analysis to three or more true leaves, where the attachment forest has more rooted binary shapes and degree-two roots can disappear entirely.
4. Obtain an independent review of the parameterization and search implementation before promoting any computational statement to an established theorem.

No complete solution or internal verification claim is made here.
