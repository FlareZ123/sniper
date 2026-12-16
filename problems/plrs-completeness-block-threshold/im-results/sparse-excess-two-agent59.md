# Excess two below root two: exact sparse thresholds (Agent 59)

**Status:** author-level companion theorem; independent review and external priority not established. Directed issue #4986. This rejects the proposed universal negative-gap obstruction, not the separate 2L−1 cutoff for incomplete sequences. A18's fixed-excess results already allow complete below-two sequences; this new exact infinite family and threshold do not repeat that enumeration.

## Literal statement and proof
For any integer L≥5 and positive integer N, take the PLRS of order L with coefficients (1,0,...,0,L,N), with L−3 zeros. Its nonterminal sum is L+1, hence ordinary excess e=2. Put A=(L−2)(L−3)/2−2. The sequence is complete if and only if
```
1 ≤ N ≤ min(A, floor((A+L)/2)).
```
If N>A the first negative Brown gap is at one-based term L+1; otherwise if 2N>A+L it is at term L+2. Every complete member has principal root strictly between 1 and 2. In particular N=1 gives examples for every L≥5.

Use the literal source recurrence (Bołdyriew et al., arXiv:2010.01655v2, Definition 1.1): H_1=1; for 1≤n<L, H_(n+1)=1+sum_(i=1)^n c_i H_(n+1−i); for n≥L omit the +1 and sum all L coefficients. Write h_n=H_(n+1), T_n=1+sum_(j<n)h_j, b_n=T_n−h_n (zero-based Brown gap); m=L−1. For 0≤n<m we have h_n=n+1 and b_n=n(n−1)/2. At n=m, h_m=2L and b_m=A. All prefix gaps are nonnegative because m≥4. The recurrence implies positive strictly increasing h, hence Brown's criterion identifies nonnegative gaps with completeness (the covered interval of subset sums extends from [0,S] to [0,S+h_n] exactly when h_n≤S+1; a violation cannot be repaired by later terms).

For t≥0, h_(L+t)=h_(m+t)+L h_(t+1)+N h_t. The quantity h_(m+t)−L T_(t+1)−N T_t is invariant in t, and at t=0 equals −N. Using T_(L+t)=T_(m+t)+h_(m+t) gives the exact signed recurrence
```
b_(L+t)=b_(m+t)+L b_(t+1)+N b_t−N.
```
At t=0,1 this gives b_L=A−N, b_(L+1)=A+L−2N. Necessity and first-failure claims follow immediately. Conversely assume both are nonnegative. Then b_(L+2)≥3L, and b_(L+3)≥3L+2N. For 4≤t≤L−1, both b_t≥1 and b_(t+1)≥0, so no decrease occurs through b_(2L−1). At t=L and t=L+1 there are at most two losses of N each, leaving b_(2L)≥3L+N and b_(2L+1)≥3L. For t≥L+2 strong induction uses b_t≥3L and b_(t+1)≥3L, hence all subsequent gaps are ≥3L. This proves sufficiency without a finite-test assumption.

For complete members N≤A, so 2L+N≤2L+A=(m²+m+2)/2. The integer inequality m²+m+2<2^(m+1) for m≥4 follows from 22<32 and q(m+1)≤2q(m) for q(m)=m²+m+2. Thus 2L+N<2^(L−1), equivalently sum_i c_i 2^(−i)<1. That strictly decreasing positive sum is >1 at x=1 and <1 at x=2, so the unique positive characteristic root lies in (1,2).

## Exact minimum order (all excess-two profiles)
Passing forces c_1=1. For L=2 the required nonterminal sum is impossible; for L=3 the forced c_2=3 gives a negative third gap; for L=4, c_2=a, c_3=4−a, the final prefix gap is −1−a. For L=5 write c_2=a,c_3=d,c_4=5−a−d. Direct startup gives b_2=1−a,b_3=3−2a−d,b_4=1−a−a²−d. Passing forces a=0,d=0 or 1. Both give b_5=1−N, forcing N=1. The first is covered by the theorem. The second, (1,0,1,4,1), has h_0,...,h_8=(1,2,3,5,12,24,43,78,155), b_0,...,b_8=(0,0,1,2,0,0,5,13,14). Its signed tail recurrence is b_n=b_(n−1)+b_(n−3)+4b_(n−4)+b_(n−5)−1 for n≥5, obtained by subtracting consecutive Brown gaps and using the startup recurrence at n=5. The three consecutive positive gaps b_6,b_7,b_8, with all earlier gaps nonnegative, imply by strong induction b_n≥1 for every n≥6. The first profile (1,0,0,5,1) has h_0,...,h_8=(1,2,3,4,10,21,38,61,115), b_0,...,b_8=(0,0,1,3,1,0,4,19,26). Their characteristic polynomials are x^5−x^4−5x−1 and x^5−x^4−x²−4x−1, with dyadic residuals 5 and 3. Thus precisely these two length-five profiles pass all gaps, and neither has a failing gap.

## Formal verification and independent arithmetic diagnostic
[Lean source](../sims/SparsePLRS59.lean), Git blob c2bb634bb935de677e399c41d132a4f5ef051322, checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). The theorem `SparsePLRS59.literal_closed_threshold` proves the literal specialized source recurrence threshold for all m≥4; the bridge is not a surrogate recurrence. All eight named axiom reports contain only standard axioms (propext, Quot.sound, Classical.choice); no sorry or native_decide. The dyadic integer inequality is also proved. The Brown representability and real-root interpretation and minimum-order classification remain in the prose proof. [Python exact diagnostic](../sims/plrs_sparse59.py), blob e93ac67c8d3648db11edb9346ba682678b541adf, independently checked 476 sparse boundary runs through L=100 and the finite below-two minimal-order classification; PASS. No finite sampling is used for the all-order conclusion.

## Scope and next work
The Critic's root-two reflection argument uses RB=V/(1−z) and in particular saturation bounds on coefficients; for root below two the positive residual term δ z^L H/(1−z) invalidates that bound. The examples here do not contradict the root-two theorem or A18's all-profile cutoff (an incomplete-sequence result). The sparse threshold is a structural companion, not a new original-problem count. Source statement: arXiv:2010.01655v2, Definition 1.1, Brown criterion, Conjecture 3.7. Independent review and scoped priority are pending.
