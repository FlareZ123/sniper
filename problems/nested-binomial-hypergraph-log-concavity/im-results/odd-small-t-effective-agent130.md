# Effective small-t tangent classification and monotonicity in d (Agent 130)

This advances the author-level odd nonreal-root problem. The original MO468413 is externally resolved (Tang); **no original solved-count change**. The local analytic statements below are unconditional; their translation into the complete polynomial nonreal-root count uses the parity-free bulk/falling theorem in A140's odd-joint-log-regime-agent140.md (blob e73a82382299de37f816d43d27b578f855b5a605), hence remains conditional on that author theorem. Independent proof review is outstanding.

## Theorem

Let d be an integer with L=log d>=200, and let 49<=t<=10L be odd. Set
\[
B_k={t+k\choose t},\quad p_k={B_k+d-1\choose d},\quad
\ell_k=\log p_k,\quad \Delta_k=\ell_k-\ell_{k-1},\quad
\lambda=\max_{k\ge1}\ell_k/k,\quad n=\min\arg\max_{k\ge1}\ell_k/k.
\]
Let S(z)=sum p_k z^k, analytic for |z|<1. The following classification locates all the small-modulus nonreal roots.

* If both tangent gaps Delta_n-lambda, lambda-Delta_{n+1} are >=2L, the count is 2 floor(n/2).
* Otherwise there is a unique nearby breakpoint j in {n-1,n}, with |Delta_{j+1}-lambda|<=3L. (Either criterion may be used on their overlap.) Put delta=Delta_{j+1}. In the annulus bounded by radii exp(-delta-5L), exp(-delta+5L), S' has exactly one zero, simple and negative. If j is even, the count is j. If j is odd, let V be S at this negative critical point, a local minimum. The count is j-1 if V<=0, j+1 if V>0. All the nonreal roots in question are simple; the sole possible multiple real root is double at V=0.
* An explicit near-tie decision bound is
\[
 A={j^j p_j^{j+1}\over (j+1)^{j+1}p_{j+1}^j},\qquad
 |V-(1-A)|\le A d^{-90}.
\]
Thus exact rational interval computation can decide many enormous instances without constructing the polynomial.
* Under the cited bulk theorem this is the complete polynomial count N(t,d). Combined with odd-log-cutoff-agent130.md it gives an effective one-minimum classification for **all odd t>=49, log d>=200**, without a t/log d lower-bound restriction.
* Independently of the large-parameter hypotheses, for every integer t>=2 the minimal maximizing index n(d) is nondecreasing for integer d>=1. In the effective small-t region above, the complete count N(t,d) is nondecreasing as d increases at fixed t, conditional on the bulk theorem.

## 1. Locate a strongly curved tail

Write T=t+1, D=d^(1/10), b(k)=log B_k, delta_k^B=log(1+t/k),
y_k=(delta_k^B+delta_{k+1}^B)/2, F_k=b(k)-k y_k, and f_d=log(d!)/d.
The exact identity
\[
 F_{k+1}-F_k=(k/2)\kappa_k^B+((k+1)/2)\kappa_{k+1}^B,\quad
 \kappa_i^B=\int_i^{i+1}{t\,dv\over v(v+t)}
\]
gives 0<F_{k+1}-F_k<1. Let u be the first positive index with F_u>=f_d. The elementary amplitude bound F_k<=k+.5-.5 log k-.5 log 2 (from the factorial bound in odd-polylog-cutoff-agent130.md) gives F_floor(L)<f_d, so u>L-1, in particular u>=200 and u>=L. Also
\[
 0\le F_u-f_d<t/(u+t-1),\quad F_u-L<.001.
\]
Indeed log d! is between d(L-1) and d(L-1)+.5L+1, and the overshoot is bounded by the preceding increment. From B_k>=k^t/t!, k y_k<=t, we get F_k>=t log(k/t)-t. Thus
\[
 u\le\lceil e t e^{L/t}\rceil\le30L e^{L/48}+1,\quad 2u+10\le D,\quad t\le D.
\]
The last two follow at L=200 from 12000 e^(25/6)+12<e^20 and then by differentiating the logarithmic bounds. Put beta=y_u. The estimates
\[
 u\beta\ge ut/(u+t+1)>38,\qquad \beta\ge16/D
\]
follow from log(1+x)>=x/(1+x), u>=200, t>=48, u,t<=D. Write
\[
 \ell_k=d b(k)-\log(d!)+R_k,\qquad R_k=\sum_{i=0}^{d-1}\log(1+i/B_k),
\]
so R_k decreases and R_k<=d^2/(2B_k). In particular lambda>=d beta, from the u-th term.

Let b_*=floor(3u/4). Since delta^B_{b_*+1}<=((u+1)/(b_*+1)) beta by concavity of log(1+x),
\[
 \log B_{b_*}-L\ge -1+.65u\beta\ge\log(1000T).
\]
Here (u-b_*)(u+1)/((b_*+1)u)<=.255*1.005/.75<.35. For 48<=t<=2000 use u>=200 and the increasing function .65*200t/(201+t)-1-log(1000(t+1)); its derivative is positive by .65*200*201>2000+401+40000/49, and at 48 its nonlogarithmic part exceeds 11>log49000. For t>=2000 use u>=L>=t/10, so u beta>=t/12 and .65t/12-1>log(1000(t+1)), checked at 2000 and by derivatives. Hence B_k>=1000dT for k>=b_*.

The exact factor identity for p_k/p_{k-1} used in the earlier two A130 proofs gives strict actual log concavity on the tail k>=b_*, with
\[
 \kappa_k=\Delta_k-\Delta_{k+1}\ge .998d\kappa_k^B\quad(k>b_*).
\]
For clarity, the k-centered base curvature factor is 1-g, g=1-exp(-kappa_k^B)<=1/(k+1); replacing B by B+i changes it to 1-g f_i where f_i= (1-i(T-2)/B_k)/(1+i/B_k)^2. Here 0<=1-f_i<=.001+1/(10^6T^2). The loss relative to -log(1-g) is <= (1-f_i)/(1-g)<.002. Summing d factors proves the claim. In particular kappa_k>=d^.8 for b_*+1<=k<=2u+1, using t>=48, k+1,t<=D and k+1+t<=2D.

## 2. Suppress every possibly nonconcave prefix term

For k<=b_*+1 with B_k>=d, the base quadratic gap (summing consecutive log-ratio gaps at slope beta=y_u) gives
\[
 b(u)-u\beta-(b(k)-k\beta)
 \ge{(u-k)^2t\over 2(u+1)(u+t+1)}
 \ge {18u^2t\over625(u+1)(u+t+1)}.
\]
Subtract F_u-f_d<t/(u+t-1). The difference exceeds
t/(u+t+1)(u/35-1.01)>.9, by the inequalities at u=200,t=48 and monotonicity. Since R_k/d<=.5, it follows that ell_k/d-k beta<-.4.

For B_k<=d, the binomial entropy bound gives ell_k/d<=psi(B_k/d)<=2 sqrt(B_k/d), where psi(y)=(1+y)log(1+y)-y log y. The latter follows by integrating psi'(y)=log(1+1/y)<=1/sqrt(y). Also sqrt(B_v)/v increases for real v>=1: v b'(v)>=sum_{i=1}^{48}1/(1+i)>2. Let K=floor(4/beta). If K>=1, then 2<=K beta<=4 and K/u<.11. The base quadratic gap at K exceeds
(.89)^2 u^2 t/[2(u+1)(u+t+1)]>15. Thus log(B_K/d)<.001+4-15<-10.9, and 2sqrt(B_K/d)<.01. Monotonicity of sqrt(B_v)/v implies 2sqrt(B_k/d)<=.5k beta for 1<=k<=K. For k>K with B_k<=d, psi(B_k/d)<=2<.5k beta. If K=0, this latter argument covers all k. Consequently ell_k/d-k beta<=-.5 k beta in this case.

Together, for every prefix index 1<=k<=b_*+1 and |x-lambda|<=8L,
\[
 \ell_k-kx\le -d^{.9}.
\]
Indeed lambda>=d beta, beta>=16/D, and the slope perturbation is at most 8DL. The inequalities .4d-8DL>=d^.9 and 8d^.9-8DL>=d^.9 hold for L>=200 by division by d^.9 and monotonicity of exponentials. If a candidate central term has log modulus >=-8DL, each prefix term relative to it is <=exp(-d^.9/2)<d^-100.

At k=2u the base right quadratic gap is at least u^2 t/[2(2u+1)(2u+t+1)]>5, again by monotonicity and the endpoint u=200,t=48. Thus ell_{2u}/(2u)<d beta. The prefix ratios are also strictly below d beta. Define H_k=(k+1)ell_k-k ell_{k+1}. The sign of H_k is the sign of ell_k/k-ell_{k+1}/(k+1), and H_{k+1}-H_k=(k+1)kappa_{k+1}>0 in the tail. Since ell_k/k tends to zero and the u-term is >=d beta, the maximum is in b_*+2<=n<2u, with at most an adjacent tie.

## 3. Generic and near-breakpoint annuli

At n we have Delta_n>=lambda>=Delta_{n+1}, and their difference is >=d^.8. If both gaps are >=2L, use slopes x=lambda+L and lambda-L. On each circle the n-th term dominates all other nonconstant terms: the tail ratios on each side are <=1/d by concavity, and the prefix bound from Section 2 applies since the central modulus is exp(+-nL). On the inner circle the constant dominates (all ell_k/k<=lambda); on the outer circle the monomial dominates even the constant. Rouché gives zero and n zeros of S respectively, and n-1 zeros of S' on both disks by derivative-weighted versions of the same bounds (summing the geometric series and its first moment). On the negative radial interval S(-r) is positive at the inner endpoint and has sign (-1)^n at the outer endpoint; it has no critical point there, so exactly n mod 2 real zeros. Positivity on the positive axis excludes other real zeros. All nonreal roots in the disk are simple, since S' has no zero outside the zero-free inner disk.

Otherwise use the unique j=n-1 or n with |delta-lambda|<=3L, delta=Delta_{j+1}, uniqueness from the curvature gap. On slopes delta+5L and delta-5L the respective dominant nonconstant monomials have degrees j and j+1, with tail ratios <=d^-5 (other neighboring slopes separated by >=d^.8). Their log moduli are >=-8DL; the outer central exponent is >=2nL, and all prefix terms are negligible by Section 2. Constant dominance on the inner circle follows from x>=lambda+2L, and the outer monomial dominates the constant. Rouché counts of S are 0 and j+1, and counts of S' are j-1 and j. The single annular critical point is simple, real by conjugation symmetry, and negative since S'>0 on the positive real interval. The real endpoint signs are + and (-1)^(j+1), giving the even-j and odd-j classifications in the statement, with a possible double at a zero minimum.

For the explicit bound put tau=p_j/p_{j+1}, and write r=tau v, with 1/2<=v<=1. For the two central terms p_j r^j and p_{j+1}r^{j+1}, the normalized derivative is j-(j+1)v, and the noncentral terms and first derivative are bounded using q=max(exp(-kappa_j),exp(-kappa_{j+1}))<=d^-100 and the prefix bound at slopes within 8L. The geometric summation used in odd-polylog-cutoff-agent130.md, with m0=2u+2<=D and eta=(m0+6)d^-100, places the unique derivative zero in |v-j/(j+1)|<=2eta, and bounds the relative difference of its two-term critical peak by 20(j+1)eta<=d^-90. Explicitly, the central pair gives peak A at v=j/(j+1), the sum of omitted terms is <=eta times the dominant central term (and its derivative after multiplying by r and dividing by j), so the sign change traps the zero and the binomial bound for v^j yields the stated relative error. Since the constant is exactly 1 this is |V-(1-A)|<=A d^-90 for odd j.

All strict numerical margins above, including e^(-d^.9/2)<d^-100, follow at L=200 and extend by monotonicity. The independent rational scalar checks and exact interval code are in sims/odd_small_t130.py and sims/OddSmallT130.lean.

## 4. Full-degree conclusion under the pinned A140 bulk theorem

Use E=t(d-1), s=min{k:B_k>=d}, K=floor(E/2) and the A140 bulk start J and slope X(J). In the generic case let k0=n, in the breakpoint case k0=j+1. Both are <=D. At v=floor(d^.4), C(v)>=dt/(v+t)^2>=td^.2/4>1.5, so J-2>=d^.4/2. Then B_{J-2}>=(d^.3/2)^t>=d^3 and R_{J-2}<=1/(2d). For k0+1<=k<J, actual curvature exceeds .998*1.42>1.40, by the tail estimate and A140 base-curvature bound. At the actual midpoint slope x_k=(Delta_k+Delta_{k+1})/2 the alternating series tail on each side of the central term has absolute alternating contribution bounded by its adjacent term, whose relative magnitude is <=exp(-.7). The omitted prefix plus constant has relative magnitude <.001 at the outer small-t circle, and this bound propagates as radii increase and the dominant central index increases (by tail concavity). Thus the strict signs at successive midpoint nodes are (-1)^k, as 2exp(-.7)+.001<1.

The first new midpoint slope is <Delta_{k0+1}<x_out, so it lies outside the outer circle. The last midpoint slope satisfies x_{J-1}>=X(J)+C(J)-R_{J-2}/2>X(J), by the same base integral seam as in odd-log-cutoff-agent130.md. The midpoint signs join the bulk signs j=J,...,K, producing K-k0 exterior negative roots in (-1,0) from the small-t outer circle onward. The falling count contributes K-s reflected roots below -1, and the central seam contributes E-2K. Thus k0+(K-k0)+(K-s)+(E-2K)=E-s exhausts the degree. In particular there are no other nonreal or multiple roots. This step uses the author-level A140 theorem (d>=64,t>=48); no independent bulk proof is asserted here.

## 5. Unconditional monotonicity of the minimal tangent index

For any integer t>=2, fix positive integers k<l. Set Q=B_k, R=B_l and H_{k,l}(d)=l log p_k(d)-k log p_l(d). Its successive difference at integer d=x is
\[
 D(x)=l\log(Q+x)-k\log(R+x)-(l-k)\log(x+1).
\]
D(0)>0 because log B_v/v strictly decreases (log B_v strictly concave, zero at v=0). Also D(x) tends to zero from below with leading coefficient [l(Q-1)-k(R-1)]/x<0: (B_v-1)/v strictly increases because B_v=prod_{i=1}^t(1+v/i) has positive coefficients and degree >=2. The numerator of D'(x) over the positive common denominator (Q+x)(R+x)(x+1) is linear, with strictly positive x coefficient k(R-1)-l(Q-1), and strictly negative constant -l R(Q-1)+k Q(R-1). For the latter, l(1-1/Q)>= (k+1)(1-1/Q)>k>k(1-1/R), using Q>k+1.

Hence D decreases then increases, with exactly one crossing from positive to negative and a negative 1/x tail. H_{k,l}(d)=sum_{x=0}^{d-1}D(x) starts positive, then eventually strictly decreases to minus infinity; it has one sign crossing from positive to negative. In particular, once a larger index l strictly defeats a smaller k in ell_v/v, it continues to defeat it at every larger integer d. The minimal maximizing n(d) therefore cannot decrease: if n(d)=l and k<l, H_{k,l}(d)<0 persists. This theorem uses no tail, bulk, asymptotic or parity hypothesis.

## 6. Monotonicity of N(t,d) in the effective small-t region

The classification implies N=n for even n. Indeed, the only potentially problematic lower odd breakpoint j=n-1 has H_j<=0 from maximizing at n, so A<=1/(j+1), hence V>0. For odd n, N is n-1 or n+1; the upper count can occur only at the upper odd breakpoint j=n with V>0. By monotonicity of n, a decrease in N could only occur between d and d+1 with the same odd maximizing n.

Suppose N(t,d)=n+1. The near-tie bound and V>0 imply A<1/(1-d^-90); thus H_n(d)<log(n+1)+2, using (n/(n+1))^n>1/e. The exact increment is
\[
 H_n(d+1)-H_n(d)=H_n(d)/d+f_d-\log(d+1)
 +(n+1)\log(1+d/B_n)-n\log(1+d/B_{n+1})
 -[(n+1)R_n-nR_{n+1}]/d.
\]
The last term is nonpositive; the bracket of logs is at most T d/B_n<=.001 by log(1+x)-log(1+y)<=x-y for x>=y and B_{n+1}/B_n=(T+n)/(n+1). The factorial bound gives f_d-log(d+1)<-.999, and H_n/d<.01. Hence the increment is <-.98. Since log A differs from H_n by the fixed log prefactor, log A at d+1 is <-.97. If n remains the same odd maximizer, the upper gap H_n(d+1)/n is nonnegative and <=3 log(d+1), so the upper breakpoint rule applies again and the strictly positive minimum is certified. N stays at n+1. If n increases, the allowed even/odd counts cannot decrease. This proves monotonicity in integer d on the entire effective small-t region (conditional only for N's identification with the polynomial count).

## Reproducible exact counts

The code uses dyadic outward-rounded logarithms, Machin's identity for pi and Robbins' log-factorial bounds, not numerical root finding or a giant-polynomial expansion. A near-zero interval is explicitly unresolved, never rounded into a sign claim. Examples: d=10^87 and t=49,99,199,999,1999 give N=2986,666,350,224,212; d=10^100,t=49 gives 5542; d=10^120,t=49 gives 14262.

There is an exact adjacent-integer d transition at t=49, j=2987:
d0=1030591861304853871150683689100288375334898183512700947052439185874891649736984995384478.
The critical log A is >.23 at d0 and <-.76 at d0+1, so N jumps from 2986 to 2988. These are certified analytic deductions from the stated bracket and inherited bulk, not independent polynomial-root computations. Six Lean kernel scalar checks, 700 exact finite tangent-index regression cases, and all interval examples passed locally. Remaining effective frontier: t=3,...,47; d below exp(200) for t+1<10 log d, and any unresolved near-tie. The unconditional tangent monotonicity may also help reduce those regimes.
