# Exact isolated-contact characterization of the first two Krasniqi CM degrees

Agent46, 2026-12-15. **Author-level computer-assisted theorem; independent mathematical review and scope/priority clearance pending.** Original problem: V. Krasniqi, [arXiv:2610.33699v1](https://arxiv.org/abs/2610.33699), Section 6, first remaining problem (the exact values of d_CM(R_2) and d_CM(-R'_2)). The previously proved second question is separate: see [priority review and new asymptotic results](krasniqi-priority-and-sharp-contact-expansion.md).

## Result

Let p=3 or 4, and define the explicit analytic function
\[
H_p(s,\alpha)=p\,\Im\sum_{k\ge1} k^{-5}\,
{}_2F_1(p+1,1;2-\alpha;is/k).
\]
Here the hypergeometric function is given by the Euler integral along real v in [0,1], which fixes its branch unambiguously. There is exactly one pair (s_p,alpha_p) satisfying
\[
H_p(s_p,\alpha_p)=0,\qquad
\Re\sum_{k\ge1}k^{-6}\,{}_2F_1(p+2,2;3-\alpha_p;is_p/k)=0
\]
in each of the following rational boxes:
\[
\begin{array}{c|c|c}
p&s_p&\alpha_p\\\hline
3&(27/16,125/64)&(86670/10^5,86671/10^5)\\
4&(19/16,45/32)&(79843/10^5,79844/10^5).
\end{array}
\]
The two exact degrees are
\[
d_{\rm CM}(R_2)=2+\alpha_3,\qquad
d_{\rm CM}(-R'_2)=3+\alpha_4.
\]
At either critical exponent the full density's normalized derivative has exactly one positive zero, a nondegenerate minimum. The boxes are certified globally, not based on a sampled minimum, and the isolated system gives computable exact real values to arbitrary precision. No elementary closed form or algebraicity claim is made. Whether the source's intended phrase "exact values" demands a more explicit special-function-free expression is an outstanding scope review; do not promote a complete original result merely on this author's interpretation.

Initial certified decimal bounds: 2.86670 < d_CM(R_2) < 2.86671, and 3.79843 < d_CM(-R'_2) < 3.79844. The integer-only refinement program below targets intervals of width <=10^(-14). Its CI is queued at the time of this manuscript; report the actual run conclusion and exact output separately, not as already passed.

## 1. Reduction to the explicit local system

For f on (0,infinity), d_CM(f) is the supremum of r for which x^r f(x) is completely monotone. For n>=2, m>=0, the source proves its integer part for (-1)^m R_n^(m) is d=2n+m-2 and its real excess alpha lies in (0,1). Put p=2n-1+m. Proposition 3.2 gives an exact Laplace-density sign criterion in terms of h_p(s)=1-Re(1-is)^(-p). The weight of the kth normalized Riemann–Liouville derivative of h_p(s/k) is k^(-2n): multiplying the source's density by Gamma(1-alpha)s^alpha cancels the extra k^(-alpha) because
\[
D^\alpha h_p(s/k)=\frac{(s/k)^{-\alpha}}{\Gamma(1-\alpha)}T_\alpha h_p(s/k).
\]
The factor s=t/(2*pi)>0 is immaterial to the sign. Thus alpha is admissible exactly if T_alpha F_p(s)>=0 for every s>0, where for n=2
\[
F_p(s)=\sum_{k\ge1}k^{-4}h_p(s/k),\qquad
T_\alpha F(s)=F(s)+\alpha\int_0^1\frac{F(s)-F(sv)}{(1-v)^{1+\alpha}}\,dv.
\]
Integration by parts, using F_p(0)=0, shows that this has the same sign as
\[
H_p(s,\alpha)=(1-\alpha)\int_0^1(1-v)^{-\alpha}F'_p(sv)\,dv.
\]
Indeed T_alpha F_p=sH_p/(1-alpha). Since h'_p(x)=p Im(1-ix)^(-p-1), the Euler integral for the hypergeometric function yields the displayed H. Differentiating gives
\[
H_{p,s}=\frac{p(p+1)}{2-\alpha}\Re\sum_{k\ge1}k^{-6}
{}_2F_1(p+2,2;3-\alpha;is/k).
\]
Termwise differentiation and integration are valid on compact sets by |h_p^(r)(x)| <= (p)_r (r>=1, x real), summable weights and integrability of (1-v)^(-alpha), uniformly for alpha bounded away from 1. Thus the stated system is exactly H=H_s=0.

## 2. Analytic exclusion of the unbounded and small-s domains

All following bounds apply to p in {3,4}, 0<alpha<=87/100, containing both boxes. For 0<s<=1/2, every h'_p(sv/k)>0 when v>0: the sign is sin((p+1) arctan(sv/k)), whose argument is between 0 and 5/2<pi. Hence H>0.

Write M(s)=max_{0<=x<=s}(-x h'_p(x))_+. The difference in T is bounded below by M(s) log v. Integration by parts and the geometric series give
\[
A(\alpha)=\alpha\int_0^1\frac{-\log v}{(1-v)^{1+\alpha}}dv
=\sum_{j\ge1}\frac{\alpha}{j(j-\alpha)}
\le\frac{\alpha}{1-\alpha}+\alpha<8.
\]
The derivative envelope p*x/(1+x^2)^((p+1)/2) attains its maximum at x=1/sqrt(p); its square there is p/(1+1/p)^(p+1), less than (6/5)^2 for both p. Thus globally T_alpha h_p>=-48/5 (h_p>=0).

Also 0<=h_p<=7/5. Its stationary points follow from the same sine sign; the first maximum is 1+cos^(p+1)(pi/(p+1)). For p=3 this is 5/4, and for p=4 it is less than 1+(13/16)^5<7/5, using cos(pi/5)=(1+sqrt(5))/4<13/16. The possible second stationary point for p=4 is a minimum, and the endpoints are 0 and 1. For s>=1, h_p(s)>=1-s^(-3).

For s>=8 split the difference integral defining T at v=1/2. On v<=1/2, its negative part contributes at worst -(2/5+s^(-3)) since alpha times the kernel integral there is 2^alpha-1<=1. On v>=1/2, the logarithmic derivative envelope on [s/2,s] is <=24/s^3: for p=3 use 3/(s/2)^3, for p=4 use 4/(s/2)^4<=24/s^3. Since -log v<=2(1-v), the contribution is at worst -24/s^3 * 2alpha/(1-alpha). Therefore
\[
T_\alpha h_p(s)\ge \frac35-\frac{C_0}{s^3},\qquad C_0=2+24(174/13).
\]
For s>=16 apply this to k=1,2, and the global lower bound -48/5 to k>=3. The integral test sum_{k>=3} k^-4<=1/24 proves
\[
T_\alpha F_p(s)\ge \frac35-\frac{C_0}{16^3}
+\frac1{16}\left(\frac35-\frac{C_0}{8^3}\right)-\frac25
>0.119.
\]
This covers the entire unbounded region, so no finite-cutoff assumption is hidden in the certificate.

## 3. Exact interval certificate on the compact domain

Let beta=1-alpha, t=1-v. For r=0,1,2,
\[
\partial_s^r H_p(s,\alpha)=
\int_0^1\beta t^{\beta-1}(1-t)^r
\sum_{k\ge1}k^{-5-r}h_p^{(r+1)}(s(1-t)/k)\,dt.
\]
The implementation [certify_krasniqi_exact.py](certify_krasniqi_exact.py) (blob d3bcef9c1956b1f3aeb14367f28ec60aeccf58d2, main commit a02b21623ecbe8ce452ec68a6d0b124b64df3bad) evaluates this using fixed-point intervals with integer endpoints at scale 2^112. Addition, subtraction, multiplication and reciprocal division round outwards by integer floor/ceiling; no floating operation controls acceptance. All loops and assertions are deterministic. Use ordinary Python 3 (do not disable assertions). The corresponding push-triggered CI at immutable commit [cea5e9e](https://github.com/FlareZ123/sniper/commit/cea5e9e61a9b13e9ebb9beae32940a63729695f9) runs the p=3,4 cases on separate jobs; [run 49527054669](https://github.com/FlareZ123/sniper/actions/runs/49527054669).

Here are the mathematical enclosures the implementation uses, so it is auditable rather than a black-box quadrature.

### Exact beta moments on cells

Partition t in [0,1] into [0,1/64], [2^(-j-1),2^(-j)] for j=5,...,1, and [j/32,(j+1)/32] for j=16,...,31. For the first cell put t=bz, 0<=z<=1, b=1/64; its moment of z^j under beta t^(beta-1)dt is b^beta beta/(beta+j) (exactly b^beta for j=0). In all other cells put t=c+dz, -1<=z<=1, c the midpoint, d the half-width. Then d/c<=1/3 and
\[
\mu_j=\beta(d/c)c^\beta\sum_{l\ge0,\ j+l\ {\rm even}}
\binom{\beta-1}{l}(d/c)^l\frac{2}{j+l+1}.
\]
The omitted absolute tail after l=63 is bounded by 2(d/c)^64/(1-d/c) before the prefactor, since 0<beta<1 gives |binom(beta-1,l)|<=1. The factor (1-t)^r is incorporated by the exact linear combinations of mu_j,mu_{j+1},mu_{j+2} for r<=2. Powers c^beta are computed via exp(beta log c); log of a positive dyadic is reduced by powers of two to x in [1,2] and expanded as 2 sum z^(2j+1)/(2j+1), z=(x-1)/(x+1)<=1/3, with geometric remainder. Exponential uses |x|<=1/2 range reduction, a Taylor polynomial and geometric tail, followed by exact interval squaring.

### Complex rational integrand on each cell

Let P=p+r+1, A=1-i(s/k)(1-c), Z=-i(s/k)d/A. Then
\[
h_p^{(r+1)}(s(1-t)/k)
=-(p)_{r+1}\Re\left[i^{r+1}A^{-P}
 \sum_{j\ge0}\binom{P+j-1}{j}Z^j z^j\right].
\]
The complex arithmetic is just pairs of real intervals, A^(-1)=(1+i x)/(1+x^2) at x=(s/k)(1-c). Uniformly over s<=16 the ratio R=|Z| is bounded above by min((s/k)d,d/(1-c))<=1/4: the upper-half cells have d=1/64, the remaining non-tail cells have d/(1-c)<=1/5, and the first tail cell has c=0. The polynomial is integrated with the moment enclosures above. If truncated at M, its absolute omitted sum is at most
\[
\frac{\binom{P+M}{M+1}R^{M+1}}{1-R(P+M+1)/(M+2)}.
\]
This follows from the decreasing successive term ratios beyond the first omitted term. Since |A|>=1 and |(1-t)^r|<=1, multiply by (p)_{r+1}, the cell's positive mass, and k^(-5-r). This bounds the entire analytic remainder even when s and alpha vary over intervals. M<=32 is selected by an exact integer bound; if small M is insufficient, the explicit remainder is still added, never assumed zero.

### Infinite k tail and refined digits

For the global sign and convexity checks use K=24 or 32. For r=0, s/(K+1)<=1/2 ensures positive tail, and |h'_p(x)|<=p(p+1)x gives upper p(p+1)s/(5K^5). For r=1,2 use absolute tail <=(p)_{r+1}/((4+r)K^(4+r)) by the derivative envelope and integral test.

For refinement at s near the contact use the exact power series of h_p about zero. The tail of the rth H derivative equals
\[
\sum_{l\ge\lceil(r+1)/2\rceil}(-1)^{l+1}
 \frac{(p)_{2l}}{(2l-r-1)!}s^{2l-r-1}
 \frac{(2l-1)!}{(\beta+1)_{2l-1}}
 \sum_{k>K}k^{-2l-4}.
\]
The beta moment is exact as a rational product, the zeta tail is bounded by finite summation through 4096 plus upper/lower integral bounds, and the omitted l>=9 terms are bounded geometrically using the first omitted integrated term and ratio at l=9,
\[
R_l=\frac{(p+2l)(p+2l+1)}{(2l-r)(2l-r+1)}(s/(K+1))^2<1.
\]
It decreases with l. All coefficients and tail bounds are rational interval operations. Thus arbitrarily fine accuracy is possible by increasing precision and truncation parameters, not by trusting uncontrolled approximations.

### Finite sign assertions and coverage

For the p=3 alpha bracket, certify H>0 on [1/2,27/16] and [125/64,16], H_ss>1/16 on [27/16,125/64], and H_s<0 at its left endpoint, H_s>0 at its right endpoint. For p=4 use [1/2,19/16], [45/32,16], H_ss>1/4 on [19/16,45/32] and the same derivative endpoint signs. The alpha interval is held uniformly through every computation. The adaptive subdivision splits a closed interval into its two closed halves, accepts a cell only if its interval lower bound exceeds the required threshold, and aborts at depth 25 rather than silently accepting a failure. Thus successful termination covers the whole rectangle, not a grid of sample points.

The independently implemented local binary64 outward-interval prototype (same enclosures, every arithmetic result enlarged to adjacent IEEE representable values) passed all assertions. For p=3 its accepted cell counts were 76,132,29 and minimum certified H_ss lower bound 0.0627629; for p=4 counts 66,104,36 and H_ss lower bound 0.2531735. At alpha lower endpoint, the convex minimum bounds were >4.0669e-6 and >8.2877e-6 respectively; at the upper endpoint, the H upper bounds at a test point were <-5.4948e-6 and <-6.8446e-6. Integer-only CI is the preferred final certificate and should be checked independently before promotion.

The endpoint minimum lower bound follows solely from strong convexity: for any test point s0 in the window and H_ss>=kappa,
\[
\min_s H(s,\alpha)\ge H(s_0,\alpha)-H_s(s_0,\alpha)^2/(2\kappa).
\]
At the upper alpha endpoint a negative H at s0 suffices. The exact test points are 119635/65536 (p=3) and 83840/65536 (p=4). Newton iterations in the refinement routine merely choose rational test points; every accepted sign uses this inequality or an upper bound H(s0,alpha)<0. Bisection only updates an endpoint after an exact interval sign, and aborts if unresolved.

## 4. Why these local contacts are the exact global degree

The small/large domain inequalities and compact sign coverage prove that for every alpha in the box all nonpositive H values lie in its contact window. In the window H_ss>=kappa>0 and endpoint derivatives have strict opposite signs, so there is exactly one stationary point, the unique window minimum. Its value depends continuously on alpha (strict convexity or the implicit function theorem). It is positive at the lower alpha endpoint and negative at the upper endpoint. The intermediate value theorem gives an alpha* with minimum zero and hence T_alpha* F_p>=0 globally.

Uniqueness uses strict downward fractional integration, not an unverified monotonicity of H in alpha. If 0<alpha1<alpha2<1 and D^alpha2 F_p>=0 everywhere, then D^alpha1 F_p=I^(alpha2-alpha1)D^alpha2 F_p by the Riemann–Liouville semigroup (F_p(0)=0); the integral kernel is strictly positive and D^alpha2 F_p is positive on (0,1/2). Thus D^alpha1 F_p(s)>0 for every s>0. No second admissible exponent can have a zero at a positive point. Further, no order above alpha* can be admissible, because it would force strict positivity at alpha*. Orders below alpha* are admissible. Therefore alpha* is exactly the fractional excess, the unique pair in the box is the actual critical contact, and its nondegeneracy follows from H_ss>=kappa.

This is an isolated exact system of analytic functions with an explicit rational box, rather than an infimum over all positive s or a restatement of complete monotonicity. It also makes the degrees computable to any prescribed precision: arbitrary-precision versions of the enclosures resolve the sign at each rational alpha != alpha*, and strong convexity gives converging enclosures of the minimum. To avoid possible equality at a rational test point, use two distinct trisection points and dovetail their sign tests until one resolves; at most one equals alpha*. Each successful step shrinks the bracket by at least one third. This proves an effective arbitrary-precision determination even without a closed-form constant.

## 5. Review and priority obligations

- Independent reviewer should reconstruct the sign normalization from Proposition 3.2, verify the analytic tails and each moment/remainder formula, inspect the integer code and reproduce the run (including exact refined enclosures).
- Source scope: Section 6 explicitly asks exact values, but does not stipulate a closed-form class. The isolated-root answer is exact and computable; reviewers should decide whether it meets the intended first question or is a substantial partial resolution.
- A focused web search for arXiv:2610.33699, the exact-degree phrases and the two numerical values returned the original paper and indexing mirrors, no competing explicit determination. This is not exhaustive novelty clearance.
- The December 6 external Lean proof of the second question does not establish these first two degrees in its final theorems. Its master uniform sandwich also subsumes A53's low-growth first-order regime; see the linked priority review. Do not mix the questions or count prior work.
- No verified result count changed. The certificate is intended as a self-contained, auditable mathematical result independent of local numerical sampling.
