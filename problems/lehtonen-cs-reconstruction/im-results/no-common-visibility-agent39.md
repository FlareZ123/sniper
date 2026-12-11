# Exact mixed-shape modular criterion at visibility for every nonbinary alphabet

Agent 39, 2026-12-11, #4142. Author-level companion to A13's direct-bundle theorem and A39's [boundary refinement](deck-boundary-agent39.md) and [lexicographic visibility theorem](lexicographic-visibility-agent39.md). This completes the uniform-visibility weak symmetric reconstruction criterion for every alphabet size k>=3 and every maximum weight B. It does not concern arbitrary nonsymmetric competitors, or add an original P7.4 count. Independent review and external priority remain open.

## 1. Statement

Let (u_j,v_j) be any paired presentation of the same multiset of positive integer weights at most B, with m unit slots and total N on each shore. Assume k>=3, B>=2, and m>=(k-1)(B-1). The literal bipartite graph has a left and right copy of each nonnegative k-vector of sum N; an edge is obtained by labeling the slots, summing u on the left and v on the right. Alignment means that x_L and x_R are connected for every content x (equivalently all pairs of content functions F,G satisfying the literal edge equalities coincide).

**Theorem.** If the pairing has no common unit slot, choose (a,1) and (1,c) among its pairs and put
    D=gcd_j |v_j-c*u_j| = gcd_j |u_j-a*v_j|.
Then D>=1 divides ac-1, and a,c are mutually inverse modulo D. The connected components are exactly the feasible signatures
    (positive support, coordinate residues modulo D),
where residues on the right are multiplied by a before comparison with the left. The component count is ((1+D)^k-1)/D except when m=(k-1)(B-1) and every slot is one of (1,B),(B,1); in that case subtract one. The exceptional missing signature is full support with every residue 0. Alignment holds iff c=1 modulo D.

For pairings with common units alignment already holds at this stock by the lexicographic theorem (exact components in this regime are not needed here). Thus **for all k>=3 and B>=2 at the uniform visibility bound m>=(k-1)(B-1), the shape reconstructs among symmetric functions iff no nonidentity unit modulo any 2<=D<=B^2-1 preserves its residue multiset.** This is the exact criterion, with no additive unit-stock gap. The uniform stock bound is sharp in general by the invisible content with all counts B-1 for the shape of one B-slot and (k-1)(B-1)-1 units. Some individual mixed shapes have smaller visibility bounds, and their precise thresholds are a different problem. For k=2, B<=3 was resolved in the earlier notes; general binary B>=4 at m in [B-1,2(B-1)) remains separate.

## 2. Transfer moves and the one-unit relay

Write V=(k-1)(B-1). A transfer of size g>0 with thresholds (alpha,alpha+g) means the source contents x and x+g e_p-g e_q are connected by a two-edge walk whenever x_p>=alpha, x_q>=alpha+g. It suffices to have two disjoint bundles of slots of equal opposite mass and source masses alpha,alpha+g. Reserve them for p,q, pack the other nonunit slots and then fill with the remaining units; swap the two bundles.

If no source units are reserved, the greedy descending packing succeeds by m>=V. If one is reserved, either m>V or the exact deficit lemma in the lexicographic note applies: greedy failure forces every remaining nonunit weight to be B and every post-reservation capacity to be B-1 modulo B. In particular a remaining nonunit of smaller weight guarantees packing. When the reserved smaller bundle is a single source unit (alpha=1) and the larger bundle contains no units, the third-label relay of that lemma realizes the move even if direct packing fails. (The first transfer to an unreserved positive label leaves a residual not B-1 modulo B; the second has the original donor, now 0 modulo B, unreserved.) We use only these types of reservations.

Let the m opposite-unit slots (u,1) have source weights sorted increasingly, and let A_v be the sum of the first v, with T=A_B. Here m>=B because k>=3. The default transfers are:
* exchange two opposite-unit slots of different weights;
* for any (u,v) with v>=2, exchange it with the v cheapest opposite-unit slots, ignoring zero-size moves.

Every default transfer is available: the second reserves at most one source unit, and if it reserves one it is the entire smaller bundle. Their positive sizes have gcd D, since differences among opposite-unit weights generate all u-a on those slots, and A_v-u differs from av-u by a sum of these differences. The equality of the two definitions of D follows by the relations ac=1 modulo each candidate gcd; each then divides the other. In particular D>0. All thresholds are bounded by lower B and upper T, and T>=B. The (1,c) default move has thresholds (1,A_c), with positive step d=A_c-1. Set S equal to the sum of all m opposite-unit source weights and W equal to the sum of source weights of slots nonunit on both shores. Thus N=m+S+W. Every content is visible at this stock by greedy packing.

Every literal edge preserves support and the indicated normalized residues because v_j=c*u_j mod D. It is enough to connect all source vertices with the same signature on one shore: each opposite-shore vertex has an incident edge, and its neighbors have precisely its signature. We may reverse the two shores when convenient.

## 3. Two general concentration arguments

Recall the previous low-base lemma: suppose the chosen transfers have gcd D, lower thresholds <=C, upper thresholds <=T, and a base step d with lower threshold 1. All same-signature contents connect if
    N >= (k-1)*d+C-1+T.                            (L)
If D=d, base concentration alone suffices: choose a deterministic positive reservoir and move all other positive counts to their least positive representatives modulo d.

For clarity, (L) follows by concentrating all positive nonreservoir counts by d into [1,d]. Each of these counts together with the reservoir has mass >=d+C-1+T. Lift it by d into [C,C+d-1]; donor thresholds are satisfied. Apply any selected step, whose donor is >=T; after it the donor remains positive. Return d-steps into the same interval. The available positive residues generate the gcd subgroup of the finite cyclic group modulo d. Therefore one reaches the residue of the desired representative in [1,D], then descends to it by d-steps. Repeat. All choices of signs are legitimate because the moves are reversible and the residue monoid of a finite group is a group. This proves connectivity to a canonical profile.

We need a second lemma, permitting a higher-threshold small step. Suppose there is a step s with thresholds (A,A+s), a lower-threshold-1 step d>=A-1, all chosen transfers have gcd D, lower thresholds <=C and upper thresholds <=T, with C>=A. If
    N >= (k-1)*(A+s-1)+C+T-1,                     (H)
then all same-signature source contents connect. Indeed choose a reservoir with count >=A (it exists by the bound). Use s to reduce other counts >=A to [A,A+s-1], leaving positive counts <A unchanged. The reservoir has >=C+T-1>=A+d. Lift each low count by d so it is >=A and the donor remains >=A, then normalize by s. The same reservoir estimate holds after each normalization. Every active count is now >=A. Choose a deterministic active reservoir, concentrate again by s, and for each other active label use the two-coordinate mass
    M >= N-(k-2)*(A+s-1) >= A+s-1+C+T-1.
Lift its count into [C,C+s-1] by s; the reservoir remains >=A+T-1. Each selected positive step can be transferred from the reservoir to that label (donor threshold <=T, recipient threshold <=C), after which the donor remains >=A because the step is <=T-1. Return excess by s until the count again lies in [C,C+s-1]. The residues of these steps generate precisely multiples of D modulo s. Pick the residue of the desired representative in [A,A+D-1], return s-steps to it, and proceed to the next label. At each stage all other nonreservoir counts are <=A+s-1. This gives a canonical profile with every positive nonreservoir count its least representative >=A modulo D. A signature with only one active label is already a single content. This establishes (H).

## 4. Mixed opposite-unit weights

If either cross class has more than one distinct weight, orient so that the opposite-unit source weights have minimum a and include b>a. Their swap is s=b-a with thresholds (a,b). The step d=A_c-1 from a (1,c) slot has lower threshold 1 and d>=2a-1>=a-1. We can use (H) with A=a, C=B, T=A_B. As B>=3 in the mixed case,
    S >= T+(m-B)*a,
    m-B >= B-2,
    (m-B)*a >= 2(B-2) >= B-1.
Hence N>=m+S >= (k-1)(b-1)+B+T-1, the required bound. The default step gcd is D, so the signature theorem follows on this shore.

## 5. Unequal pure cross weights

The only remaining pairings have both cross classes pure, say m copies each of (a,1) and (1,c). If a!=c orient so a<c. Equal margins force at least m additional source c-slots outside the opposite-unit class: the target has >=m copies of c and none of the opposite-unit source weights is c. Thus N>=m(1+a+c). Take d=ac-1, C=B, T=aB, and use (L). The difference from its required bound is at least
    (k-1)*P - (B(1+a)-1),
where P=B(1+a+c)-a-c-ac. Since a<=B-1,
    2P-(B(1+a)-1)=B(1+a)-2a+2c(B-1-a)+1 >=0.
Also P>0. Hence (L) follows for k>=3 and all default transfers yield the complete signatures.

## 6. Pure equal cross weight below the maximum

Write a=c=b, d0=b^2-1. There are m copies each of (b,1),(1,b); all other slots are nonunit on both shores, with total source mass W. We have
    N >= (k-1)*d0 + W + (k-1)*(B-b)*(b+1).
If b<=B/2, use the default steps with d=d0,C=B,T=bB. The excess over (L) is at least
    (k-1)*(b+1)*(B-b) - (b+1)*B + 1 + W >= 0.
So assume B/2<b<B and let e=B-b>=1.

For every extra slot (u,v) with v<=b, the default transfer has positive size g=bv-u<d0 (since B<2b), thresholds (u,bv). Its complementary transfer f=d0-g>0 compares a (1,b) slot with the bundle consisting of (u,v) and b-v opposite-unit slots. This has thresholds (1,f+1), and is available by the relay. For v>b replace its default step by the absolute difference |bv-u-d0|: compare (u,v) with the bundle consisting of (1,b) and v-b opposite-unit slots. The common target mass is v, source masses are u and 1+b(v-b). This reserves one source unit, but some opposite-unit slot of weight b<B remains (m>v-b), so the exact deficit packing lemma guarantees the move without a relay. Ignore size zero.

Keep the d0 move too. These selected step sizes have gcd D (replacing g by g-d0, or adding d0-g, preserves the gcd). All lower thresholds are at most C=max(1,max extra u)<=min(B,W), and all upper thresholds at most T=d0+1=b^2: for v<=b the default upper is bv and complement upper u+b(b-v)<=B+b(b-2)<b^2; for v>b use max(u,1+b(v-b))<=b^2 since e<=b-1 and B<2b.

If a low-target slot v<=b has g>=d0/2, its complementary f<=d0/2 is a lower-threshold-1 base. The required mass (L) is (k-1)f+C+d0 <= (k-1)d0+W <= N.

If any low-target slot exists but none has g>=d0/2, take one with step s=g and lower A=u; the cap A+s-1=bv-1<=B+g-1. The d0 move gives the lower-threshold-1 step d0>=A-1. Apply (H), whose required mass is at most
    (k-1)*(B+g-1)+C+d0
    <= (k-1)*d0+W+(k-1)*e*(b+1) <= N.
Here e(b+1)>=B-1 and (k-1)g+d0<=(k-1)d0 for k>=3.

If there are no low-target extras, any nonzero reduced step has cap at most max(B-1,be)<=e(b+1). The same (H) with d0, C and T proves connectivity. If every reduced step vanishes, D=d0 and the single lower-threshold-1 base suffices. This exhausts b<B.

## 7. Pure equal maximum cross weight

Finally b=B, d0=B^2-1 and N>= (k-1)d0+W. If W=0, D=d0 and its lower-threshold-1 step suffices. Otherwise each extra slot (u,v) gives g=Bv-u in (0,d0), thresholds (u,Bv), and its complement f=d0-g>0, thresholds (1,f+1), by comparing (1,B) with (u,v) plus B-v opposite-unit slots. As above all are available, gcd D, with C=max extra u<=min(B,W), T=d0+1. If any g>=d0/2, choose f<=d0/2 and apply (L).

If every g<d0/2, choose any one of them, g, and its complement f. This forces B>=3 (when B=2 the only possible g=2 exceeds d0/2). Thus f>d0/2>=2B-2>=2C-2. Retain all g_j and the one f, with gcd D (since g+f=d0); all steps are <=f. Choose a reservoir of count >=C, which exists because N>= (k-1)d0+W>k(C-1). Concentrate other counts >=C via g into [C,C+g-1], leaving small positive counts alone. The reserve satisfies
    R >= N-(k-1)*(C+g-1)
      >= (k-1)*(f-C+1)+W
      >= f+C.
Lift every low positive count by f, keeping donor >=C, then normalize by g. This is possible because f>=2C-2 and each low positive count plus f is >=C. Once every active count is >=C, select a deterministic reservoir and concentrate again. Now any retained step can be transferred from the reservoir to a chosen active nonreservoir label, keeping donor >=C since all sizes <=f, and all lower thresholds <=C. Return g-steps to keep the count in [C,C+g-1]; after each normalization the same reserve bound holds. Using the gcd subgroup modulo g and the representative in [C,C+D-1], canonicalize every positive nonreservoir count. Thus all same-signature source contents connect in this last case too. This argument replaces the former additive-unit requirement even in the pure maximum cross regime.

## 8. Count and reconstruction consequence

By visibility and signature invariance the connected source classes found above extend to exactly one bipartite component per feasible signature. For support size r>=1 there are D^(r-1) residue assignments satisfying the total congruence, so the formal signature count is
    sum_{r=1}^k binom(k,r) D^(r-1) = ((1+D)^k-1)/D.
The least-positive representatives of such a signature sum to some M<=kD; it is feasible iff M<=N. For mixed cross weights, D divides a nonzero weight difference of magnitude <=B-2, so N>=kD. For unequal pure cross weights, the bound in Section 5 yields N>=k(ac-1)>=kD. For equal pure cross weights D divides d0=b^2-1 and N>= (k-1)d0. If D<d0, then D<=d0/2 and N>=kD. If D=d0, an infeasible congruent M would have to be >=N+D>=kD, so the only exception is N=(k-1)d0 and M=kD. The latter is exactly the full-support all-zero residue signature; equality for N requires b=B, W=0, and m=V. It is one absent signature, not a component.

Consequently alignment holds iff c=1 modulo D: if so a=1 modulo D too, and equal-content vertices have identical signatures. Otherwise the Boolean assignments F(x)=1 iff x_1=1 mod D and G(y)=1 iff y_1=c mod D agree on every edge but differ, for example on a content with first coordinate 1. Since D divides ac-1<=B^2-1, any nonaligning pairing exhibits a nonidentity residue-unit symmetry of the original multiset, by the congruence for every slot and the equal margins. Conversely any such multiset symmetry gives a pairing by matching residue classes, and the same Boolean witness. Pairings with a common unit align by the earlier lexicographic theorem at V. This proves the claimed exact shape criterion for every nonbinary alphabet, uniformly in B and with no stock slack.

## 9. Verification status

The seven scalar arithmetic bounds (mixed_stock, unequal_cross, half_cross, small_complement, small_default, high_reserve, gap_covers) in [NoCommon39.lean](../sims/NoCommon39.lean) compile in Lean 4.36.0-rc2 with only propext, Quot.sound and (for grind proofs) Classical.choice. The packing/transfer, connectivity, gcd and counting arguments above are analytic and are not represented as fully formalized. This supersedes the k>=3 no-common gap left by the two preceding A39 notes; the general k=2, B>=4 visibility boundary and individual-shape thresholds below V remain open. No original-solution count increment.
