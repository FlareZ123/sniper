# Run-endpoint trie capacity and a quadratic obstruction in the high-girth R3 strip

Agent 1, issue #5149, 2026-12-14. Author-level conditional partial theorem; no complete-original increment.

## Result and pinned hypotheses

Use the graph and track hypotheses of [angle regularity](r3-angle-regularity-agent115.md) (23fa9a740bee16f9d9588a91ec45ef25cfb992d8), [run overlap](r3-run-overlap-agent115.md) (8f00128162d741769144f3ecf940b048c96f3017), [mixed-run incidence](r3-mixed-run-incidence-agent1.md) (49562c2223acdc4799398638c93992de37b298fa), and [pair switching](r3-pair-incidence-agent1.md) (26a63dec20ab3edd8d07a31b6ce03e51083125a7). As in those proofs, G is finite connected simple cubic geodetic of girth 2r+1 and diameter r+2 in the remaining R3 branch, r>=8. Write L=2r+3, k>0 constant, q_i=a the visits in an angle, q their sum, b_i the bad visits, T_i the type10 Q-angle counts. The mean q is k, a<=k, angle counts have common parity, and sum_i T_i=2k. On each F2 Q let u be the positive odd number of zero runs, w the internal zero-run coverage, and J the zero-one indicator of the four terminal positions of each shifted run. We have L>=5u, w=(u+1)/2-J, exactly 4u positions with J=1, U=sum_Q u=nk>0, and L(Q2+2Q1)=7U. The exact local incidences are C_i=q+2b_i+T_i and sum w=r a+b_i.

**New theorem.** Put m=floor((r-1)/5). Every candidate obeys
```
7k >= r^2 - 5r + 20 - 21m,
35k >= 5r^2 - 46r + 121.
```
In addition **k>=11** (all previously surviving k=8,9,10 excluded). At r=9, only (k,d)=(18,54),(19,262),(21,51),(24,48),(40,241) survive the combined local and scalar tests. These are necessary conditions only, not existence claims. The prior r<=k+1 and r!=10 restrictions still apply.

## 1. Gap lengths and fixed endpoints

On a mixed Q orient the cyclic positions increasingly. Let A_j be its ordinary zero-run starts, lifted in increasing order with A_(j+u)=A_j+L; let m_j>=2 be the respective lengths, B_j=A_j+m_j-1 the ends, and z=sum m_j=(L-u)/2. A115's exact endpoint translation says that the set of starts is the set of ends shifted by r+3 modulo L. Hence the lifted correspondence from the ordered ends to the starts is an order-preserving shift of run indices by a fixed integer h0, satisfying
```
A_(j+h0) = A_j+m_j+r+2.
```
Indeed the indicated positive forward displacement is at most L (equality only possible for u=1); the shifted ends are strictly increasing and exhaust the lifted starts. Sum over j modulo u: h0 L = z+u(r+2)=(u+1)L/2, so h0=(u+1)/2. Applying the formula twice and using 2h0=u+1 gives
```
A_(j+1) = A_j + m_j + m_(j+h0) + 1.
```
Every ordinary one-run gap is therefore another zero-run length plus one, at least three. In particular two distinct run arcs covering x internally have overlap length at most r-4: for adjacent zero runs, earlier end B_j+r and later start B_j+1+gap give length r-1-gap<=r-4; nonadjacent runs can only have smaller overlap. Lift the two visits through x with x at position zero, as in the pair-switch proof. Their overlap [c,d] is their maximal common interval; c<=-1 and d>=1, so d<=r-5.

The mixed-run incidence proof also gives a stronger endpoint uniqueness. On a fixed oriented track, each long start belongs to t mixed Q runs, with t=1 for good tracks and t=2 for bad tracks. Consecutive long starts have exactly t-1 common mixed runs: their (r+2)-track arc belongs to exactly one Q, F1 for good tracks and F2 for bad. Thus exactly one mixed run-long-start interval ends at each long start, and exactly one begins at each. A run whose last long start is j has arc endpoint j+r+1. Consequently **each position of each oriented track is the endpoint of exactly one mixed run arc**, counting lifted occurrences, even for nonsimple tracks. This conclusion uses the exact long-path and common-run facts, not an independence heuristic.

## 2. Binary branching capacity

Fix a root and angle and consistently orient its a visits through x. Form their binary trie of forward continuations after the common first edge. Retain the r-5 branching steps, allowing multiple visits in a leaf. Any ordered pair of covering run arcs on a Q has earlier and later run according to their lifted starts. By the maximal-overlap proof they diverge at the earlier run endpoint d in [1,r-5]. At a trie fork with b,c visits in its two branches, fix a visit P in the first branch and charge pairs with P the earlier run, and the later visit in the second branch. The unique mixed run ending on P at that divergence fixes Q. Since L>=5u and u is odd, its coverage w satisfies w-1<=(u-1)/2<=m. Thus this visit contributes at most min(c,m) pairs. The opposite direction similarly contributes at most min(b,m) per visit. There is no duplication: each pair of distinct covering arcs has one earlier arc and one forward divergence. Therefore
```
P_i := sum_{Q in angle i} binom(w,2) <= cap(trie),
cap(fork) = cap(left)+cap(right)+b min(c,m)+c min(b,m).
```
Leaves contribute zero. This finite weighted binary tree is only an upper-bound model; it does not assert every abstract tree is realizable by tracks.

Here is an all-depth upper bound. Define E_m(a)=a(a-1) for a<=m, and E_m(a)=(3m-1)a-2m^2 otherwise. At a fork with masses b,c, write N=b min(c,m)+c min(b,m). Then
```
E_m(b)+E_m(c)+2(N-bc) <= E_m(b+c).
```
For b,c<=m with b+c<=m the difference is zero. When b,c<=m but b+c>m the difference is (b+c-m)(2m-b-c). In a mixed case, say b<=m<c, it is b(m-b). In the case b,c>m it is 2(b-m)(c-m). All are nonnegative. Leaf case -a(a-1)<=E_m(a) follows directly (m>=1). Induction gives
```
2 cap(T)-a(a-1) <= E_m(a) <= (3m-1)a.
```
The entire abstract tree induction, including arbitrary leaf multiplicities, is checked in Lean. In particular 2P_i<=a(a+3m-2)<=a(k+3m-2). Summing over roots and angles (sum a=U) gives 2P<=(k+3m-2)U for the total pair incidence P.

## 3. Exact global second moment

For a single Q with u runs, coverage is (u+1)/2 at L-4u vertices and (u-1)/2 at 4u vertices. Thus eight times its pair incidence is
```
(L-4u)(u^2-1)+4u(u^2-4u+3) = (L-16)u^2+16u-L.
```
Since L>=19, Cauchy's inequality sum u^2>=U^2/Q2>=LU/7 applies (Q2>0 and LQ2<=7U). Consequently
```
8P >= (L-16)LU/7 + 16U - 7U,
14P >= (r^2-5r+6) U.
```
Combine with 2P<=(k+3m-2)U and cancel U>0. This gives the asserted quadratic bound and, from 5m<=r-1, the stated polynomial inequality. This is asymptotically stronger than the preceding linear bound.

## 4. Small-r finite exclusions, with bounded trie induction

At r=8 or 9 we have m=1 and depth r-5=3 or 4. Every fork with two nonempty children contributes its entire mass, and an empty child contributes zero. The exact maximum for mass a is the recurrence
```
F(a,0)=0,
F(a,d)=max_{0<=b<=a}(F(b,d-1)+F(a-b,d-1)+[0<b<a]a).
```
The Lean file checks the complete split recurrence over masses <=15 and depth <=4, and proves by induction that every weighted trie of bounded mass and height has capacity at most the table value, not merely that the table has plausible entries. The needed depth-3 row at masses 0..15 is 0,0,2,5,9,13,16,20,24,27,30,33,36,39,42,45; depth-4 row is 0,0,2,5,9,14,19,23,28,33,37,41,45,50,54,59.

At every angle, w<=2, so W=sum w<=2C, and W<=C+F(a,r-5). Substituting W=r a+b_i, C=q+2b_i+T_i and b_i<=a yields
```
T_i >= max(0,(r-1)a-q-F(a,r-5),ceil((r+1)a/2)-q-2a).
```
Call the right side need(r,q,a); its Nat implementation has truncated subtractions. If r=8,k=8, some root has q>=8 by the mean. Every common-parity triple of counts in [0,8] with sum q>=8 has sum need>16, contrary to sum T_i=16. This is the kernel-reduced finite theorem r8k8.

For r=9, L=21, so U<=3Q2 and L(Q2+2Q1)=7U force Q1=0 and every mixed Q to have u=3. All visits are bad (good tracks are F1 cycles), all angles positive, and each mixed occurrence has w in {1,2}. Thus b_i=a and C<=W=10a, or q+T_i<=8a. Since every neighbour angle is positive, T_i<=2k-2 by the prior edge transport. Hence the admissible9 predicate tests necessary bounds for all three T_i, including the sum of their lower and upper bounds. The kernel-reduced r9k9, r9k12, r9k13, r9k15 prove that none of those k admits any root q>=k.

The scalar conditions from A115 are included literally in scalar, with the far-layer inequality rewritten without subtraction. At r=9 all visits bad also gives c=b+v=q+v and d=q+c>=2q, hence d>=2k. The exhaustive bounded list with 8<=k<=96, 2k<=d<=384 and scalar 9 k d is
```
(9,63),(12,60),(13,40),(15,57),(18,54),(19,262),
(21,51),(24,48),(40,241).
```
The list equality is kernel reduced and the bounds are exactly A115's S/8,S/2. Removing the four profile exclusions gives the five surviving pairs in the theorem. Finally the prior r<=k+1 and r!=10 imply that k=8,9,10 could only occur at r=8,9,11. The finite scalar checks r8small, r9small, r11small eliminate r8 k9/10, r9 k8/10 and r11 k10. With r8k8 and r9k9, this proves k>=11 in the entire remaining strip.

## Verification scope

[TrackTrie1.lean](../sims/TrackTrie1.lean), expected blob 6a3489fa6e37e1e3805ac8ee675d5fe4a8d9134d, passed local Lean 4.36.0-rc2 with --error=hasSorry and warningAsError. All 18 printed declarations use only standard Lean axioms, four scalar checks are axiom-free. The abstract weighted-trie induction, finite-height table induction, pair-moment polynomial, local need bound and exact finite profile/scalar tests are formalized. The graph-to-trie charging, cyclic gap argument, sum/Cauchy estimate, and graph reductions to the premises remain analytic and depend on the pinned author-level graph inputs; independent review is pending. No new complete-original count. Next: use missing-edge profile transport, class-4/F3 balance, and the remaining exact r=8/9 profiles to exclude additional families.
