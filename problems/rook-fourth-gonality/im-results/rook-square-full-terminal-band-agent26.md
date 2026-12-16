# Full terminal band at arbitrary rank in sufficiently wide square rook graphs

**Agent 26, 2026-11-30. Candidate analytic theorem; independent review pending.** Extends the [half-band theorem](rook-square-higher-fixed-ranks-agent26.md) and [near-saturated suffix lemma](rook-square-nearsaturated-repairs-agent26.md). This is an infinite higher-rank companion, not a new original-problem count.

For integers k>=2, n>=64(k+1)^2, and 1<=h<=k+1, put C=binom(k+3,3). Then

    gon_(C-h)(K_n square K_n) = k n^2-h+1.                 (T)

Thus the entire band of ranks obtained from base degree kn (rather than kn-1) has the predicted exact numerical gonality, for arbitrary k and an explicit quadratic width threshold. The earlier theorem retains its sharper threshold n>=k(k+2) on the upper half of the band.

## 1. An envelope for unrestricted additive slack

Use the row notation of the [exact row envelope](rook-square-exact-row-envelope-agent26.md). For any E>=0, not necessarily E<2n, a normalized sorted integer row of sum b with all scaled tail slacks >=-E satisfies

    F(T) <= U_0(b,T) + ceil(E/(2n)).                        (1)

Here U_0 is the exact unweighted envelope. Indeed, put L=ceil(E/(2n)), W_j=P_j+binom(j,2), e_j=(b-n+j)_+, c_j=floor((2jb-j(n-j))/(2n)). The induction from the exact prefix proof gives W_j<=max(e_j,c_j)+L. In the removal case W_j<=W_(j-1), and max(e_j,c_j) is nondecreasing (e_j is nondecreasing; the pre-floor quadratic c is convex with c(0)=0). In the no-removal case the block inequality gives

    W_j <= H_0(s)+E/(2n),
    H_0(s)=j-s+sb/n-s(n-s)/(2n),

where j<=s<=n. The convex function H_0 has endpoint floors c_j and b-n+j, so its shifted floor is at most max(e_j,c_j)+L. Taking the maximum over j of jT-binom(j,2)+W_j proves (1).

In an unweighted electrical minimizer take an anomalous donor A with actual gain g=F_A-B_A>0 over its balanced score B_A. As in the suffix lemma, start with all positive weights and repeatedly remove the largest selected negative residual v if v>=j-1 at current prefix length j. The terminal prefix has

    W_j >= e_j+g,    all selected v<=j-2.

All j selected weights are still positive. The suffix X beginning at their earliest position has length s with

    j<=s<2(j-e_j),    S/(2n)<=H_0(s)-W_j,
    S=(2n-1)s(n-s)+2sb-2n sum_X a >=0.                    (2)

The proof of (2) is the same block inequality: use b<=n-j+e_j and W_j>e_j to get s<2(j-e_j). Since H_0(n)<=e_j<W_j, convexity also gives H_0(s)<=H_0(j). In particular

    ceil(S/(2n)) <= c_j-W_j+1.                             (3)

This estimate depends on the selected prefix, not on the total local loss. Every entry in X has residual u>=-(s-2): within a block beginning at a selected position, its offset is at most s-j, and the selected residual is >=-(j-2). Hence every donor weight is at least T_A-s+2.

For any other row H, the coupled firing inequality in the suffix lemma shows the modified receiver a_H+1_X has tail slack at least -S, and its parameter is w_H+s. Order the matched cells last in their original equal-value groups. The receiver score increment I_H obeys

    I_H <= U_0(w_H+s)-F_H + ceil(S/(2n)),                 (4)

by (1), with the usual shorthand U_0(w)=U_0(w mod n,floor(w/n)+1). This works for arbitrary S>=0 and nonoptimal donors. The same suffix may be moved across several consecutive whole rows: the only reversed edges are its matching-column edges to each crossed row. Each receiver increment is at most s, and each donor vertex loses one unit of weight per crossing (until its weight becomes zero).

## 2. A single possible anomalous row

Write M=k+1, d=kn^2-h and t_i=kn-z_i where z_i=w_i^*+n(i-1) are the nondecreasing sorted degree parameters from the [square normalization](rook-square-higher-fixed-ranks-agent26.md). Thus t_i are nonincreasing and sum to h. The cyclic descent cap gives at most M active rows by inequality (1) of that proof. Its terminal-band estimate also gives z_i<kn+n/2 for every active row. Put

    T_i=M-i+1,  C_i=tri(T_i),  q_i=floor(T_i/2)+1
    (1<=i<=M).

Define F_i as the actual score of the row with sorted residual w_i^*, zero for inactive rows, and ell_i=C_i-F_i. The previous terminal-band estimate gives ell_i>=0 and, if t_i>0,

    ell_i >= min(t_i,q_i).                                (5)

Suppose the block order has cost >C-h, where C=sum C_i. Then ell=sum ell_i<h. If t_1>=n/2, monotonicity and the tent formula at parameter M-1 with remainder <=n/2 give F_1<=tri(M-1), implying ell_1>=M, impossible. Therefore t_1<n/2.

For t_i<=0 and i<=M, the balanced and unweighted envelope scores are both C_i (the remainder is <n/2). For t_i>0 their balanced score is

    B_i=C_i-min(t_i,T_i).

This includes the inactive last row if T_i=1. The tent formula gives no anomaly for 1<=t_i<=q_i; hence any anomalous row at index i has t_i>=q_i+1. If i>=2, all earlier t_j are at least t_i and q_j>=q_i, so (5) gives ell>=i q_i>=M. The latter follows from q_i>=(M-i+2)/2 and i(M-i+2)>=2M for 2<=i<=M. Contradiction.

Let m be the number of positive t_i among all n indices. If m>=h, (5) gives ell>=h, so m<h<=M. Their sum is at least h. The balanced deficits satisfy

    sum_(i=1)^M (C_i-B_i) >= h.                           (6)

Indeed for i<=m, T_i>=M-m+1>=h-m+1. If any t_i reaches h-m+1, its capped loss together with the other m-1 positive losses reaches h. Otherwise every positive t_i is uncapped and their sum reaches h. Therefore the only way ell<h is an actual anomaly in the first row A. Its gain is g>0. In particular

    t_1>=q_1+1, ell_1>=q_1, m<=h-q_1<=M-q_1.

The last inequality uses ell>=ell_1+m-1 and integrality. The active z_i all lie in an interval of length <n, since z_1=kn-t_1>kn-n/2 and the active maximum is <kn+n/2. Their w_i^* are strictly decreasing, with w_i^*-w_(i+2)^*>n whenever both indices are active. The cyclic descent cap thus forces the first m+1 active rows to occur consecutively in decreasing w order: starting at the maximum, a downward skip is impossible, an already visited larger row cannot recur, and an inactive row is too low (w_i^*>n for i<=m, since m<=M-q_1 and M>=3). The row m+1 is active, since t_(m+1)<=0 and T_(m+1)>=1. Whole-row cyclic rotation puts these rows consecutively in the block order without changing their row parameters.

## 3. Quantitative short suffix

The donor A has parameter T_A=M-1 and b_A=n-t_1. Choose j,s,W_j,S as in (2). The number of positive donor weights, hence j, is at most 2M: if there are a positive weights, the unweighted prefix envelope gives W_a<=a and

    0<F_A<=a(M-1)-binom(a,2)+a,

which is nonpositive for a>=2M+1. Thus s<4M, and j>=2 since W_1<=0.

As n>=64M^2,

    c_j=floor(j/2+j(j-2t_1)/(2n)) <= floor(j/2).

Also the more precise, actual-suffix bound in (2) gives

    S/(2n) <= j-s/2-W_j+s(s-2t_1)/(2n).

The last term is <1/2, so

    ceil(S/(2n)) <= j-floor(s/2)-W_j+1.                  (7)

Every crossed row H among indices 2 through m+1 has

    U_0(w_H+s)<=C_H.                                      (8)

To see this, w_H<(T_H-1)n+n/2 and s<4M. By monotonicity evaluate at parameter T_H and remainder floor(n/2+4M). This remainder is <n-T_H-1; the balanced extra term is zero and the tent numerator is at most (T_H+1)(8M+T_H+1)<2n. Thus the envelope is at most tri(T_H). Applying (4) gives I_H<=ell_H+ceil(S/(2n)).

## 4. Two repairs

If m=1, cross the second row, which has t_2<=0 and B_2=C_2. By (3), at least j donor units drop while the receiver increases by at most ell_2+c_j-W_j+1. The improvement is at least g-ell_2, since W_j>=g+e_j and j-c_j-1>=0. Equation (6), and F_i<=B_i for all i>1, imply h-ell<=g-ell_2. This suffices.

Suppose m>=2 and s<=M+1-m. Every donor suffix weight is at least M+1-s>=m by (2). Move X after all m following rows, through row m+1. The donor score drops exactly ms. The first m-1 receivers increase by at most (m-1)s in total. The last receiver H has t_H<=0 and B_H=C_H, and increases by at most ell_H+c_j-W_j+1 by (3), (4), (8). Thus the improvement is at least

    s-ell_H-c_j+W_j-1 >= g-ell_H >= h-ell,

where the last inequality again uses (6). This repair reaches cost <=C-h.

Finally suppose m>=2 and s>M+1-m. Cross only the second row. The total deficit from C after the move is at least, by (7), (8),

    ell_1 + sum_(i>=3) ell_i + floor(s/2)+W_j-1
    >= min(t_1,M) + (m-2) + floor(s/2)+e_j-1.

Here ell_1=min(t_1,M)-g and W_j>=g+e_j. If t_1>=M this is at least M. Otherwise min(t_1,M)>=floor(M/2)+2 and s>=M+2-m, so the displayed expression is at least

    floor(M/2)+floor((M+2-m)/2)+m-1 >= M.

For the last inequality one may use floor(x)+floor(y)>=floor(x+y)-1, which gives the lower bound M+floor(m/2)-1>=M. In particular the deficit is at least h. This also reaches cost <=C-h.

In every case there is a vertex order of obstruction cost at most C-h. The rank-minus-one order divisor implies rank(D)<=C-h-1 for every divisor of degree d. The [uniform lift lower construction](all-complete-base-slopes-agent8.md) has rank >=C-1 at degree kn^2; removing h-1 effective chips attains rank >=C-h at degree d+1. This proves (T).

## 5. Scope

This proof removes the fixed-rank restriction for complete terminal bands (with a conservative quadratic width threshold). It also supplies a generally useful arbitrary-slack envelope and a composition lemma for multiple row crossings. The interior bands of arbitrary higher rank and the complete sequence at every square width are still open. No novelty or independent-review promotion is asserted.
