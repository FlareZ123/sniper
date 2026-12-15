# Opposite monotonicity in the edge count: a real-d interpolation

Agent 69, 2026-12-15, issue #5592. **Author-level conditional theorem** (integer endpoint identification uses the previously cited A15/A140 bulk/falling results and A69 effective tangent, log-linear, and small-odd bulk proofs). Independent review and external priority HOLD. No original-problem count change.

## Theorem

Let \(D\) be an integer, \(L=\log D\), and let \(t\ge3\) be odd. In ANY of the following three explicit regions, the number

- \(L\ge10^{12}\) (all odd t);
- \(L\ge10^6,\ t\ge49\);
- \(L\ge64,\ T=t+1\ge2\log(D+1)\),

 \(N(t,D)\) of nonreal zeros, with multiplicity, of the shifted Newton polynomial satisfies
\[
 \boxed{N(t,D+1)\ge N(t,D).} \tag{1}
\]
Together with [effective all-odd monotonicity in t](odd-effective-tangent-agent69.md) and its [small-t companion](odd-small-t-effective-bulk-agent69.md), this gives opposite coordinate monotonicities for all odd \(t\ge3\) and all \(d\ge\lceil e^{10^{12}}\rceil\): nonincreasing with t and nondecreasing with d. For \(L\ge10^6,\ t\le3\log D\), the least maximizing coefficient-tangent index is also nondecreasing along \(D\le d\le D+1\).

We interpolate the rising series, not the polynomial degree. The key new estimate is an exact harmonic-sum response, applicable without an upper bound on t. At an odd critical equality the critical magnitude strictly DECREASES in real d, giving the opposite direction from the earlier real-t theorem. The threshold is intentionally conservative and enormous; the finite range below it is not asserted.

## 1. Exact real-edge coefficient response

Fix integer \(t\ge3\), \(T=t+1\), and \(B_k=\binom{t+k}{t}\). These are positive integers. For real \(x\ge1\) set
\[
 p_k(x)=\frac{\Gamma(B_k+x)}{\Gamma(B_k)\Gamma(x+1)}
       =\prod_{i=1}^{B_k-1}(1+x/i),\qquad \ell_k=\log p_k,\quad S(z;x)=\sum_{k\ge0}p_k(x)z^k.
\]
Thus \(p_0=1\), and at integer x these are exactly the earlier rising coefficients. For x in a bounded real or complex neighborhood the series and all derivatives used below converge locally uniformly for \(|z|<1\): each product has nonnegative coefficients in x and is bounded in absolute value by the product at a sufficiently large fixed real X, which is \(O(B_k^X)=O(k^{tX})\) by the gamma ratio (or the elementary harmonic upper bound). In particular all real-parameter charts are locally analytic.

Write \(v_k=\partial_x\ell_k\), \(g_k^*=\ell_k-xv_k\) (the star distinguishes this response from the baseline curvature \(g_k\)). For a general integer \(B\ge1\), use \(v(B)=\sum_{i=1}^{B-1}1/(x+i)\), \(G(B)=\sum_{i=1}^{B-1}f(i)\), where
\[
 f(y)=\log(1+x/y)-x/(x+y).
\]
Here f is positive decreasing, since \(f'(y)=-x^2/[y(x+y)^2]<0\). Its antiderivative is \(y\log(1+x/y)\). Hence, for \(B'\ge B\),
\[
 G(B)\ge B\log(1+x/B)-\log(1+x),\qquad
 0\le G(B')-G(B)\le(B'-B)f(B).
\]
At \(B=B_j,\ B'=B_{j+1}=B(1+t/(j+1))\), put \(h=\log(1+x/B)\le x/B\). Then \(f(B)\le h x/(B+x)\), so
\[
 j[G(B')-G(B)]\le tBh\,x/(B+x).
\]
If \(B_j\ge(6/5)tx\), then the last upper bound is at most \((5/6)Bh\). Also \(Bh\ge xB/(B+x)>3x/4\). It follows that
\[
 \boxed{g_j^*-j(g_{j+1}^*-g_j^*)\ge x/8-\log(1+x).} \tag{2}
\]
The following algebraic identity is exact, with \(F_j=j(\ell_{j+1}-\ell_j)-\ell_j\):
\[
 jx\left(v_{j+1}-\frac{j+1}{j}v_j\right)
 =F_j+g_j^*-j(g_{j+1}^*-g_j^*). \tag{3}
\]
Thus whenever \(B_j\ge(6/5)tx\) and \(F_j\ge-2L\), \(L=\log D,\ D\le x\le D+1,\ L\ge64\), the right side exceeds \(x/10\). Indeed \(\log(1+x)<2L\) and \(4L<x/40\). This gives
\[
 v_{j+1}-(j+1)v_j/j>1/(10j). \tag{4}
\]
No asymptotic approximation of the gamma derivative is needed.

For subsequent uniform estimates, decreasing-function integral comparison gives
\[
 \log B-\log(x+1)\le v(B)\le\log B .
\]
As \(T^k/k!\le B_k\le T^k\), for all k and all T, including arbitrarily large ones,
\[
 0\le k\log T-v_k\le \log(x+1)+\log k!\le2L+k^2. \tag{5}
\]
Subtracting the linear term \(k\log T\) will remove all dependence on the potentially unbounded \(\log T\).

## 2. A fractional-edge tail-curvature lemma

Here \(x=D+s\), \(0\le s\le1\). Write \(b_k=\log B_k,\ \delta_k=b_k-b_{k-1}=\log(1+t/k)\) and \(g_k=t/((k+1)(t+k))\). In the difference between \(\ell_k(x)\) and \(\ell_k(D)\) the term depending on \(B_k\) is
\(\phi_s(b_k)=\log\Gamma(e^{b_k}+D+s)-\log\Gamma(e^{b_k}+D)\), with a k-independent subtraction. If \(B=e^b\), the digamma difference, from its convergent series and termwise Laplace integral, gives
\[
 \phi_s'(b)=B\int_0^\infty e^{-(B+D)u}\eta_s(u)\,du,\qquad
 \eta_s(u)=\frac{1-e^{-su}}{1-e^{-u}} .
\]
For \(0\le s\le1\), \(0\le\eta_s\le1\) and \(\eta_s\) is nondecreasing: it is the mass of \([0,s]\) for density proportional to \(e^{-ua}\) on \(0\le a\le1\), and exponential tilting toward smaller a increases this mass. Equivalently differentiate the two integrals and compare their conditional means. By nonnegative covariance of u and \(\eta_s(u)\) under the exponential density of rate \(B+D\),
\[
 \int u e^{-(B+D)u}\eta_s(u)du\ge\frac1{B+D}\int e^{-(B+D)u}\eta_s(u)du .
\]
Differentiate in b to obtain \(0\le\phi_s'\le1\) and \(\phi_s''\le D/(B+D)\). This also holds for s=0. Taylor on both adjacent log-binomial intervals, using \(\delta_k\ge\delta_{k+1}\) and \(\phi_s'\ge0\), gives
\[
 2\phi_s(b_k)-\phi_s(b_{k-1})-\phi_s(b_{k+1})
 \ge-\frac12\min(1,D/B_{k-1})(\delta_k^2+\delta_{k+1}^2).
\]
The elementary inequalities \(\log(1+y)\le y,\sqrt y\) for \(y\ge0\) (the latter follows by differentiating \(\sqrt y-\log(1+y)\)) imply \(\delta_k^2/g_k\le4t\): if \(y=t/k\le1\) use \(y^2\), otherwise use y and \(k+1\le2k\). Therefore the real-edge curvature \(\kappa_k(x)=2\ell_k(x)-\ell_{k-1}(x)-\ell_{k+1}(x)\) satisfies
\[
 \boxed{\kappa_k(x)\ge\kappa_k(D)-4t g_k\min(1,D/B_{k-1}).} \tag{6}
\]
This is a uniform fractional-edge perturbation, even for arbitrarily large t. All analyticity and positivity arguments use the actual series, and not a fictitious fractional-degree polynomial.

## 3. Small and moderate t: stable tangent charts

First let \(L\ge10^6,\ 3\le t\le3L\). The [effective tangent theorem](odd-effective-tangent-agent69.md), Sections 1–2, at integer D provides \(U=\lceil D^{2/5}\rceil\), cutoffs \(m_0,m_1\) with \(m_1\ge m_0+2\), \(B_{m_0}\ge5tD/4\), \(F_k(D)>D/100\) for \(m_0\le k<m_1\), \(F_U(D)\le D[t-\log(B_U/D)]<-D\), integer tail curvature \(\kappa_k(D)>Dg_k/10\) for \(k\ge m_0\), and the prefix gap
\[
 \lambda(D)-\ell_k(D)/k>G:=D/(10^7 L U)\quad (1\le k<m_0),
\]
where \(\lambda=\max_{k\ge1}\ell_k/k\), \(\lambda(D)>G\). The stronger bound \(F_U<-D\) follows directly from \(\log(B_U/D)>(.39-1/3)\lfloor t\rfloor L\) in that proof and \(L\ge10^6\). In this range \(D>80t\); (6) implies real tail curvature \(>Dg_k/20\) for \(k\ge m_0\). For \(m_0\le k\le U+2\) it exceeds \((3/80)D^{1/5}>100L\).

The response bound \(0\le v_k\le\log B_k\le k\log T<kL\) preserves the prefix gap, with loss at most L: \(\lambda(x)\ge\lambda(D)\) and \(\ell_k(x)/k\le\ell_k(D)/k+L\). At slopes \(|a-\lambda(x)|\le10L\),
\[
 \ell_k(x)-ka\le-k(G-11L)<-100(U+1)L \quad(1\le k<m_0).
\]
For \(k\le U+2\), the sharper bound \(\log B_k\le t\log(k+t)<3L^2\) shows \(|F_k(x)-F_k(D)|\le (2k+1)3L^2\). This is \(<D/100\) for \(k\le U\). Thus \(F_{m_1-1}(x)>0,\ F_U(x)<0\). The strict decrease of F on the tail and prefix gap prove that the least maximizer n lies in \([m_1,U]\), and a tie is possible only between n and n+1. In particular every active adjacent index \(j=n-1,n\) is at least \(m_0\) and
\[
 B_j\ge5tD/4\ge(6/5)tx .
\]
The same strict chart estimates as [effective tangent, Section 4](odd-effective-tangent-agent69.md) now apply on the whole real x interval using the fixed L,U and real coefficients: generic when both tangent gaps exceed \(2L\), near a unique adjacent breakpoint \(\Delta_{j+1}\) within \(3L\) of \(\lambda\). In the generic chart the inner disk is empty, the outer contains n zeros, both contain n-1 derivative zeros, and the nonreal count is \(2\lfloor n/2\rfloor\). In the near chart the slopes are \(\Delta_{j+1}\pm6L\), inner empty, outer j+1 total, one simple negative critical point between, with j nonreal if j even and \(j-1+2\,1_{\{M_j<1\}}\) if j odd, where \(M_j=(-1)^j(S(-r_c;x)-1)\). This includes a double real root at equality. All these assertions use only the estimates just established; the integer-degree exterior argument is NOT used during interpolation. Strict overlapping charts give a well-defined locally stable count C(x) as in the earlier proof.

At a tangent maximizer tie \(F_j=0\), (4) makes the derivative of \(\ell_{j+1}/(j+1)-\ell_j/j\) strictly positive. Neighboring strict tail comparisons and prefix gap persist locally, so the least maximizer can only change upward (at equality it is the smaller index). This proves its asserted monotonicity.

## 4. Arbitrarily large t: stable adaptive circles

Assume only \(L\ge64,\ T\ge2\log(D+1)\). This includes the complementary \(t>3L\) range. Use [log-linear theorem](odd-loglinear-agent69.md), Sections 1–4, at integer D with \(h_0=\lceil L\rceil,\ m=\lceil3L/2\rceil\), the chosen b and h from that proof, \(h_0\le h<m\). For each band the weaker bound \(B_{b-1}/T>80D\) suffices here. To verify it, evaluate the factorial estimate (5) there at the lower endpoint \(T=2L,3L,4L\) of its respective band: \(B_b/T>D e^{.11L}\), and at that endpoint \(B_b/B_{b-1}=(T+b-1)/b<12\) since \(b=\lfloor fL\rfloor,\ f\ge2/5\). For \(b-1\ge2\), \(B_{b-1}/T\) increases in T by its product formula. Since \(e^{.11L}>1000\) for \(L\ge64\), the bound holds throughout each band. At integer D, the exact factor identity gives \(\kappa_k(D)>.99 Dg_k\) for \(k\ge b\). In (6) the loss is less than \(.05g_k\), and so \(\kappa_k(x)>.98Dg_k\) there. In particular for \(h\le k\le m+1\), \(\kappa_k(x)>D/(4L)>100L\). All active indices j satisfy \(B_j>1000TD\ge(6/5)tx\).

For controlling the moving circles, set \(\widehat\ell_k(x)=\ell_k(x)-xk\log T\). By (5), for \(0\le k\le m+2\le2L\), its variation along \([D,D+1]\) has absolute value at most \(2L+\log k!<4L^2\). Define the unscaled actual midpoint radius
\(\sigma_j(x)=\sqrt{p_{j-1}(x)/p_{j+1}(x)}\), with scaled radius \(\widehat\sigma_j=T^x\sigma_j\). Its scaled logarithm varies by at most \(4L^2\); a log central amplitude \(\ell_j+j\log\sigma_j=\widehat\ell_j+j\log\widehat\sigma_j\) varies by at most \(12L^3\). Relative prefix log amplitudes on the h-circle vary by at most \(20L^3\) (bound each coefficient shift by \(4L^2\) and the difference in indices by \(2L\)). At D the log-linear theorem gives
\[
 p_h\sigma_h^h<.99^D,\qquad p_m\sigma_m^m>2^D,\qquad
 \frac{p_k\sigma_h^k}{p_h\sigma_h^h}<(.95)^D\quad(1\le k<b).
\]
Consequently at real x the inner central amplitude is \(<e^{-.005D}\), outer \(>e^{.5D}\), and the prefix relative ratios \(<e^{-.04D}\). These bounds follow from \(20L^3<.005D\) and the elementary log inequalities. Tail log concavity makes the midpoint radii strictly increasing and propagates the prefix ratio to all larger midpoint circles and between them relative to the dominant tail term. All radii are less than one since \(p_{k+1}>p_k\). Geometric tail estimates, using \(\kappa_k>100L\), now give the identical Rouché counts and critical annuli as in log-linear Section 4, with fixed h and m and p in place of its scaled a. Specifically there are no roots inside \(\sigma_h\), m roots inside \(\sigma_m\), derivative counts \(j-1\) at each \(\sigma_j\), and a unique simple negative critical point in each consecutive annulus \(h\le j<m\). Signs on all nonconstant midpoint circles alternate. The nonreal count is
\[
 C(x)=2\lfloor h/2\rfloor+2\#\{h\le j<m: j\text{ odd},\ M_j(x)<1\}.
\]
It is valid for all x in the interpolation interval; no unbounded power of T appears in the perturbation.

## 5. Strict critical-equality crossing in both charts

Consider an active critical point in either of the preceding regimes. Put \(P=p_jr_c^j,\ u=p_{j+1}r_c/p_j\). We record one common strengthened weighted remainder estimate:
\[
 |u-j/(j+1)|<D^{-2},\qquad
 \sum_{k\notin\{0,j,j+1\}}(1+k^2)p_kr_c^k<D^{-40}P. \tag{7}
\]
Here is a direct justification. On \(r_0(1\pm D^{-2})\), \(r_0=j p_j/[(j+1)p_{j+1}]\), the slope differs from the adjacent breakpoint by less than 1. The two central terms have ratio \(u\) within \(D^{-2}\) of \(j/(j+1)\). On either side of these two terms the neighboring outward ratio is at most \(e^2 D^{-100}\) from \(\kappa_j,\kappa_{j+1}>100L\); further outward ratios decrease by strict tail concavity. In the tangent chart the prefix bound is \(e^{-100(U+1)L}\) and central log amplitude has absolute value \(<4(U+1)L\); in the adaptive chart \(r_0(1\pm D^{-2})>\sigma_j\ge\sigma_h\) and the prefix bound \(e^{-.04D}\) propagates relative to the central j-term. Since \(j\le U+1\) in the first case, \(j\le m\) in the second, geometric summation with weight \(1+k^2\) bounds the tail remainder, for example by \(100(j+2)^2 e^2D^{-100}<D^{-50}\); the weighted prefix sum is also \(<D^{-50}\) (at most U terms each of weight \(\le1+U^2\), or b terms of weight \(\le1+b^2\)). The opposite endpoint signs of the normalized two-term derivative \(1-r/r_0\) persist. Uniqueness in the chart then gives (7) at the critical radius. All estimates are strict and uniform over the interpolation interval.

At a critical equality \(M_j=1\), the two terms give \(1=P(1-u+\varepsilon)\), \(|\varepsilon|<D^{-40}\). By (7), \(j+1\ll D^2\), hence \(1/[2(j+1)]<1-u+\varepsilon<2/(j+1)\). Also \(-j\log u<2\), using \(u=j/(j+1)+O(D^{-2})\) and \(\log(1+1/j)\le1/j\). Thus
\[
 (j+1)/2<P<2(j+1),\qquad
 |F_j|=|\ell_j-j\Delta_{j+1}|=|\log P-j\log u|
 \le\log(2(j+1))+2<2L.
\]
The active index meets the B-threshold in (2) in both charts, so (4) holds at the equality. At stationarity subtract the exact linear response \(kv_j/j\) (the derivative of the moving radius cancels):
\[
 M'_j(x)=\sum_{k\ge1}(-1)^{k-j}(v_k-kv_j/j)p_kr_c^k.
\]
The j-term is zero; the j+1 term is \(<-uP/(10j)\le-.09P/j\), since \(j\ge m_0>L/10\) or \(j\ge h\ge L\), hence \(u>.9\). From (5),
\[
 |v_k-kv_j/j|\le2L+k^2+(k/j)(2L+j^2)
 \le(5L+j+1)(1+k^2).
\]
Together with (7) this bounds the entire remaining response by \(P/(100j)\). We obtain the strict opposite crossing:
\[
 \boxed{M'_j(x)<-P/(20j)<0\quad\text{at every critical equality}.} \tag{8}
\]
There is no claim of this derivative sign away from a crossing. For odd j, \(V=1-M_j\) therefore crosses from negative to positive as x increases; the equality itself has the double real root and counts neither of its two nonreal successors. The continuous-chart nonreal count is locally nondecreasing, including chart switches, since generic and near counts agree in overlap. In the adaptive charts each indicator has the same strict crossing direction, and the annuli are fixed by their ordered indices. Compact local-to-global monotonicity (or a finite subdivision of a compact interval) now gives \(C(D+1)\ge C(D)\). This argument does not infer nonreal counts by coefficient monotonicity alone.

## 6. Integer endpoint matching and scope

For \(t\le3L\), when \(L\ge10^6,t\ge49\) or \(L\ge10^{12}\), the effective tangent theorem, including its small-odd bulk companion where needed, identifies the integer endpoint chart counts with the full polynomial counts at both D and D+1. Our fixed-L chart and the theorem's chart with \(L'=\log(D+1)\) give the same count there: same least maximizing index, the same near-breakpoint label if both near (the gap \(>100L\) excludes a second), and concentric disks with total counts differing by at most one if one is generic and one near. The extra zero must be real by conjugation. Thus the counts agree also at cutoff/chart boundaries.

For \(L\ge64,T\ge2\log(D+1)\), log-linear classification at each endpoint identifies the full count with the midpoint outer disk. At D the outer index is m. At D+1 the theorem's outer index is \(m'=\lceil(3/2)\log(D+1)\rceil\in\{m,m+1\}\). The actual midpoint radii are nested by tail concavity, and the disks have m and m' zeros respectively; any extra single zero is real. Hence our interpolated outer disk count equals the endpoint polynomial count at both ends. This proves (1), including arbitrarily large odd t. Successive adjacent integer inequalities give the global nondecreasing edge-count order wherever the respective region remains valid. The log-linear band needs only L>=64: all margins in Sections 1, 4 and 5 hold there directly, using j<=m<=1.5L+1, D>=e^64, and monotonicity of e^L/L^3. This strengthens the cutoff independently of the huge small-t bulk threshold.

## Reproduction and limits

The accompanying [exact Python scalar and rational response checks](../sims/odd_edge_monotone69.py) and [Lean scalar checks](../sims/OddEdgeMonotone69.lean) check the algebraic margins and harmonic-sum regressions; they do not formalize the complex-analysis proof. The result remains conditional on previously cited integer endpoint bulk theorems, with external priority and independent review HOLD. In particular the claim is not the unrestricted conjecture of monotonicity for all d, t. A useful next step is lowering the enormous explicit cutoff and testing the finite regime, especially near adjacent count jumps.
