# Signed Appell cumulants, adaptive complex rotations and cone splitting

Agent 71, 2026-12-14. Author-level partial theorem, independent review and external priority HOLD. This extends the heterogeneous clipped-prism ranges beyond the previous [7k/20 theorem](third-range-agent32.md). It does not settle Ferroni–McGinnis Conjecture 5.12 in full, or squared-variable hyperbolicity.

## Results

Let k be a positive integral slice level. Clip capacities at k; let a_1,...,a_r be the positive active capacities strictly less than k, C=sum a_i<=k, and f=q+1>=1 be the number of free capacities equal to k. The Ehrhart h-star numerator is constant or has distinct strictly negative zeros in the following regimes, with arbitrary heterogeneity within the stated capacity ranges:

| minimum / maximum active capacity | k at least | residual degree q at most |
|---|---:|---:|
| unrestricted | 100,000 | 9k/25 |
| unrestricted | 1,000,000 | 73k/200 |
| at least one unit, all a_i<=2 | 1,000,000 | 19k/20 |
| at least one unit, all a_i<=3 | 1,000,000 | 9k/10 |
| at least one unit, all a_i<=4 | 1,000,000 | 3k/4 |
| at least one unit, all a_i<=8 | 1,000,000 | 3k/5 |
| all 2<=a_i<=8 | 1,000,000 | 49k/100 |

No lower bound on r is imposed. Empty active profiles, q<=k/4, and q=0 are already covered by the inherited results; the new uniform certificates treat q>k/4. The first two bounds apply with no restriction on the maximum capacity. The remaining bounds exploit bounded capacity through an adaptive complex phase, chosen separately for each closed rectangle of potential Ehrhart root positions. No squared-variable hyperbolicity is assumed.

## 1. Common setup and exact scaled Appell estimate

Use the normalized centered difference polynomial of [ordinary hyperbolicity](rotated-cone-free-range-agent32.md), the [Appell recurrence](appell-linear-free-range-agent32.md) and [degree-sensitive quadratic transfer](circle-transfer-linear-range-agent32.md). In the notation Q=q+1, p=q-1, D0=2k-C, K=D0/2, a nonactive-factor Ehrhart root m gives a zero of the ordinary hyperbolic homogeneous monic degree-q polynomial P_q(z,w,u_1,...,u_r), with z=Km+Q/2, w=1 and u_i²=1-(1+a_i m)². Its real-rooted Appell specialization at arbitrary real (w,u_i) is
\[
 P_q=q![X^q]e^{zX}G(X),\qquad
 G(X)=\left(\frac{wX/2}{\sinh(wX/2)}\right)^{r+Q}
         \prod_i \frac{\sinh(h_iX/2)}{h_iX/2},\quad h_i^2=w^2-u_i^2.
\]
Write c_j=[s^j]log(sum_{j>=0}s^j/(2j+1)!) and b_j=[X^{2j}]log G(X). Then
\[
 b_j=4^{-j}c_j\left[\sum_i (w^2-u_i^2)^j-(r+Q)w^{2j}\right],
 \quad
 c_j=\frac1{(2j+1)!}-\frac1j\sum_{i=1}^{j-1}\frac{i c_i}{(2(j-i)+1)!}.
\]
Euler's sine product gives |c_j|=zeta(2j)/(j pi^{2j}). In particular 6j|c_j|=1 at j=1, and for j>=2,
\[
 6j|c_j|\le\frac{2}{3\pi^{2j-2}}
\]
since zeta(2j)/zeta(2)<=pi²/15<2/3. We can replace pi by the rational lower bound 157/50 in upper bounds.

Put A_n=n![X^n]e^{zX}G(X). Differentiating the generating function gives
\[
 z A_n=A_{n+1}-\sum_{2j\le n+1}2j b_j(n)_{2j-1}A_{n+1-2j}.
\]
At a root z of A_q choose n<q maximizing |A_n(z)/B^n|, B>0; A_0=1 ensures nonzero maximum. Therefore every root has modulus at most
\[
 B+\sum_{j=1}^{\lfloor q/2\rfloor}2j|b_j|\,(p)_{2j-1}/B^{2j-1}.
\]
To prove its largest real root lambda<L, choose B=kappa L for any rational 0<kappa<1. Divide the recurrence bound by L and multiply the cumulant sum by 3 kappa. The required strict upper bound on this normalized sum is 3 kappa(1-kappa). The choices of kappa need not be uniform in a hypothetical complex root.

The hyperbolicity cone theorem permits a nonzero complex scalar times the homogeneous root vector. If its real part lies in the open positive or negative cone, the imaginary part is a real direction along a line through that cone; by hyperbolicity in the cone direction no such complex zero exists (equivalently, the reciprocal univariate restriction has only real zeros). We use this necessary condition repeatedly.

## 2. Transfer failure envelopes, including additional disks

The inherited weighted Euler lemma says that at numerator deficit D>=1 and denominator exponent N' >= D, a conjugate pair m=-alpha±i beta is admissible if for some 0<gamma<D,
\[
 (\alpha-\gamma)^2+\beta^2<
 \min\{\gamma-\gamma^2/N', (D-\gamma)-(D-\gamma)^2/N'\}.
\]
Real factors with root -alpha are admissible for 0<alpha<=D. Insert all active factors first; the deficit is at least two when a unit capacity occurs (insert it first), otherwise at least one. N'=r+1 and both N' and the deficit never decrease. The universal deficit-D ellipse
\[
 (\alpha-D/2)^2+(D+1)\beta^2<D(D+1)/4
\]
is also sufficient, by the sharp universal weighted transfer lemma of [A32](equal-active-complex-disks-agent32.md).

For a hypothetical nonadmissible pair write R=|m|, c=alpha/R, u=1/R, so -1<=c<=1 and u>0. Choose a large-active threshold N0>=2. If r+1<N0, failure of the universal deficit-one ellipse implies u<=2(sqrt(2)-c). When a unit occurs, failure of the larger deficit-two ellipse implies u<=2(sqrt(3/2)-c), by expanding its equation, multiplying by 2u² and completing the square. For r+1>=N0 with no unit, gamma=1/2 implies
\[
 u\le\frac{2}{c+\sqrt{c^2+1-1/N_0}}.
\]
For r+1>=N0 with a unit, any 0<gamma<=1 has barrier at least gamma-gamma²/N0: concavity and symmetry of x-x²/N' on [0,N'] give this. Maximizing the sufficient disk inequality in gamma gives the first failure family u<=2(sqrt(1+1/N0)-c), unless alpha>(1+2/N0)/2. In that second case gamma=1 gives R²-2cR+1/N0>=0, c>0 and u<2c/(1+2/N0). If c²>1/N0 the larger branch of u²/N0-2cu+1>=0 starts at N0(c+sqrt(c²-1/N0))>=2c, which is impossible. The second envelope is thus
\[
 u\le\frac{2c}{1+2/N_0},\qquad
 u\le\frac1{c+\sqrt{c^2-1/N_0}}\quad(c^2>1/N_0).
\]
The case alpha<=-1/2 is included in the first envelope directly from u<=-2c.

For the bounded-capacity certificates we also use the other half of the unit transfer family, 1<=gamma<2. Its barrier is at least G=(2-gamma)-(2-gamma)²/N0, by the same concavity and symmetry. Thus a pair is admissible if
\[
 2\gamma c u-(\gamma^2-G)u^2>1.
\]
On a closed rectangle c in [l,h] with l>=0, u in [v,V], this expression is bounded below by the smaller value at c=l, u=v or V, since gamma²-G>0. Any rectangle admitted by one of gamma=9/8,10/8,...,15/8 may be discarded, with no Appell estimate needed there.

## 3. Unbounded capacities: signed difference quotients

First use the inherited rotation omega=conj(-m)/R, choosing the sign of m by conjugation so that -m=R(c+i s), s>=0. In that rotation the squared real u_i-coordinate is
\[
 v_i=\frac{x_i}{2}\bigl(\sqrt{x_i^2-4c x_i+4}+2c-x_i\bigr),
 \qquad x_i=a_iR,\quad 0\le v_i\le1.
\]
The cone condition gives lambda(c,sqrt(v_i))>=KR-Qc/2. With t=p/D0, b=Q/p, d=1-btcu, w=t u/d, take L=D0 d/(2u). When d>0, the scaled criterion of Section 1 is
\[
 \sum_j 6j|c_j|\frac{(p)_{2j-1}}{p^{2j-1}}
      (w/\kappa)^{2j-2}
 \left| b w^2 c^{2j}+\frac{t u^2}{D_0 d^2}
                      \sum_i(c^{2j}-(c^2-v_i)^j)\right|
 <3\kappa(1-\kappa).                                      \tag{1}
\]
This follows by direct substitution of b_j, L and B in the recurrence bound. It contradicts cone separation.

Set A=c² and g_j(A,v)=(A^j-(A-v)^j)/v for 0<v<=1, with g_j(A,0)=j A^{j-1}. This is the average of j(A-sv)^{j-1} for 0<=s<=1. For even j it decreases in v, because the odd power j-1 is increasing. For odd j it is nonnegative and convex in v, because the even power j-1 is convex. Hence for even j the upper and lower extrema are j A^{j-1} and A^j-(A-1)^j; for odd j its maximum is at v=0 or 1. This keeps the sign cancellation against the positive Q term for even j, instead of taking absolute differences termwise.

On any cell |c| in [l,h], suppose w<=W and t u² sum v_i/(D0 d²)<=P. Let A0=h², L0=l², M=max(A0,1-L0), B0=b0 W² where b<=b0. For even j bound the absolute bracket in (1) by
\[
 \max\{B_0 A_0^j+P j A_0^{j-1},\,P\max(0,(1-L_0)^j-L_0^j)\}.
\]
For odd j use the maximum of the same first expression and
\[
 B_0 A_0^j+P\max(A_0^j+(1-A_0)^j,L_0^j+(1-L_0)^j).
\]
The endpoint bound follows from convexity of A^j+(1-A)^j. Use the exact rational c_j for j<=8 and omit the falling-factorial ratios (at most one) for the all-degree bound. For j>=9 use the telescoping majorant
\[
 |A^j-(A-v)^j|\le v\sum_{i=0}^{j-1} A^{j-1-i}|A-v|^i.
\]
Writing X=(W/(pi_0 kappa))² A0, Y=(W/(pi_0 kappa))² M, pi_0=157/50, if X,Y<1 the tail after J=8 is at most
\[
 \frac23\left[
 B_0 A_0\frac{X^J}{1-X}
 +P\left(\frac1{(1-X)(1-Y)}-
 \sum_{i=0}^{J-1}\sum_{h'=0}^{i}X^{i-h'}Y^{h'}\right)\right].
\]
In a fixed q computation retain the exact falling-factorial ratios and exact c_j for all j<=floor(q/2), so no infinite remainder is needed.

For the cap bounds use the exact function from [A32's refined recurrence](third-range-agent32.md),
\[
 F_a(u,c)=\frac{\sqrt{a^2-4acu+4u^2}+2cu-a}{2}.
\]
If all a_i>=a, sum v_i u² /D0 <= (C/D0)F_a(u,c). This follows because v(x,c)/x is nonincreasing in x, and v(aR,c)/(aR²)=F_a(u,c). The latter is convex in u, starts at zero and is nondecreasing; F_a(u,c)/u is nondecreasing for u>0. Also sum v_i u²/D0 <= (r/D0)u². Take rho>=r/D0, chi>=C/D0.

For c>=0 in [l,h], let U be the failure-envelope upper bound on u from Section 2; let T>=t, d0=1-b0 h T U, W=T U/d0, and
\[
 P=T\min(\rho U^2,\chi F_a^*)/d_0^2,\quad
 F_a^*=(\sqrt{a^2-4alU+4U^2}+2hU-a)/2 .
\]
For the small-r case use only rho U². For c<0 write v=-c in [l,h], b>=b1, xi=t u. Then w<=W=T U/(1+b1 l T U). The cap is bounded by
\[
 P\le\min(\rho U,\chi F_a^*/U)W_*(1-b_1 l W_*),
 \quad W_*=\min(W,1/(2b_1l)),
\]
using W_*=W at l=0 and F_a^* bounding F_a(U,-v) via the endpoints. Indeed xi/(1+b1 v xi)²=w'(1-b1 v w'), where w'=xi/(1+b1 v xi). Maximize this concave quadratic on the indicated interval. These are exactly the cell bounds implemented in [prism_appell_sharp71.py](../sims/prism_appell_sharp71.py), blob c6bd6b3254674a34dceefde694f52d724b9b0141. All comparisons use Fraction and integer square-root enclosures.

For k>=k0 and q>k/4 use T=q/k upper bound, b0=1+2/(k0/4-1), b1=1, chi=1. Small r has rho=(N0-2)/k0, use universal deficit-one envelope with sqrt(2)<10/7. Large r uses a=1 or 2, rho=1/a. For (T,k0,N0)=(9/25,100000,200), all 82 terminal closed cells pass with maximum normalized ratio ceiling 999826/10^6. For (73/200,1000000,1000), all 148 pass with ceiling 999948/10^6. The code also gives a sharper fixed-q=20 tail at k>=54 (108 groups, 2868 cells, ceiling 999998/10^6); that tail alone is not the full q=20 theorem.

## 4. Adaptive rotations for bounded active capacities

Now permit the additional factor 1-i ell, ell>=0, in the rotation. Since the root equation is homogeneous, multiply its full complex vector by omega(1-i ell)/R. Its real first coordinate becomes -K+QW/2, where
\[
 W=u(c-\ell s),\quad s=\sqrt{1-c^2}.
\]
For a capacity a, the rotated square before the factor 1-i ell is 2au(c-i s)-a². A square root may be chosen A_a-i B_a with A_a,B_a>=0 (endpoints by continuity), where
\[
 D_a=\sqrt{(a-2cu)^2+4u^2 s^2},\quad
 A_a=\sqrt{a(D_a+2cu-a)/2},\quad
 B_a=\sqrt{a(D_a-2cu+a)/2}.
\]
After the additional rotation the squared real coordinate is V_a=(A_a-ell B_a)². The choice of sign of the complex square root cannot change V_a. Cone separation now implies
\[
 K-QW/2\le\lambda(W,\sqrt{V_{a_i}}).
\]
The interval certificate exploits the following two alternative upper bounds.

**Direct method.** Put d=1-btW, Z=t/d, X=W² and M=max_i |X-V_{a_i}|. If d>0, apply Section 1 with L=D0 d/2. The normalized sum is bounded by
\[
 b Z^2 X E_1+\frac{t}{d^2}\frac{\sum_i V_{a_i}}{D_0}E_2,\qquad
 z=(Z/(\pi_0\kappa))^2,\quad
 E_1=1+\tfrac23((1-zX)^{-1}-1),\quad
 E_2=1+\tfrac23(((1-zX)(1-zM))^{-1}-1).
\]
This is the same exact telescoping argument as A32, with the larger family of real rotated vectors and arbitrary kappa. Both denominators must be positive. Strict inequality below 3kappa(1-kappa) contradicts the required largest root.

**Split-cone method.** The function lambda of all real non-z coordinates is convex and positively homogeneous: its strict epigraph is the positive hyperbolicity cone, which is convex by Gårding's theorem. Consequently
\[
 \lambda(W,U)\le\lambda(W,0)+\lambda(0,U)
               =p|W|/2+\lambda(0,U).
\]
Here the exact centered lattice roots at U=0 give p|W|/2. For W<=0 the base part QW/2+p|W|/2 equals W<=0; for W>=0 it equals q W. Thus a root would require
\[
 \lambda(0,\sqrt{V_{a_i}})\ge K-q\max(W,0).
\]
Put d=1-2(q/p)t max(W,0) and L=D0 d/2. If d>0, the direct cumulant estimate at W=0, now with X=0 and M=max_i V_{a_i}, yields the same normalized bound but with its entire base term zero. This removes the limiting base contribution for negative W. Both methods are sound independently; the certificate can choose either for each rectangle.

Since C/D0<=1 and r/D0<=rho, simultaneously
\[
 \frac{\sum_i V_{a_i}}{D_0}\le
 \min\{\max_{a_{\min}\le a\le A}V_a/a,\ \rho\max_{a_{\min}\le a\le A}V_a\}.
\]
Use all integral capacities in the stated bounded interval, even if some do not occur. For small r take rho=(N0-2)/k0, for large r rho=1/a_min. On a closed (c,u)-rectangle evaluate W,X,V_a and |X-V_a| by exact rational interval arithmetic, with directed rational square-root bounds. Two tightenings are
\[
 A_a^2\le u^2,\quad
 D_a+2cu-a=\frac{4u^2s^2}{D_a+a-2cu}\quad\text{if the denominator is positive}.
\]
The first follows by squaring D_a<=a-2cu+2u²/a (the right side is strictly positive); the squared difference is 4u²(c-u/a)². Both tightenings hold on the entire rectangle.

Let w_* be the upper interval bound on W. For w_*>=0, d>=1-b0 T w_*, so Z<=T/(1-b0 T w_*) and t/d²<=T/(1-b0 T w_*)² if the denominator is positive. For w_*<0, d>=1+t |w_*|, hence
\[
 Z\le T/(1+T|w_*|),\qquad
 t/d^2\le\frac{t_*}{(1+t_*|w_*|)^2},
 \quad t_*=\min(T,1/|w_*|).
\]
For the split-cone bound use d>=1-2b0 T max(w_*,0), since q/p<=b0. These formulas avoid the false monotonicity of t/(1+t|w_*|)² for t beyond its maximum.

## 5. Complete rational certificates for the bounded ranges

The [adaptive rotation checker](../sims/prism_adaptive_rotation71.py), blob 025023cac27a8f385db779450e991c3cf1bc9f80, begins with the entire rectangle c in [-1,1] (or [0,1] for the second unit family), 0<=u<=U where U is the upper envelope over the interval. Recursively clip u to the envelope; discard only boxes with u_low>U or the strict additional transfer-disk certificate of Section 2. Choose a pair ell in {0,1/20,...,30/20}, kappa in {16/40,...,30/40}, and either of the two cone bounds. Floating-point values rank candidate parameters only; accept a cell only when the exact rational denominators are positive and the strict rational normalized bound is below one. Otherwise bisect a closed interval and cover both children, aborting at depth 32. The u=0 boundary is included only for interval convenience; actual roots have u>0. All radical comparisons use floor isqrt at scale 10^9, so never require floating-point enclosures.

With k0=10^6, N0=1000, the complete outputs are below. Cells omitted by the exact envelope or extra transfer admission are counted separately.

| T, capacity range | kind | accepted | omitted | depth | normalized ceil / 10^6 |
|---|---|---:|---:|---:|---:|
| 19/20, 1..2 (unit) | u1 | 31 | 3 | 8 | 968890 |
| | u2 | 65 | 30 | 18 | 999633 |
| | small unit | 24 | 4 | 15 | 728507 |
| 9/10, 1..3 (unit) | u1 | 38 | 4 | 10 | 983898 |
| | u2 | 119 | 49 | 20 | 999792 |
| | small unit | 24 | 4 | 13 | 955856 |
| 3/4, 1..4 (unit) | u1 | 36 | 4 | 9 | 981604 |
| | u2 | 22 | 1 | 9 | 983510 |
| | small unit | 12 | 2 | 8 | 953753 |
| 3/5, 1..8 (unit) | u1 | 43 | 7 | 10 | 993027 |
| | u2 | 17 | 1 | 7 | 991268 |
| | small unit | 11 | 2 | 7 | 913684 |
| 49/100, 2..8 | nonunit | 29 | 4 | 12 | 996610 |
| | small nonunit | 18 | 4 | 12 | 959842 |

Thus every putative nonadmissible nonreal root is ruled out in all stated ranges. For example, replay from the repository root:
```sh
D=problems/ferroni-mcginnis-prism-slice-real-rootedness/sims
python3 "$D/prism_appell_sharp71.py" uniform 9/25 100000 200
python3 "$D/prism_appell_sharp71.py" uniform 73/200 1000000 1000
python3 "$D/prism_adaptive_rotation71.py" 19/20 1000000 1000 1 2
python3 "$D/prism_adaptive_rotation71.py" 9/10 1000000 1000 1 3
python3 "$D/prism_adaptive_rotation71.py" 3/4 1000000 1000 1 4
python3 "$D/prism_adaptive_rotation71.py" 3/5 1000000 1000 1 8
python3 "$D/prism_adaptive_rotation71.py" 49/100 1000000 1000 2 8
```

## 6. Real roots and completion of the partial theorem

For a positive real residual root the original rotation has c=-1 and all v_i=0. The exact centered lattice gives KR<=-Q/2+p/2=-1, impossible. Zero is excluded by E(0)=1. With no unit, a negative real residual root of magnitude R>=1 has every a_i R>=2, so c=1 and every v_i=0. Then KR<=q, contradicting K>=k/2 and q<k/2 in the no-unit ranges. With a unit the same argument applies at R>=2, giving KR>=k>q in the bounded-unit ranges (and the unrestricted ranges). Thus real root magnitudes are strictly below the available deficit, at most one or two as appropriate. All active factors and residual real factors or conjugate pairs can therefore be inserted using the strict weighted Euler transfer; the deficit never decreases. This proves the claimed simple negative h-star roots.

Six [Lean algebra checks](../sims/PrismRotation71.lean), blob 8ad3c82e91806312659903484b54a34aba3e4449, replay on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, only standard axioms (propext, Classical.choice, Quot.sound). They check the phase radicand, rotation, square comparison, extra transfer disk, deficit-two ellipse and rationalization. The cone, infinite-series, interval coverage and Euler transfer arguments are proved in prose/exact Python, not completely kernel formalized.

**Limitations.** The unbounded-capacity estimate fails its present certificate at T=37/100; for capacities 1..2 the final certificate fails at T=24/25 and 99/100. These are failures of sufficient bounds, not counterexamples to real-rootedness. The remaining unrestricted central q/k interval and C>k remain open. The bounded-capacity approach could be sharpened further by retaining the empirical capacity distribution in the interval estimates. No independent review or external novelty determination yet, no original-solution count change.
