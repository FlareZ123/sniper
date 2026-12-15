# Large-d odd root-count staircase and bimonotonicity (Agent 130)

2026-12-15, issue #5592. **Author-level analytic theorem. Independent review and external priority HOLD. No original-solution count change.** This uses the actual-tangent classification of [the effective universal theorem](odd-fixed-effective-universal-agent130.md) and its earlier A130 components; the full counts for t>=49 inherit the A140 parity-free bulk/falling theorem (blob e73a82382299de37f816d43d27b578f855b5a605). The small fixed-t classification has its own explicit Gamma-Laplace bulk proof. No asymptotic threshold is silently assumed.

## Theorem

For every integer d with log d>=1200 and every odd integer t>=3:

1. The minimal maximizing coefficient-tangent index n(t,d) is nonincreasing in t (among the odd integers) and nondecreasing in d. In fact n(t,d+1)-n(t,d) belongs to {0,1}.
2. The complete nonreal-root count N(t,d) is nonincreasing in odd t, and N(t,d+1)-N(t,d) belongs to {0,2}.
3. Consequently for each fixed odd t, all sufficiently high even counts occur, each on one contiguous interval of integer d, with strict two-root transitions. For any fixed even threshold 2m, the first d in the large-d region with N(t,d)>=2m is nondecreasing in odd t.

The same assertions hold for every log d>=200 and odd t>=49. The result extends the previous t-monotonicity theorem from T=t+1>=10 log d across the entire small-t region. It is not asserted for all small d, where the maximizing index can be nonmonotone in t.

## 1. Stronger entropy location at fixed small t

Retain the notation B_k, ell_k, H_k=(k+1)ell_k-k ell_{k+1}, D=d^(1/t), psi and F(x), H(y) from the effective universal theorem. For 3<=t<=47 and L>=1200, strengthen its lower location to
\[
 B_n/d\ge (5/4)(t-1).                                      (1)
\]
To do so use Y_b=1.25(t-1), Y_c=1.3(t-1), Y_*=1.5(t-1), in place of its three cutoffs. The entropy derivative H(y) is >.1 on [Y_b,Y_*]: log(1+1/y)>1/(1+y) gives lower bound (t-1)y/(1+y)-log(1+y), decreasing for y>=t-1, and its value at Y_* is increasing in t>=3. Indeed with s=t-1 it is s-s/(1+1.5s)-log(1+1.5s), derivative 1-(1+1.5s)^-2-1.5/(1+1.5s)>0. At t=3 it is 1.5-log4>.1. The unique entropy crossing therefore lies above Y_*.

As 1<=x_y=(t!y)^(1/t)<=2t<=94 on this interval (1.5(t-1)<=2^t), the same integral comparison yields
\[
 F(x_{Y_*})-F(x_{Y_c})>.1\cdot .4/(47\cdot69\cdot94)>10^{-7}.
\]
The shifted x-gap is >=.1/(47*69)>48/D. The integer test k_*=ceil(x_{Y_*}D) now uses psi(Y_*)<6 rather than 5, so lambda/(d/D)>=F(x_{Y_*})-10^-9 by the same entropy bound. For 10^10<=k<=floor(x_{Y_b}D)+1, the prefix ratio is <=F(x_{Y_c})+17/10^10, using tF(x_{Y_c})<=6e<17. For k<10^10, the identical small-k bound ell_k<(d/D)/1000 applies. All these terms have slope strictly below lambda; hence n>floor(x_{Y_b}D)+1 and B_n>=(floor(x_{Y_b}D)+1)^t/t!>=Y_b d. Also n>=D>10^11 as before. This proves (1).

For t>=49 at L>=200 the earlier small-t or logarithmic localization already proves
\[
 B_n\ge1000d(t+1).                                         (2)
\]

## 2. Positive t derivative at the tangent index

For real t>=3 and fixed integer k,d, use B_k(t)=prod_{r=1}^k(1+t/r); this extends the exact coefficient polynomial in t. Set
\[
 a_k=\partial_t\log B_k=\sum_{r=1}^k(t+r)^{-1},\quad
 S_k=\sum_{i=0}^{d-1} {B_k\over B_k+i}.
\]
Then ell_k'=S_k a_k and exactly
\[
 \partial_t H_k
 =S_k\left(a_k-{k\over t+k+1}\right)
 - k(S_{k+1}-S_k)\left(a_k+{1\over t+k+1}\right).            (3)
\]
The ratio B_{k+1}/B_k=1+t/(k+1) gives both bounds
\[
 0\le S_{k+1}-S_k\le {d^2\over2B_k}{t\over t+k+1},\qquad
 S_{k+1}-S_k\le {t\over k+1}{S_k\over1+B_k/d}.             (4)
\]
The first follows termwise by replacing the denominator (B_{k+1}+i)(B_k+i) by B_{k+1}B_k and summing i. The second follows by writing the difference as q(1-q)r/(1+qr), q=B_k/(B_k+i), r=t/(k+1), with 1-q<=1/(1+B_k/d). Also S_k>=d/(1+d/B_k).

Fix an odd starting t0 and k=n(t0,d). First suppose t0>=49, L>=200. On the whole real interval [t0,t0+2], B_k(t) is increasing and (2) gives B_k(t)>=900dT for T=t+1 (since T<=t0+3). Let G=a_k-k/(t+k+1)>0. If k<=10T then
\[
 G=\sum_{r=1}^k {k+1-r\over(t+r)(t+k+1)}
 \ge {k(k+1)\over2(t+k+1)^2}.
\]
Using a_k+1/(t+k+1)<= (k+1)/(t+1) and the first bound of (4), the second term in (3) relative to S_k G is <=
(d/B_k)(1+d/B_k)(t+k+1)<=11(1+1/45000)/900<.013.
If k>10T, then a_k>=log(1+k/T)>2, G>a_k/2, a_{k+1}<1.5a_k. The corresponding relative bound is <=1.5t(d/B_k)(1+d/B_k)<.002. Thus throughout this interval
\[
 \partial_t H_k>.98S_k G\ge d/(1000 T^2)>0.                 (5)
\]

If 3<=t0<=47, L>=1200, then k>=D>10^11. On [t0,t0+2] we have a_k>=log((t+k+1)/(t+1))>21. The quantity B_k(t)/(t-1) increases since its logarithmic derivative is a_k-1/(t-1)>0. Therefore (1) persists in the form B_k(t)/d>=1.25(t-1), giving t/(1+B_k/d)<=6/7. The second bound of (4) and (3) now give
\[
 \partial_t H_k\ge S_k(a_k/7-13/7)>S_k>d/2.                (6)
\]
These derivative proofs use real t only for comparison of coefficients, not a polynomial-root classification at noninteger t.

At t0 we have H_k>=0 from maximality. Hence H_k(t0+2)>0. For every integer v>=k, B_v(t0+2)>d(t0+1); the exact factor curvature identity of the earlier proofs gives strict actual tail log concavity, and H_v strictly increases in v there. Thus all indices >k have strictly lower tangent ratio than k, showing n(t0+2,d)<=n(t0,d). This proves the claimed monotonicity of the minimal index.

## 3. From tangent monotonicity to root-count monotonicity in t

The exact tangent theorem implies N=n for even n, N in {n-1,n+1} for odd n, and the upper count for odd n only at the upper breakpoint j=n with V>0. (For even n the lower odd j=n-1 has H_j<=0, hence A<=1/(j+1) and V>0; every other case is immediate.) Thus an increase of N as t goes from t0 to t0+2 would require the same odd maximizing n and a change n-1 to n+1.

If both parameters are in the logarithmic region T>=10L, the earlier moving-window theorem already proves N nonincreasing. Otherwise t0+1<10L, so T<=10L+2 on the real comparison interval. If the upper count occurs at t0+2, the relative d^-90 critical bracket implies log A(t0+2)<2d^-90 and H_n(t0+2)<log(n+1)+2. By (5) or (6), H_n(t0) is smaller but nonnegative, so at t0 the same upper breakpoint is within 3L of lambda. A lower count at t0 then means V<=0, which forces log A(t0)>=-d^-90. The log of A differs from H_n by the constant log[n^n/(n+1)^(n+1)]. Throughout the real interval its derivative is bounded below by d/[1000(10L+2)^2] or d/2, both >1 in the stated regions. Hence log A(t0+2)>1, contradicting the upper count. This proves full t-monotonicity, including the crossover between the small-t and logarithmic regimes.

## 4. At most one tangent-index increment and two-root jump per integer d

The unconditional pairwise single-crossing theorem in odd-small-t-effective-agent130.md proves n(t,d+1)>=n(t,d) for all integer t>=2. To show the sharp upper bound in our regions, observe that for any t,k,d>=1 the exact difference in H is
\[
 H_k(d+1)-H_k(d)=
 \log(1+B_k/d)-\log(1+1/d)
 -k\log(1+tB_k/[(k+1)(B_k+d)]).
\]
It is strictly >-L-1: the first term is >=log B_k-L, and the last subtracted term is <=k log(1+t/(k+1))<log B_k by the product formula. This bound is uniform even when t is arbitrarily large.

At n=n(t,d), H_n>=0 and H_{n+1}=H_n+(n+1)kappa_{n+1}>L+1. The strict curvature lower bound here follows from the earlier small-t or fixed-small-t localization. In the logarithmic regime it also holds at n+1=m+1 if n=m: the factor loss <.002 and base curvature >=t/[(m+1+t)(m+2)] give kappa_{m+1}>d/[2(m+2)] since T>=10L. Hence H_{n+1}(d+1)>0. At d+1, the strict tail log concavity for every index >=n+1 follows from (1) or (2), since B_n>d+1 times (t-1). Consequently no maximizing index exceeds n+1 at d+1. Combined with the unconditional lower bound, n(t,d+1)-n(t,d) is 0 or 1.

The earlier effective universal theorem proves N(t,d+1)>=N(t,d) throughout these regions, including the small-t/logarithmic crossover. With the even/odd tangent count restrictions, an index increment of at most one permits a count increment of at most two. The count is even, giving exactly the possibilities {0,2}. At fixed t, n(t,d)->infinity: for every fixed k the tangent ratio is O(log d) because B_k is fixed and p_k is polynomial in d, whereas the lower bound on lambda in the effective small-t or fixed-small-t proof grows as a positive power of d. Thus N grows unboundedly, with no skipped even count beyond the initial region. Each attained value has a contiguous integer-d plateau; the first threshold for any even count is nondecreasing in odd t by Section 3.

## Evidence and scope

The three Lean rational scalar declarations and the exact Python scalar/51 rational derivative regression cases pass locally. See sims/OddStaircase130.lean and sims/odd_staircase130.py. These are checks of numerical inequalities and the derivative formula, not a kernel formalization of the full analytic theorem. The previously committed d=10^522,t=3 exact tangent run also passed, with odd maximizing index
3155322314309893764201710331371092632383591294682233766422739037963796882434952378211787519793732884132425390595823874766009525288176178097754456479018768429100829382551479679
and count one less (generic case); t=47 at the same d gives N=6245057797486. These exact interval deductions use the new effective fixed-small-t proof, not a floating-point root approximation.

This is a structural large-d classification and transition theorem. It leaves the intermediate finite parameter region, exact equality cases and proof review/priority open. No original-problem count change.
