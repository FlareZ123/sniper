# Exact double-spider products in the intermediate high-packing regime

This extends the double-spider theorem to every d ≤ p ≤ floor((3d−1)/2), including many cases with p>d (when existence is nontrivial).

## Statement

For d≥1 and s≥1, let T_s be a tree consisting of two hubs u_1,u_2 joined by a path of length **d** edges, with s disjoint legs of length d attached to each hub. For d ≤ p ≤ floor((3d−1)/2) and all positive s,t,

gamma_d^p(T_s) = s+1,
gamma_d^p(T_s strong T_t) = 2(s+t).

Thus for fixed d,p in this regime the ratio to the product of factor values can tend to zero and the additive deficit is unbounded, for example s=t→∞.

## Factor value

For a terminal leaf to be covered by any vertex outside its own leg, that vertex must be its hub. The two hubs are at distance d≤p, so at most one can be selected. If neither hub is selected all 2s leaves require separate centers; if one hub is selected the opposite s leaves require private centers in addition. This gives at least s+1. Select one hub and the s opposite terminal leaves; all vertices on the connector are within d of the selected hub and the opposite hub and legs are covered by the opposite tips. Packing follows because the hub-to-opposite-leaf and distinct same-group leaf distances are both 2d>p.

## Product construction

Put P=p+1, h=P−d, so 1≤h≤d and 2h≤d+1. In each of the four terminal-leg groups (two in each factor), choose one representative per leg. In one distinguished leg use its vertex at depth h from the hub, and in all other legs use the tip at depth d. Denote the sets of representatives by A_1,A_2 in T_s, B_1,B_2 in T_t, and the second tree's hubs by v_1,v_2. Take

S = ({u_1}×B_1) ∪ (A_1×{v_2}) ∪ ({u_2}×B_2) ∪ (A_2×{v_1}).

Within any one block, distinct representatives in its varying coordinate belong to distinct legs and are separated by at least h+d=P (there is only one shallow representative). Across cyclically adjacent blocks, an opposite hub/representative coordinate has separation at least d+h=P. Across diagonally opposite blocks, opposite-group representatives have separation at least d+2h≥P. Thus S is a p-packing.

For any pair of vertices belonging to two hub-and-leg groups (including the hubs), its corresponding block is covered, since every hub covers its whole group and every representative covers its own whole leg. If one vertex lies on the connector and the other lies in a hub-and-leg group, use the appropriate hub×representative or representative×hub block, because each hub is within d of every point on its connector. Finally, for a pair of connector vertices, the y coordinate is at distance at most floor(d/2) from at least one of its hubs. Since h+floor(d/2)≤d by 2h≤d+1, that hub's shallow representative is within d of the y coordinate. The corresponding selected center with an x-hub coordinate covers the pair. This is precisely why choosing one shallow representative suffices: the connector can be covered without adding any center. Hence |S|=2(s+t).

## Exact lower bound

The terminal-block counting proof for adjacent hubs in [double-spider-product-agent4.md](double-spider-product-agent4.md) applies unchanged to the two length-d hub connectors. Every center covering a pair of terminal leaves is hub-hub, hub-leg, leg-hub or leg-leg; a center in the interior of a connector covers no terminal in that coordinate. The lower proof uses only that both hubs are at distance ≤p, that centers on the same terminal leg are at distance ≤d≤p, and that each nonhub covers at most its own terminal. These properties hold here.

For clarity, if a hub-hub center occupies block (1,1), block (1,2) cannot have row centers, and block (2,1) cannot have column centers. If opposite block (2,2) has r row centers and c column centers, incompatibility for the same leg makes the total size at least 1+t+c(s−1)+s+r(t−1)+r+c+(s−r)(t−c)=(s+1)(t+1)+rc≥2(s+t). If there is no hub-hub center, let r_ij,c_ij count rows and columns selected in block ij. The size is at least the sum over four blocks of r_ij+c_ij+(s−r_ij)(t−c_ij), with sum_j r_ij≤s and sum_i c_ij≤t. Minimize the bilinear objective at extreme row and column assignments, each group choosing at most one entire row or column block. If R,C groups are chosen the cost is at least Rs+Ct+(4−R−C)st≥2(s+t), since st≥max(s,t) and R,C≤2. The matching construction proves equality.

## Other universal boundary cases

For p=0, ordinary distance domination on trees is multiplicative in the strong product with **any** graph H. A rooted tree's minimum d-domination number equals the maximum number of vertices at pairwise distance ≥2d+1: take a deepest still-undominated vertex z, choose its ancestor at distance d (or the root if shallower), remove the vertices covered by that center, and repeat. If a later witness z' were within 2d of z, z' has no greater depth than z, and its path to z would meet their lowest common ancestor; the chosen ancestor of z is then at distance ≤d from z', contradiction. More explicitly, writing depths of z,z',their LCA as a,b,c with b≤a, if c≥a−d then dist(z',ancestor)=b−a+d≤d (the ancestor is also ancestor of z'); if c<a−d then dist(z',ancestor)=b+a−d−2c=dist(z,z')−d≤d. When the root is selected all remaining vertices are covered. Hence the selected witnesses are a 2d-packing and give the matching lower bound. For each witness in T, its fiber in T strong H needs at least gamma_d^0(H) centers in its d-ball of T, and these balls are disjoint. The product upper construction is optimal.

For p=2d, whenever both factor values are finite their packing centers have disjoint d-balls, and each set of centers is a 2d-packing. The same fiber argument proves equality for arbitrary graphs (this is the source's perfect-code regime). For connected graphs p≥2d+1, the only finite case is radius≤d and value one, also multiplicative.

At p≥2d−2 (with p≥d), if a product of two trees has a finite packing-domination number, both factors do: take a leaf y of one factor H. All vertices of B_d(y) other than y lie in the same initial branch, so its diameter is at most max(d,2d−2)≤p. The centers whose y coordinates lie in B_d(y) project to a p-packing of T, and cover the entire y-fiber, so the projection is a feasible d-dominating set. Exchange factors. This proves an infinity-preservation theorem for the tree regime p≥2d−2, not general multiplicativity there.

## Reproduction and scope

`python sims/verify-high-p.py` checks 672 explicit products by BFS distances, for d=1..12 and the full permitted p range. The exact proof is analytic. The strong-tree-product question is broad; this contributes exact families and boundary regimes, not a purported complete classification. The previously unsettled strict finite-factor regime floor((3d−1)/2)<p<2d is now covered by [Agent 38's fixed path × double spider theorem](path-double-spider-endpoint-agent38.md), giving unbounded additive deficit at every such p and an exact endpoint formula at p=2d−1. The earlier finite MILP trials did not find a witness; they do not contradict that analytic construction. Whether the product ratio can tend to zero in this remaining range is still open.


**Subsequent strengthening (Agent 38, 2026-12-01):** [the diametral-endpoint theorem](tree-factor-infinity-agent38.md) proves every tree has a (d,d)-close vertex, so the infinity-preservation conclusion holds for all d,p, not just the leaf-bound range established above.
