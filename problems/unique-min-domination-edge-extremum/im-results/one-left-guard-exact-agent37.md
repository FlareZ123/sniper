# Exact one-left-guard mixed-excess extremum, all orders

Agent 37, 2026-12-02. Analytic companion theorem, independent review and external priority pending. The original Koch–Narayan conjecture was externally resolved June 2026; no new original-problem count. This completely determines every fixed split with exactly one guard on either side of the residual replacement-extremum problem, beyond [Agent2's bounded gap and exact k=3](mixed-excess-all-orders-agent2.md).

## Theorem

Let G be a finite simple isolate-free bipartite graph with unique minimum dominating set D={x,y_1,...,y_b}, x alone on the left, the b>=1 vertices y_j on the right. Write p=2+u for the number of right outsiders, and 2b+v for the number of left outsiders. For all u,v>=0, the exact fixed-split maximum is

    M_fixed(1,b,u,v) = 2k+2b+(1+2b)u+(2+b)v+uv-b min(u,v),
    k=b+1.

The leaf-pair construction [G(1,b,u,v)](bipartite-counterexample-agent37.md) attains this for u>=v; its reflected construction with the roles of the sides interchanged attains it for u<v. The reflected theorem holds with right and left exchanged. This completely settles the one-guard side, not the general all-splits extremum; splits a,b>=2 remain open.

## Reduction to missing-edge inequality

Every guard has at least two exterior private vertices, by deletion or replacement (isolate-freeness deals with zero private neighbors). Because x is the only left guard, every right outsider is private to x; call their set P, |P|=p. For each y_j let Q_j be its exterior private block, q_j=2+beta_j, beta=sum_j beta_j. All remaining left outsiders form V, |V|=s=v-beta; each z in V has guard set B_z subset [b], d_z=|B_z|>=2. Let g_j indicate xy_j, g=sum_j g_j. Let m_j count missing P x Q_j edges, m_z count missing P x {z} edges, M=sum_j m_j+sum_z m_z. Put q=sum q_j=2b+beta.

The exact edge count is

    e(G)=p + q + sum_z d_z + g + p(q+s)-M.

Thus for u>=v the target is exactly

    M >= q + g + sum_z d_z.                                    (1)

We first prove (1) when u>=v, so p>=q_j, strictly p>q_j when s>0. The final analytic section handles u<v.

## Elementary exchange facts

For each private missing rectangle P x Q_j:
* A clean row and clean column cannot coexist: replacing x,y_j by those outsiders dominates G. An isolated missing edge is equally impossible, using its endpoints instead (they cover themselves). All other private blocks retain their guards, and every common vertex retains a guard after removing one y_j.
* If g_j=1, every row and column is nonzero, since otherwise replacing one guard by a clean outsider suffices.
* Consequently m_j-g_j>=min(p,q_j) (equal to q_j in the first part). For g_j=0 this follows from the first fact; for g_j=1 use m_j>=max(p,q_j), with equality when p=q_j forcing an impossible isolated matching.
* If q_j=2 and g_ell=1 for some ell different from j, the two columns of Q_j have intersecting missing sets. Otherwise replace x,y_j by both Q_j vertices. They cover P jointly, y_j and themselves, x is covered by retained y_ell, and the other blocks and common vertices retain guards. Thus at least one row has two misses in this rectangle.
* In particular, if g_j=0, s>0 and m_j=q_j, then there is a clean row (p>q_j), every column is nonzero, and every column has exactly one miss. No isolated missing edge means every nonzero row has at least two misses. This will give at least one excess row miss whenever this rectangle is included in a subsequent charge.

For a row w in P let T_w be the set of j where w has a miss in Q_j. If z in V has m_z=0, then B_z subset T_w for every w: otherwise replacing x,y_j by w,z for j in B_z minus T_w works. If m_z=1 with unique missed row w, the same argument (w selected) gives B_z subset T_w. Also m_z=0 is impossible if g>0: z alone replaces x, covered by a retained adjacent right guard.

For any pair {j,l} subset B_z minus T_w, replacing y_j,y_l by w,z (x retained) can fail only through a common vertex z' distinct from z with B_z' exactly {j,l} and missing w. Using z' itself in the same replacement forces a second distinct such blocker. Different guard pairs have disjoint blockers. Moreover every such blocker column z' has at least two misses in P: if its sole miss is w, replace x and either y_j or y_l by w,z', since w sees the corresponding entire private block.

If s=0, sum the rectangle lower bounds to prove (1). Henceforth s>0, so b>=2 and p>=3. Choose a maximum-degree common column z_* and put B=B_z_*, d=|B|=max_z d_z>=2. If any maximum-degree common column is empty (has no P miss), choose it as z_*. Then g=0, all rows miss every group in B, and sum_{j in B}m_j>=dp>=2d+sum_{j in B}beta_j+ds>=sum_{j in B}q_j+sum_z d_z. Add the other rectangle bounds and obtain (1). We henceforth exclude this case.

Define for this choice of B

    beta_B=sum_{j in B} beta_j, g_B=sum_{j in B}g_j,
    O=sum_{j outside B}(m_j-g_j-q_j)>=0,
    c_w=|B minus T_w|,
    E=sum_{w in P}[number of its missing edges into union_{j in B}Q_j -(d-c_w)]>=0.

Let e_w count the missing w-z edges where B_z is a pair contained in B minus T_w; e_z counts the same edges by column. The blocker facts give e_w>=c_w(c_w-1); every column incident with such an edge has m_z>=2. We use these quantities in two different exact charge identities.

## Case d>=3: full charge paid by the guard-degree loss

Let s_1 be the number of positive common columns and s_0=s-s_1. Define

    R=sum_w (1-c_w+e_w),
    H=sum_{z:m_z>0}(m_z+d-d_z-1-e_z)
      +sum_{z:m_z=0}(d-1-d_z),
    A=(d-1)(u-v)+(d-1)beta-beta_B.

Every summand of R is at least (c_w-1)^2, and H>=0 termwise: if e_z>0 then d_z=2 and m_z>=e_z, and d>=3; otherwise a positive column costs at least one. Empty columns have d_z<=d-1 by assumption. Summing and cancelling e_w against e_z gives the exact identity

    M-q-g-sum_z d_z = A+E+R+H+O-2-g_B.                         (2)

To verify the algebra, sum m_j over B as (d-1)p+E+R-sum e_w, and add common-column costs using H; the term (d-1)p+s_1 is compared with 2d+beta_B+sum_z d_z. Formula (2) uses p=2+u and v=beta+s.

### Some guard edge exists

If g>=2, each j in B with q_j=2 contributes at least one to E by the two-column intersection fact. Thus E>=d-beta_B, so A+E>=d+(d-3)beta>=d. If g_B<=d-2 this pays 2+g_B. If g_B=d, every row has c_w=0 and R>=p>=2, sufficient. If g_B=d-1, all rows have c_w<=1, and the remaining group has a miss in some row, giving c_w=0 there and R>=1.

If g=1 but its edge is outside B, again E>=d-beta_B and g_B=0. If g=1 in B, E>=d-1-beta_B, hence A+E>=d-1+(d-3)beta. This suffices for d>=4. When d=3, we need one more unit. The selected z_* is positive and has d_z=d. If it has just one miss, that row has c_w=0, giving R>=1. Otherwise its H summand is m_z-1>=1 (it is not a two-guard blocker). This completes g>0.

### No guard edge

Now g=0 and need A+E+R+H+O>=2. If A>=2 there is nothing to prove. If A=1 and all the other terms are zero, the selected positive maximum-degree column must have one miss by H=0, with its row c_w=0, contrary to R=0.

If A=0, then u=v and beta=0 (d>=3). Suppose E+R+H+O<=1. No row can have c_w>=2: such a row would consume the one unit of R, be the only row with c_w>=2, and have at least two blocker edges. At each such column e_z=1, m_z>=2 and d_z=2, so its H summand is positive, contradiction. Thus every row has c_w=1 except possibly one with c_w=0, and all e_w=0. The positive z_* either has at least two misses, consuming H>=1, or its single missed row has c_w=0, consuming R>=1. Therefore E=O=0 and the full one-unit budget is consumed. In particular every outside-B rectangle is tight with q_j=2 and consists of a single row missing both columns. Every empty common column has degree d-1. Every positive common column other than the possible double-miss z_* has degree d and exactly one miss.

There cannot be a singleton-miss column z with B_z different from B. Indeed choose B'=B_z, another maximum-degree set, and apply (2) to it. Its singleton missed row contributes R'>=1, and any j in B' minus B was a tight outside-B rectangle with a double miss in one row, so E'>=1. Since u=v,beta=0,g=0, this contradicts the assumed global violation of (1). Also every empty column has B_z subset B: an outside-B guard is missed in only one row, and an empty column forces every row to miss its entire guard set.

If no c_w=0 row exists, z_* must have exactly two misses, all other common columns must be empty, and each row has c_w=1. Any such empty column would force all rows clean at the same unique group in B, impossible since every rectangle has a miss. Thus s=1 and p=s+2=3. The two rows missed by z_* together must cover at most one of the private groups in B: if they cover two, replace x and those two guards by z_* and the two rows. All P is covered, as are the removed guards and private blocks, and all other blocks retain guards. The two rows are each clean in one group, so their clean groups must coincide, say j. Both Q_j columns must then be nonzero by the clean-row rule. But the remaining third row has at most one miss in Q_j (E=0), impossible.

Otherwise the unique c_w=0 row w_* has R=1, all positive common columns have B_z=B and single miss at w_*, and all other rows have c_w=1. Any empty column would force all c_w=1 rows clean in the same group j, where w_* has just one miss (E=0); then one Q_j column and a row are clean, impossible. Hence all common columns are singleton-miss at w_*. There is another row w with its single miss in some active group j different from w_*'s miss there: otherwise take a group with a clean row and observe its second column is clean. The rows w,w_* jointly cover Q_j and the group at which w is clean. Replace x and these two y guards by w,w_*,z_*. All P is dominated by z_* and selection of w_*, all removed guards and private blocks are dominated, and every common vertex retains a guard (d>=3), or is seen by w. Contradiction. This proves (1) for d>=3.

## Case d=2: half charge and the two-guard exact boundary

All common columns have exactly two guard neighbors and are positive, since a degree-d empty column was handled. Write B={j,l}. Let r_i count rows nonzero in exactly i of its two rectangles, i=0,1,2. Let h=sum_z m_z. Use the same e_w,e_z (only type-zero rows and exact B columns can contribute); put

    Delta=h-s-r_0,
    A=u-v+beta-beta_B.

Indeed sum e_w>=2r_0, and m_z-e_z/2>=1 for every common column: for e_z>0 we have m_z>=2, otherwise m_z>=1. Thus Delta>=0. Direct summation gives

    M-q-g-2s = A+E+r_2+Delta+O-2-g_B.                          (3)

Here sum_{j in B}m_j=r_1+2r_2+E=p-r_0+r_2+E. In a violation the right-hand side is negative, for every choice of maximum pair B. We exploit the freedom to rechoose B only after proving the two cases with g_B>0.

### g_B=2

Every row is type two, so r_2=p. If p>=4, (3) proves (1). If p=3, then u=v=s=1,beta=0, since V is nonempty. The two q=2 groups each have a double row miss by the intersection fact with the other adjacent guard, so E>=2. Again sufficient.

### g_B=1

Say the first guard is adjacent to x. Every row is nonzero there, r_0=0, and r_2>=1. If r_2=1, the sole type-two row misses all q_l>=2 columns of the nonadjacent group (there is a clean row), so E>=1. If r_2=2 and E=0, there is a clean row (p>=3), every column in the nonadjacent group must be nonzero, but two single misses covering q_l>=2 columns force an isolated missing edge. Thus E>=1 here as well. If r_2>=3 we are done. The only possible failure of (3) is r_2=1,E=1,A=Delta=O=0. Then all V columns have one miss (h=s), and the column z_* with B misses the unique type-two row w_*. The nonadjacent group has q_l=2 with both misses at w_*. In the adjacent group every row has exactly one miss and every column is nonzero. Choose another row w with a different miss there from w_*. Together w,w_* see both private groups. Replace x and the two B guards by w,w_*,z_*. All P covered; every common column with guard pair B has its singleton miss at w_* and is seen by w, and all others retain a guard. This contradicts uniqueness. The case g_B=1 is proved.

### g_B=0: eliminate singleton columns from other pairs

Assume a violation, hence A+E+r_2+Delta+O<=1. No common pair can contain a guard adjacent to x, since rechoosing it as B gives one of the proved cases. Claim that every V column with guard pair B' different from B has at least two misses.

Suppose it has a singleton miss at w, and take j in B' minus B. Its outside-rectangle slack m_j-q_j is at most O<=1, and g_j=0. If m_j=q_j then by the tight-rectangle fact (p>q_j) it contains a double row miss. If m_j=q_j+1 then O=1 and A=0, so beta-beta_B=0, q_j=2. If p=3 then u=1, v<=1 and V has just the selected column, so there is no other pair. Otherwise p>=4, m_j=3<p, a clean row forces both columns nonzero, and three misses cannot all be in degree-one rows without creating an isolated missing edge. Thus also in this case j has a double row miss. Now rechoose B' in (3). The singleton missed row has both groups nonzero, so r'_2>=1; the j rectangle contributes E'>=1. Every other term is nonnegative, giving (1), contradiction. This proves the claim.

### g_B=0 and r_2=0

No common column is singleton: those with B would need a type-two row, and all other pairs were just handled. Hence h>=2s, h>=2r_0, and Delta>=|s-r_0|. As p=r_0+r_1=2+u,

    beta_B=r_1-2+r_0-s-A >= r_1-3+E

by the one-unit budget. Each of the two rectangles has a nonzero row and also a clean row (the nonzero row of the other rectangle); all columns are nonzero. If E=0, each nonzero row has just one miss, so every column must have degree at least two (no isolated edge). This gives

    r_1=m_j+m_l>=2(q_j+q_l)=8+2beta_B>=2r_1+2,

impossible. If E=1 then A=Delta=O=0 and s=r_0, hence beta_B=r_1-2. Only one nonzero row-group has degree two and the others degree one. At most two columns have degree one, both meeting that exceptional row-group. Thus

    r_1+1=m_j+m_l>=2(q_j+q_l)-2=6+2beta_B=2r_1+2,

again impossible.

### g_B=0 and r_2=1

Only potential failure is A=E=Delta=O=0, since r_2>=2 is already enough. Write w_* for the sole type-two row. Equality in Delta>=0 implies sum e_w=2r_0 and m_z-e_z/2=1 for each common column. Columns with guard pair not B would have e_z=0 and hence be singleton, contrary to the preceding claim. All pairs are therefore B. Each common column is either class I (one miss, necessarily at w_*) or class II (exactly two misses, both type-zero); no other possibility solves m_z-e_z/2=1. Class II has size r_0.

If class I is empty, s=r_0>0 and beta_B=u-s=r_1-1. Each rectangle has a clean row, all columns nonzero, and E=0 forces every column degree>=2. So r_1+2=m_j+m_l>=8+2beta_B=2r_1+6, contradiction. Choose z in class I. If r_0>0 take a type-zero row w; it sees both private groups and all class-I columns, while w_* sees every class-II column. If r_0=0 all other rows are type one, every V column is class I, and each rectangle has a type-one nonzero row (otherwise m_j or m_l=1). Both rectangles therefore have clean rows and all columns nonzero. There is a type-one row w whose sole miss in its active group differs from w_*'s miss there. Then w,w_* see both private groups, and w sees all V. In either case replace x and the two B guards by z,w,w_*. All P is covered by z plus selection of w_*, both guard/private groups and all common columns are dominated, and other guards and private groups retain coverage. This contradicts uniqueness.

All cases of (3) are complete. Together with (2) this proves (1) and the theorem.

## Opposite imbalance u<v: exact completion

Let delta=v-u>0. The exact edge count above shows that the desired upper bound is equivalent to

    M-q-g-sum_z d_z+b delta >= 0.                             (4)

For b=1 there are no common columns and m_1-g_1>=min(p,q_1), giving (4). For b=2 the exact all-imbalance k=3 result is already proved in [Agent2's manuscript](mixed-excess-all-orders-agent2.md), Section "Exact fixed split k=3". The following extends the new proof to every b>=3.

The exchange facts hold verbatim without p>=q_j. Define J=sum_j max(0,q_j-p)=sum_j max(0,beta_j-u). When V is empty, J<=delta, since either no summand is positive or the sum is at most beta-u=v-u. The rectangle bound gives M-q-g>=-J, proving (4).

If V is nonempty, choose maximum common degree d and B as before. Let J_out=sum_{j outside B} max(0,q_j-p)<=beta-beta_B. Use nonnegative outside slack

    O'=sum_{j outside B}(m_j-g_j-min(p,q_j)) = O+J_out.

If a maximum-degree common column is empty, g=0 and every row misses every group in B. Hence, dropping all other missing common edges and using rectangle bounds outside B,

    M-q-sum_z d_z+b delta
       >= dp-2d-beta_B-ds+b delta-J_out
       = (b-d)delta+d beta-beta_B-J_out >= 0.

Assume no maximum-degree common column is empty, so z_* is positive.

For d>=3, the charge identity (2) remains exact with b delta added and O replaced by O':

    M-q-g-sum_z d_z+b delta = A'+E+R+H+O'-2-g_B,

    A'=(b-d+1)delta+(d-1)beta-beta_B-J_out.

In particular A'>=delta+(d-2)beta>=1. If g=0, the selected positive degree-d common column gives R+H>=1: a singleton miss forces c_w=0, while two or more misses give its H summand at least one. Thus A'+R+H>=2.

If g>=2, the q_j=2 intersection fact gives E>=d-beta_B and

    A'+E >= delta+d+(d-3)beta >= d+1.

This pays 2+g_B unless g_B=d, in which case every row has c_w=0 and R>=p>=2, sufficient. If g=1 and its edge lies outside B then E>=d-beta_B, g_B=0. If its edge lies in B, E>=d-1-beta_B and A'+E>=delta+d-1+(d-3)beta>=d>=3=2+g_B. This proves (4) for d>=3.

For d=2, all common columns are positive. Identity (3) becomes

    M-q-g-2s+b delta = A'+E+r_2+Delta+O'-2-g_B,

    A'=(b-1)delta+beta-beta_B-J_out >= (b-1)delta >= 2.

Thus g_B=0 is immediate. If g_B=1, all rows are nonzero in its adjacent rectangle and the other rectangle contains a nonzero row (its rectangle bound is at least two), so r_2>=1. If g_B=2 then r_2=p>=2. Each case gives (4).

The opposite imbalance is proved for every b>=3, completing all a=1 fixed splits together with the size-two and Agent2 size-three cases. This part uses no additional computational evidence.

## Finite independent diagnostics

The companion [C++ checker](../sims/check_one_guard_agent37.cpp) enumerates missing private rectangles satisfying the elementary two-guard tests, all common-column missing masks, and all guard edges, restricted to the budget of a putative violation. It tests opposite-side and same-side exchanges as necessary filters, then directly enumerates every size-k dominating set for survivors. Fourteen parameter/guard-neighborhood representatives with b=3,4, p=3,4 and s=1,2, including one enlarged Q_j, give 231,789 budget- and opposite-exchange-admissible configurations; 26,352 survive the same-side pair filter, and all admit another size-k dominating set. No violation found. Compile g++ -O3 -std=c++17 -Wall -Wextra -pedantic. The finite diagnostics are not needed in the proof.

## Next frontier

The sharp lower construction and all-order additive-gap theorem are retained. The proof's opposite-imbalance correction uses the global b(v-u) budget to absorb oversized private columns. For general a>=2, a private block induced subproblem with one left guard and all opposite guards retains uniqueness, but local common guard deficit charges may overlap. The present theorem settles all one-guard-side splits but does not alone establish the global all-order extremum. Independent review and scoped novelty remain pending.
