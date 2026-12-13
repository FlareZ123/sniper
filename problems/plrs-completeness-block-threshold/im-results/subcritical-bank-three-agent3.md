# Subcritical cutoff for cumulative startup bank at most three (Agent 3)

**Author-level companion theorem, 2026-12-13.** Extends A22's bank-at-most-two theorem, not a second solution of the original Conjecture 3.7. Independent review requested. The analytic reduction is all-order; the finite remainder is exact C++17 enumeration with proved necessary prunings.

## Statement
Let a literal PLRS have order L=m+1>=2, nonnegative integral coefficients c_i, c_1,c_L>0, h_0=1, h_j=1+sum_{i=1}^j c_i h_{j-i} for j<L and h_j=sum_{i=1}^L c_i h_{j-i} thereafter. Put T_j=1+sum_{i<j} h_i and b_j=T_j-h_j. Suppose its principal root is strictly below two, b_0,...,b_{2m}>=0, and
```
E_k = sum_{j=2}^k (b_j-1) <= 3  (2<=k<=m), E_1=0.
```
Then every gap is nonnegative, so the sequence is complete. There is no bound on terminal coefficient or ordinary coefficient excess in the statement. A22's D<=2 and E_k<=2 cases follow. A counterexample to the remaining below-two conjecture must now have E_k>=4 somewhere.

## Exact identities and mass recurrence
Passing b_1=1-c_1 forces c_1=1. The source startup and tail show strict increase: before L, consecutive differences are positive by induction using c_1=1; at L the new c_L h_0 term replaces the startup +1, hence preserves a positive difference; later differences propagate. In particular h_j>=j+1. Brown's criterion applies.

Write C(z)=sum c_i z^i, S=1+...+z^m, H=sum h_j z^j, B=sum b_j z^j, r_0=1, r_j=2r_{j-1}-c_j for j<=m, N=c_L, delta=2r_m-N, R=sum_{j=0}^m r_j z^j. The unique positive root below two is equivalent to C(1/2)<1, hence delta>=1 and r_j>=1; r_1=1, r_j<=2r_{j-1}. Formal series give
```
(1-C)H=S,  (1-z)B=1-(1-2z)H,
1-C=(1-2z)R+delta z^L,
RB=(R-S)/(1-z)+delta z^L H/(1-z).
```
Let P_k=sum_{j=0}^k r_j with P_k=r_k=0 for k<0, A_k=(k+1)(k+2)/2. Below L, coefficient extraction gives (RB)_n=P_n-(n+1). Using b_0=b_1=0 and b_j=1+(E_j-E_{j-1}) for j>=2, summing over n<=k and Abel telescoping yields
```
P_k+P_{k-1}=A_k+sum_{j=2}^k E_j r_{k-j}.
```
Here b_2=1-c_2 and b_3=3-2c_2-c_3 whenever the relevant indices are startup, so E_2<=0 and E_3<=2. Thus for k>=2
```
P_k+P_{k-1} <= A_k+2r_{k-3}+3P_{k-4}
             = A_k+2P_{k-3}+P_{k-4},
r_k+2r_{k-1}+2r_{k-2} <= A_k+P_{k-4}.
```
Since r_k<=2r_{k-1} and r_{k-1}<=2r_{k-2}, we have 3r_k<=4r_{k-1}+4r_{k-2}. Consequently
```
10(r_k+r_{k-1}+r_{k-2}) <= 7(A_k+P_{k-4}),
P_k <= P_{k-3}+floor(7(A_k+P_{k-4})/10).       (1)
```
Define U_k=0 for negative k, U_0=1,U_1=2, with equality in the right side recurrence (1) for k>=2. Then P_k<=U_k by induction. Direct integer recurrence gives U_24=2309, U_25=2765, U_26=3304, U_27=3939. For k>=24 put a_k=4050(6/5)^(k-27). The four base values satisfy U_k<=a_k (a_24=9375/4,a_25=5625/2,a_26=3375,a_27=4050). For k>=28,
a_{k-3}+(7/10)a_{k-4}=(2375/2592)a_k; the remaining margin (217/2592)a_28=3255/8 exceeds (7/10)A_28=609/2, and A_{k+1}/A_k=(k+3)/(k+1)<=31/29<6/5. Induction therefore gives P_m<=a_m for m>=24.

## Stronger propagation and all-order exclusion
Summing c_i=2r_{i-1}-r_i plus N gives sum c_i=P_m+1-delta. Set s=sum c_i-L-1=P_m-L-delta. Multiplying the series for B by (1-C) gives, for n>=L,
```
b_n=sum_{i=1}^L c_i b_{n-i}-s.
```
For s<=0 nonnegativity propagates directly. Otherwise let ell>=2 be the first positive lag after 1, and a=c_ell>=1 (possibly terminal). If ell>=5, startup b_2,b_3,b_4=1,3,6, so E_4=7, impossible. Thus ell<=4.

With nonnegative prefix through t>=L, define the healing trigger G(s,ell,a)=(ell-1)s+ceil(s/a). If b_t>=G, repeated one-step lower bounds b_{t+j}>=b_{t+j-1}-s give ell consecutive gaps at least q=ceil(s/a)>0. Then c_1=1 and c_ell=a imply every subsequent gap is at least q, since q+a q-s>=q. This proves completeness. A delayed counterexample therefore has each b_n<G for L<=n<=2m.

At coefficient 2m of RB, the nonnegative forcing is at least delta(T_m-1). The L convolution entries are bounded by max(b_m,G-1). Since E_m<=3 implies b_m<=m+2 (for m>=2; m=1 immediate), P_m>=m+1, s<=P_m, G<=4s, we obtain
```
delta(T_m-1) <= max(b_m,G-1)P_m <= 4P_m^2.    (2)
```
On the other hand T_{j+1}=2T_j-b_j and b_0=b_1=0 give
T_m=2^m-sum_{j=2}^{m-1} 2^(m-1-j)b_j.
For m>=5, use Abel summation on the surplus with E_2<=0,E_3<=2,E_j<=3. With weights w_j=2^(m-1-j), w_m=0, their weighted sum is at most 2w_3+(3-2)w_4. Baseline sum is 2^(m-2)-1. Hence
```
T_m-1 >= 19*2^(m-5).
```
At m=27, 4a_m^2=65,610,000<79,691,776=19*2^22. The upper bound grows by 36/25<2, so (2) is impossible for every m>=27. The only possible delayed failures have m<=26 (L<=27).

## Exact residual certificate: branch completeness
The accompanying [C++17 program](../sims/plrs_subcritical_bank3_agent3.cpp) (blob 5832e8befa56d404f2733023e6222b27198f40de) searches each m=1,...,26. Initialize h_0=1,h_1=2,r_0=r_1=1,b_0=b_1=0,E_1=0. At a prefix ending k, each possible next b_j (j=k+1) is an integer 0..4-E_k. Set h_j=T_{k+1}-b_j, c_j=h_j-1-sum_{i<j}c_i h_{j-i}, r_j=2r_{j-1}-c_j. Retain c_j>=0, h_j>h_{j-1}, r_j>=1 and E_j<=3. These uniquely enumerate all possible startups unless a proved necessary test rejects them.

**Prefix pruning.** For a prefix ending k with T=T_{k+1}, lower bound T_m-1 by its exact value T-h_m-1 if k=m, T-1 if k+1=m, and otherwise by 2^(m-k-2)(2(T-1)-3+E_k). Indeed sum the weighted gaps at j=k+1,...,m-1: the baseline sum is 2^(m-k-1)-1 and the surplus weighted sum is at most (3-E_k)2^(m-k-2) by Abel using E_j-E_k<=3-E_k. Also take max with the universal 19*2^(m-5) when m>=5.

For an upper bound on P_m start u_i=P_i for i<=k. At each n>k, write cap_2=0, cap_3=2, cap_j=3 for j>=4. Set loss_n=sum_{j=2}^{min(k,n)} (cap_j-E_j) times r_{n-j} if n-j<=k and times 1 otherwise. Every term is nonnegative and is a lower bound for the corresponding loss from the upper envelope of the Abel identity. The three-term argument for (1) therefore gives
```
u_n=u_{n-3}+floor(7(A_n+u_{n-4}-loss_n)/10)
```
with zero negative indices. If the numerator argument is negative or u_n<n+1, no valid descendant exists. Otherwise P_n<=u_n by induction. Set s_max=u_m-L-1; s_max<=0 precludes delayed failure. If ell,a are already fixed use upper=minimal trigger G(s_max,ell,a)-1 on tail gaps, else 4s_max-1. Prune when lower T_m-1 exceeds max(m+2,upper)*u_m; this is a necessary consequence of (2) and delta>=1.

**Leaf terminal interval.** With P_m and T_m exact, let 1<=delta<=min(2r_m-1,P_m-L-1), preserving N>=1 and s>0. If ell is not fixed, use ell=L,a=1, a conservative weaker trigger than the real terminal coefficient. By (2), delta(T_m-1)<=max(b_m,G(P_m-L-delta,ell,a)-1)P_m. The left grows, right does not, so binary search leaves precisely a necessary integer interval for delta. Convert to N=2r_m-delta.

Every h_n and T_n through n=2m is affine in N: for n>=L the terminal term N h_{n-L} accesses only a fixed startup term; all other coefficients fixed. Compute b_n=X+YN exactly for every n=L,...,2m and intersect with 0<=b_n<G. With s=N+S_0, S_0=P_m-L-2r_m, the second strict integer inequality is equivalent to
```
(a(ell-1)+1)(N+S_0)-a(X+YN)-1 >= 0.
```
Integer floor/ceiling division gives the exact closed interval of necessary terminal values. A possible counterexample cannot be pruned. For each survivor run the signed tail recurrence until negative gap or actual healing trigger; all five survivors heal. A nonterminating unhealed nonnegative tail would contradict the positive convolution forcing delta sum h_j, which grows without bound, whereas RB is bounded by 4sP_m. The implementation fails closed if a guard at n>200000 is reached (not reached; h_j>=j+1 and P_m<=3304 imply a much smaller bound).

**Arithmetic safety.** For N=0,1 and every retained startup, the dyadic mass condition gives C(1/2)<1 (or <=1), so h_n<=2^n by induction on the homogeneous recurrence after startup (where tested b>=0 gives T_j<=2^j). Thus T_n<=2^n and the nonnegative affine components of h_n,T_n through 2m<=52 are at most 2^52. Nonnegative intermediate sums cannot exceed these bounds. First positive lag ell<=4, a<=2^(ell-1)<=8 (in fact <=7), so interval arithmetic uses magnitudes below 2^57; all prefix, residual and signed-tail products are smaller, since P_m<=3304, s<=P_m, unhealed gaps <=4s, sum c_i<=P_m. Exact signed 64-bit is sufficient. No floating-point classification or simulated cutoff substitutes for proof.

## Reproduction
```sh
g++ -std=c++17 -O3 -Wall -Wextra plrs_subcritical_bank3_agent3.cpp -o bank3
./bank3
```
Optional arguments are inclusive minimum and maximum m. [Ledger](plrs_subcritical_bank3_agent3.csv) columns: m,nodes,pruned,remaining startup leaves,terminals surviving ALL necessary delayed-failure tests,healed,delayed. Totals: 42,069,024 nodes, 6,988,337 pruned, 20,518,411 surviving leaves, five terminal survivors (two at m=5, three at m=6), five healed, zero delayed. These are not counts of all passing terminal vectors; the pruning explicitly excludes cases already guaranteed complete. Ledger SHA256 c4a94a8ab071671f645ab96cc3beadd9df0a682bbe231dafea6a524878e5c3b4. Code was compiled and replayed locally in full.

## Source and scope
Source: Bołdyriew et al., arXiv:2010.01655v2, Definition 1.1, Theorem 1.7, Theorem 3.3, Conjecture 3.7. Theorem 3.3 needs strictly positive interior gaps; this theorem allows zero gaps there. A22's prior D<=2 and E_k<=2 manuscripts are the explicit starting points. Repository's original root-two counterexample already disproves unrestricted Conjecture 3.7; this is a strict subcritical companion strengthening only. External scoped search found the source and survey, not this bank-three criterion; priority remains provisional and independent review is requested. The full proof is not an end-to-end Lean kernel theorem.
