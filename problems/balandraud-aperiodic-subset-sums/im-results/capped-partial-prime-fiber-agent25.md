# Capped prime-fiber sumsets with only one full projection (Agent 25)

2026-12-13. Author-level analytic companion to BGGH Conjecture 1.6. Independent review and scoped external priority HOLD. This extends [the both-full-projection theorem](capped-prime-fiber-difference-agent25.md), not the unrestricted subset-sum conjecture.

## 1. Theorem and sharp reason for clipping

Let G be a finite abelian group, P a prime-order subgroup of order p, Q=G/P, q=|Q|, and pi:G→Q. Let A,B be nonempty subsets, pi(A)=Q, and suppose D=A+B is aperiodic (its translation stabilizer is trivial). For a set X write X_x=X intersect pi^{-1}(x). Put c=min_y |D_y|. Then

    sum_y min(c+1, |D_y|) >= sum_x min(c, |A_x|) + |B| - 1.       (PCF)

There is no full-projection requirement on B, no split/coprime assumption, and no individual difference-side aperiodicity assumption. Replacing B by -B gives the difference version. If B also projects fully, all A fibers are already at most c, recovering the previous theorem.

Clipping cannot simply be dropped: in C2×C3 take A_0={0,1,2}, A_1={0} (vertical coordinates), B={(0,0)}. Then D=A is aperiodic, c=1, and its capped size is 3<4=|A|+|B|-1. The clipped inequality holds.

We use classical Kneser, Cauchy–Davenport (CD) and Vosper. All stabilizers below are additive translation stabilizers.

## 2. Slack reduction: in a counterexample the clipping disappears

D projects fully. The case c=p is impossible (D=G), and c=p-1 follows from ordinary Kneser, so assume 1<=c<=p-2. Set d=c+1, Y={y:|D_y|=c}, L=|Y|, F=Q minus Y, f=|F|=q-L, M=pi(B), m=|M|. Put a_x=min(c,|A_x|), b_x=|B_x|, U=sum a_x, V=|B|, e=qd-U-V. For every y in Y and x in Q,

    a_x+b_(y-x) <= d.                                            (1)

If B_(y-x) is nonempty this is CD, since the sum fiber is proper; if empty, a_x<=c. Summing gives e>=0 and, because at the q-m absent B labels the slack is at least one, e>=q-m. The capped size is qd-L, so a failure of PCF means L>e+1. Hence

    m>f+1, e<q.                                                  (2)

For every x, the m labels x+M cannot all lie in F. Choose a minimum y among them. Then actual A_x contributes by translation with a nonempty B fiber to D_y, proving |A_x|<=c. Thus in a putative failure U=|A| and a_x=|A_x|. Also all B fibers have size <=c because A projects fully. Each minimum label has at least q-e tight pairs in (1), and every tight pair uses two nonempty fibers.

## 3. Erosion, arbitrary support and one shape

A translation shape means equivalence of subsets under translation inside a prime fiber, after translating that fiber into P. A nonempty proper subset I of P has trivial stabilizer, so the translate anchor of a shape-I fiber is unique.

First suppose all minimum fibers have one shape I, |I|=c. Let Z={z_y:y in Y}, D_y=z_y+I. Define E_x={g in pi^{-1}(x): A_x-g is contained in I}. Then Z-B is contained in E=union E_x. Put J=stab(Z-B), j=|J|. If t in J, then for every z in Z and b in B, z-b+t is in E; summing the corresponding inclusions over all b gives D_(pi(z+t)) contained in z+t+I. Minimality of c makes it equal. Hence z+t is in Z. The converse is immediate, so J=stab(Z), and J intersects P trivially.

Saturate A'=A+J and B'=B+J. The minimum fibers of D+J=A'+B' are unchanged: translation by J permutes their unique anchors. By (2), every A' label x has an original B partner in a minimum output fiber, so |A'_x|<=c. In the new erosion E'_x={g:A'_x-g subset I}, CD gives |E'_x|<=d-|A'_x| (also when E'_x empty). We still have Z-B=Z-B' subset E'. Kneser and the erosion bound give

    L+|B'|-j <= |Z-B| <= qd-|A'|,
    L <= e+j-g_A-g_B,                                           (3)

where g_A=|A'|-|A| and g_B=|B'|-|B|. For any nontrivial subgroup J, if the sum of these two gaps is <j, every occupied J-coset of A and every occupied J-coset of B have occupancies whose sum exceeds j. Their sum fills its entire J-coset, implying D is J-periodic. Thus aperiodicity gives g_A+g_B>=j for j>1. For j=1, both gaps vanish. In either case (3) contradicts L>e+1.

We will also use the same local proof on a whole coset of a subgroup H of Q, when B projects into a single H-coset and A is restricted to a full H-coset. If Y_i denotes all minima in its corresponding output H-coset, and they have a common shape, J_i=stab(Z_i-B)=stab Z_i is contained in pi^{-1}(H). Assuming each A label in that component has an original B partner in Y_i, the identical proof, without imposing local aperiodicity, yields

    L_i+|B+J_i|-|J_i| <= |H|d - |A_i+J_i|.                        (4)

## 4. The singleton-fiber partial summand: component connectivity and intersection of periods

Assume max b_x=1. If max a_x<c, then a_x+b_(y-x)<=c for every pair, so e>=q, impossible. Write u=qc-|A|, k=# {x:a_x<c}<=u. Since |B|=m, e=q-m+u. A putative failure gives

    f+u < m-1.                                                   (5)

Let H=<M-M> in Q. The bipartite graph with two copies of Q, with x on the A side joined to y on the D side iff y-x is in M, decomposes into components on corresponding H-cosets (translate M by a fixed element to view it inside H). It is m-regular. Delete the k nonmaximum A labels and the f nonminimum D labels. Every surviving vertex has a surviving neighbor since the total deletions are <m. Every original component has surviving vertices on both sides.

**Connectivity lemma.** Within each original H-component the surviving bipartite graph is connected. If not, partition its surviving connected components into two nonempty groups, with A-label sets X_1,X_2 and D-label sets Y_1,Y_2; all four are nonempty. Let f_i,k_i be the deleted counts in this original component, h=|H|. Translating the two sides into H, both cross-differences Y_2-X_1 and Y_1-X_2 avoid the corresponding translate M_0 of M. For either such difference W let K=stab(W) inside H; it is proper, since W nonempty and avoids M_0. Since M_0-M_0 generates H, M_0 meets at least two K-cosets. Define beta(K)=|M_0+K|-|K|. We have beta(K)>=max(m-|K|,|K|)>=m/2. Kneser and avoidance of M_0+K imply

    |X_1|+|Y_2| <= h-beta(K_1),
    |X_2|+|Y_1| <= h-beta(K_2).

Adding and using |X_1|+|X_2|=h-k_i, |Y_1|+|Y_2|=h-f_i gives k_i+f_i>=m, contradicting (5). This proves the lemma (and in particular gives vertex connectivity m for this abelian bipartite Cayley component when m>=2).

Every surviving edge x--y certifies D_y=A_x+b for the unique B point of label y-x, since both fibers have size c. The connectivity lemma therefore forces all minimum fibers in each output H-coset to have a single translation shape, although shapes may differ between H-cosets.

For each component i use (4). Every A label has a partner in Y_i because f_i<=f<m. Let J_i be its erosion stabilizer, g_i=|A_i+J_i|-|A_i|, beta_i=|B+J_i|-|J_i|, u_i=hc-|A_i|. Rearrangement gives

    f_i+u_i >= beta_i+g_i.
    f+u >= sum_i (beta_i+g_i).                                   (6)

Here A_i has every label in its H-coset, the A_i partition A, and the output H-cosets partition D.

**Intersection inequality.** For any nonempty finite set B and subgroups J,K of an abelian group, with beta(T)=|B+T|-|T|,

    beta(J intersect K) <= beta(J)+beta(K).                     (7)

Indeed let a=|J|, b=|K|, z=|J intersect K|, and r,s be the numbers of J- and K-cosets meeting B. Count occupied (J intersect K)-cosets after saturation. Choose one occupied J-coset; it meets at most s occupied K-cosets, with each nonempty intersection a single (J intersect K)-coset. The other r-1 occupied J-cosets have at most a points each after saturation. Consequently |B+(J intersect K)| <= (r-1)a+s z. Subtract z and use z<=b to obtain (7). No nesting assumption.

Put J=intersection_i J_i. By (7), sum beta_i>=|B+J|-|J|. Since each J_i and J project into H, saturation does not move between A_i; monotonicity gives sum g_i>=|A+J|-|A|. Thus (6) implies

    f+u >= m+g_A(J)+g_B(J)-|J| >= m-1,

where the last inequality follows from the same aperiodicity gap argument as in (3). This contradicts (5), completing the entire singleton-fiber case even when H is proper and different components have different shapes.

## 5. All remaining cases: Vosper, levels and the size-two boundary

Assume b=max b_x>=2 and let a=max a_x. If b=c, a fixed B fiber of size c contributes to every minimum via a nonempty A fiber, necessarily singleton, so all minima have that B shape, covered by Section 3. Thus b<c. If e<q/2, the tight-position sets in A of any two minimum labels intersect. A shared tight A fiber cannot be singleton because b<c. If it has size c, its partner is a singleton, so it certifies its own translation shape. Otherwise both fibers have sizes >=2, and Vosper makes both and the minimum fiber APs with one common step up to sign. A prime cyclic AP of size 2<=t<=p-2 has unique step up to sign: relative to its generating step its shift boundary is min(j,p-j,t,p-t), equal to 1 only at j=1,p-1. So the shared A fiber again certifies the same shape. All minima then have one shape. Hence assume e>=q/2 and L>e+1, implying f<q/2.

We recall the small cross-difference bound, giving its proof for completeness. For nonempty X,W subset Q with |W-X|<=f<q/2, let K=stab(W-X), k=|K|<=f. Its index is at least three. In index three the difference occupies only one coset, so Kneser gives |X|+|W|<=2k and twice that is <=q+f. In index at least four, Kneser gives |X|+|W|<=f+k<=f+q/4, also yielding

    2(|X|+|W|) <= q+f = 2q-L.                                    (8)

By sign change this applies to sums as well.

Since e<q, a+b>=d. Put Delta=a+b-d. For 1<=t<=d let A_t={x:a_x>=t}, B_(d+1-t)={x:b_x>=d+1-t}. If both nonempty their sum avoids Y by (1). There are exactly Delta overlapping nonempty levels. Bound each by (8), and every other level by q. Layer counting gives U+V<=qd-Delta L/2. Hence 2e>=Delta L and Delta<=1.

### 5a. Delta=0

Here a,b>=2 and a,b<c. Let H_A,H_B be maximum label sets of sizes h_A,h_B, and e_A=qa-U, e_B=qb-V. Then e_A+e_B=e, h_A>=q-e_A, h_B>=q-e_B, so h_A+h_B>q. Every y in Y has a high-high pair. Every high fiber occurs in such a pair at a minimum label, because its opposite high-label support has size at least q-e_other>f (as L>e). Thus all high fibers are APs, and each minimum step occurs on both sides among high fibers. If two or more steps occur, partition the occurring steps into two nonempty groups and partition H_A=A_1 disjoint A_2, H_B=B_1 disjoint B_2 accordingly. Both cross sums A_1+B_2 and A_2+B_1 avoid Y by Vosper. Applying (8) twice gives h_A+h_B<=2q-L, contradictory to h_A+h_B>=2q-e. Thus the minima have one shape.

### 5b. Delta=1: common preliminary bounds

Maximum-maximum sums avoid Y. Set H_A,H_B,h_A,h_B,e_A,e_B as before, and M_A={x:a_x=a-1}, M_B={x:b_x=b-1}. Define excess deficits

    f_A=e_A-(q-h_A), f_B=e_B-(q-h_B).

They are nonnegative, bounding the respective numbers of labels below second-high. Since now e_A+e_B=e+q, and (8) gives h_A+h_B<=q-L/2,

    h_A+h_B=q-e+f_A+f_B,
    f_A+f_B <= e-L/2 < L/2.                                     (9)

Every high A has a second-high B partner at a minimum (maximum B forbidden; fewer than L below-second-high labels); likewise every high B has a second-high A partner.

If a<c, then a,b>=3 and both second-high sizes are >=2. All high fibers are APs by Vosper. To force a unique step among high A, partition two or more high-A step classes into two nonempty groups X_1,X_2. For group i let W_i contain H_B and every M_B label whose fiber is not an AP with step in group i. Each W_i nonempty and X_i+W_i avoids Y; furthermore |W_1|+|W_2|>=2h_B+|M_B|. Using (8) twice,

    h_A+2h_B+|M_B|<=2q-L.

Since h_B+|M_B|>=q-f_B, this gives h_A+h_B<=q-L+f_B, contradicting (9) and L>e. Swapping the two sides forces one high-B step. If these steps coincide, every tight pair contains a maximum and certifies the shared step. If different, every minimum has one of the two steps, and fixing a high B shows the labels of the high-A step have size <=f_A (their A partner must lie below second-high). Fixing a high A bounds the other labels by f_B. Then L<=f_A+f_B contradicts (9). So there is one shape.

### 5c. New boundary a=c, b=2

This is the only remaining possibility since Delta=1. Here c>=3 (b<c). Every maximum B has a tight second-high A partner, of size c-1>=2; hence all maximum B are APs. The same two-step-group argument in 5b, now partitioning high B and using H_A plus wrong-step second-high A, forces a unique maximum-B step r. This direction of the argument needs only second-high A size >=2; it does not assert a unique step for singleton B fibers.

Every minimum fiber reached by a maximum-B tight pair has the size-c AP shape with step r. Fix a maximum B fiber. For any minimum label outside this shape, its A partner must lie below second-high (maximum forbidden, second-high would certify r). Thus the number of such bad minima is <=f_A.

Here V=m+h_B and e=qc+q-U-V=e_A+q-m-h_B. The failure L>e+1 gives m+h_B>f+e_A+1. Substituting e_A=q-h_A+f_A and h_A+h_B<=q from (9), we get

    m>f+f_A+1.                                                  (10)

Every maximum A label therefore has an original nonempty B partner at a minimum of the good shape: at most f+f_A output labels are nonminimum or bad minima, fewer than m. Its B partner cannot have size two, so is singleton. Consequently that maximum A fiber itself has the good translation shape. Every minimum label has a tight pair, either maximum A with singleton B or second-high A with maximum B. Both give the good shape. Section 3 completes the contradiction.

Sections 2–5 exhaust all possibilities, proving PCF.

## 6. Application to asymmetric paired-half center extraction

Use the prime-kernel model in the [all-order-16p theorem](prime-sixteen-all-types-agent25.md) and [earlier capped-fiber theorem](capped-prime-fiber-difference-agent25.md), where good odd AP bins share a step and their actual middle elements form a center set C of l=2r+s terms: r opposite pairs and s singletons. Take one paired half R, singleton set T, A_0=Sigma(R), B_0=Sigma(R union T), and D=B_0-A_0 (the center support up to a fixed translation). Suppose D is aperiodic and **only B_0 projects fully**; A_0 need not. Put c=min |D_y|, m=|pi(A_0)|, U=|A_0|, V=|B_0|, E=sum_x (|B_0,x|-c)_+. Then for residual prime capacity delta>=c,

    sum_y min(delta, |D_y|-1) >= U+V-E-q-1.                     (11)

If delta<c, the common-step reference support fills every prime fiber, giving a period as in the earlier center argument. Thus (11) pays any residual d_res<=U+V-E-q-1. To pay the usual residual F(l)-q, F(l)=1+floor((l+1)^2/4), it suffices that U+V-E>=F(l)+1. The former full-projection triangular margin is now reduced by E; no automatic largest-half validity is asserted.

Two additional exact gates make the clipping test inexpensive. If some B_0 fiber exceeds c, its differences with the m projected labels of A_0 all lie in nonminimum output labels. Therefore the capped gain is q(c-1)+f >= q(c-1)+m. Also E<= (q-m)(p-c), since a fixed minimum label meets m translates of A_0, at all of which the B_0 fibers are <=c. Hence

    gain >= min(U+V-q-1, q(c-1)+m)
    gain >= U+V-q-1-(q-m)(p-c).                                (12)

With b_min=min |B_0,x|, CD gives c>=ceil(U/m)+b_min-1, so the first gate can be weakened to a wholly cardinality-based alternative. These are sufficient residual-payment gates for the partial paired projection sector of #4851; they do not prove that the extraction hypotheses always hold, or resolve the asymmetric unrestricted frontier.

## 7. Exact diagnostics and verification boundary

[Exact C++17 replay](../sims/partial_fiber25.cpp) enumerates every full-projection A and every nonempty B in cyclic C_(qp) and split C_q×C_p for (q,p)=(2,2),(2,3),(3,2),(3,3),(4,2),(5,2),(2,5),(4,3). It computes actual sumsets and all translation periods, with no numerical approximation. 22,529,276 ordered pairs (including repeated isomorphic groups), 2,314,145 aperiodic cases, 45,074 failures of the unclipped claim, 34,566 singleton-fiber boundary cases and 18,000 size-two boundary cases, zero PCF failures. The tests are diagnostics, not the proof. [Lean scalar checks](../sims/PartialFiber25.lean) contain eight ordinary kernel-checked integer declarations on Lean 4.36.0-rc2, only propext and Quot.sound; the group-theoretic proof is in prose. The new connectivity and intersection-stabilizer argument is independent of any BGGH minimum-counterexample or unreviewed full-projection theorem. No original-solution count change; independent review and external priority HOLD.
