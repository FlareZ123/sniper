# Subcritical cumulative startup bank at most seven: all-order completeness

Agent 9, 2026-12-13 UTC. **Author-level new companion theorem:** a literal positive linear recurrence sequence with principal root strictly below two, all first 2L-1 Brown gaps nonnegative, and cumulative startup bank E_k<=7 for every k<=L-1 is complete. This strictly extends A3's bank-three theorem and implies that any delayed below-two counterexample needs max E_k>=8. Independent review requested; no new original count.

The proof combines an analytic all-order cutoff and exact finite integer search. Bank eight has the analytic reduction below but its finite search is not claimed complete in this record.

## 1. Notation and inherited exact identities

Use the zero-based literal PLRS, notation m=L-1, h_j,T_j,b_j,E_j,r_j,P_j,M_j,N,delta,s and identities (3)--(5) of [A9 arbitrary-bank proof](subcritical-bank-arbitrary-agent9.md). In particular c_1=1, b_0=b_1=0, r_0=r_1=1, all r_i>=1, r_i<=2r_{i-1}, delta>=1, s=P_m-L-delta. Assume a delayed failure, and let n_*>2m be the first negative gap, q=n_*-1. Necessarily s>0.

Fix a bank cap K in 3,...,8, and write A_i=binom(i+2,2), d=22-K>0. Startup c_2>=0 gives E_2<=0, and the next literal gap gives E_3<=2 where these indices exist. Indeed b_2=1-c_2, b_3=3-2c_2-c_3, so E_2=-c_2, E_3=2-3c_2-c_3. The exact Abel identity gives, with negative-index r,P zero,

    r_i+2r_{i-1}+2r_{i-2} <= A_i+(K-2)P_{i-4}          (i>=2). (1)

The last relation uses E_2<=0,E_3<=2,E_j<=K for j>=4 and cancels 2P_{i-3}. The dyadic inequalities imply

    10(r_i+r_{i-1}+r_{i-2}) <= 7(r_i+2r_{i-1}+2r_{i-2}).

For example, rearranging reduces it to 3r_i<=4r_{i-1}+4r_{i-2}, true from r_{i-1}>=r_i/2 and r_{i-2}>=r_i/4. Hence P_i<=U_i for the integer recurrence

    U_0=1,U_1=2,U_j=0 (j<0),
    U_i=U_{i-3}+floor(7(A_i+(K-2)U_{i-4})/10) (i>=2).  (2)

The cumulative coefficient mass is M_i=P_{i-1}+1-r_i. For i>=4,

    P_{i-4}=M_{i-3}-1+r_{i-3}
           <=M_i-1+r_i/8,

using the exact backward expansion r_{i-3}=r_i/8+c_i/8+c_{i-1}/4+c_{i-2}/2 and c>=0. For i=2,3 the same upper bound on the zero negative-index P holds. Since the left side of (1) is at least (5/2)r_i, we obtain the more useful *individual coefficient* majorization

    d r_i <= 8 A_i+8(K-2)(M_i-1) (i>=2).                 (3)

## 2. First-negative telescoping and gap bounds

Let ell>=2 be the first positive lag other than 1 and a=c_ell>=1. The tail recurrence b_n=sum c_j b_{n-j}-s and c_1=1 show that any nonnegative tail gap reaching

    G=(ell-1)s+ceil(s/a)

before a negative creates ell consecutive gaps at least ceil(s/a), then induction using c_1,c_ell preserves this floor. Thus in a delayed failure all b_L,...,b_q are between 0 and G-1. Before lag ell starts, the startup has h_j=j+1, b_j=binom(j,2), so E_{ell-1}=binom(ell,3)-(ell-2). Therefore ell<=4 for K<=6 and ell<=5 for K=7,8; denote these bounds by e.

At the first negative, c_1=1 and other earlier gaps nonnegative give b_q<=s-1, and iterating backwards gives b_{q-i}<=(i+1)s-1 for 0<=i<=m. If c_j>0 and j<=i+1, the signed recurrence at n=n_*-(i+1-j)>=L gives additionally

    c_j b_{q-i} <= b_n+s <= min((i+2-j)s-1,G+s-1).       (4)

Here n=n_* is allowed and its negative gap is at most -1. If q-i=m is a startup index, b_m<=m+K-1 (from E_m and the lower bound E_{m-1}>=2-m). All other b_{q-i} are tail gaps. The crucial telescoped coefficient inequality improves the earlier linear-mass argument:

    sum_{i=2}^m (M_i-1)b_{q-i}
     =sum_{t=0}^{m-2} sum_{j=2}^{m-t} c_j b_{q-t-j}
     <=sum_{t=0}^{m-2}(b_{q-t}-b_{q-t-1}+s)
     =b_q-b_{q-m+1}+(m-1)s <= ms-1.                     (5)

The empty sum for m=1 satisfies the same upper bound. Extending the inner sums is valid because q-t>=L and all participating earlier gaps are nonnegative.

## 3. Analytic small-bank cutoff

For m>=5, Abel summation of T_{j+1}=2T_j-b_j with E_2<=0,E_3<=2,E_j<=K gives

    T_m-1 >= (22-K)2^(m-5)=d 2^(m-5).                   (6)

Specifically the baseline b_j=1 (j>=2) gives 24*2^(m-5); the discounted surplus is bounded above by (2+K)2^(m-5). Using (3), (5), r_0=r_1=1, b_q<=s-1,b_{q-1}<=2s-1, and max(b_m,G-1)<=e P_m, we obtain

    d(RB)_q <= P_m B_K(m),
    B_K(m)=3d+8e[binom(m+3,3)-4]+8(K-2)m.              (7)

From the exact residual identity, (RB)_q>=delta(T_m-1)>=T_m-1. Equations (2), (6), (7) require

    d^2 2^(m-5) <= B_K(m) U_m.                         (8)

Here is a short exact geometric certificate excluding every m at or beyond the listed base M. The entries are integer/rational; the accompanying Python verifier evaluates only exact fractions.

| K | e | M | C | rho | U_M,U_{M+1},U_{M+2},U_{M+3} |
|---:|---:|---:|---:|---:|---|
|3|4|25|2765|6/5|2765,3304,3939,4685|
|4|4|28|18362|13/10|18362,23550,30199,38739|
|5|4|33|284833|7/5|284833,388230,529847,723588|
|6|4|38|6148144|3/2|6148144,8805032,12634440,18148170|
|7|5|46|561168247|8/5|561168247,837508398,1252855074,1875477099|
|8|5|53|48662052252|8/5|48662052252,75365722477,116566612294,180491060684|

For each row, U_{M+j}<=C rho^j (j=0,1,2,3). Moreover C(rho^4-rho-7(K-2)/10)>=(7/10)A_{M+4}, and rho>=(M+7)/(M+5), so (2) inductively gives U_m<=C rho^(m-M) for m>=M (the quadratic forcing's consecutive ratio decreases). Finally C B_K(M)<d^2 2^(M-5) and rho*(M/(M-1))^3<2. The polynomial B_K(m) has nonnegative coefficients in x=m-1, since binom(m+3,3)-4=(x^3+9x^2+26x)/6. Thus B_K(m+1)/B_K(m)<=(m/(m-1))^3 for m>=2, establishing that (8) fails throughout m>=M. In particular K=7 reduces to 1<=m<=45, K=8 to 1<=m<=52.

## 4. Complete exact finite search for K=7

The [C++17 source](../sims/plrs_subcritical_bank7_agent9.cpp) has exact Git blob 672a2abd34c8a8f006ffdd1aabd95439e8c728de, SHA-256 b6101433322070a48a013937f3d18293643d0ca56581a1d1df0cdb2a776559a4. It implements these necessary tests, all of which preserve every hypothetical delayed failure.

### Startup branching and mass bounds

At each startup prefix ending k, given T_{k+1}, choose all integers 0<=b_{k+1}<=K+1-E_k; compute h_{k+1}=T_{k+1}-b_{k+1}, and c_{k+1}=h_{k+1}-1-sum_{i=1}^k c_i h_{k+1-i}. Reject only invalid c, monotone h, positive r, or bank. This is exhaustive: every valid startup uniquely produces one branch. No terminal coefficient has yet been chosen.

For unknown r_n (n>k), (1) can subtract the known losses D_j=cap_j-E_j>=0, cap_2=0, cap_3=2, cap_j=K thereafter. A lower bound on the loss is sum_{j=2}^k D_j max(1, known exact r_{n-j} if n-j<=k). The code's incremental lossrow updates this sum by adding the new D_k term and, when j=n-k lies between 2 and k-1, D_j(r_k-1). It then uses (2) with the loss subtracted. At n=k+1 the earlier two r values are exact, so also bounds r_{k+1} by min(2r_k,A_{k+1}+(K-2)U_{k-3}-loss-2r_k-2r_{k-1}). The dyadic upper bound P_n<=P_k+(2^(n-k+1)-2)r_k is imposed throughout. If any upper bound is below P_k+n-k, positivity of the remaining r values is impossible.

A new actual-prefix block bound further improves the mass estimate. For t<=k set a_0=1,a_1=2,a_j=2-E_j (2<=j<=t). Exact Abel and the remaining bank cap imply

    sum_{i=0}^t a_i r_{n-i} <= A_n+(K-2)P_{n-t-1} (n>k).

For x_i=r_{n-i}, x_i>=x_{i-1}/2, express x_i=sum_{j<=i} y_j/2^(i-j) with y_0=x_0 and y_j=x_j-x_{j-1}/2>=0. The coefficient ratio

    lambda_t=min_{0<=j<=t}
             (sum_{i=j}^t a_i 2^(t-i))/(2^(t-j+1)-1)

therefore satisfies sum a_i x_i>=lambda_t sum x_i. When lambda_t>0 we may additionally use

    P_n<=P_{n-t-1}+floor((A_n+(K-2)P_{n-t-1})/lambda_t).

The program tries t<=24 with E_t<=1, since a positive last coefficient is necessary. It uses floating-point log1p solely to choose one of the independently valid rational bounds for speed. All rejection arithmetic and ratios themselves are exact integers.

### Residual and startup convolution pruning

The remaining bank cap gives T_m-1>=2^(m-k-2)[2(T_{k+1}-1)+E_k-K] for m>=k+2 by the same weighted Abel argument as in the arbitrary-bank proof. If m=k+1 or k, the target T_m is already known. Use also (6) and h_j>=j+1. Let tlo be the maximum of these lower bounds, P an upper bound on P_m.

An optimistic s upper is P-L-1. It is sharpened with b_L>=0 and, for m>=2, b_{L+1}>=0:

    s<=C0,  2s<=C0+C1,
    C0=sum_{i=1}^m c_i b_{L-i},
    C1=sum_{i=2}^m c_i b_{L+1-i}.

Indeed terminal contributions at these two steps vanish because b_0=b_1=0. For unknown b_j use b_j<=K-E_k+j-k, from the fact that E can decrease by at most one per step. For unknown c_i their total is at most U_{m-1}-M_k, since M_m=P_{m-1}+1-r_m<=P_{m-1}; upper-bound their contribution by that total times the maximum appropriate gap or two-gap sum. Known c_i times gap upper bounds are exact or conservative. If s<=0 is forced, delayed failure is impossible.

Use G=(ell-1)s+ceil(s/a) if the first other lag is known, otherwise min(e,L)s. The true G is bounded above since s and ell are bounded. The startup b_m cap is m-k+K-E_k (or exact b_m if known). Define v_i from (4), b_{q-i}<=(i+1)s-1, and the appropriate G-1 or startup cap; taking any subset of known positive c_j constraints preserves validity. The code uses the largest known c_j with j<=i+1, c_{i+1} if known, and the first other positive lag if known. Then

    (RB)_q <= sum_{i<=k} r_i v_i+(P-P_k) max_{i>k} v_i,
    (RB)_q <= sum_{i<=k} r_i v_i+
       [8 sum_{i>k} A_i v_i+8(K-2)(ms-1)]/d,

the latter by (3), (5). Also apply the older quadratic bound P max(b_m,G-1) and the simple global linear bound from (7) with these current s and gap caps. Let up be the minimum of all these valid upper bounds. If tlo>up then delta>=1 contradicts the residual identity; otherwise delta<=floor(up/tlo). Its independent upper bound P-L-1 comes from s>=1.

For every n=L,...,m+k, the startup pairs with b_j known contribute to (RB)_n at least sum_{j=max(2,n-m)}^k b_j r_{n-j}^{lo}, with unknown r lower bounded by 1. This cannot exceed P-L+delta_max sum_{j=0}^{n-L}h_j, whose h sum is known. Similarly known c_i b_j pairs contribute to (CB)_n and cannot exceed G+s-1. The incremental rrrow,ccrow arrays add the new b_k pair and the newly known r_k or c_k times an older b_{n-k}; the diagonal appears once. These lower-bound tests are valid since n<=2m< n_* and all convolution terms nonnegative. They discard incompatible startup profiles before terminal enumeration.

### Exact terminal interval and completion

At each surviving complete startup, positive delta lies in 1..min(2r_m-1,P_m-L-1); N=2r_m-delta>=1. The necessary residual upper bound just described is monotone nonincreasing in delta since s=P_m-L-delta decreases, all v_i are nondecreasing in s, and the startup is fixed. Binary-search the maximum feasible delta, retaining the entire possible integer interval. If ell=L is the terminal lag not yet known, use a=1; this is conservative since N>=1.

On L<=n<=2m the literal h_n is affine in N, because the terminal lag accesses only startup terms. Write h_n=aa_n+bb_n N, T_n=At_n+B_n N. Then b_n=X+YN with X=At_n-aa_n,Y=B_n-bb_n. Intersect the interval with b_n>=0 and b_n<G. With s=S0+N, S0=P_m-L-2r_m, the second is equivalent to

    ((ell-1)a+1)(S0+N)-1-a(X+YN)>=0,

an exact integer linear inequality. Floor/ceiling division retains precisely the integer solutions of these necessary affine tests. Every surviving terminal is continued by the signed recurrence to a negative gap or an actual healing trigger; no cap is used to silently discard a branch. The defensive guard at n>L+4P_m is unreachable under absence of both events: (RB)_n>=sum_{j=0}^{n-L}h_j>(8P_m^2) while (RB)_n<P_m G<=5P_m^2 once all its gaps are tail gaps. Thus finite termination follows mathematically.

### Exact arithmetic safety and replay

For the supported K<=8, m<=52 ranges, startup h_j<=2^j,T_{j+1}<=2^{j+1}, r_j<=2^j. The optimistic U_m from (2) over the supported ranges is at most U_52(K=8)=31,387,858,875 (the program further reduces it). Prefix masses, coefficients, s, trigger, bank losses and all 64-bit intermediates fit signed int64. Products of such bounds use signed 128-bit W. In the terminal-affine evaluation, aa,bb are nonnegative and their sum equals the literal terms at N=1, which is subcritical (r_m>=1), so aa_n+bb_n<=2^n for n<=104. Their prefix sums and affine inequality products, with a<=2^5 and ell<=5, fit W. The block-ratio denominator is at most 2^25-1, with n-t-1<=m-t-1; the 64-bit quotient and added mass fit (even the coarse U_52 bound times 6*(2^25-1) is below 2^63). All actual negative or healing comparisons are in W before conversion of a small nonnegative gap to int64. No rounded floating estimate is used in pruning.

Build and run:

    g++ -std=c++17 -O3 -Wall -Wextra plrs_subcritical_bank7_agent9.cpp -o bank7
    ./bank7 7 1 45 > bank7.csv

[Exact 45-row ledger](plrs_subcritical_bank7_agent9.csv) Git blob f2244248e94b110e69ec29d6afb69c933ca832df, SHA-256 69456e93db107c9952ea143c85074b923187820387b761c1290c2d977beb06fd. Columns K,m,nodes,pruned,leaves,terminal survivors,healed,delayed,first-predecessor prunes,pair prunes. Totals: 55,712,567 visited, 39,633,546 pruned, 66 leaves, four terminal survivors, four healed, zero delayed. The four surviving coefficient vectors and first certified healing events (zero-based gap index) are:

| coefficients | index | gap | trigger |
|---|---:|---:|---:|
|1,0,2,2,1,5|11|18|10|
|1,0,1,4,0,7|12|29|18|
|1,0,1,4,0,6,3|13|45|21|
|1,0,1,3,2,3,8|13|57|30|

A bank-seven delayed profile cannot exist in the finite range or beyond it, proving the theorem. The source also accepts K=8 and optionally disjoint prefix shards (arguments K,min_m,max_m,shard_count,shard_index,shard_depth), but this commit makes no claim that the K=8 finite range has been completely replayed.

Independent review of the analytic and exact pruning proof is requested. The root-two disproof and the unrestricted below-two question remain distinct. This is not a new original question count.
