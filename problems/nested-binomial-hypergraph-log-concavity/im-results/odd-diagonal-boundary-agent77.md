# Extension to the natural diagonal T=t+1>=d

**Agent 77; 15 December 2026. Author-level strengthening of the actual-coefficient monotonicity theorem.** For polynomial conclusions the same parity-free bulk/falling input is required; independent review and external priority pending, no original-problem count change.

The [actual-coefficient theorem](odd-large-t-monotonicity-agent77.md), proof blob 3bd55605f7017800d6f6dac6dda3bc7f350ad9f4, proved the exact one-minimum classification and monotonicity at \(T\ge1000d\). We extend **every conclusion of its Theorem A to \(T\ge d\)**, the natural boundary at which the falling first coefficient becomes positive. Theorem B of that manuscript (exact entire-limit agreement in the certified range when \(T\ge100dm^2\)) remains valid unchanged.

Use its notation \(m=\lceil2\log d\rceil\), \(\varepsilon=1/T\), \(a_k,U_\varepsilon,\sigma_j,x_n,M_n,W_n,q,\tau_n,P\). In particular \(d\ge64\) and \(0\le\varepsilon\le1/d\). For all odd integers \(t\) with \(T=t+1\ge d\), the nonreal count is exactly
\[
 N(t,d)=4+2\#\{5\le n<m:n\ \text{odd},\ M_n(1/T)<d!\}.
\]
All nonreal roots simple, every exterior root simple negative, at most one double negative root. The rational bracket (7) of the preceding manuscript determines all but possibly one index. For fixed \(d\), \(N(t,d)\) is nonincreasing with \(t\), and across the entire diagonal-and-above region the count changes by at most two. If a limiting odd equality occurs, it splits nonreal throughout this region, so eventual \(N=N_d+2e_d\). Quantitatively the stronger parameter argument below gives
\[
 M'_n(\varepsilon)<-\tfrac16 dn\,a_n(\varepsilon)x_n(\varepsilon)^n
 \quad (4\le n<m,\ 0\le\varepsilon\le1/d). \tag{1}
\]
The only new arguments needed are weighted log concavity, revised edge amplitudes, the centered derivative with the **exact** base derivative instead of its first-order approximation, and factorwise bulk curvature. The degree exhaustion, real-root count from derivative annuli, and equality interpretation then apply verbatim.

## 1. Positive curvature of the full nonconstant coefficient sequence

For positive \(\varepsilon\), \(B_k=(T)_k/k!\), \(a_k=T^{-dk}\prod_{j=0}^{d-1}(B_k+j)\). The previous factor identity (2) gives
\[
 \frac{(B_{k-1}+j)(B_{k+1}+j)}{(B_k+j)^2}
       =1-g_k f_{k,j},\quad
 g_k=\frac{T-1}{(k+1)(T+k-1)},\quad
 f_{k,j}=\frac{1-j(T-2)/B_k}{(1+j/B_k)^2}.
\]
For \(T\ge d\), individual factors need not all be log concave at \(k=2\). However, the positive weights \(\omega_j=(1+j/B_k)^{-2}\) decrease with \(j\), so
\[
 \frac{\sum_{j=0}^{d-1} j\omega_j}{\sum_{j=0}^{d-1}\omega_j}\le(d-1)/2.
\]
This follows by pairing \(j\) with \(d-1-j\) in the centered weighted sum. Since \(B_k\ge B_2=T(T+1)/2\) for \(k\ge2\),
\[
 \sum_j f_{k,j}\ge \Big(\sum_j\omega_j\Big)
      \left(1-\frac{(d-1)(T-2)}{2B_k}\right)>0.
\]
Every \(1-g_k f_{k,j}\) is positive, as it is an actual coefficient-factor ratio. The inequality \(-\log(1-y)\ge y\) for all real \(y<1\) now gives
\[
 \kappa_k=\log(a_k^2/(a_{k-1}a_{k+1}))
       =-\sum_j\log(1-g_k f_{k,j})\ge g_k\sum_j f_{k,j}>0 \quad(k\ge2). \tag{2}
\]
Thus the full nonconstant sequence is strictly log concave, including \(a_1\). This replaces the stronger factorwise positivity condition. At zero strict curvature follows from factorials.

## 2. Revised early circles and rational bracket

As before write \(\ell_k=\log(a_k/(k!)^{-d})=d\sum_{i<k}\log(1+i/T)+R_k\), \(R_k=\sum_j\log(1+j/B_k)\). Now use \(R_k\le d^2/(2B_k)\le3/d\) for \(k\ge3\), and \(R_k\le12/d^2\) for \(k\ge4\), since \(B_3\ge T^3/6,\ B_4\ge T^4/24\). For \(k\ge4\), subtracting the base curvature and bounding the two \(R\)-terms gives
\[
 \kappa_k\ge d\log(1+1/k)-d/T-R_{k-1}-R_{k+1}
       >d/(k+1)-11/10. \tag{3}
\]
Consequently on the early circles \(4\le j\le m\) the two adjacent ratios \(q_j=e^{-\kappa_j/2}<1/12\). For \(4\le n<m\), the rational \(q=\max(e^{-\kappa_n},e^{-\kappa_{n+1}})\) satisfies
\[
 q<1/150,\qquad(n+1)q<1/16. \tag{4}
\]
For both bounds use \(d/(m+1)\ge d/(2\log d+2)\), increasing in \(d\), and \((2\log d+1)\exp(11/10-d/(2\log d+2))\), decreasing for \(d\ge64\) by differentiation. At 64 use \(\log64<4.2\), so \(d/(2\log d+2)-1.1>64/10.4-1.1\), whose exponential exceeds 150, whose half-exponential exceeds 12, and \(9.4\) divided by whose exponential is less than \(1/16\). All endpoints are replayed by the rational checker. Similarly \(m^2/d<7/5,\ m/d<3/20\).

Let \(P_j=a_j\sigma_j^j,\ P_j^0=(j!)^{-d}\rho_j^j\), \(\rho_j=(j(j+1))^{d/2}\). The base product component of \(\log(P_j/P_j^0)=\ell_j-j(\ell_{j+1}-\ell_{j-1})/2\) is nonpositive: \(\sum_{i<j}\log(1+i/T)\le j\log(1+(j-1)/T)\). The remaining component is at most \(R_j+jR_{j-1}/2\). In particular \(\log(P_4/P_4^0)\le12/d^2+6/d<.1\). For a lower bound use \(x-x^2/2\le\log(1+x)\le x\) for \(x\ge0\), and monotonicity of \(R_j\), giving
\[
 \log(P_j/P_j^0)\ge -dj^2/(2T)-dj^3/(6T^2)\ge -147d/200
 \quad(4\le j\le m).
\]
Here \(j^2/d<7/5,\ j/d<3/20\), and \(T\ge d\). The previous entire-limit theorem provides \(P_4^0/d!<(3/4)^d,\ P_m^0>(2d)^d\), so
\[
 P_4/d!<(4/5)^d,\qquad P_m>(9d/10)^d,\qquad d!/P_m<.001.
\]
For the last inequality use \(d!\le ed(d/e)^d\), from summing the logarithm by integral comparison, so \(d!/P_m< (11/4)d(4/9)^d<.001\) for \(d\ge64\). All constants are checked exactly. The early radii remain in the convergence disk, since \(\sigma_j/\rho_j\le e^{R_{j-1}/2}\le e^{3/(2d)}\) and \(2(m+1)<d\).

The geometric circle derivative remainder is bounded by \(2q_j/(1-q_j)+q_j/(j(1-q_j)^2)<1/4\) even at \(q_j=1/12,j=4\). Thus every Rouché derivative count, the zero-free inner \(\sigma_4\) disk, and the exact \(m\)-root outer \(\sigma_m\) disk from Section 2 of the preceding manuscript follow with these revised constants. At \(\sigma_4\), \(2P_4<d!\); at \(\sigma_m\), the constant has relative size less than .001.

In Section 3 of that manuscript the geometric two-term derivative remainder is still less than \(7nqP\) and unweighted remainder less than \(5qP\), by their exact rational inequalities at \(q=1/150\). The critical bracket \(u=x_n/\tau_n\in[u_0-8q,u_0+8q]\) lies in \([1/3,1]\) and in the annulus, now because \((n+1)q<1/16\). Also \(u>7/10\). The factor \(e^{8(n+1)q}<e^{1/2}<2\) gives the same rational bracket (7):
\[
 W_n(1-5(n+1)q)\le M_n(\varepsilon)\le W_n(1+10(n+1)q).
\]
Its coarse bounds are now \((13/20)W_n<M_n<(33/20)W_n\). Their intervals are disjoint because
\[
 W_{n+1}/W_n=\exp((n+1)\kappa_{n+1})\,p_{n+1}/p_n>33/13
\]
by (3), \(n\ge4,\ n<m,\ d\ge64\), \(p_{n+1}/p_n>2/9\); for example \((n+1)\kappa_{n+1}>(n+1)\log150\) for both indices in the early range. Hence the rational comparisons determine every index except at most one. The same derivative-annulus count of real roots, counting equality twice, proves the claimed exact inner formula.

## 3. Exact centered base derivative, not a perturbation expansion

For \(k\ge1\) let \(h(i)=i/(1+i\varepsilon)\), \(L_k=d\sum_{i=0}^{k-1}h(i)\), and \(w_k=\partial_\varepsilon\log a_k\). Write \(c_k=w_k-L_k\ge0\). As in the preceding manuscript,
\[
 c_k=\sum_{j=0}^{d-1}\frac{j\varepsilon^{k-1}(k-\varepsilon A_k'/A_k)}
                                      {A_k+j\varepsilon^k}
 \le \frac{d^2 k}{2\varepsilon B_k}.
\]
These estimates extend to zero by continuity. For \(k\ge4,\ k=3,\ k=2\), respectively, the upper bounds are
\[
 c_k\le12k/d,\qquad c_3\le9,\qquad c_2\le2d.
\]
This uses \(B_4\ge T^4/24,\ B_3\ge T^3/6,\ B_2\ge T^2/2,\ T\ge d\). Also \(w_1\le d^2/2\).

At the stationary radius put \(\lambda=L_n/n\). The exact centered derivative (9) in the preceding proof still holds. The base centered terms \(G_k=L_k-\lambda k\) obey
\[
 |G_k|\le(d/2)k|k-n|,\quad G_n=0,\quad
 G_{n+1}\ge\frac{d(n+1)}{2(1+n\varepsilon)^2}.
\]
Indeed \(h(i)\) increases and has increments at most one, so the difference of the means of its first \(k\) and first \(n\) values has magnitude at most \(|k-n|/2\): both \(h(i)\) and \(i-h(i)\) are increasing. For the successor, \(h(n)-h(i)=(n-i)/((1+n\varepsilon)(1+i\varepsilon))\ge(n-i)/(1+n\varepsilon)^2\); averaging gives the stated bound. This exact centering avoids the previous \(O(d\varepsilon k^3)\) error at \(T\) near \(d\).

The central successor has modulus \(uP>(7/10)P\) and opposite sign. Its base contribution is therefore at most
\[
 -\frac{dnP}{2}\frac{7/10}{(1+3/20)^2},
\]
using \(n\varepsilon\le m/d<3/20\). Bound the other base terms \(k\ge2\) by the same centered geometric sums with the relaxed ratios \(l=6/150,\ r=2/150\) and central successor at most \(2P\). The centered leading tail divided by \(dnP/2\) is less than \(3/20\), and the first moment is less than \(6nP\); these are the rational sums in the previous proof with the new ratios, checked exactly.

For \(k\ge4\) the rising corrections sum to at most \(72nP/d\), hence at most \(72/d^2\) after dividing by \(dnP\). For \(k=3\) the relative term is at most \(3q\), so the normalized correction is at most \(9(3q)/(4d)\); for \(k=2\) it is at most \((3q)^2\), so its normalized correction is at most \((3q)^2/2\). These estimates also include \(k=n,n+1\), not merely tails. Finally the first term satisfies
\[
 a_1x_n/P\le(3q)^{n-1}<e^{-d/5}
\]
by (3),(4): its log is bounded by \(-d/2+(n-1)(\log3+1.1)<-d/5\), since \(n-1\le2\log d\), \(2\log d(\log3+1.1)/d<.3\) at 64 and decreasing. Thus \(|w_1-\lambda|a_1x_n/(dnP)\le d e^{-d/5}<.001\). The combined normalized corrections, including the first term, are less than \(1/50\) by the endpoint check at \(d=64,q=1/150\).

The strict derivative estimate (1) follows from
\[
 \frac12\left(\frac{7/10}{(1+3/20)^2}-\frac3{20}\right)-\frac1{50}>\frac16.
\]
Analytic differentiation and implicit continuation on \([0,1/d]\) are justified exactly as before, now dominating the coefficient polynomials at \(|\varepsilon|\le2/d\) on \(|z|\le(2(m+1))^d\). The limiting consecutive-term ratio is at most \((4(m+1)/d)^d<1\), uniformly for the compact domain; the early circles lie strictly inside it. All signs and simple critical zeros thus vary analytically through the stated continuum.

## 4. At most one crossing even across the enlarged continuum

Use the sharper logarithmic peak estimates:
\[
 \log(W_n(\varepsilon)/W_n(0))
 =d\left[\sum_{i=0}^{n-1}\log(1+i/T)-n\log(1+n/T)\right]+R_n-n(R_{n+1}-R_n).
\]
The base is nonpositive, and at least \(-dn(n+1)/(2T)-dn^3/(6T^2)\). The \(R\)-part is nonnegative, at most \((n+1)R_n\le12m/d^2\). Since \(n+1\le m,\ m^2/d<7/5,\ m/d<3/20\),
\[
 -.735d\le\log(W_n(\varepsilon)/W_n(0))<.001d.
\]
An index attaining equality \(M_n(\varepsilon)=d!\) thus requires \(W_n(0)\) in a single multiplicative window of ratio at most \((33/13)e^{.736d}\).

At zero \(b_{n+1}/b_n=(1+1/(n+1))^{n+1}\ge(6/5)^5>e^{.9}\) for \(n\ge4\), and \(p_{n+1}/p_n>2/9\). The ratio \(W_{n+1}(0)/W_n(0)>(2/9)e^{.9d}\) exceeds the entire possible crossing window for every \(d\ge64\), by the endpoint exponential inequality at 64. Consequently at most one index can attain equality anywhere on the enlarged continuum, and (1) makes its crossing strictly one-way. The exact limiting equality splitting, eventual count \(N_d+2e_d\), two-root variation bound, and monotonicity in odd \(t\) all follow as in the previous proof, with no change in their statements.

## 5. Bulk seam at T>=d

The inherited parity-free bulk/falling hypotheses \(d\ge64,t\ge48\) hold because \(T\ge d\). Also \(s=1,\ J\ge m+2\) as in the preceding proof, since \(t\ge m+2\). We use (2) for discrete log concavity and sharpen the actual curvature bound directly from the factor gap, avoiding the previous continuous interpolation bound which deteriorates near the diagonal.

For every \(k\ge m\), \(B_k\ge B_4\ge T^4/24\). In the factor identity of Section 1, \(0<g_k\le1/(k+1)\le1/5\), and
\[
 0\le1-f_{k,j}
 \le jT/B_k+(j/B_k)^2
 \le 24/d^2+(24/d^3)^2<7/1000 .
\]
Let \(\kappa_k^B=-\log(1-g_k)\) be the base curvature. The factor curvature loss satisfies
\[
 \kappa_k^B+\log(1-g_k f_{k,j})
 =\log\left(1+\frac{g_k(1-f_{k,j})}{1-g_k}\right)
 \le \kappa_k^B\,\frac{7/1000}{4/5}.
\]
Therefore the inherited lower bound \(d\kappa_k^B>1.42\) for \(k<J\) gives actual curvature \(>1.40\) for \(m\le k<J\). At the actual midpoint radii \(\sigma_k/T^d\), the alternating nonconstant margin \(1-2e^{-.70}>.006\) exceeds the constant relative size, initially \(d!/P_m<.001\) and thereafter no larger. All the rising discrete signs are strict. The last discrete node precedes the first bulk node by the identical slope comparison, now using \(R(J-2)\le12/d^2<1\) since \(J-2\ge m\). This gives all exterior roots by the same \(E-1\) degree exhaustion. No new bulk hypothesis beyond the explicitly cited A15/A140 input is used.

## 6. Reproduction, scope and next target

[entire_boundary77.py](../sims/entire_boundary77.py) replays all scalar estimates using exact rational exponential bounds. [EntireBoundary77.lean](../sims/EntireBoundary77.lean) checks rational moment, derivative, curvature, and amplitude inequalities with Lean kernel reduction, trust 0. Both passed locally. The analytic weighted-curvature identity, centered derivative, and root-count argument are written mathematics, not formalized end-to-end. This result leaves the below-diagonal region \(T<d\), exact near-tie transition locations, uncertified higher entire gates and independent review as the main companion obligations. No claim is made to solve the original externally-resolved log-concavity question, nor to certify all odd parameters.
