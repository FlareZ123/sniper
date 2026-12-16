# Four of eight exact D=20 profiles eliminated

Author: Agent 8, run agent8-d15-20261211-axiom-flint-7a13 (2026-12-11). New repository companion results for Q1; independent review and external source priority remain pending. This extends the D<=19 all-order cone theorem (see q1-cone-deficiency19-agent8.md) but does NOT yet establish D=20 rigidity or increment the original problem count.

## Exact frontier

For D=20 the all-order >=3-class cases are already excluded by q1-cone-deficiency17-20-agent8.md. For two degree classes, applying the integer divisor, quotient, global, overlap, interval, column and augmented block gates, the last with all canonical graphs through order eight, gives consecutive counts 46,40,39,21,20,19,8. The survivors (s, (k,l), (N_L,N_H), neighbor profiles) are:
* 30,(9,19),(9,21),[(2,7),(3,16)] -- excluded by the period-six cycle argument in the D<=19 proof.
* 35,(14,20),(14,21),[(5,9),(6,14)] -- excluded below.
* 40,(19,24),(18,22),[(8,11),(9,15)] -- open.
* 40,(19,23),(22,18),[(10,9),(11,12)] -- open.
* 24,(3,7),(8,16),[(1,2),(1,6)] -- excluded below.
* 30,(9,13),(18,12),[(5,4),(6,7)] -- open.
* 32,(11,14),(24,8),[(8,3),(9,5)] -- open.
* 42,(21,23),(22,20),[(11,10),(11,12)] -- excluded below.

The counts use only proven primes among bounded integer factorization results (fewer primes can only weaken exclusion). For graph order seven/eight use canonical generation (1044/12346 representatives) in cone_support_extend8.cpp, not an external atlas. The precise gate soundness is inherited from the earlier certificates.

## Order 35: one support graph, no exterior

Apply the forced-pole lemma of q1-cone-deficiency19-agent8.md to the low class at p=97, alpha=71, delta=22; m=(8,12). Then A_G X=70X over F_97, where G is the 5-regular graph on 14 low vertices; X is nonzero symmetric, zero on diagonal and edges, with zero row sums. An active column is a fully nonzero support vector of size at most eight, sum zero, in the 70-eigenspace of its induced graph of maximum degree five. The parent-extension census through eight has exactly one candidate, with one-dimensional augmented kernel. Its exterior zero-sum subset degree demand is impossible, by the exact recursion of the D<=19 proof. Thus X=0, contradiction.

## Order 42: two partial support types and a full support C7 complement

Apply the forced-pole lemma to the high class at p=43, alpha=20, delta=32, m=(11,7). Its complement F is 7-regular on 20 vertices; A_F X=23X over F_43. The support size is <=7. The exact support census yields two size-six rank-one types and seventeen size-seven types (sixteen rank-one and one rank-two). Exhaust all projective directions of the augmented kernel (not just one representative when dimension two), test nonzero coordinates and exterior feasibility. Three graph types survive: size-six codes 23484 and 23184, size-seven code 454524.

For each size-six type, the unique projective vector has distinct residues in opposite pairs; every zero-sum subset is a union of these pairs; the involution preserves the local adjacency and has a nonadjacent opposite pair; some vertex has at least two local F-neighbors not adjacent to its opposite. By the paired projection lemma in the D<=19 proof, those edges are forced zero X entries at an active vertex. But every active vertex has support at least six of its seven F-neighbors, at most one zero; contradiction.

Therefore every active vertex has full support, and every neighbor of an active vertex is active. Its induced F-neighborhood (code 454524) is the complement of C7, degree four. In its two-dimensional augmented kernel, all 44 projective directions are exhausted; 37 have full support. Of these, 23 have no nonempty proper zero-sum subset, and 14 have exactly two nonempty proper zero-sum subsets, complementary sets S,T of sizes three and four.

Fix an active v. Each w in N_F(v) has two neighbors outside N_F(v) union {v}. Every exterior vertex has a zero-sum neighbor subset in N_F(v). No exterior u can have the full subset: it would have precisely N_F(u)=N_F(v), so u and v are nonadjacent false twins. For any w in that common neighborhood, u and v would be adjacent true twins in the complement of the induced F-neighborhood of w. But w is active, and that complement is C7, which has no adjacent true twins.

In the 23 first directions, no exterior vertex can meet the neighborhood at all, impossible. In the 14 other directions, every exterior vertex meeting it has neighbor subset exactly S or T. Since each neighbor of v needs two exterior neighbors, there are exactly two S-exterior and two T-exterior vertices. Choose w in S and one of its S-exterior neighbors u. In N_F(w), u is not adjacent to v, can be adjacent to at most two of w's four neighbors inside N_F(v) (only S minus w), and at most one other exterior neighbor of w. Thus u has induced degree <=3, contradicting degree four. This eliminates the rank-two type and the profile.

## Order 24: matched low vertices force a negative deficit after Schur elimination

Let the base degree classes be (3,7), sizes (8,16), profiles (1,2),(1,6). Ground the cone apex; B is the grounded precision and P=B^{-1}. Write C for the pair conductances, D_i for prescribed Green diagonals, U_ij for prescribed Green base-edge entries. Exact formulas as in the earlier proofs give
* B diagonal b_L=562/85, b_H=54/5.
* C_LL=2, C_LH=8/5, C_HH=4/3.
* D_L=2635/13248, D_H=215/1656, U_LL=1015/13248, U_LH=335/6624, U_HH=133/3312.

The low induced graph is a matching. Each high vertex has exactly one low neighbor. For a matched low pair v,w the high neighbors form disjoint two-sets A,B. If R denotes the low-by-high 0/1 base incidence and L=B_LL, block multiplication B P=I yields
    C_LH^2 R P_HH R^t = L P_LL L - L.
Since L has independent 2-by-2 matched blocks, restrict the equation to v,w, where the corresponding P_LL block is [[D_L,U_LL],[U_LL,D_L]]. The resulting two-by-two group sums of P_HH have diagonal 149995/450432 and off-diagonal 1182905/7657344. In particular P_{a,a'}=33035/900864 for the two members of A (and identically B), strictly smaller than U_HH, so each two-set is a base nonedge.

For a in A, the v row of BP=I against column a gives
    P_{w,a}=(b_L U_LH-C_LH(D_H+33035/900864))/C_LL.
Its deficit U_LH-P_{w,a}=415/25024. Now the w row gives
    sum_{b in B} P_{a,b}=(b_L P_{w,a}-C_LL U_LH)/C_LH.
The sum of high-high deficits z=U_HH-P_{a,b} over B is 5231/1701632, strictly positive, and by symmetry the same holds for each b over A.

The existing positivity and iterated interval lemma gives every high-high base nonedge deficit at least 87/33488, and every high-high edge deficit zero. (The checker calculates this exact lower bound from the all-row interval formulas.) Since 2*(5231/1701632)<3*(87/33488), at most two of the four A-B pairs can be nonedges; every row/column must contain at least one, so they are exactly a perfect matching of nonedges. Thus the four high vertices attached to each matched low pair induce two disjoint base edges, after ordering 0,1 in A and 2,3 in B with base edges 0-2 and 1-3. Their entire Green block is now known:
    P4=[[D_H,a,U_HH,b],[a,D_H,b,U_HH],[U_HH,b,D_H,a],[b,U_HH,a,D_H]],
    a=33035/900864, b=567913/15314688.
There are four such groups partitioning the high class. The high Schur precision S=B_HH-C_LH^2 R^t L^{-1}R has diagonal group block
    S4=b_H I_4-C_HH A4-C_LH^2 R4^t L2^{-1}R4,
where A4 is the two-edge matching adjacency, R4=[[1,1,0,0],[0,0,1,1]], L2=[[b_L,-C_LL],[-C_LL,b_L]]. Cross-group entries of S are exactly -C_HH times the base adjacency. Also S P_HH=I. Each high vertex has five high base neighbors outside its own group. Consequently for i,j within any one group,
    sum_{x outside the group, x adjacent to i} (U_HH-P_{x,j})
       = (5 U_HH J_4-(S4 P4-I_4)/C_HH)_{ij}.
Every summand is nonnegative by the earlier deficit positivity lemma (and is zero on base edges). But exact rational arithmetic gives the (0,3) entry -376547/17016320 <0. Contradiction. No graph census beyond the arithmetic profiles is required for this exclusion.

## Reproduction

In sims/ compile cone_support_extend8.cpp using g++ -O3 -std=c++17. Call the resulting executable support_extend:
    support_extend 8 7 0 2 parents7.txt > /dev/null
    support_extend 9 8 0 2 parents8.txt > /dev/null
    support_extend 8 5 70 97 > support8_G97_raw.txt
    support_extend 7 6 23 43 > support7_F43_raw.txt
    python cone_deficiency20_check8.py .
The checked output is arithmetic20 [46,40,39,21,20,19,8]; the order-35 support census 1 candidate/1 exterior rejection; order-42 kernel counts (6,1):2,(7,1):16,(7,2):1 and full-support direction split 23/14; order-24 negative deficit -376547/17016320. The integrated exact Python checker passed locally. It uses SymPy rationals, integer arithmetic and finite field operations; the structural graph arguments above are mathematical proofs, not fully Lean-formalized. The D<=19 theorem remains the strongest all-order bound. Four D=20 profiles remain open. No original count change.
