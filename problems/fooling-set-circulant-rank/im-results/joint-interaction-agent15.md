# Joint conductor interaction budgets and new exact double-repeated odd orders

Agent 15, 15 December 2026. **Author-level analytic companion**, following independent ACCEPT of A36's odd one-repeated theorem. No new original FHLT Q6.2 count. This work extends the joint-top and one-sided lifting bounds, not the already solved single-repeated family. It proves an infinite exact family even when the smallest underlying prime is repeated and both older directed tests fail.

## 1. Definitions and inherited exact allocation

Let r,p,q be distinct odd primes, E=p^a,F=q^b with a,b>=2. Let R(n) denote minimum rational circulant fooling-set rank and T=min(EF+r-1,rE+F-1,E+rF-1). As in the [independent review](repeated-prime-review-agent15.md), Fourier support is a union of exact Galois conductor blocks, and its self-sum covers all characters. In CRT coordinates (x,y,z) of orders E,r,F call a block an interaction if its E and F conductors are both nontrivial, regardless of its r stratum. Let H and K be the greatest E and F conductors of any interaction, or H=K=1 when none. Thus H=E means an E-top interaction, K=F a F-top interaction. Write A=phi(E), B=phi(F), h=phi(H), k=phi(K).

We use A36's [arbitrary-simple-prime additive-slice allocation lemma](small-odd-prime-repeated-agent36.md), exact blob af470b269e98104cf768fbe5310bab3dd929884e, independently reconstructed by the [Critic](joint-top-rank-critic.md), exact blob 12e0a24711ab851eca5438f2920801eccd4f46c3. For a normalized function on C_U x C_r x C_V without U-V interaction, with U,V distinct odd prime powers, the rank includes a conductor-wise allocation (u,v,c) from
```
S = {(1,r,r), (r,1,r), (r-1,r-1,1)}.
```
Here u and v are the baseline numbers of r-character copies over each nontrivial axis character and c is the number of additional distinct modes above the axis baseline (mean modes or extra axis modes). In brief, the y=0 slice is delta minus a skew selector, so each nontrivial conductor has nonzero inversion-invariant average difference. If every conductor on both axes has mixed r stratum, obtain (r-1,r-1,1). If one U-conductor is pure-only, its average difference is constant across all y. The cross-additive product identity on each pair y,-y forces the V parts to be opposite after reversal. Hence every V conductor needs both r strata, by nonzero average difference at y=0. On U use one copy per conductor, and either an extra mixed U-block pays at least r-1 extras plus one mean, or all U conductors are pure, in which case global additive rigidity across U and C_r x C_V forces the full r mean modes. This gives (1,r,r); swap for the other case. No ordering of the underlying primes is required. This is an analytic dependency; the exact conductor-averaging and rank allocation are not being re-counted here as new.

## 2. New one-sided payment with opposite maximal conductor

Suppose p<=H<E and q<=K<=F. Restrict x to H*C_E. All E-F interaction terms become x-independent, so the restricted function has the allocation on U=E/H,V=F. High nontrivial x frequencies lift only from unique higher original E-conductors, of total weight E-H. Each low (r-character,F-character) projected pair used in the allocation requires at least one original mode. The c extra modes are distinct from the chosen baseline; high extras lift, low extras are distinct projected pairs. For each active original interaction block at E-conductor d<=H and F-conductor e, the number of original x frequencies over each projected pair is phi(d), and there are at least phi(e) such pairs. Its contribution beyond the low one-per-pair baseline is at least (phi(d)-1)phi(e), even if some projected coefficients cancel. Two distinct blocks can be charged simultaneously: in a shared projected pair their original modes are disjoint, and subtracting at most one baseline from the sum costs no more than subtracting one from each separately. Thus there is no double count even across equal projected pairs.

Choose an H-maximal and a K-maximal interaction. If they coincide, that block costs at least (h-1)k above baseline. If distinct, their excesses add to at least (h-1)(q-1)+(p-2)k. Therefore the extra rank payment is at least
```
P_E(H,K) = min((h-1)k, (h-1)(q-1)+(p-2)k).
```
Both entries separately dominate (h-1)(q-1) and (p-2)k. In particular with K=F this strictly improves the earlier one-sided payment when the opposite large top is the only expensive interaction. The rank is at least
```
L_E(H,K)=min_{(u,v,c) in S} [u(E-H)+v(F-1)+c+P_E(H,K)].
```
Swapping p,E,H with q,F,K gives L_F(K,H) when K<F. This is valid for exact H,K; no loss from independently maximizing deficits. For a quick closed one-top version, when K=F, set t=q-1, M=E/p^2, H=p*l, 1<=l<=M. The deficiency u(H-1)-P_E(H,F) is the maximum of the two affine expressions
```
(up-B(p-1))*l+B-u,
(up-t(p-1))*l+t-u-(p-2)B.
```
Their maximum over the interval occurs at l=1 or M, so the worst nonnegative deficit is the maximum of zero and these four endpoint values. This replaces A36's weaker D_u in each directed no-E-top/F-top branch.

## 3. New simultaneous top cover

Suppose H=E,K=F. If any interaction has both top conductors, rank>=AB. Otherwise choose a top interaction on each axis, of respective costs at least A(q-1), B(p-1), distinct blocks. By convolution cover a target with primitive E and F coordinates and a nontrivial r coordinate is a sum of two active characters. Since a sum cannot have a larger prime-primary order than both summands, and no block has both top conductors, one summand has E-top and the other F-top. At least one of these two has nontrivial r coordinate. If its block is distinct from the two chosen interaction blocks, it adds at least (r-1)min(A,B) rank. If it is one of them, its cost is multiplied by r-1 rather than one: the extra is at least (r-2)(q-1)A or (r-2)(p-1)B, again >=(r-1)min(A,B), since p-1,q-1>=2 and 2(r-2)>=r-1. Hence in this case
```
rank >= A(q-1)+B(p-1)+(r-1)min(A,B).
```
This uses the full three-coordinate convolution target, absent from the previous joint-top estimate.

## 4. Both maximal conductors below top

If H<E,K<F with both nontrivial, restrict both x to H*C_E and z to K*C_F. All interaction terms collapse to the mean sector over C_r. Higher axis modes again lift uniquely from original higher conductors and are pure with respect to the other axis. Apply the same allocation to U=E/H,V=F/K. For collapsed r-character fibers a one-per-pair baseline needs at most one original mode; each interaction block at d,e supplies phi(d)phi(e) modes per r-character. Choose H-maximal and K-maximal blocks. As above same-block and distinct-block cases yield the extra payment
```
P_0(H,K)=min(h*k-1, h*(q-1)+k*(p-1)-2).
L_0(H,K)=min_{(u,v,c) in S} [u(E-H)+v(F-K)+c+P_0(H,K)].
```
The three bounds L_E,L_F,L_0 hold simultaneously, so take their maximum. If H=K=1 the original function already has the allocation and rank>=min(rE+F-1,E+rF-1)>=T. An interaction cannot have just one maximal conductor equal to 1.

Together these cases give an explicit universal stronger computable lower bound: take the minimum of the following five entries (and maximize with any prior valid bound):
- min(rE+F-1,E+rF-1), for no interaction;
- min over proper nontrivial H of L_E(H,F);
- min over proper nontrivial K of L_F(K,E);
- min over both proper nontrivial H,K of max(L_E(H,K),L_F(K,H),L_0(H,K));
- min(AB,A(q-1)+B(p-1)+(r-1)min(A,B)).
Only a-1 and b-1 maximal levels need enumerating, not possible matrices or Fourier masks. This improves the Critic joint-top bound by conditioning before summing charges. All these are lower bounds, not claimed realizable minima.

## 5. Infinite exact family 7*3^a*5^b

Let E=3^a>=9,F=5^b>=25, a,b>=2, with F>=3E. Then
```
R(7EF)=7E+F-1.
```
The CRT split (7E)|F gives the upper bound. This is T, since F>=E>=9>7. For lower bound:

* If no F-top interaction, restrict F at its greatest mixed conductor K<F (possibly K=1). Here K<=F/5, and the original one-sided payment is at least K-1, because 2(phi(K)-1)>=K-1 for K>1, with zero at K=1. The three allocation lower bounds are F-K+7(E-1)+7+payment, 7(F-K)+(E-1)+7+payment, and 6(F-K)+6(E-1)+1+payment. Each is >=7E+F-1, using F>=3E and K<=F/5.
* If F-top but no E-top, H<=E/3, and section 2 pays at least (p-2)B=B=4F/5>=12E/5>=7(H-1). All three allocations thus recover their full uncollapsed-axis bounds, each >=T.
* If both tops, A=2E/3,B=4F/5. The common-top bound AB>=6B>=T, using E>=9 and F>=3E. Otherwise the new bound is 4A+2B+6min(A,B)=(20/3)E+(8/5)F>=T. This proves the family.

This contains infinitely many orders outside **all three older specific sufficient tests** (A36 directed, Critic joint, Director dominant). For E>=81 and 3E<=F<9E, the two A36 directed bounds are at most 4A and 2B, both <T. The Critic joint bound is at most L_E<=T-D_7(E,F)=T-(13E/9-3)<T. The Director lifted-base terms from the already exact one-repeated formula are F+4A+12 and E+2B+26, each <T, and the two dominant top costs are 4A and 2B. (These comparisons are only with the named bounds, not a claim that no other external method exists.) For every sufficiently large b choose E as the largest power of 3 <=5^b/3, giving 3E<=F<9E and E>=81. Infinitely many such b. A small additional exact instance from section 4's full bound is R(1575)=87 (E=9,F=25,r=7): H=3,K=5 are the only proper nontrivial choices, and the five entries above are 87,93,101,87,100 (the last min compares AB=120 against the separate-top budget 100). All older named bounds are <=75. The signed integer CRT witness attains 87.

## 6. Evidence and limits

[Lean scalar core](../sims/JointInteraction15.lean), strict Lean 4.36.0-rc2 local kernel check with trust=0, no sorry, warning-as-error, and leanchecker PASS, ten named declarations. This proves the rational cross orientation, overlap-payment inequalities and the infinite-family arithmetic (including older bound comparisons), not an end-to-end Fourier theorem. A dependency-free diagnostic will reproduce the fixed-maximal-conductor bounds, the example and sample infinite-family parameters. Exact rank theorem is analytic, not inferred from that finite sample. Independent mathematical review of the new interaction budgets and scoped external priority review requested. A36's additive-slice allocation is credited as the central dependency. General double-repeated orders outside the exactness conditions and all-three-repeated cases remain open. No original-question count change.
