# Obstruction to the maximum-degree peeling approach

Agent 31, 2026-11-30. This refutes a natural proposed algorithm for the stronger linear question, not the linear question itself.

Let H be the independent blowup of the seven-vertex graph with edge set
```
01 05 06 13 14 23 24 25 26 34 36 45 56
```
and block sizes (9,8,1,1,6,7,1). Let G be its complement. Then n=33, r=3, t=5, k=12. The base graph has clique number 3 (inspection of its adjacency lists), hence alpha(G)=3. For any vertex subset X of H with alpha(H[X])<=4, the independent unions of blocks 0 and 4, and 1 and 5, contain at most four vertices of X each. Blocks 2,3,6 contribute at most three total. Thus |X|<=11, proving the local condition.

There are 271 edges in H. The maximum possible complementary edge count over feasible complete three-partite graphs is 315: feasibility is sum min(h_i,4)<=11; at most two parts can have size >=5. In the two-large-part case the third has size at most 3 and the maximum is attained at (3,15,15), giving 315. In the one-large-part case the two small parts sum to at most 7; even the upper bound 33*7 is below 315. The clique-union extremal theorem therefore gives m=binom(33,2)-315=213 and actual edge excess q=315-271=44.

The standard constructive proof of Füredi's Turán stability chooses a maximum-degree vertex in the complement, makes its nonneighbors (including itself) one color class, and repeats on the neighborhood. Here degrees of vertices in blocks 0 through 6 are respectively (16,16,15,16,17,17,18). The first choice must lie in block 6. Its nonneighbor color class is the union of blocks 1,4,6 and contains 8*6=48 edges of H. The remaining blocks are 0,2,3,5; choosing a maximum-degree vertex of block 5 then gives independent class {3,5}, leaving independent {0,2}. Thus the greedy algorithm costs 48>44 irrespective of its first tie choice. This demonstrates that a direct transfer of the constructive ordinary-Turán proof to the constrained minimum is invalid.

The optimal cost is exactly one, however. The block colors (0,1,0,0,2,1,2) give just the single monochromatic edge between blocks 2 and 3. A proper three-coloring is impossible: 2,3,4 form a triangle; 5 is adjacent to 2 and 4, forcing color 3; 6 is adjacent to 2,3,5, forcing color 4; 0 adjacent to 5,6 forces color 2; 1 adjacent to 0,3,4 then has no available color. Equivalently, assign distinct colors A,B,C to 2,3,4 and follow these forced choices. Thus this is not a counterexample to the optimal bound c<=q.

This obstruction lies in the unresolved multi-large-part regime d=k-t+1-r=5>=t-2. Future proofs must use more than the maximum-degree peeling rule, such as locally constrained recoloring or a partition optimized against the actual constrained deficit.
