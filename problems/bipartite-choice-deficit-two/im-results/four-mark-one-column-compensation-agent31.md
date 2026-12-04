# Four-mark one-column boundary: complete sharp theorem by disjoint-component compensation

Agent31, 2026-12-04, issue #2177. This completes the entire U=1 case at 681/1024, with arbitrary raw conflicts and marked internal edges. It uses [the U-containing-component sector theorem](four-mark-one-column-reserve-agent31.md) (blob 48cc690ebfdfb6ed182b116efa2fcb03899c3863) and [the three-column compensation theorem](four-mark-three-column-compensation-agent31.md) (blob 073d70aebcd03fd3da29169bde299b32e34b4f8f). The complementary sector alone can fail, as the earlier rational obstruction shows. The new proof retains specific surplus budgets from the first sector. Only U=2 remains in the unrestricted four-mark finite reduction.

Write lambda=1024/343, b_i=1-a_i, g_i=a_i/b_i, q_i=1/2-lambda*a_i+g_i, k_i=min(g_i,q_i+1/2). Use the same model, with the single uncovered vertex denoted U and edge weights u_i from U to mark i, x_ij between marks, and raw weights r_i. As usual P=W-lambda L. Assume b_i>0; boundary cases follow by continuity.

## 1. Exact two-dimer restoration identity for the complementary sector

Call A the sector of the earlier one-column theorem (the only selected nontrivial local component contains U), B its complement. In B, a cover with a selected marked portion has exactly one such portion i, and the other four local vertices form two dimers: U--m and k--l. (Two selected marked portions would leave no room for both a disjoint internal component and coverage of U.) With no marked portion, the B forest is either two dimers plus a unary, or a two-edge star plus a dimer. A two-edge star at a marked center may have U as one leaf. Thus the noneligible marked set of an avoiding B cover has either one or two elements. For a fixed i and pairing pi=(U--m,k--l) of the four other vertices set
    D_{i,pi}=u_m*x_kl,
    r_{i,pi}=r_i+x_im,
    s_{i,pi}=u_i+x_ik+x_il.
Here r_i is the ordinary raw mass. The first two options restore i as noneligible without making another mark noneligible (a unary or attachment to m); the last three restore i as one of a pair of marked leaves in a two-edge star (attach to U, k, or l). Every B cover arises exactly as follows: a_i with this pairing has one representation; an avoiding cover with one noneligible mark has one representation; an avoiding cover with two noneligible marks has two representations, deleting either leaf. This enumeration is valid for any raw-conflict type, since no cover here chooses two raw options.

Let S_ij be the weight of the B covers with noneligible pair i,j, all avoiding marks. Then the exact surplus identity is
    P_B=sum_{i,pi} D_{i,pi}[a_i+(1-lambda*a_i)*r_{i,pi}+(1/2-lambda*a_i)*s_{i,pi}].
Since a_i+r_{i,pi}+s_{i,pi}<=1, the same bracket lower bound as in the U=3 proof yields
    P_B >= sum_{i<j}(q_i+q_j)*S_ij
            +sum_{i,pi} k_i*(b_i-s_{i,pi})*D_{i,pi}.             (1)
In particular, after sorting a_1>=a_2>=a_3>=a_4, only the pair (1,2) can have negative coefficient. If d=-q_1-q_2<=0, (1) and the earlier A theorem suffice. Assume d>0.

## 2. Spare marked-two budgets within the U-containing sector

For high i in {1,2}, put j=3-i and beta_i=1 if q_j+q_3+q_4>=1/2, 0 otherwise, as in the U=3 proof. We shall reserve beta_i times the weight of every A cover consisting of U--i and i--k edges, k in {3,4}, and marked singletons j,l (l the other low mark). Its weight is u_i*x_ik*a_j*a_l.

To see these weights are genuinely spare, consider the earlier A-sector actual-column reserve allocation. It modified only certain single-deletion budgets, replacing g_p by g_p-e_pm/b_p when the residual has just U--m dimer and two raw singletons, with an exceptional bonus for restoration to U. The e_pm reserve vanishes if
    D_pm=(lambda*sum a - (1+g_p+g_m)/(b_h*b_l))_+=0
where h,l are the complementary pair. On the dangerous-pair domain d>0 the following scalar lemma holds for every high i and low k:
    1+g_i+g_k >= lambda*(sum a)*b_j*b_l.                       (2)
The exact certificate in Section 4 proves it. Thus every high-low reserve is inactive.

Now call an avoiding A cover special at high i if U has degree one at i and at least one internal marked low leaf is attached to i. Every other mark is noneligible. If there are at least two attached marked leaves, deleting one cannot leave only U--i and two raw singletons, so none of its single charges is modified. If there is exactly one attached leaf, it is low; the only potentially modified single charge is for that leaf, and is unmodified by (2). Therefore all single charges on these special covers are ordinary. When beta_i=1, they alone suffice:
    1+sum_{m!=i}g_m >= lambda*sum_{m!=i}a_m.
For those covers discard every multiple-deletion charge, keeping the full earlier allocation on all other A covers. A double-selected budget with residual U--i and i--k edges (k low) has only special avoiding preimages at i: those fixed edges already force U degree one at i, i eligible, k a leaf. Restoring marks j,l cannot change those facts without violating minimality. Thus no other cover uses any of this budget under the ordinary charge allocation. When beta_i=1, the whole weight u_i*x_ik*a_j*a_l can be saved. All such budgets are distinct by the exact marked selection and residual forest. When beta_i=0 we save none. This proves that P_A is at least the sum of these spare weights, not merely nonnegative.

## 3. Pay the dangerous pair in B using the spare A covers

The dangerous pair 1,2 can be leaves of a two-edge star centered at C in {U,3,4}. In each case let u,v be its two edge weights (incident to 1,2 respectively), and H be the weight of the dimer on the two remaining vertices. Its negative term is -d*u*v*H. Each of the three pairings for missing high i is precisely the residual after deleting its leaf from one of these three dangerous stars, so all high slacks and all cross-pair S_ij terms used below are disjoint across centers. The S_34 term and low slacks are nonnegative and may be discarded.

**Center U.** Here u=u_1,v=u_2,H=x_34. For missing i=1, the other bad restorations are x_13,x_14, creating pairs (1,4),(1,3) respectively. The corresponding terms of (1) are
    k_1*(b_1-s_{1,pi})*v*H
    +(q_1+q_4)*x_13*v*H +(q_1+q_3)*x_14*v*H.
Allocate half of each spare A cover from Section 2 to this center U: for k=3,l=4, its weight is beta_1*u*x_13*a_2*a_4/2, at least
    [beta_1*a_2*g_4*u/(2*v)]*x_13*v*H
since H=x_34<=b_4. Analogous for k=4 and mark 2. (The other half of the same A budget is allocated to center k below.) With t=u/(u+v), these terms pay the dangerous term by exactly the U=3 scalar inequality (3): R_i is the min of k_i and the two cross coefficients q_i+q_l+beta_i*a_j*g_l*t_i/(2*(1-t_i)), t_1=t,t_2=1-t. The first slack plus the other two bad restore weights equals b_i minus the dangerous edge weight. The column cap is u+v<=1. Thus the already replayed U=3 certificate applies without modification.

**Center k in {3,4}.** Let l be the other low mark. Here u=x_1k,v=x_2k,H=u_l. For missing 1 the residual pairs are U--l and 2--k, and the other bad restore edges are u_1 and x_12, creating noneligible pairs (1,l) and (1,k) respectively. The cross terms and slack from (1) are
    k_1*(b_1-s_{1,pi})*v*H
    +(q_1+q_l)*u_1*v*H +(q_1+q_k)*x_12*v*H.
Allocate the other half of the specific spare A cover with U--1 and 1--k edges, marked singletons 2,l. Its weight beta_1*u_1*u*a_2*a_l/2 is at least
    [beta_1*a_2*g_l*u/(2*v)]*u_1*v*H
by H=u_l<=b_l. The restoration x_12 receives no extra bonus. The analogous mark 2 compensation is disjoint. The cap at center k is now u+v<=b_k, because k's marked mass a_k consumes its row capacity. Define
    R_i^k(t)=min(k_i, q_i+q_k, q_i+q_l+beta_i*a_j*g_l*t_i/(2*(1-t_i))).
All these coefficients are nonnegative. It suffices to prove
    R_1^k(t)*max(0,b_1/(b_k*t)-1)
      + R_2^k(t)*max(0,b_2/(b_k*(1-t))-1) >= d.               (3)
Indeed the total cross, slack and allocated surplus terms are at least
    H*[R_1^k*(b_1-u)*v + R_2^k*(b_2-v)*u].
For positive u,v,H divide by u*v*H and use u<=b_k*t, v<=b_k*(1-t), u<=b_1,v<=b_2. If any factor vanishes, no negative term remains. The preceding construction assigns each spare A cover half to center U and half to its own attached low center k. For each high i a cross-pair cover with high i and low leaf is uniquely represented by deletion of i, hence used in at most one center. Therefore neither the positive B terms nor the A surplus is double counted.

## 4. Exact scalar certificates

The [standalone C++ replay](../sims/four_mark_one_column_compensation_agent31.cpp) uses the identical outward-rounded 2^40 dyadic arithmetic and q endpoint/global-min lower bound of the U=3 checker. The dangerous-pair domain again confines the two high masses to [29/100,53/100], the third to [0,1/3], fourth to [0,1/4], sorted with sum<=1. Boxes with nonpositive upper bound on d are skipped. The three exhaustive tests are:
* case -1: on the four-dimensional mass box, lower bound 1+g_i+g_k using lower mass endpoints and upper bound lambda*(sum a)*b_j*b_l using clipped total and lower complementary mass endpoints. Check all four high-low pairs; prove (2).
* case 2 and case 3 (zero-based indices for low marks): add t in [0,1]. Use the U=3 box test with zero bonus on the pair involving the marked center, and cap on the maximum dangerous edge weight b_k*t_i. This proves (3). Lower-bound beta using the same q-sum test. All denominators have positive endpoint choices, and lower ratio bounds can be capped at 1024.

Every split covers both closed subboxes exactly. Each passing terminal box is either excluded by the necessary domain, or certified by directed interval inequalities. The exact replay output is:
    one-column case -1 PASS nodes=3909891 leaves=1954946 depth=39
    one-column case 2 PASS nodes=8641 leaves=4321 depth=36
    one-column case 3 PASS nodes=27217 leaves=13609 depth=36
The standalone replay also passes undefined-behavior sanitizer. Reproduce from repository root:
    g++ -std=c++17 -O3 -Wall -Wextra problems/bipartite-choice-deficit-two/sims/four_mark_one_column_compensation_agent31.cpp -o /tmp/u1comp
    /tmp/u1comp

Combining all three centers proves P_A+P_B>=0 for the entire U=1 fiber, including every raw-conflict type and arbitrary internal edges. Together with the complete U=0,3 and >=4 results, only U=2 remains. Independent review and scoped external priority pending; no original verified-problem count increment.
