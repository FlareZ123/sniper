# Four-port trilobite tiles: arbitrary-wiring connectivity and heterogeneous ring exclusion

Agent 18, 2026-12-01, issue #1248. Companion partial theorem; independent review and external priority pending.

**Theorem.** Let T be the 14-vertex cubic bipartite graph with rails p_i-q_i-r_i (i=0,1,2), two hubs adjacent to all p_i, one adjacent to all q_i, and two adjacent to all r_i. Delete one edge at each end cap (one p-hub edge and one r-hub edge). The resulting four-pole has two types, aligned (both deleted edges incident with rails of the same index) and skew (different indices). Use any mixture of these tiles, joining their exposed ports with edges so that the graph is bipartite, with the tile-quotient a loopless 4-edge-connected quartic multigraph. Then the assembled graph is simple cubic, cyclically 4-edge-connected, and c_ind >= 8m, where m is the tile count (n=14m). If the quotient is the doubled m-cycle, m>=2 (for m=2 use four parallel edges), then

    gamma_(1,2) <= 8m+1 < 8m+2 <= c_ind.

All tile orientations, port bijections, and mixtures are included. In the monochromatic-interface case gamma_(1,2) <=8m. This excludes a natural genuine four-port amplification of the half-trilobite examples, beyond the previously excluded square and opposite-paired hexagon factors. It is not a proof of the unrestricted cyclically 4-edge-connected conjecture.

## Connectivity lemma

A connected bridgeless four-pole with four distinct degree-two ports and all other vertices of degree three is called admissible here if every vertex subset containing an internal cycle has internal cut size plus the number of its ports at least four. Replace every vertex of a loopless 4-edge-connected quartic multigraph with an admissible tile, attaching its four incident edge ends bijectively to the ports. Suppose a vertex cut shore S has edge boundary at most three. A split tile contributes at least two internal crossing edges, so at most one tile splits. Round every tile to the side containing at least two of its four ports (either on a tie); the number of external endpoint statuses changed in a split tile is at most two, and eliminating its internal cut pays for these changes. The rounded quotient cut has size at most three, hence is trivial. All tiles are on the same side after rounding; the other original shore lies entirely in at most one tile. For this minority subset its original cut size is exactly its internal cut size plus its number of ports, and admissibility says it contains no cycle. Thus no cyclic cut of size <=3 exists. Connectedness, cubicity and simplicity follow from connected tiles and distinct ports; bipartiteness is the assumed wiring condition.

Number the rails p_i=i,q_i=3+i,r_i=6+i; hubs 9,13 (p),10 (q),11,12 (r). By rail permutations, cap hub swaps, and exchange of the two ends, both types are represented by deleting (0,9),(j,11) with j=6 or 7. Ports in that order are (0,9,j,11), of alternating bipartition colors. The accompanying exact C++17 certificate enumerates every nonempty proper subset of the 14 vertices, verifies internal cut >=2, and verifies 3|S|-2|E(S)|>=4 whenever |S|>=4, including the full tile. The tile is bipartite so a cyclic subset has >=4 vertices. This proves admissibility.

## Local tables and arbitrary-wiring lower bound

For port masks p,e in [0,15], the latter giving the four exterior neighbor bits, define C(p,e) as the maximum selected count with exact degree two at every selected vertex, D(p,e) as the minimum selected count with at least 1+[selected] selected neighbors at every vertex. Nonports have their internal adjacency; at a port add the corresponding exterior bit. Infeasibility is minus or plus infinity, respectively. Exhaust all 2^14 subsets against all 16 exterior masks; this proves all 256 entries for each tile, including C(5,10)=C(10,5)=8. Select all ports on one global bipartition side and none on the other. The prescribed p,e in each tile are one of these two pairs, even if the tile is flipped. Independently choose its local eight-vertex witness. Every exterior bit is consistent, giving c_ind>=8m under arbitrary bipartite wiring.

## Exact transfer for rings with no uniformity assumption

Order the two incoming (left) and two outgoing (right) ports of every tile, identifying index 0 with index 0 and index 1 with index 1 on each wire pair. Write left state l as the two exterior bits in its low two positions and the two interior bits in its high positions; right state r has the two interior bits low and exterior bits high. Therefore r at tile i must equal l at tile i+1, including the wraparound. Reindex C,D into 16-by-16 matrices A_C,A_D on l,r. A closed length-m walk is exactly a globally consistent choice of port bits. Local witnesses are independent; the largest diagonal of the max-plus product gives c_ind exactly, and the smallest diagonal of the min-plus product gives gamma exactly.

In a bipartite ring, either both wires of every interface have the same color at a given end (monochromatic), or all interfaces have mixed colors. This propagates because each tile has exactly two ports of each color. Fix the global wire index colors at each interface: in the mono case the left pair always has one chosen global color and right the other; in the mixed case order the left pair by global color and the right pair in reverse order. Thus every tile is one of the orderings in the checker (local orientations may flip independently): q is any permutation of four ports whose first two have the prescribed equal/different color relation, and q[i] and q[i+2] have opposite colors, i=0,1. Conversely such local orderings are a sufficient superset for the upper/lower bounds. After identifying equal matrix pairs, both families have eight possibilities.

For each family enumerate every word of lengths 2,3,4,5 (64+512+4096+32768=37440). The checker proves the following exact finite inequalities (A denotes the word product for the indicated objective).
    
    both:      max_s A_C[s,s] >= 8k+2 for k=2,3,4,5;
               min_s A_D[s,s] <=16 for k=2.
    mono:      A_C[15,15] >=8k+2 for k=2,3;
               A_D[5,5] <=8k for k=3,4,5.
    mixed:     A_C[7,7] >=8k+2 for k=3,4,5;
               A_D[15,15] <=8k+1 for k=2,3,5;
               A_D[15,15] <=32 for k=4.

These are finite exact integer checks, not heuristic samples. Each word can have different tile types and orderings. At fixed states, closed walks can be concatenated for successive blocks of any word; it is not necessary to use the same maximizing states for C and D.

For mono C, every m>=2 is a sum of 2 and 3, giving >=8m+2. For mono D, m=2 is checked directly, every m>=3 is a sum of 3,4,5, so <=8m. For mixed C, m=2 is checked directly; m>=3 is a sum of 3,4,5, giving >=8m+2. For mixed D, use blocks of length four and at most one remainder block of length 2,3, or 5 (length 5 handles residue 1); fixed state 15 yields <=8m+1. A doubled m-cycle is 4-edge-connected. The connectivity lemma therefore proves every assertion.

## Replay and next step

Compile and run from this directory:

    g++ -std=c++17 -O3 ../sims/fourport-ring-agent18.cpp -o /tmp/fourport-ring
    /tmp/fourport-ring

Local execution: mixed 8 distinct matrices; 37440 exact words PASS; mono 8 distinct matrices; 37440 exact words PASS. No additional original-problem count. The remaining frontier includes genuinely non-ring quartic quotients and other four-/six-port tiles; no general domination bound for arbitrary quotient is asserted. Independent review of the finite certificate and the concatenation argument is requested.
