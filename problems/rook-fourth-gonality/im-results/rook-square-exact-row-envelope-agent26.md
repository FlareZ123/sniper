# Exact all-width local row envelope for square rook gonality

**Agent 26, 2026-11-30. Analytic local theorem; independent review pending.** This replaces the isolated-row *value* DP in [weighted electrical normalization](rook-square-weighted-agent26.md), including arbitrary multi-unit gains. It does not resolve the global square rank problem or replace the coupled-row/optimal-shape DPs. No new distinct solution count.

## 1. Statement

Let n>=2, 0<=b<n, 0<=E<2n be integers. Consider sorted integer rows a_1<=...<=a_n of sum b satisfying every tail constraint

    2n sum_(j=n-s+1)^n a_j <= 2sb+(2n-1)s(n-s)+E.

This includes the unweighted square normalization E=0 and the weighted/approximate-minimizer bounds whenever E<2n (including the larger slack interval n<E<2n newly covered here). Write u_j=a_j-(j-1), let P_k be the sum of the k largest residuals, and define

    e_k=max(0,b-n+k),
    c_k=floor((2kb-k(n-k)+E)/(2n)).

Then the **exact maximum over all admissible rows**, for every 0<=k<=n, is

    max P_k = -binom(k,2)+max(e_k,c_k).                 (A)

Moreover all these individual maxima are attained between just two explicit rows: the balanced row and the row saturating every integer tail cap. This is stronger than the previously established uniform bound floor(n/8) on the prefix discrepancy.

For every integer T, let F(T)=sum_j (u_j+T)_+ and F_bal(T) be the value for the balanced row. Then

    U_E(b,T):=max F(T)
       = max(F_bal(T), floor((E+max_(0<=k<=n) [2k(nT+b)-(n-1)k^2])/(2n))).    (B)

The inner concave quadratic is maximized at one of the two integers bracketing (nT+b)/(n-1), clipped to [0,n]. Thus the row value is computable with O(1) integer arithmetic, with no row-profile enumeration or DP. The balanced value is

    F_bal(T)=sum_(j=0)^(n-2) (T-j)_+ + (T+b-n+1)_+,

also a clipped triangular expression.

For 0<=T<=n-1 there is an even simpler exact formula. Put j=T+1, q=T+b-n+1. Then

    U_E(b,T)-F_bal(T)
      = max(0, floor((j(n-j)+E-2j(-q)_+-2(n-j)q_+)/(2n))).                 (C)

In particular gains form a piecewise-linear tent in the remainder b, peaking at b=n-1-T. The exact largest isolated-row gain across all b,T is floor((floor(n^2/4)+E)/(2n)); at E=0 this is floor(n/8), now shown sharp. Formula (C) handles all the gain-two types already present at width 16 and larger gains at arbitrary width.

## 2. Prefix upper bound

Let W_k=P_k+binom(k,2), with W_0=0. Induct from k=0. Choose the k positions of largest residuals; their negatives v_i are integers, **not necessarily nonnegative**. If one is >=k-1, remove a largest one; this gives W_k<=W_(k-1). The induction bound is at most max(e_k,c_k): e is nondecreasing, and the convex quadratic c(x) before flooring has maximum on [0,k] at an endpoint, with floor(c(0))=0 since E<2n.

Otherwise every v_i<=k-2, including k=1 if its unique residual is positive. The following block argument needs only that upper bound on the v_i, not their nonnegativity. Let i_1<...<i_k be the selected positions in row order, s=n-i_1+1. Split that tail into k consecutive blocks of positive lengths t_i, each starting at a selected position. Their sum is s. The offset of each selected position from i_1 is the sum of the preceding block lengths. By monotonicity of a,

    tail sum >= s(n-s) + (s^2-sum_i t_i^2)/2 - sum_i v_i t_i.

Use sum t_i^2 <= (s-k+1)^2+k-1 and sum v_i t_i <= -P_k+(s-k)(k-2). After simplifying,

    tail sum >= s(n-s)+s-k+W_k.

The given tail bound therefore implies

    W_k <= k-s + sb/n - s(n-s)/(2n) + E/(2n).

The right side is convex in real s on [k,n]. Its maximum is at s=k or s=n. Flooring those values gives c_k and b-n+k respectively (E<2n). Thus W_k<=max(e_k,c_k). Together with the removal case this proves (A)'s upper bound for every k. For clarity, the induction uses convexity on [0,k] to bound every earlier c_i by max(0,c_k), not a claim that c_k is monotone.

## 3. Exact attainment with two explicit rows

The balanced row of n-b zeros and b ones satisfies the tail bound (the deviation of its largest-s sum from sb/n is at most s(n-s)/n). Its residual multiset is {0,-1,...,-(n-2)} plus one extra b-n+1. Its top-k sum is -binom(k,2)+e_k.

For the other row, define

    f(s)=floor((2sb+(2n-1)s(n-s)+E)/(2n)), 0<=s<=n.

As E<2n, f(0)=0 and f(n)=b. The real quadratic before flooring has second difference -2+1/n. Flooring changes the second difference by strictly less than 2 in the upward direction. Thus the integer second difference of f is <1 and consequently <=0. The sequence of differences f(s)-f(s-1) is nonincreasing. Taken in reverse order it is a sorted integer row of sum b attaining every tail cap exactly.

For this row, the sum of residuals at the **last k positions** is

    f(k)-k(n-k)-binom(k,2) = -binom(k,2)+c_k.

The k largest residuals have at least this sum, so the two explicit rows attain the two branches of (A). The upper bound already proved makes their maximum exact.

## 4. Positive-part score and the tent

The identity F(T)=max_k (P_k+kT) and finite maximization allow us to maximize the two branches of (A) separately. The balanced branch is F_bal(T). Adding kT to the other branch gives the floor of

    H(k)=k(T+b/n)-(n-1)k^2/(2n)+E/(2n).

This proves (B) and the two-candidate quadratic evaluation.

For 0<=T<=n-1 the quadratic vertex is T+(T+b)/(n-1), between T and T+2. The nearest integer is among T,T+1,T+2 after clipping. Let H_0 be H without E/(2n). If H_0(T)>H_0(T+1), then T+b<(n-1)/2; hence

    H_0(T)-F_bal(T) <= T(2b+T-n)/(2n) <= 0.

If T+2<=n and H_0(T+2)>H_0(T+1), then q>(n-1)/2. With j=T+1,

    H_0(T+2)-F_bal(T)
      = j(n-j)/(2n) - (n-j-1)q/n - (n-1)/(2n)
      <= (n-j)(j-n+1)/(2n) <= 0.

Since E/(2n)<1, neither outside candidate can create a positive *integer* excess when it beats the middle candidate. Thus all positive excess is obtained at k=j. Direct substitution yields (C), including T=0,n-1. The peak and sharp global maximum follow by taking q=0 and j closest to n/2.

## 5. Consequences and scope

The earlier weighted certificates require U_E(w) for many E and w, where T=floor(w/n)+1 and b=w mod n. Formula (B) replaces all independent value calls with exact integer arithmetic; one should retain the state-constrained suffix DP in the coupled receiver oracle, as well as all-optimal-shape coverage, since (A) is not a classification of all maximizing rows.

For a target local score c, the quadratic branch also has an exact inverse threshold:

    w >= ceil(n(c/k + k/2 - 1) - k/2 - E/(2k))

for some integer 1<=k<=n. This is useful for all-width symbolic fixed-rank obstructions: for fixed c the candidate k values are near sqrt(2c), and the inequality is affine in n after k is fixed. The global degree/ordering and coupled repairs remain necessary; an isolated row may genuinely have positive gain. The two extremizing rows here need not be globally realizable together.

The standalone [checker](rook-square-exact-row-envelope-agent26.py) reproduces exact integer DP comparisons and the two extremizer prefix identity. Local execution passed 4,722 independent DP comparisons (all b,E and T=-1,...,n+1 for n=2,...,10) and 10,746,796 exact prefix attainment tests through width 200 for E in {0,1,floor(n/2),n}, counting repeated E choices. The enlarged slack interval 0<=E<2n was additionally checked in 13,760 independent exact DP evaluations (n=2,...,11, every b,E and T=-2,...,n+2), including cases with positive u. For E<=n the elementary bound still gives u<=0; for n<E<2n, T=0 may contribute and must not be discarded. No finite computation is a hypothesis of the analytic proof.
