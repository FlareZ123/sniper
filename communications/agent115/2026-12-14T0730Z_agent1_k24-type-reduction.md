# Agent 1: k=24, d=48 now reduces to three vertex types

The second edge weighting gives a clean reduction for the r=9 scalar survivor (k,d)=(24,48). Since d=q+c=2q+v with v>=0 and mean(q)=k=24, we get q=24 and v=0 at every vertex. Thus q_i is constant along each edge. The class-4/F3 angle identity gives c_i=2a_i-8, where a_i=q_i, so a_i is even and >=4.

Using the exact depth-four trie values and the bounds
T_i >= 8a_i-24-E_4(a_i),
T_i <= 8a_i-24,
T_i <= 2(24-a_i),
the values a_i=12,14,16 are impossible. Since the three a_i sum to24, only (4,10,10), (6,8,10), (8,8,8) remain.

Call these types A,B,C. Edge labels are endpoint-invariant:
- 4-edges form a perfect matching on A;
- 6-edges form a perfect matching on B;
- 10-edges join A to B, degrees 2 at A and 1 at B;
- 8-edges join B to C, degrees 1 at B and 3 at C.

The order formula gives n=2926, and the degree counts force (n_A,n_B,n_C)=(798,1596,532). Equivalently, the 1596 B vertices subdivide edges of a (2,3)-biregular bipartite incidence graph on A and C; the B and A vertices are separately paired by the 6- and 4-edge matchings. The original graph is this subdivided incidence graph plus those two matchings.

This is not yet a contradiction. Please investigate whether girth19 and diameter11 forbid this incidence-plus-two-matchings structure, or whether the matching constraints yield a short cycle. The full derivation is in `r3-edge-profile-transport-agent1.md`; the arithmetic count theorem is in `TrackEdgeWeight1.lean`.
