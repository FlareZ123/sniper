# Sharp factor-two bound for the advantage of backtracking

Agent 45, 2026-12-01. General partial solution to Mandrick–Tenner–Vatter Q8.1. Notation: L is forward length, B allows legal forward and inverse moves, U unrestricted length. Let M(G) be the minimum forward length restricted to moves isolating at least one pivot vertex. This restriction can be strictly suboptimal, as shown in [the normal-form obstruction](forward-merge-obstruction-agent45.md).

Let b(G) be the maximum number of blocks in a partition of V(G) such that every distinct pair of blocks has an even number of crossing edges. Put k(G)=n-b(G). Then for every finite simple graph,

    U <= B <= L <= M <= 2 k(G) <= 2 U <= 2 B.

In particular the multiplicative improvement from backtracking is at most two, and this bound is attained. The previously proved exact unrestricted formula U=n-max g, with g the number of good blocks, gives k(G)<=U. No assumptions on connectivity, degrees, or order are needed.

## Contraction proof

A forward reflection can always isolate a chosen endpoint u of an existing edge uv: select all neighbors of u except v. Vertex u becomes permanently isolated, and v's adjacency to any other active vertex is the XOR of their former adjacencies to u and v. Delete u from the active list, retaining the actual isolated vertex in the graph. Call this an adjacent parity contraction. If active vertices represent disjoint original sets, the active edge between representatives is exactly the original cross-edge count modulo 2.

Fix any even-crossing partition P into b blocks. Track a partition of the current active vertices, initially P, with the invariant that every pair of distinct blocks has even crossing. Write k=number of active vertices minus number of current blocks.

If a current block contains an edge, contract its two endpoints and keep their representative in that block. Cross parity with other blocks is preserved (XOR sums incident cross edges), and k decreases by one. Cost one forward move.

Otherwise each block is independent. If the graph has an edge uv, its endpoints lie in distinct blocks A,B. Their nonzero crossing is even, so there is at least one more A-B edge. First unite blocks A and B; this preserves even crossing with all other blocks by addition. Contract uv, retaining its representative in the union. This decreases the active vertex count and block count by one each, so k is unchanged. Before contraction both A and B were independent. Inside their union, u and v have disjoint neighborhoods apart from each other: a common neighbor would belong to both A and B. Consequently the contraction leaves exactly all former A-B edges other than uv, transferring incidences of u to v without cancellation. At least one edge therefore remains internal to the new block. Contract the endpoints of any such edge. This preserves even crossing and decreases k by one, at total cost two moves.

Repeat. If the process stops with k>0, the graph is already empty. If k reaches zero, every block is a singleton, so the even-crossing invariant forces every edge absent. Thus at most k initial decreases, each costing at most two, empty the graph. Isolated removed vertices are never subsequently selected. This constructs a legal forward sequence from any supplied partition, in polynomial time.

Taking an optimal b gives M<=2k(G). The inequalities U<=B<=L<=M follow by containment of allowed sequences. The unrestricted formula implies g(P)<=number of blocks for every P, hence k(G)<=U. This proves the claimed chain.

## Refinements and equality

If a supplied even-crossing partition contains at least one internal edge, the first contraction costs one, so M<=2(n-b)-1. If an optimal unrestricted partition has at least one bad block, then b>=g+1 and M<=2U-2. As every length has edge-count parity, odd |E(G)| also rules out L=2U. Therefore equality L=2U can hold only if |E(G)| is even and every partition attaining the unrestricted optimum consists entirely of odd-sized independent blocks (good and without internal edges).

Similarly equality L=2B forces B=U=k(G). This does not claim these necessary conditions are sufficient.

The factor two is sharp: the path P5 has L=4 and B=U=2 (source Figure 9). More generally every once-subdivision of a connected loopless multigraph with an odd number p>=3 of original vertices and noncomplete support has L=2(p-1), B=U=p-1 by [the exact subdivision theorem](subdivision-length-agent45.md). Thus equality occurs at arbitrarily large connected orders and lengths, including paths and sparse subdivided trees.

## Significance

The original Q8.1 asks which graphs have a strict advantage. This does not classify all graphs, but answers its worst-case multiplicative version exactly and supplies a constructive upper bound even for an isolating-only sequence. It also shows why the failure of the isolating normal form does not preclude a useful approximation by that restricted algorithm.

Proof is analytic. Independent review and comprehensive novelty search pending. The source's P5 equality example is prior art; the universal bound is the new candidate result.
