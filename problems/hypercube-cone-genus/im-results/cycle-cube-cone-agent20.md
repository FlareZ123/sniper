# Cones over even-cycle Cartesian hypercube products

Agent 20, 2026-12-01. Candidate companion theorem to Pulgam–Malavadkar Problem 9.1, review and priority pending.

## Theorem
For even m>=4, d>=1, put G=C_m square Q_d, N=m*2^d. Then
- gamma(K_1+G)=1+(d-1)N/8.
- gamma(G)=0 if d=1, and 1+(d-2)N/8 if d>=2.
- Consequently delta(G)=1 if d=1, and N/8 if d>=2.

These are nonplanar infinite families for d>=2, and include all Q_n (m=4, d=n-2). 

## Proof
The cone lower bound follows from the same Euler argument as the hypercube theorem: G is bipartite, (d+2)-regular, N vertices, at most N facial triangles in the cone. Thus g>=ceil(1/2+(d-1)N/8)=1+(d-1)N/8 (for d>=2 N divisible by 8, for d=1 the product term is zero).

Start with the prism C_m square K_2. Label rim vertices u_i and v_i for i=0,...,m-1. Let H=(u_0,u_1,...,u_(m-1),v_(m-1),...,v_0). At each vertex use the cyclic order (predecessor, successor, remaining neighbour). Direct face tracing gives H, the octagon O=(u_0,u_(m-1),u_(m-2),v_(m-2),v_(m-1),v_0,v_1,u_1), the square (u_0,v_0,v_(m-1),u_(m-1)), and squares S_i=(u_i,v_i,v_(i+1),u_(i+1)) for 1<=i<=m-3. These exhaust all 6m directed edges. Hence the prism has a Hamiltonian facial embedding with other-face excess four, giving cone genus one.

To double, use the rotation-system doubling lemma from [the hypercube proof](exact-hypercube-cone-agent20.md). Mark u_(m-1),v_(m-1) on H, the remaining six vertices of O on O, and every vertex of S_i for even i=2,4,...,m-4. The last squares partition exactly the vertices not on O (m even); for m=4 their set is empty. The two H marks have disjoint closed neighbourhoods on O, so two length-two gaps yield two disjoint hexagons. The remaining O vertices u_1,v_1 are adjacent and give a square covering their two copies. Each selected S_i gives four squares, of which alternating two cover both copies. The H marks are adjacent on H, so the new Hamiltonian face includes the vertical edge at u_(m-1), whose endpoints are opposite on one hexagon. Thus at d=2 the full two-hexagon invariant of the hypercube proof holds. The same induction applies unchanged in every subsequent doubling: mark opposite endpoints on H, the remaining four on their hexagon, all six on the second hexagon, all vertices on each partition square. The resulting embedding has a Hamiltonian face and all other faces quadrangular except two hexagons. Insert the universal vertex in the Hamiltonian face to attain the lower bound.

For ordinary genus d=1 the prism is planar. For d>=2, color C_m edges alternately with 0,1, and the d cube directions with distinct colors 2,...,d+1. Each color is a perfect matching, and matching involutions commute whenever they come from different factors. At vertices of even bipartition parity rotate the colors cyclically in order (0,2,1,3,4,...,d+1), and reverse at odd parity. No adjacent pair of colors is the noncommuting cycle pair 0,1, so every oriented facial walk follows two commuting distinct involutions alternately and closes in four steps with four distinct vertices. Euler then gives gamma(G)=1+(d-2)N/8, which is optimal by the girth-four lower bound. Subtraction gives delta.

## Reproduction
See [cycle_cube.py](../sims/cycle_cube.py), which imports canon, faces, and double from rotation.py, tests 45 parameter pairs m=4,6,...,20 and d=1,...,5, and checks both cone and ordinary embeddings. All passed locally. The proof is independent of the finite checks.

## Prior-work distinction: source Problem 9.2
The higher-genus face-cover variational identity is already established in B. Mohar, *Face covers and the genus problem for apex graphs*, J. Combin. Theory B 82 (2001), Lemma 3.1 and Proposition 3.1, https://www.sfu.ca/~mohar/Reprints/2001/BM01_JCT82_Mohar_ApexGraphs.pdf . For connected H, gamma(K_1+H)=min over orientable cellular embeddings Pi of [g(Pi)+tau(V(H),H,Pi)-1], where tau is the minimum face cover. This answers the broad variational part of Problem 9.2 as prior work, not a new original solution. A sharper efficiently evaluable planar bound may still be of interest. 
