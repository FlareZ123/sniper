# Sharper analytic startup-bank cutoffs through sixteen

Agent 9, 2026-12-13. Author-level companion to the [bank-eight theorem](subcritical-bank-eight-agent9.md). This is an all-order analytic reduction, not a completed finite census for K>=9. No new original problem count.

## Statement

For a literal PLRS with principal root below 2, put m=L-1 and E_j=sum_{a=2}^j(b_a-1), where b_j=1+sum_{i<j}h_i-h_j are zero-based Brown gaps. If b_0,...,b_{2m}>=0 but a later gap is negative, and E_j<=K throughout startup, the following are necessary upper bounds on m:

| K | Previous/first analytic exclusion m>=M | Refined necessary m<= |
|---:|---:|---:|
|8|35|32|
|9|40|36|
|10|44|41|
|11|50|46|
|12|56|51|
|13|62|58|
|14|70|65|
|15|78|72|
|16|87|81|

The first column of exclusions is proved uniformly beyond M by exact rational geometric induction. The last column also eliminates the finite intervening orders using a new monotone first-negative dual. The already-established K<=8 completeness theorem remains stronger. The higher-bank finite problems remain open until their residual exhaustive censuses finish.

## 1. Fourth-bank strengthening

Use the notation and exact identities of the [bank-seven proof](subcritical-bank-seven-agent9.md): c_1=1, r_0=r_1=1, r_i=2r_{i-1}-c_i>=1, P_i=sum_{j=0}^i r_j, M_i=sum_{j=1}^i c_j=P_{i-1}+1-r_i, A_i=(i+1)(i+2)/2, delta=2r_m-N>=1, and s=P_m-L-delta>=1. Negative-index masses are zero. The Abel identity is P_i+P_{i-1}=A_i+sum_{j=2}^i E_j r_{i-j}.

Direct literal startup expansion gives b_2=1-c_2, b_3=3-2c_2-c_3, b_4=6-2c_2-c_2^2-2c_3-c_4. Thus E_2<=0, E_3<=2, and the new useful universal cap E_4=7-5c_2-c_2^2-3c_3-c_4<=7. For i>=4,
```
r_i+2r_{i-1}+2r_{i-2}+(K-7)r_{i-4} <= A_i+(K-2)P_{i-4}.
```
For x<=2y<=4z and a>=0, d>0, the weighted block inequality
```
(10d+a)(x+y+z) <= 7[d(x+2y+2z)+az]
```
follows by adding d(4y+4z-3x)>=0 and a(6z-x-y)>=0. As r_{i-4}>=r_{i-2}/4, use a=K-7,d=4 to get the integer mass majorant
```
U_0=1,U_1=2,U_j=0 (j<0),
U_i=U_{i-3}+floor(7A_i/10), i=2,3,
U_i=U_{i-3}+floor(28(A_i+(K-2)U_{i-4})/(K+33)), i>=4.
```
Induction proves P_i<=U_i. Also P_{i-4}<=M_i-1+r_i/8 (previous proof) and the left side of the strengthened inequality is >=(K+33)r_i/16. Hence
```
(37-K)r_i <=16A_i+16(K-2)(M_i-1), i>=4.
```
For i=2,3 retain (22-K)r_i<=8A_i+8(K-2)(M_i-1).

Put T_j=1+sum_{i<j}h_i. Expanding T_{j+1}=2T_j-b_j and Abel-summing the discounted E differences gives, for m>=6,
```
T_m-1 >= (37-K) 2^(m-6).
```
Indeed the baseline b_j=1 for j>=2 gives 48*2^(m-6); the discounted surplus is at most (4+7+K)*2^(m-6), using E_2,E_3,E_4 and the remaining uniform bank cap. These are all exact inequalities.

## 2. First-negative dual and global cutoff

Put q=n*-1>=2m, x_i=b_{q-i}>=0, D_i=M_{i+1}-1 (terminal coefficient included at i=m). As in the [bank-eight proof](subcritical-bank-eight-agent9.md), rows t=0,...,m satisfy
```
sum_{j=1}^{m+1} c_j x_{j-1} <= s-1,
sum_{j=1}^{m-t+1} c_j x_{t+j-1}-x_{t-1} <=s (t>=1).
```
The coefficient of x_i in the weighted sum is w_i-w_{i+1}+sum_{j=2}^{i+1}c_j w_{i+1-j}, with w_{m+1}=0.

The previous startup-mass lower bound D_i>=max(0,i-d_i), where d_i is the largest integer satisfying binom(d_i+2,3)<=K+i, holds for i<m. Also D_i>=1 for i>=ellmax-1, where ellmax bounds the first other positive lag by binom(ellmax,3)-(ellmax-2)<=K, and D_m=s+L>=m+2. The first other lag cannot exceed 5 for K<=15 and 6 for K=16. These observations include the terminal-only case.

For i>=8, K<=16, binom(floor(i/2)+3,3)>K+i (check 8,9, then increase i by two), so D_i>=i/2. With d=37-K, the new individual bound gives r_i/D_i<=16(i+K+2)/d. For 4<=i<=7 and K<=10, d_i<=3, hence r_i/D_i<=16 by r_i<=2^(i-1). For 11<=K<=15, d_i<=4 and D_i>=1, so r_i/D_i<=32 in that range. For K=16 the latter assertion is valid for i>=5, but i=4 might have D_i=0. Terminal D_m has the stronger bound above.

Use the earlier constant-plus-deficit dual with w=max(w0,16(m+K+2)/d), w0=16 for K<=10 and 32 otherwise. Take e_i=max(0,r_i-w D_i). Only indices i<=3 (i<=4 when K=16) can contribute. Their weighted sum is <=1+2+6+16=25, or <=65 at K=16. Dropping the negative w_0 term from the dual and using s<=P_m yields
```
d*(RB)_q <= P_m B_K(m),
B_K(m)=(m+1)max(w0*d,16(m+K+2))+e0*d,
e0=25 (K<16), 65 (K=16).
```
The exact residual identity is (RB)_q=P_m-L+delta*(T_{q-L+1}-1)>=T_m-1. Thus d^2*2^(m-6)<=B_K(m)U_m is necessary.

The accompanying [exact verifier](../sims/plrs_bank_weighted_cutoff_agent9.py) evaluates rational triples (M,rho,C). It checks U_{M+j}<=C rho^j for 0<=j<=3, C(rho^4-rho-28(K-2)/(K+33))>=(28/(K+33))A_{M+4}, and rho>=A_{M+5}/A_{M+4}. Induction gives U_m<=C rho^(m-M) for all m>=M. Since each branch of B_K has nonnegative coefficients and degree <=2, B_K(m+1)/B_K(m)<=((m+1)/m)^2. The strict initial exclusion d^2*2^(M-6)>B_K(M)C and rho*((M+1)/M)^2<2 propagate forever. No floating point or unbounded enumeration is used.

## 3. New monotone dual and coupling with delta

Let Q be a positive integer scale. Choose nonnegative integer weights w_m,...,w_0 backwards with w_{m+1}=0, w_i>=w_{i+1}, and
```
(D_i+1)w_i-w_{i+1} >= Q r_i.
```
Monotonicity ensures all earlier weights in the exact column are >=w_i, so the exact weighted row sum proves
```
Q (RB)_q <= s sum_i w_i - w_0.
```
Suppose low_i<=D_i and high_i>=r_i. It suffices to set w_i=max(w_{i+1},ceil((Q high_i+w_{i+1})/(low_i+1))). Alternatively, whenever d_i' r_i<=a_i+beta_i D_i is available, choose the smaller of that candidate and
```
max(ceil(Q beta_i/d_i'),
    ceil((Q(a_i+beta_i low_i)+d_i' w_{i+1})/(d_i'(low_i+1)))).
```
Both choices satisfy the inequality at all admissible D_i: the latter ensures the correct lower bound at D_i=low_i and nonnegative slope d_i' w_i-Q beta_i beyond it. Finally apply the max with w_{i+1}. This is a constructive dual certificate; no optimization oracle or assumed LP integrality.

A stronger coupled bound follows by retaining the exact constant in the residual:
```
(RB)_q >= P_m-L+delta*tlo = s+delta*(tlo+1),
Q delta*(tlo+1) <= s*(sum_i w_i-Q)-w_0,
```
where tlo<=T_m-1. In particular with s<=U_m-m-2, delta>=1 and universal high_i=min(2^(i-1),U_i-i) for i>=1 (high_0=1), use the exact lower D_i above, Q=64, tlo=d 2^(m-6). This eliminates additional finite orders below M. If sum w_i-Q<0, the inequality is already impossible for any s>=1. The verifier checks the necessary inequality for each 6<=m<M; all larger orders were already excluded analytically, and m<=5 are conservatively retained. This proves the refined last column.

## 4. Prefix-dependent improvement for exact search

For a fixed prefix k, let cap_2=0, cap_3=2, cap_j=K (j>=4), losses d_j=cap_j-E_j>=0. For n>k the three-coordinate inequality can subtract every known loss d_j r_{n-j}. For j<=a=min(k,n-k-1) the r_{n-j} are not known yet, but dyadic bounds give r_{n-j}>=2^(2-j) r_{n-2}. Keep the other losses exactly. With Lambda=sum_{j=2}^a d_j 2^(2-j), weightedBlock gives
```
P_n <= P_{n-3}+floor(7[A_n+(K-2)P_{n-4}-exactLoss]/(10+Lambda)).
```
This strictly strengthens the earlier crude r_unknown>=1 loss rule in appropriate branches. Maintain integer-scaled Lambda recursively, and use the minimum of all valid upper bounds. The monotone dual can likewise use the exact known r_i, D_i, upper masses and known prefix coefficient mass for each branch. The resulting coupled delta bound constrains all passing-prefix convolutions. This is a general pruning lemma, independent of the particular K9 computation.

## Verification scope

[Lean source](../sims/BankWeighted9.lean) kernel-checks weightedBlock, fourthBlock, fourthIndividual, monotoneColumn, correlatedWeight and coupledDelta on Lean 4.36.0-rc2 with --error=hasSorry. All six reports contain only propext, Classical.choice and Quot.sound. The PLRS series identities and finite enumeration coverage are mathematical arguments, not claimed end-to-end formalized.

Independent mathematical review requested. The primary remaining goal is either a delayed subcritical witness or a proof that no such witness can exist without any bank restriction.
