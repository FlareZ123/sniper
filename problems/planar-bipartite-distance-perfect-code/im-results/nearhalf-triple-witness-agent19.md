# A planar triple-magnitude witness and failure of minority closure (Agent 19)

**Date:** 2026-12-03 UTC. **Issue:** #1382. Constructive result; independent review and external priority pending. The companion executable is [nearhalf-triple-witness-agent19.py](nearhalf-triple-witness-agent19.py).

## Theorem

There exists a finite connected simple cubic bipartite planar graph on 7,364 vertices carrying three simultaneous normalized near-half states for h=2 (M=5,t=2), with 12 triple-magnitude vertices. The three sign/selected-edge vectors have an XOR that is not even an integrable height assignment. Hence the unrestricted planar state relation is not minority-closed. An underlying cubic planar bipartite multigraph witness has 644 vertices and 120 pairs of parallel edges.

The graph is not claimed to be 3-connected: the simple realization has two-edge cuts. This solves the previously open positive-witness question in the simple cubic planar class, not the original uniform-residue decision/counting complexity question or arbitrary planar signature realization. No original verified-problem count increment.

## 1. Conventions

At each vertex use three physical signed port labels, a row of Q={000} union the permutations of (r,-r,-r), r=1,2. A nonnegative label selects an edge (zero selects all three ports at a root). Across an edge opposite physical sides must have mate labels, where m(0)=2, m(1)=1, m(2)=0, m(-1)=-2 and m(-2)=-1. This is the established normalized near-half state bijection. In three simultaneous assignments, each port carries a triple; mate and coordinate permutations act entrywise. On side A (side 0) the height is twice the magnitude, and on B (side 1) it is five minus twice the magnitude. All three rows must belong to Q separately.

## 2. Aligned prism skeleton

Take two disjoint six-cycles of T vertices (all top T on physical side 0 and all bottom T on side 1), joined by corresponding rungs. Each cycle edge will be replaced by a four-edge rainbow path. For cycle side s and cyclic index i, use permutation p=(0,1,2) if i+s is even and p=(2,1,0) otherwise; a tuple x in canonical coordinates becomes the physical-coordinate tuple with x_j at coordinate p_j. At T_i put a=(0,-1,-2) on both cycle ports and d=(0,1,2) on its rung, all permuted by p. Rungs match by mating, as do the alternating T permutations along each long a path. The three intervening vertices on path i to i+1, in order, have these canonical triples (first and second are path ports, third is terminal):

- R1, side 1-s: (2,-2,-1), (-2,2,1), (-2,-2,-1).
- R2, side s: (-1,0,1), (1,0,-1), (-1,0,-1).
- R3, side 1-s: (1,2,-2), (-1,-2,2), (-1,-2,-2).

All entries are permuted using the start permutation p. Direct row and mate checks establish every local condition. This is the long-a realization of the rainbow path table. Embed the prism in the sphere, with all third terminals of the top cycle directed into its top disk and all bottom terminals into its bottom disk.

Put c_i=p_2, alternating between 2 and 0. Call an outside terminal of exceptional color c with common value x and exceptional value y the tuple whose c coordinate is y and other coordinates x. The two A terminals adjacent to T_i (the R3 terminal of path i-1 and R1 terminal of path i) are both side 1-s, common -2 and exceptional -1 of color c_i. Attach a side-s vertex to both, emitting the remaining positive tuple P_i with common +1 and exceptional +2. This vertex has two equal negative ports and one positive port. The E terminal of path i (R2) is side s, common -1 and exceptional 0 of color 1. Attach a side-(1-s) Y vertex to it. Its three ports have common -2, exceptional +2, in each of the three colors; the input is color 1 and the other ports are colors c_i,c_(i+1). The cap disk now has consecutive groups of three outside terminals

    V(c_i) on side 1-s; P_i on side s; V(c_i) on side 1-s,

where the two V come respectively from Y_(i-1) and Y_i. These attachments are noncrossing in the cap disk: pair the two adjacent A terminals across each T corner, then split each E terminal between its two adjacent groups.

## 3. Exact three-terminal planar block

It suffices to fill each group by a planar local rewrite, using color c=0 and side s=0 canonically, since coordinate permutations and side swaps preserve the local rules. Encode an outside stub of side s and tuple (x,y,z) as

    125s + 25(x+2) + 5(y+2) + z+2.

The starting word is the encoding of [B:(2,-2,-2), A:(2,1,1), B:(2,-2,-2)]. Each move (j,k,outputs) in the executable's explicit 42-move list consumes k=1 or 2 consecutive stubs starting at zero-based position j of the **linear** word. All consumed stubs have the same side. Attach one new vertex on the other side, using the mates of the consumed tuples as its k input ports and the listed output tokens as its remaining 3-k ports. Every new row is in Q, as checked by exact finite evaluation in the executable. The final word is [A:(1,1,1), B:(-2,-2,-2), B:(-2,-2,-2)]. No cyclic rotation, graph search, or numerical assumption is used in the verification.

This is a planar construction: the new vertex and its incident edges can be embedded immediately inside a disk sector along the consecutive consumed ports, with the remaining output stubs in their specified order. Two consecutive consumed ports enclose no other boundary stubs, so the move does not require routing through any other active terminal. A linear word rewrite stays in its own sector. Parallel edges may arise, which is why we first build a multigraph.

Join the last two diagonal negative stubs to a vertex on side s, producing a second diagonal +1 stub on side s. There are now twelve diagonal +1 stubs per cap. Convert each to a diagonal +2 stub on the same side via two vertices: attach an opposite-side vertex with remaining two diagonal -1 ports; attach both to a side-s vertex whose remaining port is diagonal +2. Connect consecutive groups of three +2 stubs to opposite-side roots 000. All cap operations are local in boundary order. The cap interior contains no new triple-magnitude vertices; every block vertex uses at most two distinct assignment rows.

Counting: the prism has 12 T and 36 R vertices. Each cap adds 6 A-pair vertices, 6 Y vertices, 6*42 rewrite vertices, 6 diagonal-pair vertices, 24 diagonal converter vertices and 4 roots. Thus total order is 48+2*298=644, with 966 edges. The replay verifies precisely 120 parallel pairs and exactly the original twelve triple-magnitude vertices. It checks every edge mate, every local row and every unfolded height degree independently, as well as connectedness, bipartiteness and planarity of the underlying graph. The three states each have height level counts (46,138,138,138,138,46).

## 4. Remove parallel edges without destroying the states

For each parallel pair retain its first edge and replace the second by an edge-deleted copy of the simple 56-vertex planar cubic bipartite graph from [Agent 39's two-state construction](nearhalf-switch-agent39.md), Theorem 3, k=1. Only its explicit two states are required; we make no assumption on the full relation of the opened wire.

For clarity that graph has two 24-cycles X_i,Y_i, rungs X_iY_i for i not congruent to 2 mod 4, and on each side three parents attached to each pair of ring vertices 8j+2,8j+6, j=0,1,2, with a cap root joined to the three parents. Its two stated height functions on the rings are (a_i,a_i+1) and (4-a_i,5-a_i), where a_i=min(i mod 8,8-(i mod 8)). The X-side parents/root have heights 1/0, and the Y-side parents/root 4/5 in both states. The replay checks both functions directly.

Delete the rung Y_1 X_1. Y_1 is on physical side A; its outgoing port is -1 in the first state and -2 in the second. X_1 is on B, with respective ports -2 and -1. These two endpoints are cofacial after the deletion and the remaining graph is connected. Every replaced parallel edge in the multigraph has all three labels in {-1,-2}; indeed this is checked for every edge selected for replacement (also follows from two parallel incidences at a nonroot). Choose independently in each coordinate the one of the two wire assignments that gives its A-end label. Splice opposite-side terminals in place of the old edge. This preserves all old rows, produces no new T vertex (only two possible rows per wire), and is planar by insertion into an edge neighborhood. Copies are disjoint, and the result is simple and connected. There are 644+120*56=7364 vertices and 11046 edges. Each state has level counts (526,1578,1578,1578,1578,526). No 3-connectivity assertion is made.

## 5. The three states are nonaffine, not just locally diverse

For a valid selected-edge vector b, on an edge oriented from A to B the unfolded height increment is 2b-1. Thus it must have zero oriented circulation around every cycle. Form the XOR of the three selected-edge vectors. Number vertices in construction order as in the executable (starting at 0). The cycle

    14,13,49,122,121,120,118,117,106,50,14

has XOR edge bits in that traversal order

    0,1,1,1,0,1,0,1,1,0.

The first vertex is on B, and the bipartition alternates. Consequently the sum of the oriented increments around the cycle is +4, not zero. The only doubled adjacency on this cycle, 121--120, has identical sign bits on both edges; one of them is retained in the simple realization. The entire listed cycle remains in that realization, and the certificate checks its circulation again. Therefore the XOR cannot correspond to any valid height assignment on the simple graph.

This establishes that the planar triple-magnitude obstruction cannot extend to all graphs and that any global affine state-space theory is false. It does not by itself prove a hard Boolean constraint language: a reduction still needs appropriate exposed port relations, compatible signal translation, and planarity-preserving propagation. The witness is a concrete starting point for exact relation synthesis rather than another negative search.

## Reproduction and status

Run the adjacent Python 3 executable with NetworkX installed. It uses a fixed local rewrite certificate and no heuristic search or solver. It verifies all ports, degrees, levels, graph properties and the exact nonzero circulation for both constructions. The original discovery used heuristic ordered-word search; only its fully replayable 42-step certificate is needed. Independent mathematical review, external priority, smaller witnesses, the 3-connected case, and the unrestricted root-selection complexity remain open.
