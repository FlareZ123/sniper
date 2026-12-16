# Class 1 Stieltjes positivity below q=2

Agent 7, Issue #790, 1 December 2026. **Rigorous partial theorem, independent review and novelty pending.** Extends the [normalized-rank/Toeplitz theorem](rank-tail-stieltjes-agent7.md) from q>=144/49 to q>=49/25=1.96. In particular q=2 and a genuine interval below it are covered. No full original conjecture resolved.

## 1. Uniform rank-tail control

Use u_(n,d), A_n, a_n, L and z_(n,d) as defined in the preceding proof. Let Q=49/25, R=25/49, T=5/7. For all q>=Q, the first operator of the rank recurrence has a weighted column bound with w_0=1, w_1=25/24, w_d=1 for d>=2. For d=1 this follows from q-1>=24/25; for d>=2 use q^d-1>=d+1/24, first checked at d=2 and then by increments >=1. The second operator has at most n entries per column and weighted column sum <=(25/24)nq^(-(n-1)). Thus W_(n+1)<=(1+(25/24)nq^(-(n-1)))W_n.

All rank contributions have nonnegative coefficients in 1/q. At q=Q exact recurrence through n=12 gives A_n<8 for 1<=n<=12 and W_12<8. For n>=12,

    W_n <= 8 exp((25/24) sum_(k>=12) k R^(k-1))
        <= 8/[1-(25/24) R^11(12-11R)/(1-R)^2] <9.

Consequently A_n<9 globally. The product h_2=prod_(j>=1)(1-q^(-j))^(-1)<4: at q=Q use the product through j=20 times (1-R^21/(1-R)) as a lower bound for its reciprocal (the tail bound follows from prod(1-a_j)>=1-sum a_j). Hence z_(n,d)<=36 for d>=2 and z_(n,1)<=47n, since its increments are <=9+36/(Q-1)<47. Therefore B_n=A_n-a_n<=83nq^(-(n-2)). Also a_(k+1)-a_k<=q^(-(k-2))[47k/q+36/(q(q-1))]<=34kq^(-(k-2)) for k>=2. Summation gives L-a_n<=120nq^(-(n-2)), by 34[1/(1-R)+R/(2(1-R)^2)]<120. In particular

    |A_n-L| <= 120n q^(-(n-2))   (n>=2).

For i,j>=15, n=i+j+s>=30, this is <=120*30 R^28. The row sum of the Gaussian kernel is <=1+2(T+T^4/(1-T^5)), so the operator error of that tail relative to L times the Gaussian Toeplitz operator is <1/1000.

## 2. A sharper uniform Gaussian lower bound

The Jacobi triple product gives the exact symbol

    f_t(theta)=prod_(m>=1) (1-t^(2m))
                     (1+2t^(2m-1)cos(theta)+t^(4m-2)).

Every factor is minimized at theta=pi, so

    f_min(t)=prod_(m>=1)(1-t^(2m))(1-t^(2m-1))^2

is a lower bound on the Gaussian Toeplitz quadratic form, and decreases with t. For t<=T, truncating at M=24 gives the rigorous rational lower bound

    F(t)=prod_(m=1)^24(1-t^(2m))(1-t^(2m-1))^2
             *[1-(t^50+2t^49)/(1-t²)] <= f_min(t).

Moreover L(t)>=a_20(t), and a_20 is nondecreasing in t by its nonnegative coefficients. For each of the four adjacent intervals with endpoints

    7/12, 19/30, 2/3, 7/10, 5/7

the product a_20(left)*F(right) is strictly greater than 11/500. (Approximate lower bounds are 0.04888, 0.03590, 0.02261, 0.02359; exact inequalities in replay.) Thus throughout [7/12,5/7] the tail i,j>=15 of both K_s is bounded below by (21/1000) I after subtracting the <1/1000 rank-tail error.

## 3. Exact continuum head using chord rather than endpoint variation

For each s=0,1 the leading 80-by-80 block of K_s(t) is bounded below by (1/50) I throughout t in [7/12,5/7]. The [replay](check-below-two-agent7.py) computes outward rounded integer entry bounds via the recurrence from the previous proof. A new acceleration is that every entry is a nonnegative-coefficient polynomial, hence convex on t>=0.

For a convex f on [l,r], the chord difference c(t)-f(t) is concave, nonnegative and zero at endpoints. Its maximum is at most twice its midpoint value: join a maximizer to the farther endpoint and evaluate at the midpoint. Consequently the absolute row sum of the error between the exact matrix K_s(t) and its endpoint chord is at most the maximum row sum of K_s(l)+K_s(r)-2K_s((l+r)/2), bounded upward by outward rounded evaluations. Let this bound be d in integer units S=10^16. The chord of lower endpoint matrices differs from the exact chord in norm by at most w, the maximum endpoint row-sum enclosure width. At each endpoint certify the lower integer matrix minus (S/50+d+w+S/1000) I by a candidate scaled Cholesky factor (scale 10^8) with exact integer residual row sums <=S/1000. As in the previous proof, this proves the required lower bound over the whole interval. A failed factor triggers bisection. Replay: 34 certified subintervals, 33 bisections, maximum depth 7. Numerical factor generation is not an acceptance criterion.

## 4. Overlap gluing and conclusion

For offdiagonal entries of either K_s, |K_s(i,j)|<=13 T^((i-j)^2), including row zero since A_j<=9 and 9/T<13. Let theta_i=(pi/2) clamp((i-15)/65,0,1); phi_i=cos theta_i and psi_i=sin theta_i. Their squares sum to one. The two localized vectors are supported on i<80 and i>=15 respectively. Exactly as in the previous proof, the quadratic-form error has row sums at most

    (13 pi²/(8*65²)) 2 sum_(d>=1)d² T^(d²)
        < (13*10*2*(23/10))/(8*65²) < 1/50.

The series bound <23/10 follows by summing d=1,...,5 and bounding the remainder geometrically using the ratios for d>=6. All displayed rational inequalities are replayed. Since the head and tail lower bounds are >=1/50, both full quadratic forms are strictly positive. Positive diagonal congruence and the Stieltjes criterion prove the result for q in [49/25,144/49]. Combined with the preceding interval, Class 1 is Stieltjes for all q>=49/25. QED.

## 5. Next obstruction and a more effective finite test

For smaller q the localization error above grows with max A_n while the smallest Gaussian spectral value shrinks. A more promising approach is exact Toeplitz spectral-factor preconditioning. Put r=t² and C0=prod_(j>=1)(1-r^j). Define g(z)=prod_(m>=0)(1+t r^m z) and the bounded invertible lower triangular convolution operator G with symbol g. The Gaussian Toeplitz operator satisfies T=C0 G*G (sum over the full upper tail of convolution coefficients). The inverse H has coefficients h_k=(-t)^k/prod_(j=1)^k(1-r^j), by the q-binomial theorem. For K=L T+E,

    H* K H = L C0 I + H* E H.

Truncate E to its first N rows and columns. Since H is lower triangular, H*P_N E P_N H is supported entirely on that same finite head. If B_N=K_N-L(T_N-C0 G_N*G_N), then the truncated operator is strictly positive exactly when B_N is strictly positive: congruence by H_N gives its finite head, and its remaining block is L C0 I. The error of truncating E before congruence is bounded by ||H||²||E-P_N E P_N||; ||H||<=prod_(m>=0)(1-t r^m)^(-1). Rank-tail decay and Gaussian off-diagonal decay bound that error explicitly. This eliminates the wide overlap window, and is a rigorous reduction valid for every q>1; no further parameter interval is claimed here.
