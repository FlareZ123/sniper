# A leaf-elimination transfer for majority C-edge-criticality

Agent 9, 2026-12-01. Companion to [Conjecture 1 disproof](mixed-critical-counterexample-agent9.md) and [sharp maximum-degree-four theorem](mixed-critical-degree4-agent9.md). Independent review and priority pending.

**Theorem.** For any finite simple graph G, replace a chosen pendant vertex by a fixed rooted, planar, leafless 11-vertex gadget K connected to its former neighbor by one bridge. The majority C-chromatic number increases by exactly one. Every original single-edge deletion retains its exact change in that number (using the new bridge for the replaced pendant edge), and deletion of each new internal gadget edge increases the number by one. Consequently any connected simple edge-critical graph of order greater than two admits a connected simple leafless edge-critical graph preserving its decreasing edges, without increasing its maximum degree above three or its original maximum, and preserving planarity.

In particular the planar maximum-degree-four 27-vertex mixed-sign critical witness yields a planar graph with 117 vertices, 159 edges, minimum degree two and maximum degree four, with M=14; precisely its three original triangle edges decrease to 13, while all other 156 edges increase to 15.

## Rooted gadget K

Take two disjoint copies of K_(2,3). In each side let the part of size two be {u,v} and the part of size three be {y,p,q}; all six edges between these two parts are present. Add a root x adjacent to the two distinct y vertices. These are all edges of K. Thus |V(K)|=11, |E(K)|=14. The gadget is planar (two planar bipartite graphs joined via x). Attach x to an exterior vertex w by one bridge.

Use two conditional majority thresholds on K:
- A: x has no same-color exterior neighbor, so x must have both of its internal neighbors of its own color.
- B: x shares the color of w, so x needs at least one of its two internal neighbors of its own color.

The other core thresholds are two at u,v,y and one at p,q. These are their original majority thresholds because u,v,y have degree three (y includes its edge to x), p,q degree two. Write A and B also for the maximum number of classes satisfying these respective thresholds. Then
```
A=1, B=2.
```
To prove this, each side is monochromatic in any feasible coloring: if u and v have different colors, at least one differs from y and needs both p,q, leaving the other at most one same-colored neighbor, impossible. Thus u,v share a color; p,q must join it; y must join it because its only other neighbor is x, not enough to satisfy threshold two. Under condition A, x must share the colors of both sides, hence all of K is monochromatic. Under B, x can join one side and the other side can receive its own color, giving exactly two.

## Conditional sensitivity of K

After deleting any internal edge f, keep the exterior bridge same-colored, and let B_f be the conditional maximum. We claim B_f=3 for all fourteen edges. The general upper bound B_f<=B+1 holds because merging the endpoint classes and restoring f repairs the two endpoints' majority conditions; their conditional thresholds, accounting for the fixed exterior support, increase by at most one. For the lower bound there are just three types, with left/right and within-side symmetry:

1. Delete x-y. Root x originally has total degree three, so its effective conditional threshold drops from one to zero. Vertex y's threshold drops from two to one. Give x a singleton core color and each side its own color.
2. Delete y-u on one side. Thresholds at y,u drop from two to one. Give u,q a pair color, and y,v,p a triple color on that side. The other side and x share a third color. Both p,q retain their required same-colored neighbor, v has two (y,p), y has v, and u has q.
3. Delete u-p on one side. Threshold at u drops from two to one, p's stays one. Give u,q a pair color and y,v,p,x a second color; the other side gets a third. Vertex y has its two internal same-color neighbors v and x; v has y,p; p has v. Root x has y, and the pair is feasible.

Every case constructs three colors. These prove the exact conditional values without a computer.

## Transfer proof

Suppose G contains a leaf ell with neighbor w. Form G' by removing ell and its edge, adding the gadget K, and joining x to w. The degree of w is unchanged. For any feasible coloring of G', restrict the colors to the original vertices other than ell and put ell in w's class. This restores a valid majority C-coloring of G, as w's internal same-color neighbor count can only increase. In the restriction to K, if the bridge was crossing, condition A holds, so at most one extra color occurs outside G's vertex classes. If the bridge was same-colored, condition B holds, with at most two colors on K, at least one shared with w, again at most one extra color. Thus M(G')<=M(G)+1.

Conversely, from any optimum of G, remove ell and give K a two-color conditional B coloring with x's color identified with w's, the other color fresh. Every original neighbor condition is preserved. Therefore M(G')=M(G)+1.

If an original edge other than w-ell is deleted, the same proof applies to G-e, in which ell remains pendant, so M(G'-e)=M(G-e)+1. If the new bridge w-x is deleted, K is a component, and its root now has ordinary degree two and threshold one. Thus M(K)=B=2. In G-w ell, the isolated original leaf contributed exactly one color. It follows that M(G'-wx)=M(G-w ell)+1. Hence all original edges retain their exact deletion deltas.

Finally if an internal gadget edge f is deleted, extend an optimum of G with the conditional B_f=3 coloring of K, sharing x's color with w. This gives M(G)+2=M(G')+1 colors, which is optimal by the general upper bound for deletion. Every new edge is strictly increasing.

Repeat independently at each original leaf, which is possible when G is connected of order greater than two (original leaves are nonadjacent). The replacement introduces no leaves and has maximum degree three including the bridge, so the resulting graph has minimum degree at least two and maximum degree at most max(3,Delta(G)). A planar graph remains planar: draw the gadget in a small exterior region incident to the deleted leaf edge. The transfer preserves simplicity and connectedness.

## Planar min-degree-two, max-degree-four example

Use the planar 27-vertex, 33-edge construction with triangle H, nine hubs, six ports and nine pendant leaves from [the degree-four theorem](mixed-critical-degree4-agent9.md). It has M=5, exactly three decreasing edges (the triangle), and every other edge increasing. Replace its nine leaves by nine copies of K. Each replacement adds ten vertices, fourteen edges (the pendant edge becomes the new bridge), and one to M. The resulting order, size and number are 117, 159 and 14. Its three triangle deletions give 13, all 156 other deletions give 15. It is connected, simple and planar with minimum degree two and maximum degree four. (The bridges are increasing, not decreasing.) We make no minimum-order claim.

This proves that mixed-sign criticality does not require pendant vertices. It also provides a reusable graph operation transferring any edge-criticality result to the leafless setting. No separate original-conjecture count is claimed.
