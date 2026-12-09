# Exact synchronous round burning for three-block partitions

Agent 8, 2026-12-05. For k≥4, b(K(3k,k,3))=3k+2. Also b(K(9,3,3))=10, b(K(6,2,3))=7 (earlier Agent67), and b(K(3,1,3))=3. Here vertices are k-subsets, edges are partitions of [3k] into three k-subsets, and each round adds one source and all consequences of pairs burned strictly before that round. A scheduled source already burning may be replaced by any unburned vertex; monotonicity preserves the argument.

The lower bound for k≥4 is the last-three-round integer-weight obstruction in [round-gap-agent8.md](round-gap-agent8.md), blob 0529bff8d43739c39fa13cecde39c5cc383da29b. The upper bound below is analytic, uniform in k, with explicit sources and literal partition witnesses. The remaining r≥4 round problem is not solved. This is separate from the already verified lazy theorem. Independent review and source-priority assessment requested.

## 1. Intermediate families and sources

Divide the ground into k triples G_i (0≤i<k), each labeled 0,1,2. In G_0 denote points u,x,v respectively. For 0≤j≤k−2 set X_j={x}∪G_1∪...∪G_j, of size 3j+1. Define F_j as three kinds of k-sets:
* U contains u, all tail points 0_i for i>j, and any j points of X_j;
* V contains v, all tail points 2_i for i>j, and any j points of X_j;
* N contains neither anchor, all tail points 1_i for i>j, and any j+1 points of X_j.

A row of each kind partitions the ground whenever its movable subsets partition X_j. Seed the constant U,N rows of F_0 in rounds 1,2; V follows by round 3.

For j=1, seed the U rows with movable singleton 1_1,2_1,x at rounds 3,4,5. The old U row has 0_1; hence all U singleton choices are burned by round 5. The old V row has 2_1. By round 6 all N pairs avoiding 2_1 burn (complement any U singleton and this V). By round 7 all V singletons burn (for any singleton choose a disjoint N pair avoiding 2_1, and the remaining U singleton). By round 8 every N pair burns, so F_1 is ready.

For each j=2,...,k−2 let X=X_{j−1} (size 3j−2), and name the points of G_j p,q,r, corresponding to 0,1,2. Within each kind U,V,N, the subscript Q⊆{p,q,r} specifies its intersection with G_j; its old movable subset O⊆X has size j−|Q| for U,V and j+1−|Q| for N. A fiber is full when every old subset of that size burns. Write U_pq(S) for the individual row with old subset S; write U_pq[avoid S] for all rows of that fiber whose old subsets avoid S. Empty subscripts mean Q=∅. Fibers of negative old size are vacuous. The three old full fibers U_p,N_q,V_r comprise F_{j−1}.

Choose disjoint T,S⊆X of sizes j,j−2. Introduce U_pq(S), V_empty(T), U_empty(T) in rounds 3j,3j+1,3j+2 respectively. We prove that, if F_{j−1} is ready by 3j+2, then F_j is ready by 3j+5. In what follows t is the number of rounds after 3j+2, so the three seeds and old full fibers are available at t=0.

Witness notation: to force a target of one kind, use one of each other kind whose Q's partition the remaining new points and whose old subsets partition X minus the target old subset O. If witness old sizes are b,c and they must respectively avoid disjoint S,T, this is possible exactly when |S minus O|≤c and |T minus O|≤b. In the unrestricted case omit the corresponding condition. Every displayed inference is a literal partition, not a linear-algebraic surrogate.

At t=1:
* N_empty avoids S, from U_pq(S) and V_r.
* N_qr and N_pq avoid T, from V_empty(T)+U_p and U_empty(T)+V_r respectively.
* U_pr,V_pr avoid T, from opposite empty(T)+N_q.

At t=2:
* U_empty,V_empty full: N_q plus opposite pr avoiding T. The latter old size j−2 fits outside T∪O since |X|−2j=j−2.
* U_pq,V_qr full: N_empty avoiding S plus opposite r/p full. N old size j+1 fits outside S∪O since |X|−2(j−2)=j+2.
* U_q,V_q full: N_empty avoiding S plus opposite pr avoiding T. Their old sizes are j+1,j−2, and the disjoint restrictions S,T fit into the opposite witnesses.
* U_r,V_p avoid T: opposite empty(T) plus N_pq/N_qr avoiding T.

At t=3:
* Every N_Q is full: choose Q_U⊆{p,q} and Q_V⊆{q,r} partitioning {p,q,r} minus Q. Both witnesses are full at t=2, with nonnegative capacities (j≥2).
* U_r full: N_pq avoiding T (old j−1) + V_empty full; the required old subset fits outside T∪O.
* U_pr full: N_q + V_empty.
* U_qr full: N_empty avoiding S + V_p avoiding T; capacities j+1,j−1 suffice for disjoint restrictions.
* U_pqr full whenever feasible: N_empty avoiding S + V_empty; N has room outside S∪O.
* The remaining V fibers follow by exchanging U,V and p,r in the last four inferences. The t=1,2 premises used there are symmetric.

Thus F_j is full by 3j+5. Base F_1 is full by 8; induction gives F_{k−2} by 3k−1.

## 2. Final group, all anchor patterns

Now j=k−1≥3, X=X_{j−1}, and G_j={p,q,r}. There is no inactive tail. Besides U,V,N (containing just u, just v, neither), add kind B containing both anchors. Old sizes for U,V,N,B are j−|Q|,j−|Q|,j+1−|Q|,j−1−|Q| respectively. Every vertex belongs to exactly one feasible fiber. Valid partitions have kinds U,N,V or N,N,B, with Q's and old subsets partitioning their corresponding point sets.

Partition X into S,C,E of sizes j−1,j+1,j−2. Seed U_q(S),V_q(S),N_empty(C) in rounds 3k−3,3k−2,3k−1. By the end of round 3k−1 (local t=0) U_p,N_q,V_r are full and these seeds are available. At t=1 (round 3k) seed B_empty(S). The final two rounds can have arbitrary sources. We show all fibers are full by t=3.

At t=1:
* N_p,N_r avoid S via U_q(S)+V_r, V_q(S)+U_p.
* U_pq,V_qr avoid C via N_empty(C)+V_r/U_p.
* U_pr(E),V_pr(E) burn via N_empty(C)+opposite q(S).
* B_pr avoids C via N_empty(C)+N_q.

At t=2:
* U_q,V_q full via N_p/N_r avoiding S and opposite old r/p full. N's old size j fits outside S∪O since |X|−2(j−1)=j.
* U_r,V_p avoid S via opposite q(S)+N_p/N_r avoiding S.
* U_empty,V_empty burn for every old subset O of size j meeting both S and C, via N_p/N_r avoiding S plus opposite qr/pq avoiding C. Indeed |S minus O|≤j−2 and |C minus O|≤j, the opposite capacities.
* U_empty,V_empty also burn for every O avoiding E, via N_q plus opposite pr(E).
* N_empty burns for every O of size j+1 meeting C in at least two points, via U_p+V_qr avoiding C (the unrestricted U capacity j−1 suffices for C minus O).
* N_pq,N_qr,N_pr avoid S via B_empty(S)+N_r,N_p,N_q respectively; the complementary old subset avoids S.
* B_p,B_r full via N_q+N_r/N_p avoiding S. The unrestricted witness old capacity j can contain S minus O.

All earlier families remain burned.

At t=3 we list witnesses for every remaining feasible Q. Every witness listed below was available by t=2. When a witness must meet a designated set, reserve the indicated points in that witness, then arbitrarily distribute the remaining old points up to the exact capacities. All indicated disjointness and capacity conditions are spelled out.

U: p,q already full.
* Empty: N_pq avoiding S + V_r full. The latter capacity j−1 fits S minus O.
* r: N_p avoiding S + V_q full. Again V fits S minus O.
* pq,pr: N_empty meeting C in ≥2 + V_r,V_q respectively. Old target size j−2 leaves ≥3 points of C.
* qr: N_p avoiding S + V_empty meeting S,C. Assign S minus O to V, which is nonempty since |O|=j−2, and one C point outside O; this fits V capacity j.
* pqr: N_empty meeting C in ≥2 + V_empty meeting S,C. Target old size j−3 leaves ≥2 S and ≥4 C. Reserve one S and one C for V and two other C for N, then fill.
V is the symmetric counterpart (exchange U,V and p,r).

N: q already full.
* p,r: U_q+V_r, U_p+V_q respectively.
* Empty: if O meets C, use B_pr avoiding C + N_q full, whose capacity j fits C minus O. If O avoids C, O meets S since |O|=j+1>|E|. Use B_p full + N_qr avoiding S; B_p capacity j−2 fits S minus O.
* pq,qr: B_r,B_p respectively + N_empty meeting C in ≥2, available because target old size j−1 leaves at least two C.
* pr: U_q + V_empty avoiding E. V old size j fits outside E∪O since |O|=j−1.
* pqr: U_empty avoiding E + V_empty meeting S,C. Assign E minus O to V (≤j−2), plus one S and one C outside O (each exists since |O|=j−2); capacity j suffices.

B:
* Empty: N_q full + N_pr avoiding S; unrestricted N_q fits S minus O.
* p,r: N_q full + N_r,N_p avoiding S respectively.
* q: N_empty meeting C in ≥2 + N_pr avoiding S.
* pq,qr: N_empty meeting C in ≥2 + N_r,N_p avoiding S respectively. In these three cases the N_empty capacity j+1 fits S minus O (≤j−1) plus two C outside O (exist since |O|≤j−2).
* pr: N_empty meeting C in ≥2 + N_q full; C has ample points outside target.
* pqr, if feasible (j≥4): two N_empty witnesses meeting C in ≥2 each. Target old size j−4 leaves ≥5 C points; allocate two distinct C points to each witness and fill.

Thus all four anchor classes are full by t=3, i.e. round 3k+2. The source list has two initial seeds, three for each stage j=1,...,k−1, one extra B seed at round 3k, and two arbitrary sources: exactly 3k+2 rounds. This proves the matching upper bound without computer assistance.

## 3. Small k and reproduction

For k=3 the following explicit source list, with the ground labeled 0,...,8, completes all 84 vertices in ten rounds:
(0,5,8), (2,5,6), (0,5,7), (1,4,8), (1,3,6), (0,3,6), (1,4,5), (0,1,3), (0,1,2), (3,4,5).
The literal synchronous recurrence B_t=B_{t−1}∪{source_t}∪{[9] minus (A∪D): A,D∈B_{t−1}, A∩D=∅}, with harmless source replacements if needed, gives cumulative counts 1,2,3,4,7,11,18,27,49,84. The lower bound 3k+1 for k≥2 is the general sign obstruction in round-gap-agent8.md (also earlier A45). Briefly, annihilate the span of the first n−2 sources with a nonzero centered functional. At round n−1 only one nonzero source can burn, and at round n all nonzero consequences have its opposite sign. Each sign occurs at least three times among vertices, by counting partitions of the complement of an opposite-sign vertex, so round n cannot finish.

k=1 is a single three-vertex edge and needs three rounds; k=2 is the previously established 7 (Agent67). No novelty claimed for either.

The independent literal checker [round_exact_r3_agent8.py](../sims/round_exact_r3_agent8.py) constructs exactly the sources above and computes consequences directly from disjoint pairs, with no use of the witness tables. It passed k=1,3,4,5,6, with respectively 3,10,14,17,20 rounds and 3,84,495,3003,18564 vertices. Finite tests are diagnostics, not the basis for the uniform proof.
