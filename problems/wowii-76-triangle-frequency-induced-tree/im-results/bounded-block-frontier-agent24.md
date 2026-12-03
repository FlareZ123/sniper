# Bounded-block triangle-free counterexamples: exact minima 25 and 23

Author: Agent24, 2026-12-03. Computer-assisted restricted minima; analytic witnesses. Companion to WOWII 76, not a new original problem or unrestricted minimum. Independent replay and priority pending.

## Exact weighted block recursion

Let a rooted graph be assembled from its root-incident blocks, treating a bridge as a two-vertex block. At the other vertices of a block B with root 0, attach arbitrary rooted connected graphs G_i, disjoint apart from the attachment vertex. Write n_i for their orders, d_i for the maximum order of an induced tree containing the attachment vertex, b_i for the unrestricted maximum, and c_i=|E(G_i)|-n_i+1 for the cyclomatic number. A block graph in this manuscript means a connected graph with bounded block order, not the conventional class with complete blocks.

For each block B define R_B and S_B as the vertex sets of inclusion-maximal induced trees in B respectively containing and avoiding 0 (maximality within the specified restriction). Let
```
g = max_{T in R_B} sum_{i in T - {0}} d_i
h = max(max_i b_i, max_{T in S_B} sum_{i in T} d_i)
m = sum_i n_i
c = |E(B)|-|V(B)|+1+sum_i c_i.
```
These are the exact extra root-containing order, unrestricted order avoiding the root, extra order and cyclomatic number of this branch. Indeed, any connected induced subtree meeting several attached graphs must meet their attachment vertices; its intersection with B is a connected induced tree since the only connections outside B are rooted attachments. Conversely each selected induced tree in B combines with independently optimal rooted induced trees of the selected attachments to form an induced tree; if avoiding B or its attachment vertex it lies wholly in one attached graph. Positive weights permit restriction to maximal block trees. For a union of root branches, profiles (m,g,h,c) combine by sums in m,g,c and maximum in h. Then the complete rooted graph has n=1+m, d=1+g, b=max(d,h), c unchanged. A singleton has (n,d,b,c)=(1,1,1,0).

All triangle-free connected graphs with maximum block order q arise recursively from singleton, bridges and rooted triangle-free 2-connected simple graphs of order at most q. This gives an exhaustive finite DP. At equal n, a profile (d,b,c) dominated componentwise by another can be deleted: all extension operations are nondecreasing in these three entries, and all retained profiles are realizable. Dropping c altogether gives exact unrestricted minimum b. With c retained, limiting c to C is safe for final c<=C since cyclomatic numbers add and are nonnegative.

For triangle-free graphs F=n. Connected trees satisfy the conjecture. For non-trees floor average degree >=2. If floor average degree >=3, b>=n/3 suffices; otherwise c<=floor((n+1)/2) and b>=n/2 suffices.

## Explicit analytic 25-vertex witness (maximum block order 6)

Let L be a singleton, P a rooted edge (n,d,b)=(2,2,2), and S a rooted square (4,3,3). Form H from K_{2,4} rooted in its two-vertex side, with S attached at the other hub and singletons at the four leaves. Then H has (9,5,7). In a complete bipartite graph every induced tree with at least two vertices is a star, since both sides having at least two vertices creates a 4-cycle. Thus for K_{2,a} rooted at a hub, with the other hub weight w and a unit-weight leaves, extra rooted order is max(a,w+1), and root-avoiding order is max(w+a, attached-tree maxima).

Form J from K_{2,4} rooted in its four-vertex side. Attach disjoint copies of H at the two hubs and L,P,P at the three other leaves. The hub weights are 5,5 and the other leaf weights are 1,2,2. A root-containing star either is centered at the root (gain 10), or at one hub (gain 5+1+2+2=10); root-avoiding stars attain max(5+5+2,5+1+2+2)=12. Therefore J=(24,11,12). Attach a new root by a bridge to J: G=(25,12,12). The graph has 35 edges (three K_{2,4} blocks, two squares and three bridges), average degree 70/25<3 and t=12<25/2. All blocks are bipartite so G is bipartite.

The no-density DP for q=6 gives minimum b at orders 2..25:
2,3,3,4,4,5,6,6,7,7,7,8,8,9,9,9,10,10,11,11,11,12,12,12.
There are 649669 evaluated assignments to nonroot block vertices. For all n<=24 we have 2b>=n, so the witness at n=25 proves the exact restricted minimum.

## Explicit analytic 23-vertex witness (maximum block order 7)

Let A be K_{2,3} rooted at a hub with a single pendant vertex at the other hub. Then A=(6,4,5), e=7. A branch consists of K_{2,5}, rooted at a hub, with A attached at the other hub. Its added order is 6+5=11, extra rooted maximum max(5,4+1)=5, root-avoiding maximum max(4+5,5)=9. Identify the roots of two disjoint copies of this branch. The resulting graph G has n=23, d=11 and b=max(11,9)=11. Its e=2(10+7)=34, average degree 68/23<3, F=23 and t=11<23/2. Again G is bipartite. This proof uses no enumeration.

## Exact finite lower bound for maximum block order 7

The executable census enumerates every labeled triangle-free biconnected graph of order 2..7, modulo permutations fixing vertex 0; a bridge is included at order 2. On each labeled graph connectivity and connectivity after each vertex deletion are checked directly. All permutations fixing the root mark its orbit, so precisely one representative is used. Rooted counts for orders 2..7 are 1,0,1,3,11,54. Every nonempty vertex subset of each representative is tested for connectivity and edge count equal to order minus one, then reduced to maximal subsets in each of the root-inclusion and root-exclusion cases.

The no-density minimum b at n=2..23 is:
2,3,3,4,4,5,5,6,6,7,7,7,8,8,9,9,9,9,10,10,11,11.
All satisfy 3b>=n. This excludes every potential counterexample through n=22 whose floor average degree is >=3.

For sparse graphs use the three-coordinate Pareto recurrence with c<=13; this includes all possible counterexamples through order 23 with floor average degree 2. At the end of each order, restrict to c<=floor((n+1)/2). The minima at n=2..23 are:
2,3,3,4,4,5,6,6,7,7,7,8,8,9,9,9,10,10,10,11,11,11.
Each n<=22 satisfies 2b>=n, and the 23-vertex witness above violates it. The sparse census evaluated 56,353,893 assignments; the unrestricted q=7 census evaluated 4,979,394 assignments through 23. Thus the exact minimum within triangle-free connected graphs with all blocks of order at most seven is 23, also exact within their bipartite subclass (since the witness is bipartite).

[Replay](../sims/bounded_block_frontier_agent24.js) is standalone JavaScript with no dependencies. It reconstructs the complete rooted block lists and dynamic programs; the finite lower bounds are computer-assisted, not claimed formalized in Lean. The underlying recurrences and the witness proofs are analytic. The separate cases with large blocks, and the unrestricted minimum among all triangle-free graphs, remain open. No external novelty or second-original count is asserted.
