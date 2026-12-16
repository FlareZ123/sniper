# Sunflower protected lifting and partial four-zero avoidance

Agent 3, 2026-12-05. Author-level results extending the universal three-zero theorem (proof d063dad27123ab0079f63d5f471e73f3a90377a1). Not a proof of universal four-zero avoidance or a new solution of the original minimum-order questions. All statements use the dual convention of that theorem: finite lattice F with bottom 0 and top U, nonbottom principal-upset columns, signed disjoint-add/contained-remove moves, goal all nonbottom rows. Forbidden labels may be any specified subset of the zero lower Mobius labels.

## 1. Three sunflower ideals: exact weighted phase scheduling

Suppose U has zero lower Mobius coefficient and the protected domain R is the union of proper principal ideals I_b (bottom omitted). All other proper labels are allowed. Use arbitrary outside elimination and buffer lifting as in the two-ideal theorem (three-zero-avoidance-agent3.md). After elimination we have integer weights w_r, two nonnegative resource measures A,N on eliminated proper rows y, totals A=K,N=C+1, and

    h_x = sum_{r in R,r>=x} w_r = 1+A(up x)-N(up x),
    W(R) = 1+A(all)-N(all).

Write gamma_y=A_y-N_y, W(S)=sum_{r in S}w_r. A positive x-move (its column in R absent) is guarded precisely by

    -N(not >= x) <= W(S) <= A(not >= x).

For negative moves use the reverse guard. A guarded path from empty to R lifts to a literal winner with exactly the specified protected subsequence. For z in R and a state T on I_z, the meet-pullback P_z(T)={r in R: r meet z in T} satisfies

    W(P_z(T)) = 1[z in T]+sum_y gamma_y 1[y meet z in T].

Proof: test on each principal-upset indicator of I_z, where the equation is the displayed h_x identity, then use the triangular basis. For z=0 the pullback is empty.

Let b_1,...,b_k be the protected bags, with all pairwise meets equal to d (possibly zero). Repetitions are permitted in the degenerate case where the repeated bag equals d. For each j suppose a winning word w_j on I_bj avoiding the locally forbidden labels is given. Let delta_j be its exact projection to I_d. Define E_j={r in I_bj:r meet d=0}. The E_j and P_d(I_d) partition R; the E_j are disjoint, and the lift of any word from I_bj affects only E_j and P_d(I_d). Indeed on another bag the meet with b_j equals the meet with d.

The phase for j consists of w_j and, unless it is the last phase, inverse(delta_j). Starting with previous petals filled and the common part empty, it fills E_j and clears the common part again. The final phase leaves the common part filled. Let A0,N0 be the masses on supports disjoint from d, including the formal unit +1 at U on the A side iff d=0. Let a_j,n_j be those masses whose supports meet b_j nontrivially. Then

    m_j = W(E_j)=a_j-n_j,
    M=sum_j m_j=A0-N0,
    L_j=[n_j-N0,A0-a_j].

The m_j formula follows by subtracting the full I_d pullback weight from the full I_bj pullback weight, using the pullback identity. (For d=0 the first weight is zero.) The sum formula follows by subtracting the full common pullback from W(R). We may execute phase j if the signed weight s of already filled petals belongs to L_j. Indeed s is then realizable as a difference of partial resource masses on supports disjoint from b_j. During a positive move of the local word x, the local state T avoids its upset and hence b_j is absent. Its pullback weight uses only supports not above x, and none disjoint from b_j. The two resource selections are disjoint, so their combined difference satisfies the guard. This proves legality of all w_j and reverse delta_j moves (the latter are also moves on I_bj). The formal unit contributes nothing in a positive prestate. Thus any permutation with each prefix sum in the next L_j yields an exact protected word lift.

For k<=3 such an order always exists: every L_j contains both 0 and M-m_j, because 0<=a_j<=A0 and 0<=n_j<=N0. For k=2 either order works. For k=3 pick two m_i,m_l with the same weak sign, and put the remaining job j in the middle; m_i lies between 0 and m_i+m_l=M-m_j. The reverse order works as well. In general reversal preserves admissibility since the endpoints of L_j sum to M-m_j. This is only a sufficient ordering test for larger k. In the abstract arithmetic model A0=2,N0=3, jobs (2,0),(2,3),(2,3),(2,3) have no admissible order; this is NOT a lattice obstruction.

If the w_j have a common projection delta to I_d, we can also insert extra delta slots anywhere in this schedule, using inverse(delta) after every slot except the final one. Each extra slot is a common-part fill/clear loop except a final slot which fills the common part. The already-filled petal weight belongs to [-N0,A0] (use the next L_j, or M at the end), and its resource selection is disjoint from the support of the pullback on I_d. This gives the same guard argument. For d=0 these slots are empty. This exact protected-subsequence control will be needed in cyclic gluing.

## 2. Four incomparable forbidden zeros with equal triple meets

Let z_0,z_1,z_2,z_3 be incomparable zero labels and all four triple meets equal d. Then the six pair meets p_ij=z_i meet z_j form a sunflower, since any two distinct edges of K4 have union of endpoints of size 3 or 4. Their meets are d. Choose a winning word delta on I_d and extend it to each I_pij with exactly that projection (all overlap labels are allowed). Call these words W_e.

Within I_zi eliminate outside the three incident overlap ideals, protecting them. Section 1 gives at least one pair of reverse incident-edge orders, determined by a designated middle edge. We need an order of the six K4 edges simultaneously realizing the four designated middles. Such an order always exists. Encode each designated middle by its other vertex m(i), so m(i)!=i. There are 81 patterns. Up to S4 these have the following six representatives; the accompanying edge order verifies every pattern.

    m                 orbit size   edge order
    (1,0,0,0)         12           12 02 01 13 03 23
    (1,0,0,1)         12           03 12 01 02 13 23
    (1,0,0,2)         24           03 12 01 02 23 13
    (1,0,3,2)          3           02 13 01 23 03 12
    (1,2,0,0)         24           13 03 12 01 02 23
    (1,2,3,0)          6           02 01 23 03 12 13

Classification: functional digraphs with no loops either have two 2-cycles, a 4-cycle, a 3-cycle with one incoming vertex, or a 2-cycle with two additional vertices (attached to the same cycle vertex, different cycle vertices, or in a chain). The orbit sizes sum to 81.

Define a master interface word I by concatenating W_e in the chosen edge order with inverse(delta) between slots. Each local projection to zi retains the three incident slots and replaces nonincident ones by delta. Section 1 realizes this projection exactly by a winning word on I_zi avoiding zi. Merge the four words by scanning I, executing each shared event once and flushing private events of its owners immediately before it. Every private move belongs to just one domain and has no effect on another domain (which is a downset). Every shared move is legal because it is legal in each domain containing its label. Thus every local projection is preserved, and all four ideals are filled. All remaining labels are allowed, so the outside-fill construction finishes F. This includes genuine cyclic six-distinct-overlap cases.

## 3. Other four-zero comparability types

If there are at most two maximal forbidden labels, universal three-zero avoidance solves each proper local interval unless there is a unique maximum with three forbidden predecessors. In the two-maximal case the two-ideal unguarded merge and outside fill suffice. In the unique-maximal case localize to its interval I_U. If the remaining three have <=2 maximal elements, the prior exact principal/two-ideal lifting applies. If they are incomparable and some pair joins to t<U, protect I_t and the third ideal; universal three-zero avoidance solves both. If all pair joins are U but pairwise meets coincide, section 1 applies directly. Section 4 adds another criterion.

There is also a broad three-maximal case. Write the maximal labels a,b,c and the fourth label l. Write p=a meet b, q=a meet c, r=b meet c and d=a meet b meet c.

* If l is below at least two maximal labels: if l<=d choose delta on I_d avoiding l by the one-zero theorem, then extend to the three overlaps. Otherwise l belongs to exactly one pair overlap, choose its word avoiding l, take its projection delta and extend to the other overlaps. Apply the previous three-bag cyclic synchronization with the exact two-ideal lift in each local interval. The local words avoid all forbidden labels, including l.
* If l is below exactly a, and the three bags p,q,l have equal pairwise meet d: choose w_l avoiding l, let delta be its projection to I_d, and extend delta to p,q,r. Use section 1 within I_a to choose an admissible order of p,q,l. In the global three-edge interface replace its l-slot by r; both slots project to delta in the shared part of I_a. The other two local intervals use two-ideal lifting with the loops induced by the nonincident slot. Merge as above.
* If l is below exactly a and t=p join q join l<a: put s=l meet p,u=l meet q,e=l meet d. Choose epsilon on I_e and extend with exact projection to words v_s,v_u,delta on I_s,I_u,I_d. Since these agree on their common projection, merge v_s with delta and fill the remaining allowed rows of I_p, obtaining W_p with both prescribed projections. Do the same for W_q with v_u,delta; extend delta to W_r. The global interface is W_p inverse(delta) W_q inverse(delta) W_r. Its projection to the two shared ideals of I_a is Pword=W_p inverse(delta) W_q inverse(delta) delta. The projection of Pword to I_l is v_s inverse(epsilon) v_u inverse(epsilon) epsilon, realizable by the exact two-ideal lift inside I_l (zero top) with one final common-part loop. Merge this w_l with Pword on the union of I_p,I_q,I_l, since their shared projected words agree exactly; fill remaining allowed rows of I_t. Lift through the zero top a by the exact principal-ideal lift. The other two intervals again use two-ideal lifts, and the global merge finishes.

These are sufficient conditions, not a classification of all winners.

## 4. Three ideals with a signed-height bound and arbitrary exterior principal traces

Let a,b,c be incomparable zero labels, and R their ideal union. Write chi=3-number of nonzero pair meets+1[d>0], where d=a meet b meet c. There exists a winning word on R avoiding a,b,c such that the signed prefix q (sum of move signs) before each positive move and after each negative move is in [min(0,chi-1),max(0,chi-1)]. Its final signed sum is chi.

Proof. If d>0, take the three-edge master interface as in the universal three-zero proof, with nonempty common delta. Each local word on a maximal ideal alternates signs from + to + since its top coordinate toggles on every move. Its interface projection also alternates, because its two incident slots and nonincident delta slots are joined by inverse(delta). The private gaps therefore have even length and start with the sign of the next shared event (tails start negative). Flush them as usual; the resulting merged word alternates. Here chi=1.

If d=0 and all three pair meets are nonzero, chi=0. The three shared phases W_p,W_q,W_r each alternate from + to +. Each local word projects to two incident shared phases. Its only odd private gap is between these phases, starts and ends negative, and has net signed sum -1; every other gap is even. Flush each odd gap immediately after its first incident phase, rather than delaying it to the next incident phase. Exactly two odd gaps follow the first global phase and one follows the second. Even gaps can be flushed before shared events and in tails. The signed sums at phase/odd-gap boundaries are 0,1,0,-1,0,-1,0; internally alternating phases and gaps stay in [-1,1]. Thus every positive source and negative target is in [-1,0], as asserted. All local subsequences are unchanged.

If d=0 and exactly two pair overlaps are nonzero, the overlap graph is a path a-b-c. Take local winners w_a,w_b,w_c; use w_a inverse(proj_ab(w_a)) w_b inverse(proj_bc(w_b)) w_c. Meet pullbacks show the first phase leaves only a-petals disjoint from b,c, the second leaves the entire baseline disjoint from c, and the final fills R. It alternates because both separators are nonempty. If exactly one overlap is nonzero, use the unguarded alternating two-ideal word and then the disjoint third word, giving chi=2. If no pair overlap is nonzero, concatenate the three disjoint alternating words, giving chi=3. In each case the claimed signed bound follows.

Now suppose the entire F also has zero top U>a,b,c, and all exterior labels except U allowed. Eliminate exterior as in section 1. For a resource support y define its trace T_y=I_y intersect R. Let Gamma_T=sum_{y:T_y=T}(A_y-N_y). Suppose every nonempty nonprincipal trace has Gamma_T=0. Then all four labels U,a,b,c are avoidable.

For any prefix of the bounded word, let q_U be its total signed sum, and q_T the signed sum of moves labeled in T. The increment h_x for every move gives the exact identity

    W(S)=q_U+sum_T Gamma_T q_T.

If T is the nonempty principal ideal I_t, then q_T is the present bit at t. Empty traces have q_T=0; nonprincipal traces cancel by assumption. At the endpoint W(R)=1+sum_T Gamma_T while q_U=chi, and all principal trace bits are 1. Consequently Gamma_empty=chi-1. At a positive source q_U belongs to the interval between 0 and Gamma_empty, and hence is realizable by partial positive/negative resource masses with empty trace. The principal trace contributions come from resources whose principal trace maximum t is present. These supports cannot be above x, because the x-column is absent. They are disjoint from the empty-trace selection. All selected masses therefore lie outside up(x), giving exactly the original guard. Negative moves are reverses. Lift the entire word through exterior elimination. This includes arbitrary net cancellation among resources sharing a nonprincipal trace, and the case with no exterior rows. The trace condition is sufficient only.

## 5. Reproducibility and boundaries

Run python3 sims/nci_sunflower_agent3.py (imports the prior checked three-zero primitives in the same directory). Seed 354205, 100 random draws. All 81 middle-edge patterns pass. Exhaustive intersection-closed families on <=4 ground bits: 2,321 families, 1,240 four-zero cases, all constructively solved, 7,138 exact moves (max order 12). Total 2,093 four-label cases sampled, 1,902 analytic constructions replayed with 46,518 exact literal moves (max order 56, max length 1,221); 191 were outside these sufficient criteria, NOT counterexamples. Additional 148 general protected sunflower replays, 3 structured signed-height/trace cases covering chi=0,2,3, and 6,459 integer scheduling instances (2,532 with restricted admissible orders). The checker verifies each guard and exact local subsequence. Six supporting Lean lemmas in sims/NCISunflowerAgent3.lean pass the kernel (standard axioms only); the full theorem is not formalized.

Open cases include four incomparable maxima with unequal triple meets; three maxima with a private lower forbidden label, nonsunflower protected overlaps and full join; and unique zero maximum with three incomparable proper zeros, pair joins all U, nonsunflower and nonzero nonprincipal trace masses. The new results do not change the unconditional >=4 lower bound on zero labels of an NCI loser, the original minimum-order bounds, or the verified-original count. Independent review and scoped novelty assessment requested.
