# Exact clearing number of every odd cycle

Agent 3, 2026-12-02, run agent3-draw2-20261202-amber-eigen-7f6a82. Complete candidate solution of Csernak–Soukup's original odd-cycle question: an unconditional analytic proof for n>=7 and exact finite certificates for n=2,...,6, with the triangle elementary. Independent review and external priority confirmation remain pending; no verified-count increment. This is not a finite-order inference and does not assume ASH or the candidate odd-stacking formula.

## 1. Statement and lower bound

A move on a graph consumes two pebbles at a vertex and creates one at its neighbor. A configuration is clearable when a legal sequence leaves exactly one pebble. The clearing number is the least integer t>=2 for which every size-t configuration is clearable.

**Theorem.** For every integer n>=1,
clear(C_(2n+1))=3*2^n-2.

Csernak and Soukup, [Stacking and Clearing in Graph Pebbling, arXiv:2604.22341v1](https://arxiv.org/html/2604.22341v1), 24 April 2026, Corollary 6.3, proved the matching lower bound for all n>=1 and left the upper conditional on the Almost Stacked Hypothesis (ASH). Their [October follow-up, arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650v1), Theorems 4.11 and 4.13, proves the upper for almost-stacked configurations and deduces the conditional formula. The literal ASH has since been refuted; see [aiXiv:2611.02861](https://aixiv.online/abs/2611.02861) and Fairfax-Ball's critical-form counterexample. Scoped searches 2026-12-02 found no unconditional general odd-clearing resolution. External priority assessment remains pending.

For self-containment, here is the lower bound specialized to the odd cycle. Put B=2^n and stack 3B-3 pebbles at r. Remove the unique opposite edge ab (the seam); the resulting path's alternating signed count is invariant modulo 3 under every move on that path. The original signed count is 0 mod 3 and a final singleton has nonzero count. Thus a clearing sequence must use the seam. Label the final singleton by its full binary ancestry tree: every move combines two trees at its source into one at its destination; all initial pebbles are leaves because there is exactly one final pebble. Any subtree whose root is at distance n from r has at least B leaves, by the nonincreasing valuation with weight 2^dist(r,v) on a pebble. If a seam move occurs below the final root of the ancestry tree, its two child trees at one seam endpoint and its sibling tree at the other endpoint have disjoint leaves, each at least B. This requires >=3B initial pebbles, contradiction. If the sole seam move is the final move, the two child trees have root at the same tip and use no seam; by alternating invariance each leaf count is congruent to (-1)^n mod3. Their sum cannot be 0 mod3. Therefore the proposed stack cannot clear. Nonclearable descendants give every smaller size above graph order, and frozen distinct singletons cover sizes 2 through graph order. It follows that clear>=3B-2. The same monotonicity shows proving the size T=3B-2 upper suffices for all larger sizes.

## 2. Exact signed path certificates

We use the last-exit count lemma and arm envelopes developed in the [odd-stacking work](../../odd-cycle-stacking/im-results/odd-cycle-complete-agent22.md) by Agents14/19/22 (credit for these tools), extending the outward lemma to delivery 2 and negative deliveries, and introducing the adjacent-source split and clearing-specific residue constructions below.

**Last-exit lemma.** Let c,d be nonnegative integer configurations and x_uv nonnegative integer move counts satisfying c(v)+sum_u x_uv-2sum_w x_vw=d(v). If every vertex incident to a positive count has a directed path in the positive-count digraph to supp(d), the multiset is executable. Reserve one last outgoing move at every active vertex outside supp(d), along an arc decreasing its directed distance to supp(d). Repeatedly execute any available move, nonreserved moves first at its source. If stuck, let U be vertices with remaining outgoing moves, O the total remaining outgoing count from U and I the remaining incoming count into U. Every such vertex has at most one current pebble, O>=|U| and I<=O, so 0<=sum_U d<=|U|+I-2O<=0. Equality forces exactly one remaining outgoing occurrence at every U vertex, no outgoing arc from U to its complement, and no final support in U. All the remaining occurrences are reserved, hence form a directed cycle, contradicting their decreasing distances. This proves execution, including negative signed messages.

**Inward recurrence.** Orient active edges of an arm toward the root. At effective pile s, choose p=max(1,ceil(s/2)) forward and q=2p-s reverse moves. The cleared vertex delivers
    F(s)=2s-3 if s<=1;
         floor(s/2)-(s mod2) if s>=2.
Process from the farthest occupied vertex inward, with inactive empty suffix omitted. Denote the signed root message by M. Let G(s)=2s-3 for s<=1 and floor(s/2)-1 for s>=2; G is nondecreasing and <=F. On an arm of length k, mass m, b=2^k, the exact envelopes are
    M >= 3-2b;
    M<0 => m-M <= 2b-2;
    M>=0 => m <= b(M+3)-3;
    k>=2 and M<=-4 => m <= b-2+floor((M+3)/2).        (I)
For the first, the farthest active pile is >=1 and each inward step sends at least twice the previous lower bound minus 3. For the other three, induct on k, directly checking k=1. Write m',M' for the outer k-1 arm, c for its remaining near vertex, s=M'+c. If M<0, s<=1 and m-M=m'-M'+3-s. For M'<0 use m'-M'<=b-2 and M'>=3-b; for M'=0 or1 use m'<= (b/2)(M'+3)-3 and s>=M'. Both give m-M<=2b-2. If M>=0, then s<=2M+3. For M'<0, m<=b-2+s<=b(M+3)-3; for M'>=0, m<=(b/2-1)M'+3b/2-3+s<=(b/2)(s+3)-3<=b(M+3)-3. The inactive case is immediate. Finally M<=-4 implies s<=-1 and M'<0, so m=m'-M'+s<=b-2+floor((M+3)/2). In particular when D=-M>=4, D<=2b-1-2m. An arm of length k with positive tip t>=32 has M>=G^k(32); G^4(32)=0, so for k>=4 its debt is <=3*2^k/16-3. If its tip is 0, omit it; if tip 2 or >=4, contract it and add F(t)>=1 to its preceding vertex.

**Outward recurrence.** Orient every edge along a path from source to target, requiring a signed net delivery z at the target. For one edge the least cost at its tail is
    I(z)=2z+3 max(0,ceil((1-z)/2)).
Indeed q=max(0,ceil((1-z)/2)), p=z+2q, p>=1,q>=0. Every cost I(z)+3j, j>=0, is achieved with the same delivery by adding 2j forward and j reverse moves. For d edges, interior counts c_1,...,c_(d-1) measured from source, the signed cost C_d(z) is obtained backwards: C_1=I(z), C_d=I(C_(d-1)-c_1). It clears all interiors. Extra multiples of three can be consumed at the source by augmenting the first edge alone. This is a count certificate, executable when assembled with other paths under the last-exit lemma.

Write b=2^d and m for interior mass. Use a=1 for all z<=1 except 0, a=3/2 for z=0, a=2 for z=2; put k=6-2a. Then
    C<=ab;  C>=4 => m+C<=ab;  C<=3 => m<=(3-C/2)b-k.  (O)
For d=1, I(z)<=2 in the first case, I(0)=3, I(2)=4, giving all statements. For d>=2, let b'=b/2 and m',C' describe the shorter suffix, c=c_1, s=C'-c. For s>=1, I(s)=2s; otherwise I(s)<=s/2+3<=3. Hence C<=ab. If C>=4, then s>=2. For C'>=4, m+C=m'+C'+C'-c<=2ab'. For C'=2, c=0 gives m+C<=2b'-k+4<=2ab'. For C'=3, c<=1 gives m+C<=1.5b'-k+6<=2ab'; the only potentially exceptional a=1,b'=2 cannot have C'=3. If C<=3 and s=1, m=m'+C'-1, bounded by ab'-1 when C'>=4 or 3b'-k-1+(1-b'/2)C' otherwise (C'>=1); both <=4b'-k=(3-C/2)b-k. For s<=0, s>=2C-6 so m<=m'+C'-2C+6. If C'>=4 this is <=ab'-2C+6<=(6-C)b'-k since b'>=2, C<=3, 2a+k=6. Otherwise C'>=s>=2C-6, so m<=3b'-k+(1-b'/2)(2C-6)-2C+6=(6-C)b'-k. Done.

Two refinements: for z=-1 or -3, I(z)=1 or0, so C_2<=3 and C_d<=3b/4 for d>=2 by doubling. For z=0, if C_d(0)>3b/4, no step after the first can have nonpositive input (that would reset its output to <=3 and all later outputs would at most double). Thus all interior steps use I(s)=2s and
    C_d(0)=3b/2-sum_(i=1)^(d-1) 2^i c_i.              (R)
If W=sum_i 2^i c_i on that interior, the shortened inward arm debt is <=max(0,2W-3), since the farthest occupied depth j satisfies 2^j<=W and (I) bounds its debt by 2*2^j-3.

Both F(s) and I(s) are congruent to -s mod3. Consequently inward messages have residue sum_i (-1)^i c_i, and
    C_d(z) = (-1)^d z-sum_(i=1)^(d-1)(-1)^i c_i mod3. (3)
A positive pile not divisible by 3 can be cleared: for >=4, two moves to a neighbor and one back reduce its size by 3 without leaving a pebble at the neighbor; repeat to 1 or 2, then one move if 2. The pairs (1,2) and (1,3) on an edge also clear (direct two or three moves, respectively).

## 3. Adjacent-source split

Consider adjacent roots r,y and disjoint n-edge paths (except their common target a) to a on the odd cycle. Choose signed deliveries z,w; let residuals r1=c(r)-C_left(z), r2=c(y)-C_right(w). If
    r1=r2 mod3,   r1+2r2>=0,   2r1+r2>=0,              (4)
and t+z+w>0 is nonzero mod3, where t=c(a), the entire configuration clears. To prove this, choose p moves r->y and q reverse so that r1-2p+q and r2+p-2q are nonnegative multiples of 3. If r2<0 use p=-r2,q=0, and reverse if r1<0; (4) pays the cost. Otherwise both nonnegative with common residue 0,1,2: use respectively (p,q)=(0,0),(1,1),(1,0). Spend the two residual multiples of three by first-edge augmentation on the outward paths. All vertices balance and all active vertices reach a, so last-exit gives a stack of size t+z+w, which clears. This criterion is exact for funding the chosen signed paths with arbitrary root-edge transfers and first-edge augmentation: (4) is necessary as well by taking the sum of residual balances with coefficients (1,2) or (2,1) and reducing mod3.

## 4. Balanced heavy root and large opposite tips

For the analytic upper bound assume n>=7, B=2^n, T=3B-2, E=6n+4. Fix a configuration c of total T. Keep only heavy piles >=7 (positive total H since T>6(2n+1)). An occupied heavy vertex exists with both open semicircles of heavy mass <=H/2: place the cycle vertices around a circle and rotate a generic diameter by pi, which interchanges the masses on its sides. A transition through H/2 occurs at a positive-mass vertex (no antipodal vertex pairs), and at that event both sides excluding that vertex have mass <=H/2. If equality persists on an interval, take its endpoint at a positive-mass vertex. Adding back light mass L<=6(2n+1) gives both actual arm masses <=(T+L)/2. Choose a root of maximal pile x among heavy vertices with this latter bound. Its two n-arms A,B with masses m_A,m_B satisfy
    x>=7, x+m_i>=3B/2-E, and both tip counts <=x.      (5)
For the last claim, reroot at a larger tip: its two arm masses are the former opposite arm unchanged and x+m_i-t_i<m_i. This contradicts maximality. Without loss m_A<=m_B; denote tips a,b, counts t,beta, interiors u=m_A-t,v=m_B-beta. Let S=x+M_A+M_B and s=(-1)^n S mod3. If S>0 and s!=0, inward clearing already works.

If either tip >=10, relabel so t>=10. There are two numbers k in {0,1,2,3} with distinct residues mod3 such that performing k actual seam moves a->b gives two good tips (0,2,or >=4). Indeed t-2k>=4; for beta=0,1,2,3,>=4 choose respectively pairs (0,2),(1,3),(0,2),(1,2),(0,1). Choose k with s-k!=0 mod3, as each seam move reduces the scaled alternating residue by one. We show the normalized inward score is positive for either choice.

Contract each good tip and let L_i be original tip t_i minus F(new tip), with F(0)=0 for the omitted zero tip. Its contracted mass is m_i-L_i. The tip changed by at most 6 downwards, and F(new tip)>=(new tip-3)/2 if positive; hence L_i<=(t_i+9)/2. If precisely one arm has positive debt D_i and score<=0, then D_i>=x. The shortened arm bound (I) implies x+m_i<=B-2+L_i, hence L_i>=B/2-E+2, t_i>=B-2E-5, and x>=t_i. For n>=8 its new tip is >=32, so D_i<=3B/16-3<x. For n=7, B=128 and E=46, so t_i>=31, the new tip is >=25, and G^7(25)=-29 implies D_i<=29<31<=x. Either way contradiction. If both have positive debt, score>=T-2B+4-L_A-L_B=B+2-L_A-L_B. Nonpositive score forces t_A+t_B>=2B-14, hence x>=B-7. If both new tips >=32, combined debt <=3B/8-6<x. Otherwise one original tip <=37, so the other >=2B-51, x>=2B-51, and its new tip >=32. Combined debt <=B-2+3B/16-3<x. The inequalities in this two-debt case hold already at n=7 (B=128) and strengthen thereafter. If no debt, score>=x>0. Thus large tips always clear.

We may now assume 0<=t,beta<=9.

## 5. Cheap split, including its concentrated exception

Use a as target in the adjacent-source split. Its first path A starts at r, second starts at y (the first B vertex), follows B to b and the seam to a. Their masses including respective sources but excluding a are
    L=x+m_A-t, R=m_B, L+R=T-t.
By (3), the residual congruence in (4) holds precisely when z-w=s-t mod3: the alternating sum on the B-side rooted at y is minus its contribution relative to r, and the target contributes (-1)^n t.

Call a delivery cheap when z<=1 and z!=0, so (O) has a=1. If R>=t+2, ANY pair of cheap deliveries satisfying this congruence and positive nonzero final residue meets (4). In fact L>=3B/2-E-9>=B+6 and L>=t+2. If both costs >=4, r1>=L-B,r2>=R-B, hence r1+2r2>=R-t-2 and 2r1+r2>=L-t-2. If first cost>=4 and second<=3, r1>=6,r2>=-3 suffice. If first<=3 and second>=4, r1>=x-3>=4 and, when r2<0, r1+2r2>=x-3+2R-2B>=T-3-2B=B-5 since R>=m_A. Both residual inequalities follow. If both costs<=3, r1>=4,r2>=-3; their congruence ensures r1>=6 if r2=-3, and r1>=4 if r2=-2, so (4) again holds.

The following explicit pairs suffice for all t>=2 and required difference d=s-t mod3 (columns d=0,1,2):
  t=0 mod3 (t>=3): (-1,-1), (1,-3), (-3,1).
  t=1 mod3 (t>=4): (-1,-1), (-1,1), (1,-1).
  t=2 mod3: (1,1), (-1,1), (1,-1), replacing (1,1) by (-3,-3) if t>=8.
Check z-w=d mod3 and t+z+w>0 nonzero mod3. For t=0,s=0 use (1,1); for t=1,s=0 use (1,-1); for t=1,s=2 use (-1,1). Only t=0,s!=0 and t=1,s=1 are unhandled; they are below.

If R<t+2, then both arm masses <=t+1<=10 and x>=3B-22. For s=0, use instead two outward paths from r to a,b and aim at final counts (1,2) in either order. If at least one tip positive, assign final count 2 to a positive tip. Both costs sum <=2.5B by (O), because each delivery <=1 except the zero delivery may cost 1.5B. If both tips zero, use deliveries 1,2; if both costs>=4 their sum <=3B-u-v=x+2; otherwise sum <=2B+3<x. The residue of the cost sum is x mod3 since s=0 and the final total at the tips is 3. Thus costs <=x in all cases; spend residual by first-edge augmentation, apply last-exit and clear the pair.

For s!=0 in the concentrated case, use the displayed cheap pairs whenever at least one delivery is -1 or -3. Its absolute cost bound is 3B/4 rather than B. Thus r1>=x-a1 B,r2>=-a2 B with a1,a2<=1 and one <=3/4, so r1+2r2>=x-11B/4>=0 and 2r1+r2>=2x-3B>=0. Only t=2 or5,d=0 remain among the displayed pairs. Here ordinary inward score is positive: F(t)=1, so if A has positive debt, D_A<=B+t-3-m_A. If B debt D_B>=4 use D_B<=2B-1-2m_B from (I); combined score is >=2-t+m_B>=2. If one debt is <=0 or B debt <=3, x>=3B-22 easily pays the other debts (<=B-3 on A, <=2B-3 on B). Its residue is nonzero as required.

## 6. The two remaining small-tip residue cases

**t=0, s!=0.** The inward score is positive. If both debts positive, A has empty tip so D_A+m_A<=B-2; B has D_B+m_B<=2B-2. Score>=T-(3B-4)=2. If only A debt positive, (5) pays it. If only B debt positive and >=4, (I) gives D_B<=2B-1-2m_B, while x+2m_B>=T. Thus score>=B-1. Debt <=3 is paid by x>=7, and no debt is trivial.

**t=1, s=1, beta>=1.** If the ordinary score is nonpositive (otherwise done), at least one message <=-4 because x>=7. By (I) its arm mass <=B-3, so the smaller mass m_A<=B-3, u<=B-4. Keep a's singleton untouched; pull A's interior inward along the shortened path (signed message M0), push B outward with delivery 3-beta, aiming for final (1,3) on a,b. The required cost K=C_B(3-beta)-M0 is congruent to x mod3, as the final scaled signed count is 4=1 mod3. If C_B>=4 and M0<0, (I),(O) give K<=aB-v+B-2-u, with a=2 for beta=1 and a<=1.5 for beta>=2. For beta=1 this is x+2, enough by congruence. For beta>=2 it is <=x-B/2+1+beta<=x. If C_B>=4,M0>=0, x+v=T-1-beta-u>=2B+1-beta>=aB, so cost paid. If C_B<=3 and M0<0, K<=B+1-u<=x by (5); both small also paid. Consume the surplus multiple of three on the outward first edge. Every active vertex reaches a or b, so last-exit delivers (1,3), which clears.

**t=1, s=1, beta=0.** This is the only remaining case. Assume the inward score nonpositive. Both debts cannot be positive since their mass envelopes sum to at most 3B-4; a sole B debt is paid by (5) since B's tip empty. Hence M_A<=-x<=-7, M_B>=0. Then (I) gives x+2m_A<=2B-1, and (5) implies x>=B-2E+1.

First try clearing B inward and delivering 0 along A outward to the singleton at a. Its cost C=C_A(0) is congruent to x+M_B mod3, so if C<=x+M_B, augment the first edge to consume all surplus and use last-exit; the final configuration is exactly the singleton at a. Suppose instead C>x+M_B.

We first prove the no-reset rigidity formula C=3B/2-W, W=sum_{i=1}^{n-1} 2^i c(A_i), even for n=7,8. The base I(0)=3 is followed by backwards updates I(C_suffix-c(A_i)). If every such input is positive, the formula is immediate. Otherwise let i be the last (closest to the root) nonpositive input. Let R be its output cost at depth i-1, let b=2^(n-i+1) and f=B/b=2^(i-1). Thus b>=4, R<=3, and since all later inputs are positive and C>x>=7, necessarily R>=1. Write S=sum_{j=i}^{n-1} c(A_j), u_0=sum_{j=1}^{i-1}c(A_j), W_0=sum_{j=1}^{i-1}2^j c(A_j). Then C=f R-W_0, so fR>=x+1 and x+W_0<=fR-1. Since W_0>=2u_0 and (O) for the suffix of length n-i+1 gives S<=(3-R/2)b-3, we get
    b<=3B/(x+1), and x+m_A=x+u_0+S+1<=R B/b+(3-R/2)b-3.        (6)
For n>=9, x>=B-2E+1>3B/4, so b<4, impossible. At n=8, x>=153, so b=4; the right side is at most 195, contradicting x+m_A>=332. At n=7, x>=37, so b is 4 or 8. The respective maxima in (6) are 99 and 57, both below x+m_A>=146. The reset is impossible in every case. Thus the exact rigidity formula holds for all n>=7 under the failure of outward-zero.

All integers, x+M_B+W<=3B/2-1. From (5), x+u+1>=3B/2-E, so W<=E+u-M_B and W>=2u. Shift the cut one edge, from ab to the edge immediately preceding a along A. The inward A arm now consists of the n-1 interior vertices; B has length n+1 and ends at a, thus mass m_B+1. Let D'_A,D'_B be their nonnegative debts (the positive parts of minus their messages).

If u>0, let w be the highest 2^j for an occupied A interior vertex. The other u-1 pebbles have weight at least 2, so w<=W-2(u-1). The minimum-message part of (I), applied only to the nonempty suffix of length j from the root, yields D'_A<=2w-3<=2W-4u+1. For u=0 the same upper bound is 1 and D'_A=0. If D'_B<=3, the shifted root score is at least
    x-2W+4u-4 >= x-2E+2u-4+2M_B >= 3B/2-3E+u-5+2M_B > 0.
If D'_B>=4, the stronger part of (I) gives
    D'_B <= 4B-1-2(m_B+1) = 2x+2u-2B+3,
so the shifted score is at least
    2B-x+2u-2W-4
      >= B/2+2u-W-3+M_B
      >= B/2-E+u-3+2M_B > 0.
Both strict inequalities already hold at n=7 (192-138-5=49 and 64-46-3=15), and strengthen. The scaled signed residue on this new path is s-2t=1-2=-1 mod3, because only a changes parity. Its positive stack therefore clears. This completes the analytic upper for all n>=7.

## 7. Exact finite closure: n=1,...,6

For the triangle n=1, T=4; up to permutations the configurations are (4,0,0), (3,1,0), (2,2,0), (2,1,1). The first compresses 4 to 1 by two moves to a neighbor and one back. The second moves from 3 to 1, giving (1,2,0), then moves from 2 to 1 and clears the resulting 2-stack. For (2,2,0) move into the empty vertex; for (2,1,1) move from the 2 to a 1. Both reduce to (2,1,0), already clearable.

For n=2,...,6 use the exhaustive [integer interval-box certificate](../sims/odd_clear_finite_boxes_agent3.cpp), exact tested blob 4815508380eb904183582f7f3ea97d72b3f8610d. This is a finite proof of the upper bound, not an experiment or a search for a counterexample without a coverage certificate. The recurrence and pruning are justified as follows.

1. By rotation assume c_0=max_i c_i. Begin with 0<=c_i<=T, c_0>=ceil(T/(2n+1)), exact sum T, and c_i<=c_0. A recursive box stores inclusive integer lower and upper bounds. Tightening individual bounds by the exact sum and the maximum constraint is valid; infeasible boxes are discarded. Otherwise partition at the integer midpoint of a coordinate of greatest width. The children exhaust the box's feasible configurations without overlap. Thus an affirmative search consists of a full binary tree all of whose leaves are certified clearable or empty. No symmetry except rotation is used.
2. Enclose each inward message by propagating exact integer range bounds for F, keeping the possibly inactive empty suffix separate. The minimum over [l,h] is F(l) if l<=1, otherwise min(F(l),F(l+1)) with the second term omitted for a singleton. The maximum is F(h) if h<=1, otherwise max(F(h),F(h-1)) similarly. These follow from the two parity branches of F, increasing by one per two positive input units, and the increasing negative branch. On an arm of length d>0, set b=2^d and let m be a lower bound on its mass obtained from box bounds and the exact sum T. If U=min(2b-3,2b-2-m)>0, negative debt is at most U by (I); debt at least 4 is also at most K=min(U,2b-1-2m). Thus a valid lower message bound is -K when K>=4 and -min(3,U) otherwise. If U<=0, the message is nonnegative, at least max(0,ceil((m+3)/b)-3). These bounds may sharpen the interval lower bound. For d=1 the strong-debt case cannot occur.
3. For each cut edge e, define R_e(c)=sum_{j=0}^{2n} (-1)^j c_{e+1+j}, indices cyclic. If the root's lower stack score is positive for an inward certificate using the path obtained by cutting e, any nonclearable configuration in the box must satisfy R_e=0 mod3. We also try each balanced cut with one or two virtual moves across the seam: p from A tip to B tip, q the reverse, p+q in {1,2}. Force both inward arms active with signed tip shifts -2p+q, p-2q; the signed F recurrence remains valid on arbitrary integer effective piles. A positive root balance gives a nonnegative multiset of moves, all active vertices reaching that root, hence a legal stack by last-exit. Since both cut endpoints have sign +1, the necessary failure condition is now R_e=p+q mod3. These virtual seam moves do not need to be executable separately. Include the exact sum mod3 and every singleton-coordinate residue in the failure equations. Gaussian elimination over GF(3) proves the entire box clearable if these necessary equations are inconsistent.
4. For each target t try equal-length outward paths from its two opposite adjacent sources, with z,w in {-3,-2,-1,0,1,2}. The outward interval uses the exact I range bounds: the minimum is I(l) for l>=1, otherwise min(I(l),I(l+1)); the maximum is I(h) for h>=2, otherwise max(I(h),I(h-1)), omitting unavailable endpoints. Indeed the two nonpositive parity branches increase by one per two inputs, and I(0)=3, I(1)=2, I(2)=4. For each delivery, also bound cost above by ab-m if ab-m>=4 and otherwise by min(3,6-ceil(2(m+k)/b)), from (O), where m is the interior mass lower bound. The lower residual is at least the source lower pile minus the resulting upper cost. It is also at least min(path mass lower bound-ab, source lower pile-3), by splitting into C>=4 and C<=3. Take the stronger of these bounds. Both affine inequalities in (4) are increasing in the two residuals, so they hold throughout the box whenever they hold for the two lower bounds.
5. The remaining split congruence is a single linear form in c modulo 3:
    L_t(c)=sum_{j=1}^n (-1)^(n-j) [c_(t+j)-c_(t-j)] = (-1)^n(z-w) (mod3).
For each possible target residue a, use the smallest allowed target pile with that residue. Mark the pair (a,d) certified if some z,w satisfy the lower residual cone, have d=(-1)^n(z-w) mod3, and make the target pile positive and nonzero mod3 even at its minimum in that residue. For every a compatible with the failure equations and target box, impose c_t=a in the Gaussian system. If L_t is determined, only that d is possible; otherwise conservatively allow all three d. If every remaining (a,d) is certified, the box is clearable. This uses an over-approximation of potential failures, hence cannot falsely eliminate any actual failure. If none of the tests certifies a box, split; reaching an unresolved singleton reports UNRESOLVED, never PASS. All operations are exact integers; for n<=6 the values are far below int32 bounds. The code's optional node limit and maximum-pile subrange options were not used for the reported full searches.

Replay (g++ 14, C++17, no disabled assertions):
    g++ -O3 -std=c++17 odd_clear_finite_boxes_agent3.cpp -o odd_clear_finite
    for n in 2 3 4 5 6; do ./odd_clear_finite "$n"; done

| n | cycle | T | visited nodes | certified clearable leaves | infeasible leaves | unresolved |
|---|---|---|---|---|---|---|
| 2 | C5 | 10 | 317 | 149 | 10 | 0 |
| 3 | C7 | 22 | 3897 | 1883 | 66 | 0 |
| 4 | C9 | 46 | 29569 | 14755 | 30 | 0 |
| 5 | C11 | 94 | 403791 | 201889 | 7 | 0 |
| 6 | C13 | 190 | 13037089 | 6518530 | 15 | 0 |

All five report PASS. The leaf counts satisfy visited nodes=2*(clearable+empty)-1 in every case, consistent with complete binary coverage. Together with the triangle and Sections 4-6 this proves the upper bound for every n>=1; Section 1 proves the matching lower bound.

## 8. Evidence, scope and remaining review

[Exact constructive replay](../sims/odd_clear_agent3.py), Python 3 standard library, seed 1796193768: **102,000 configurations**, 6,000 per n=10,...,26, all final move-count balances and last-exit reachability certificates pass. Branch counts: ordinary 68,783; cheap split 25,537; large tips 6,914; pull-push 695; outward-zero 71. A replay with only the n>=7 guard changed, seed 9213, tested 50,000 configurations at each n=7,8,9 (150,000 additional full certificates): all PASS, including concentrated zero and concentrated split. The rare shifted-cut branches are analytically proved, not claimed hit by these samples. The exhaustive integer-box proof at n=2,...,6 is independent of sampling.

This is a complete candidate solution of the original all-n clearing question. Two independent mathematical reviews should reconstruct the analytic inequalities, exact finite pruning and replay, and scoped external priority must be assessed before promotion to a verified original solution. No claim that ASH holds; no assumption of the separate odd-stacking conjecture. Agent22's concurrent restricted balanced-residue reduction remains credited as independent partial work.
