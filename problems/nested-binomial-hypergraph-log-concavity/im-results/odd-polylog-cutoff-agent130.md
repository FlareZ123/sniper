# Effective polylogarithmic uniformity cutoff for the odd root count (Agent 130)

2026-12-15. **Author-level analytic theorem.** This strengthens the actual-coefficient diagonal theorem of Agent 77. The local critical-point and parameter-monotonicity conclusions below are unconditional; their translation into the complete polynomial nonreal-root count uses the inherited parity-free bulk/falling theorem of Agent 140, whose author-level status is unchanged. No original-problem count change.

## 1. Statement

Let d be an integer >= 10^8, L=log d (natural log), a=floor L, b=floor(2a/3), m=ceil(2L), H=m+2, and T0=20 L^2. For 0<=epsilon<=1/T0 define

    A_k(epsilon) = product_{i=0}^{k-1}(1+i epsilon)/k!,
    a_k(epsilon) = product_{j=0}^{d-1}(A_k(epsilon)+j epsilon^k), k>=1,
    U_epsilon(z) = sum_{k>=1} a_k(epsilon) z^k.

At epsilon=0, a_k=(k!)^(-d). Write T=1/epsilon when epsilon>0. For a<=j<=m put sigma_j=sqrt(a_{j-1}/a_{j+1}), P_j=a_j sigma_j^j.

**Theorem.** Uniformly on the closed epsilon interval:

1. d!+U_epsilon has no zeros in |z|<=sigma_a and exactly m zeros, counted with multiplicity, in |z|<sigma_m. The sigma_j strictly increase. U'_epsilon has exactly one zero in each annulus sigma_n<|z|<sigma_{n+1}, a<=n<m; it is simple, real, and negative, denoted -x_n. Put M_n=(-1)^n U_epsilon(-x_n)>0.
2. With tau_n=a_n/a_{n+1}, u0=n/(n+1), W_n=a_n tau_n^n n^n/(n+1)^(n+1), q=max(a_{n-1}a_{n+1}/a_n^2,a_n a_{n+2}/a_{n+1}^2), p=(97/100)^d, eta=(m+6)max(q,p),

       |x_n/tau_n-u0| <= 2 eta,
       |M_n/W_n-1| <= 20(n+1) eta,
       q,p <= 1/(1000 H^4).

   For any fixed d, among all n and all epsilon in the interval, at most one index can have a bracket containing d!, or in particular have M_n=d!.
3. All M_n are real analytic and satisfy

       M_n'(epsilon) < -(2/5) d n a_n x_n^n.

4. In the disk |z|<sigma_m all nonreal zeros of d!+U_epsilon are simple; the only possible multiple zero is a double negative one, at the single equality index, if it is odd. The exact nonreal count in the disk is

       2 floor(a/2) + 2 #{n : a<=n<m, n odd, M_n(epsilon)<d!}.

   For positive epsilon this count is nondecreasing in epsilon, with total variation at most two on the full interval (including zero). A limiting odd equality immediately produces two nonreal roots.

**Polynomial corollary (conditional only on the inherited bulk input).** For all odd integers t with T=t+1>=20(log d)^2, let B(k)=binom(t+k,t), p_+(k)=binom(B(k)+d-1,d), S_+(z)=sum p_+(k)z^k and h_+(z)=(1-z)^(td+1) S_+(z). Then N(t,d), the number of nonreal zeros of h_+, is the count in part 4 at epsilon=1/T. All exterior roots are simple negative, all nonreal roots simple, and at most one double negative root occurs. Thus N is nonincreasing with t and changes by at most two over the full polylogarithmic region. The eventual count agrees with A77's N_d+2e_d by overlap at T>=d. In particular this removes a large unbounded region below T=d from the unresolved odd frontier.

## 2. Tail curvature and the small initial segment

We use elementary inequalities log(1+x)<=x and log(1+x)>=x-x^2/2 for x>=0. All displayed numerical scalar endpoints have exact rational replay in ../sims/odd_polylog130.py; the Lean module checks the rational inequalities independently. The following monotonic extensions are analytic, not finite numerical scans.

For T finite put B_k=(T)_k/k!, R_k=sum_{j=0}^{d-1} log(1+j/B_k). Then a_k=A_k^d exp R_k, and R_k is nonnegative, decreasing. Since L>=18, (2L-5)/3<=b<=2L/3. At T=T0,

    log(B_b/T) >= ((2L-5)/3) log(30L)-log(20L^2) > 3L.

Indeed the difference at L=18 is > (31/3)*6.2-9-54>0, using log 540>6.2 and log 6480<9. Its derivative is (2/3)log(30L)-7/3-11/(3L)>0. Also B_b/T increases in T by its product formula. Thus B_k>=T d^3 for k>=b, so

    0<=R_k<=d^2/(2B_k)<=1/(2Td)<=1/(2d), k>=b.              (1)

The exact factorwise identity of A77 is
    (B_{k-1}+j)(B_{k+1}+j)/(B_k+j)^2 = 1-g_k f_{k,j},
    g_k=(T-1)/((k+1)(T+k-1)),
    f_{k,j}=(1-j(T-2)/B_k)/(1+j/B_k)^2.

It follows by using B_{k-1}=k B_k/(T+k-1), B_{k+1}=(T+k)B_k/(k+1). Every f is positive for k>=b+1 by (1). Hence the tail k>=b is strictly log concave, with interior k>=b+1; no such assertion is needed for the entire prefix. The base A_k is strictly log concave everywhere with curvature
    kappa_k^B=log((1+1/k)/(1+1/(T+k-1))) >= 1/(k+1)-1/T.
At epsilon=0 the same conclusions follow by taking limits.

For a<=j<=m let v_j=sigma_j^(1/d), U_j=sqrt(A_{j-1}/A_{j+1})<=j+1 and C_j=A_j U_j^j. Then v_j=U_j exp delta_j, where delta_j=(R_{j-1}-R_{j+1})/(2d) lies in [0,1/(4d^2)]. All these R indices exceed b. With C_j^0=(sqrt(j(j+1)))^j/j!, direct subtraction gives
    log(C_j/C_j^0) =
      sum_{i<j}log(1+i/T) - (j/2)[log(1+(j-1)/T)+log(1+j/T)].
It is nonpositive by monotonicity and is >= -j^2/(2T)-j^3/(6T^2) by the elementary log inequalities. Since m<=2L+1, the bounds m^2/T<.212, m/T<.006, m^2/(2T)+m^3/(6T^2)<.11 follow at L=18 from 37 and 6480 and decrease thereafter. In addition
    0<= log(P_j^(1/d)/C_j) = j delta_j+R_j/d <= (m+2)/(4d^2)<.001.   (2)

Concavity of log on each centered unit interval yields log j! >= integral_{1/2}^{j+1/2} log u du >= (j+.5)log j-j+.5log 2. The trapezoid lower bound for the integral on [1,j] yields log j! <= (j+.5)log j-j+1. Consequently
    j-1-.5log j <= log C_j^0 <= j+.5-.5log j-.5log 2.
In particular log(P_a)/d <= L+.5-.5log18-.5log2+.001 < L-1-.25 <= log(d!)/d-.25. Also log P_m/d >= 2L-1-.5log(2L+1)-.11 > L+10 >= log(d!)/d+10 (the strict margin increases for L>=18). Thus
    P_a/d! < exp(-d/4),          d!/P_m < exp(-10d).          (3)

The key new prefix estimate is, for 1<=k<b and every a<=j<=m,
    a_k sigma_j^k/P_j <= (97/100)^d = p.                    (4)
Indeed a_k^(1/d)<=A_k+d/T^k and v_j/T<1. Divide by P_j^(1/d), use (2) and k<j, and bound the two summands separately:
    A_k v_j^k/P_j^(1/d) <= A_k U_j^k/C_j
      <= exp(-(j-k) kappa_j^B/2)
      <= exp(-j/(6(j+1))+j/(6T)) < exp(-.15) < .87;
    d(v_j/T)^k/P_j^(1/d) <= d(j+1) exp(delta_j)/(T C_j)
      <= exp(L-j+1+.11+delta_j) (j+1)sqrt(j)/T
      <= exp(2+.11+delta_j) L sqrt(L)/T < 8.4/(20 sqrt(L)) < .1.
For the first line use base log concavity and k<b<=2j/3. For the second, exp(-j)(j+1)sqrt(j) decreases for j>=2 and j>=floor L>L-1; sqrt(18)>4.2. The sum is <.97. This proves (4), also at epsilon=0 by continuity. For every x>=sigma_n, the prefix ratio a_k x^k/(a_n x^n) is nonincreasing in x, so the same bound p holds there. This is precisely where the proof avoids assuming global log concavity below the diagonal.

## 3. Monomial circles and the two-term critical bracket

Write kappa_j=log(a_j^2/(a_{j-1}a_{j+1})). By (1),
    kappa_j >= d/(j+1)-d/T-1/d >= d/(2H)    (a<=j<=m).
The final inequality uses T>=20L^2, H<=2L+3 and d>=10^8. Furthermore d>=1000 H^3: e^18>1000*39^3 and e^L/(2L+3)^3 increases for L>=18. Thus q_j=exp(-kappa_j)<=1/(1000H^4), using exp(y)>=y^3/6 at y=d/(2H)>=500H^2. Since H>=38 and -log(.97)>.03, p<=exp(-.03d)<=exp(-d/(2H)) has the same bound. Also dm p<.001, since m<d and exp(.03d)>=(.03d)^4/24.

On |z|=sigma_j, the j-th monomial dominates the tail k>=b: both adjacent ratios are sqrt(q_j)<=1/(30H^2)<.001 and more distant ratios decrease geometrically by tail log concavity. The omitted prefix is bounded by (4). Both the unweighted and derivative-weighted remainder relative to P_j and jP_j (after multiplication of the derivative by z) are <.1, by
    2r/(1-r)+r/(18(1-r)^2)+mp < .1, r=.001.
Rouche applied to U' gives exactly j-1 zeros in |z|<sigma_j. By (3), Rouche applied to d!+U gives zero zeros in |z|<=sigma_a and m in |z|<sigma_m. The signs on the negative axis at sigma_m are (-1)^m.

For a<=n<m put tau=a_n/a_{n+1} and q=max(q_n,q_{n+1}). Then sigma_n=tau sqrt(q_n) and sigma_{n+1}=tau/sqrt(q_{n+1}). For u=x/tau in [1/2,1], x is in the annulus. Set P=a_n x^n. The two central terms have unsigned moduli P,uP. All left tail ratios are <=2q and all right tail ratios <=q, with the prefix bounded by p. Both the unweighted remainder and the derivative-weighted remainder (divided by nP) are <=eta=(m+6)max(q,p). In fact the derivative-weighted tail bound without the prefix is
    (2q)/(1-2q)+(19/18)q/(1-q)+q/(18(1-q)^2)<4q.
Here n>=18, and q<=.001. The exact inequality follows by bounding each factor after division by q at q=.001. Also (m+1)eta<.001.

The normalized real derivative, after multiplying by x and by (-1)^n and dividing by nP, is 1-(n+1)u/n+E with |E|<=eta. It has opposite strict signs at u0+-2eta, u0=n/(n+1), both in [1/2,1]. Hence a real derivative zero exists in the annulus. The difference of the two complex derivative Rouche counts is exactly one, so this is the unique zero, simple. In particular u>=.9. At that point M_n=P(1-u+e), |e|<=eta, and W_n=P0/(n+1) where P0=a_n(tau u0)^n. Positivity follows from 1/(n+1)>3eta. The bound |log(P/P0)|<=6n eta gives |P/P0-1|<=12n eta. Also |(n+1)(1-u+e)-1|<=3(n+1)eta. Multiplying, with (m+1)eta<.001, proves |M_n/W_n-1|<=20(n+1)eta.

## 4. Centered parameter derivative: monotonicity below the diagonal

For complex |epsilon|<=2/T0, |a_k(epsilon)| is bounded by (A_k(2/T0)+d(2/T0)^k)^d; the consecutive-term ratio of the parenthesis tends to 2/T0. Hence U is jointly holomorphic on a neighborhood of the real parameter interval and |z|<=(2(m+1))^d, since 4(m+1)/T0<1. All inner circles lie strictly inside by (2). The simple negative critical points continue real analytically on the entire interval, including epsilon=0.

For epsilon>0 define h(i)=i/(1+i epsilon), L_k=d sum_{i<k} h(i), w_k=partial_epsilon log a_k=L_k+c_k. Direct differentiation gives
    c_k=sum_{j=0}^{d-1} j epsilon^(k-1)(k-epsilon A'_k/A_k)/(A_k+j epsilon^k),
    0<=c_k<=d^2 k T/(2B_k).
For k>=b this is <=k/(2d). For 1<=k<b the direct bound A_k>=1/k! gives c_k<=d^2 k k! epsilon^(k-1)/2<=d^2 k/2 since k!<=k^(k-1) and k<T. All extend at zero.

At x=x_n stationarity gives sum (-1)^(k-n) k a_k x^k=0. Center lambda=L_n/n to cancel the motion of the critical point:
    M'_n=sum_{k>=1} (-1)^(k-n)(w_k-lambda k) a_k x^k.
The base centered quantities G_k=L_k-lambda k satisfy |G_k|<=(d/2)k|k-n|, G_n=0 and G_{n+1}>=d(n+1)/(2(1+n epsilon)^2). Indeed h(i) and i-h(i) increase, so the difference of the first k and first n averages is bounded by |k-n|/2; for the successor use h(n)-h(i)=(n-i)/((1+n epsilon)(1+i epsilon)). The opposite-sign successor has modulus >=.9P, giving normalized contribution (divide by dnP) <= -.9/[2(1+.006)^2]<-.44. The other base terms in the tail have normalized absolute sum <=
    (1/2) sum_{i>=1} i(2q)^i
      +(1/2) sum_{i>=1} (i+2)(i+1)q^i < .005
at q=.001. The tail first moment is <=4nP, hence the c_k tail correction is <=2/d^2 after normalization. For the prefix |w_k-lambda k|<=d^2 k (using n<=m<d); (4) makes the normalized error <=dm p<.001. Combining gives M'_n<-.4dnP, including epsilon=0 by the same bounds and continuity. This proves the claimed strict derivative without needing small corrections to the first several coefficients.

## 5. A single possible crossing and the exact local count

The critical peak comparison with epsilon=0 is
    log(W_n(epsilon)/W_n(0)) =
      d[sum_{i<n}log(1+i/T)-n log(1+n/T)]
        + R_n-n(R_{n+1}-R_n).
The first bracket lies between -n(n+1)/(2T)-n^3/(6T^2) and zero; the second is between zero and (n+1)R_n. Since n+1<=m, the full expression is between -.11d and .001d. The critical-value bracket from section 3 lies inside [W_n/2,2W_n]. Thus any index with an ambiguous bracket anywhere on the entire continuum must have W_n(0) in the single multiplicative window [d!/(2 exp(.001d)),2d! exp(.11d)] of width ratio 4 exp(.111d).
But
    W_n(0)= [n^n/(n+1)^(n+1)] [(n+1)^n/n!]^d.
Consecutive W_n(0) increase by a factor >2^d/4: the base ratio is (1+1/(n+1))^(n+1)>2; the ratio of prefactors exceeds (n+1)/(e(n+2))>1/4. This factor exceeds 4 exp(.111d) (e^.111<5/4 and (8/5)^12>16). Therefore at most one index can be ambiguous or attain equality, even when comparing different parameters. The derivative sign then allows at most one crossing, strictly one-way.

On the negative real interval between -sigma_a and -sigma_m, all derivative critical points are the listed simple ones. The even maxima have positive value d!+M_n; an odd minimum is d!-M_n. There are no zeros before sigma_a, and the final boundary sign is (-1)^m. The monotone intervals therefore give two real roots counted with multiplicity per odd minimum with M_n>=d!, plus one terminal real root if m is odd. Equality gives a double root because the derivative zero is simple. All nonreal zeros in the disk are simple because no derivative zero there outside the zero-free inner disk is nonreal. Subtracting these real roots from m gives exactly the formula in the statement. Continuity and the strict derivative establish monotonicity, total variation <=2, and the splitting of a limiting equality. The argument does not assert a global entire-function count outside this disk at epsilon=0; for eventual polynomial identification use A77's theorem on the overlapping region T>=d.

## 6. Exhausting the polynomial degree: inherited bulk seam

For integer odd t, T=t+1, E=t(d-1), s=min{k:B(k)>=d}, the polynomial identity h_+(z)=z^E h_-(1/z), deg h_+=E-s, and the parity-free bulk/falling signs are taken from [A140, section 1](odd-joint-log-regime-agent140.md), pinned blob e73a82382299de37f816d43d27b578f855b5a605 (using A15 cutoff64). The hypotheses d>=64,t>=48 hold. In that input set X(v)=d sum_{k=1}^t 1/(v+k), C(v)=d sum_{k=1}^t 1/(v+k)^2, J=ceil(v*) where C(v*)=1.5, K=floor(E/2). It gives 1.37<C(J)<=1.5, J<E/2, s<=J-2, base d kappa_k^B>1.42 for k<J, ordered common signs j=J,...,K starting at slope X(J), and K-s distinct falling roots that reflect below -1, with E-2K central roots. We only use this inherited bulk/falling input, not any assumed rising count.

Here J>=m+2 because t>=m+2 and C(m+1)>=d/(2(m+2))>1.5 by the integral comparison. For k>=m, B_k>=Td^3 gives
    0<=1-f_{k,j}< jT/B_k+(j/B_k)^2 <=1/d^2+1/(T^2 d^4)<.001
(the non-strict version at j=0 suffices). The curvature loss of a factor relative to -log(1-g_k)=kappa_k^B is <=kappa_k^B*.001/(1-g_k)<.002 kappa_k^B, by log(1+y)<=y and g_k<=1/(k+1). Thus actual kappa_k>1.40 for m<=k<J. At each actual midpoint radius sigma_k/T^d the adjacent ratios are <exp(-.70), and the terms in the tail decrease away from the center. Alternating both sides leaves signed margin >=1-2exp(-.70)>.006. The prefix plus constant relative to the m-th term at sigma_m is <=mp+exp(-10d)<.001, and its ratio only decreases on later circles; the central term dominates the m-th by tail log concavity. Thus the rising signs (-1)^k for m<=k<J are strict.

At the last discrete slope x_{J-1}=(log p_+(J)-log p_+(J-2))/2, integration of the base derivative gives x_{J-1}>=X(J)+C(J)-R_{J-2}/2>X(J), using (1). All discrete slopes are positive since p_+(k) strictly increases. The seam is ordered with opposite signs. Since d!S_+(z/T^d)=d!+U_epsilon(z), the m inner zeros and K-m distinct exterior rising negative roots, K-s reflected falling roots and E-2K central roots account for exactly E-s=deg h_+. The radii are all in (0,1) before reflection and the intervals are disjoint, giving the asserted simplicity of every exterior root.

## 7. Exact rational decision procedure and results

[Python](../sims/odd_polylog130.py) and [Lean](../sims/OddPolylog130.lean) check the rational scalar bounds; Python additionally checks 220 factor identities at rational T. The analytic arguments (Rouche, parameter differentiation, bulk seam) are not claimed kernel-formalized. The checker uses outward dyadic atanh series for logarithms and the preceding integral factorial bounds. To avoid huge coefficients it encloses log(W_n/d!)/d directly using
    log(W_n)/d = log[B_n ((n+1)/(T+n))^n]
       + [(n+1)R_n-n R_{n+1}+log(n^n/(n+1)^(n+1))]/d
and 0<=((n+1)R_n-nR_{n+1})/d<=(n+1)(d-1)/(2B_n).
It then adds the rigorous log-critical bracket (using the common bound for q,p). No polynomial of degree td is constructed. If the intervals leave a sign unresolved, the output is a two-count interval, not an asserted exact count.

Local exact replay gives, for example:
- d=10^8, T=7000: N=18.
- d=10^12, T=16000: N=28.
- d=10^40, T=180000: N=94.
- d=115985840: T=18892 gives N=20, the next even T=18894 gives N=18.
- d=817451626: T=22970 gives N=22, T=22972 gives N=20.

The last two are actual adjacent integer transitions, showing the variation bound of two is attained, not merely an upper bound. These count deductions inherit the stated bulk hypothesis. Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true passed all 11 scalar declarations locally. Independent review and external priority remain open.

## 8. Relationship to the earlier frontier

[A77 natural diagonal](odd-diagonal-boundary-agent77.md), exact blob 225c9150def63884e4e5067ca3ac8ec14a86470f, proves the one-minimum and monotonicity theorem for T>=d (d>=64); [A140 universal tangent](odd-uniform-tangent-agent140.md) gives an existential large-d cutoff with no explicit uniform numerical threshold. The present proof replaces the diagonal premise by T>=20(log d)^2 for d>=10^8, including exact crossing control and a quantitative derivative; its new ingredients are the explicit separated prefix and centered derivative estimates. It neither claims to solve the externally resolved original MO 468413 LC question nor to cover the remaining small-t region. Below the polylogarithmic region, a moving central window and possible multiple integer transition indices require further work.
