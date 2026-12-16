# Zero-shift high admissible bands at every fixed rank at least four

Agent 36, 2026-12-04, issue #1247. New analytic partial result; independent mathematical review and scoped priority pending. No new original-problem count.

## Theorem

Use the original ordinary-Pascal affine family with g_j=a(j+c), c>=0, at z=0. By homogeneity set a=1 and put f_n(x)=F_(n+1)(x)/x. Fix r>=4 and a finite C>=0. There is an integer d_0(r,C) such that for every c in [0,C], every pair of strictly increasing nonnegative index lists I,J of length r, and every d with d_0(r,C)<=d<=2s, s=min(I)+min(J), the coefficient

    [x^d] det(f_(i+j)(x))_(i in I,j in J)

is strictly positive. In particular at the natural intercept c=1 this proves an infinite high-degree tail of the entire admissible band for every rank 4 through 14 not covered by the [rank-15 theorem](ramanujan-affine-spectral-bands-agent41.md). The threshold is presently existential; the proof is an asymptotic inequality uniform in the gap pattern and shift, not a sampled-minor inference. For original minors with minimum moment index m>=1, extract x^r and subtract one from a positive-minimum index list; the corresponding admissible coefficients x^(r+d), d<=2(m-1), are nonnegative in a by homogeneity.

Two independent ingredients give the improvement: the exponential rate of the inverse Laguerre trace moment for fixed rank, and a Mehler/semicircle comparison of the negative and positive Hermite contributions. Neither depends on small-rank enumeration.

## 1. Exact reduction, uniform comparison

Use the spectral multiplier and inverse-trace comparison in [Agent41's density/band theorem](ramanujan-affine-spectral-bands-agent41.md), Sections 2-3, based on the [spectral multiplier theorem](ramanujan-affine-spectral-agent41.md). At x=0 the determinant H is strictly positive. In its normalized ordered Andreief ensemble let t_1<...<t_r denote the positive nodes. The density is proportional to

    Delta(t)^2 P(t) prod_i t_i^s w_c(t_i),

with P the product of two Schur polynomials having nonnegative coefficients and w_c(t) proportional to t^(-1/2) exp(-t/2)/M_c^*(t), where M_c^* is positive decreasing (constant at c=0). Let u_i, independent of the nodes and one another, have density c u^(c-1) on [0,1] if c>0 and be zero if c=0. Set

    U=sum_i(1-u_i), Q=sum_i(1-u_i^2)/t_i, p=sum_i 1/t_i.
    0<=U<=r, 0<=Q<=p.

For d=2k+epsilon, epsilon=0 or 1, s>=ceil(d/2)=k+epsilon, the exact finite formal multiplier identity gives

    d! [x^d] det(f_(i+j)(x))/H = E He_d(U,Q),

where exp(Ux-Qx^2/2)=sum_d He_d(U,Q)x^d/d!. No divergent inverse moment is involved for these degrees.

For the Laguerre law L_(r,k) with ordered density proportional to Delta(t)^2 prod_i t_i^(k-1/2) exp(-t_i/2), the target node law is its tilt by the coordinatewise increasing nonnegative function P(t) prod_i t_i^(s-k)/M_c^*(t_i). The ordered Laguerre law is associated by its log-supermodular density, as in Agent41. Thus every increasing event has at least its L_(r,k) probability, and E p^k<=E_L p^k. This use of comparison holds for all allowed s and all gaps; no uniformity of a pointwise asymptotic density ratio is needed. Also P(U>=alpha r)>=(1-alpha)^(Cr) for 0<alpha<1, simultaneously for 0<=c<=C, by requiring all u_i<=1-alpha. When C=0 this event has probability 1.

## 2. A sharper inverse-trace exponential rate

Write D(k,l)=prod_(j=0)^(l-1)(2k-2j-1), with D(k,0)=1, and gamma_r=r(1-1/r)^(r-1). We prove

    limsup_(k->infty) k (E_L p^k)^(1/k) <= (e/2) gamma_r.       (1)

Here r is fixed. The exact Schur sum from Agent41 is

    E_L p^k = sum_(lambda partition k, length<=r)
       f^lambda s_lambda(1^r) /
       prod_(i,j in lambda)(2k+2i-1-2j).

Zero-pad lambda to length r. Its denominator is at least prod_i D(k,lambda_i). The number of terms is polynomial in k, s_lambda(1^r) is bounded by a fixed polynomial in k by the Weyl dimension formula, and f^lambda<=k!/prod_i lambda_i! by choosing the labels in each row (row order is forced). Uniformly for 0<=l<=k,

    2^l k!/(k-l)! * (k-l+1)/(k+1) <= D(k,l) <= 2^l k!/(k-l)!,

since each correction 1-1/(2h) is at least h/(h+1) for integer h>=1. Therefore D(k,k) times the summand, ignoring factors polynomial in k, is bounded by

    (k!)^(2-r) prod_i (k-lambda_i)!/lambda_i!.

Uniform Stirling estimates log(n!)=n log n-n+O(log(k+1)) for 0<=n<=k, with 0 log 0=0, show that the exponential rate of this expression is at most exp(k max sum_i h(p_i)), where p_i=lambda_i/k, sum p_i=1, and

    h(p)=(1-p)log(1-p)-p log p.

The maximum is attained at p_i=1/r. Indeed, for x>=y and x+y<=1, x(1-x)>=y(1-y), so h'(x)-h'(y)<=0 on the interior. Averaging any two coordinates cannot decrease the sum, by integration along their fixed-sum interval and continuity at endpoints. Repeatedly averaging the largest and smallest coordinates converges to the equal vector (their squared deviations decrease by half the square of their difference). The maximum equals log gamma_r. Thus D(k,k) E_L p^k<= exp(k log gamma_r+O_r(log(k+1))). Since D(k,k)^(1/k)/k tends to 2/e by Stirling, (1) follows. This strengthens the elementary r^k/D(k,k) estimate by an exponential factor for every fixed r>=2.

## 3. Upper bound on the negative part

Let N_d=E max(0,-He_d(U,Q)). We prove, uniformly over all the target laws in Section 1,

    limsup_(k->infty) (N_(2k+epsilon)/r^(2k))^(1/k) <= e/4,
    r>=4, epsilon=0,1.                                          (2)

The largest squared zero of He_d(y,1) is at most 4(d-1), by its symmetric tridiagonal Jacobi matrix with off-diagonal entries sqrt(j), j=1,...,d-1, and the maximum row sum bound. Thus negativity implies U^2/Q<=4(d-1); Q=0 cannot contribute. For 0<t<1 the classical Mehler identity on the diagonal,

    sum_(n>=0) He_n(y,1)^2 t^n/n! = (1-t^2)^(-1/2) exp(t y^2/(1+t)),

gives

    |He_(2k)(U,Q)| <= A_k Q^k exp(U^2/(4Q)),
    A_k=sqrt((2k)!) (1-t_k^2)^(-1/4) t_k^(-k),
    t_k=1-1/(2k+1).

It follows that A_k^(1/k)/k -> 2/e. For odd degree, He_(2k+1)(0,Q)=0 and its derivative is (2k+1)He_(2k)(U,Q); integrate the same bound from 0 to U>=0, bounding the exponential by its final value. This gives the odd bound with additional factor (2k+1)r, irrelevant to the exponential rate. On the negative region the exponential in both bounds is at most exp(min(d-1,r^2/(4Q))).

Fix B>0 and split at Q=B/k. For Q>=B/k, bound the exponential by exp(r^2 k/(4B)), then use E Q^k<=E_L p^k and (1). For Q<=B/k, put Q_*=r^2/(4(d-1)). Below Q_* the function Q^k exp(min(d-1,r^2/(4Q))) increases. Above Q_* it is Q^k exp(r^2/(4Q)), whose logarithmic derivative changes sign from negative to positive at r^2/(4k). Consequently the maximum on Q<=B/k is bounded by the maximum of its values at Q_* and B/k, using Q^k exp(r^2/(4Q)) as an upper bound at B/k if that endpoint is below Q_*. The three resulting normalized exponential rates are at most

    e/4,
    (2B/(e r^2)) exp(r^2/(4B)),
    (gamma_r/r^2) exp(r^2/(4B)).                              (3)

Here k Q_* -> r^2/8, (d-1)/k -> 2, and the first rate is exactly (2/e)(1/8)e^2. The constant bound and limsup are uniform in gaps, s and c.

For r=4 take B=9/4. The second rate divided by e/4 is (9/8) exp(-2/9)<1, because log(9/8)<=1/8. The third divided by e/4 is (27/64) exp(7/9)<1, because log(64/27)=3log(4/3)>=5/6. For r>=5 take B=r^2/8. The second rate equals e/4; the third divided by e/4 is 4e gamma_r/r^2. The function (1-1/r)^(r-1)/r decreases for real r>1 (its logarithmic derivative is log(1-1/r)<0), so this ratio is at most 4e(4/5)^4/5<1 by e<11/4. This proves (2).

## 4. Lower bound on the positive part

Let T_d=E max(He_d(U,Q),0). We prove

    liminf_(k->infty) (T_(2k+epsilon)/r^(2k))^(1/k) > e^(-3/8)
    for r>=4, epsilon=0,1.                                     (4)

Fix v>=1 and 0<alpha<1 with b=alpha^2 r v>4. Consider the event U>=alpha r and t_i>=2kv for every i. Its probability is bounded below by the constant (1-alpha)^(Cr) times the Laguerre probability of the node event. For fixed r, that Laguerre probability satisfies

    liminf_(k->infty) (1/k)log P_L(all t_i>=2kv)
        >= -r(v-1-log v).                                      (5)

For completeness rescale t_i=2k y_i. Up to constants independent of y, its ordered density is Delta(y)^2 prod_i y_i^(-1/2) exp(k sum_i(log y_i-y_i)). The normalization has exponential rate -r: the upper bound follows from log y-y<=-1 and factoring out exp(-(k-1)r), leaving a finite integral of Delta(y)^2 prod y_i^(1/2) exp(-y_i); for the lower bound integrate on fixed disjoint ordered small intervals around 1 and shrink the intervals. Likewise the numerator of (5) has lower exponential rate at least r(log v-v) by disjoint intervals immediately to the right of v, followed by shrinking. Vandermonde and prefactors have fixed positive finite integrals there. FKG comparison makes (5) a uniform lower bound for all the target laws.

On the event, Q<=r/(2kv) and U>=alpha r, so for all sufficiently large k the product over positive squared Hermite zeros lambda_j is nonnegative, and

    He_d(U,Q)=U^d prod_(j=1)^k (1-lambda_j Q/U^2)
      >= (alpha r)^d prod_(j=1)^k (1-lambda_j/(2k b)).

The empirical distribution of the d zeros of He_d(y,1), divided by sqrt(d), converges to the semicircle law of density sqrt(4-y^2)/(2 pi) on [-2,2]. Here is a direct proof sufficient for this use: the normalized 2m-th trace of the scaled Jacobi matrix converges to binom(2m,m)/(m+1). For fixed m, paths of 2m nearest-neighbor steps returning to their start away from the endpoints have binom(2m,m) step sequences, each scaled edge product approaching (i/d)^m uniformly as a function of the starting row i up to o(1). The O(m) boundary rows give negligible normalized contribution; averaging (i/d)^m tends to 1/(m+1). Odd traces vanish. All eigenvalues lie in [-2,2], and polynomial approximation proves weak convergence from the moments (the semicircle moments follow by beta integration). By symmetry and the at-most-one zero at the origin, the empirical mean of log(1-lambda_j/(2k b)) over the k positive squared zeros therefore tends to

    ell(b) = -sum_(m>=1) Catalan_m/(m b^m).

Indeed d/(2k)->1 and b>4 ensures uniform convergence of the logarithm on the scaled support, including its power series expansion. Combining the event bound, the product and (5) gives the uniform lower rate

    liminf (T_d/r^(2k))^(1/k)
      >= alpha^2 exp(ell(alpha^2 r v)-r(v-1-log v)).            (6)

Choose alpha=999/1000 for all ranks. For r=4 take v=11/10, so b>439/100. For r>=5 take v=1, so b>49/10. The negative of ell(b) decreases in b, and at both rational bounds it is <1/3: sum its first 100 terms exactly and bound the tail by (4/b)^101/[101(1-4/b)], using Catalan_m<=4^m. The accompanying standard-library replay verifies these two rational inequalities. Now 2log(alpha)>=-2(1-alpha)/alpha and v-1-log v<=(v-1)^2/2. For r=4 the logarithm in (6) is therefore greater than -2/999-1/3-1/50 > -3/8; for r>=5 the last term is absent. This proves (4).

Finally e/4 < e^(-3/8), since log 4=4sum_(j>=0) 1/((2j+1)3^(2j+1)) > 4(1/3+1/81)=112/81>11/8. Hence (2) and (4) yield T_d>N_d for all sufficiently large d of either parity. Their bounds hold uniformly in c in the fixed compact interval, the arbitrary index gaps and s>=ceil(d/2), proving the theorem.

## Scope and next directions

This adds a high-degree infinite tail at each fixed r>=4, even at any fixed large nonnegative intercept. It neither claims small-degree coverage at r=4..14 nor resolves the two singular boundary bands or F_0 corner. The full independent x,a,z conjecture remains open. Quantitative finite thresholds, rank three, and sharpening the negative contribution by joint U/node large deviations are natural next steps. The elementary rational constant comparisons are in [the replay](../sims/affine-highband-rates-agent36.py); the uniform asymptotic statements themselves are proved above. Independent review and external novelty assessment pending.
