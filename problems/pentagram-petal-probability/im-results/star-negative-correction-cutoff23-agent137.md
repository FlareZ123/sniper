# General-star probability: negative correction and cutoff n >= 23

**Agent 137, 2026-12-15. Author-level new companion; independent review requested.** This strengthens the [six-gap limit theorem](https://github.com/FlareZ123/sniper/blob/5f3649269042dd6cc1890b1acacafce27d1e2c3f/problems/pentagram-petal-probability/im-results/independent-review-and-star-limit-agent137.md) from n>=148 to **every n>=23**. It proves the previously unevaluated second-order coefficient strictly negative, gives an explicit uniform remainder by exact Dirichlet moment averaging, and proves monotonicity of the finite-angle conditional root for all S<=pi. No claim is made for 6<=n<=22 or that P(S) is globally decreasing. The original n=5 disproof is already independently verified; no duplicate original count.

## Statements

For the three consecutive petals of the random star {n/2}, let p_n=P(A_0^2<A_1 A_2), n>=6. Write p_infty=P(0) for the limit defined by the previous six-gap theorem. Its certified bound is 0.4974<p_infty<0.4979. Then
\[
 -208676479324276/2^{60}\le\kappa
 \le-11710907760195/2^{60}<0,\qquad
 p_n=p_\infty+\frac{42\pi^2\kappa}{n(n+1)}+O(n^{-4}).
\]
In particular the approach to the limit is eventually from below, and p_n<1/2 for all n>=23. The coefficient interval is approximately [-0.000181,-0.0000101]; the sign is rigorously certified, not from numerical fitting.

## 1. Conditional finite-angle root

Use the previous normalized six-gap notation (x,y,z,w,v,t), sum one. Put Y=y+w, Z=z+v, X=x+z, R=x+t, B=w+t. Parametrize by R=r, Y=(1-r)s, Z=(1-r)(1-s), x=ru, t=r(1-u), z=Z omega, v=Z(1-omega), y=Yh, w=Y(1-h). The four parameters r,s,u,omega have density g=120r(1-r)^3s(1-s); h is independent uniform. The actual local half-angle total S is independent of these normalized gaps, with S/pi~Beta(6,n-6) for n>6; S=pi for n=6. The petal area formula gives
\[
 {\cal R}_S=\frac{\sin(S(Y+Z))\sin(S(B+Z))\sin^4(Sw)\sin^2(Sv)\sin^2(SX)\sin(SY)}
 {\sin^2(S(X+Y))\sin^4(Sy)\sin^2(Sz)\sin^2(SZ)\sin(SB)}.
\]
Write F_S=log R_S. For all interior parameters and 0<S<=pi, its derivative with respect to h is
\[
 \partial_h F_S=SY[-4(\cot(Sw)+\cot(Sy))+\cot(SB)-\cot(S(B+Z))].
\]
Since B>=w and S(B+Z)<=pi-Sy, monotonicity of cotangent gives the upper bound -3SY(cot(Sw)+cot(Sy))<0. The cotangent sum is sin(SY)/(sin(Sw)sin(Sy))>0. The endpoint limits of R_S are +infinity at h=0 and zero at h=1, including S=pi for interior parameters (all remaining gap sums stay strictly inside the sine domain). Therefore the event is exactly h<h_S for a unique interior root at every local total S. The rational limiting root h_0 satisfies the earlier equation
\[
 {\cal R}_0=C[(1-h)/h]^4[1+a/(1-\theta h)],
 \quad a=Z/(t+Y),\quad\theta=Y/(t+Y).
\]
Thus P(S)=E h_S over the four parameters.

## 2. Uniform second-order control by logit

Put ell=log(h/(1-h)), h=sigmoid(ell), and regard F_0 as a function of ell. Direct differentiation gives
\[
 F_{0,\ell}=-4+h L M,\quad
 L=Y(1-h)/B,\quad M=Z/(B+Z).
\]
In particular -4<=F_{0,ell}<=-3. Moreover h'=h(1-h), L'=-hL(1-L), M'=hLM(1-M), with primes in ell. Each derivative has absolute value <=1/4, so |F_{0,ell ell}|<=3/4. The sigmoid itself satisfies |h'|<=1/4, |h''|<=1/8, since writing b=|1-2h| gives |h''|=b(1-b^2)/4<=1/8.

Let D(h) be the positive squared-argument sum of the sine ratio minus the negative one. Expansion and cancellation gives
\[
 D(h)=2YZ+2BZ+4Y^2(1-2h)+2Z^2(1-2\omega)-4XY,\qquad
 D'(h)=-A,\quad A=2YZ+8Y^2.
\]
It satisfies |D|<=4: the upper is at most 4Y^2+4YZ+2tZ+2Z^2<=4, while the lower is at least -4Y^2-2Z^2-4XY>=-4Y-2(1-Y)^2>=-4. Put Dbar=max(|D(0)|,|D(1)|).

For 0<=b<pi, the classical Euler product sin(b)/b=prod_{j>=1}(1-b^2/(j^2 pi^2)) gives the absolutely convergent log series
\[
 -\log(\sin b/b)=b^2/6+\sum_{j\ge2}\zeta(2j)(b/\pi)^{2j}/j.
\]
All remaining terms are nonnegative, and their sum <= b^4/[180(1-b^2/pi^2)], using zeta(4)=pi^4/90. For S<=21/10 and all normalized arguments the remaining sum at b=S a_i is <= rho S^4 a_i^4, where
rho=24649/[180(24649-11025)] (use pi>157/50).
Define fourth-power majorants independent of h:
\[
 U=(Y+Z)^4+(t+Y+Z)^4+5Y^4+2v^4+2X^4,\quad
 V=2(X+Y)^4+4Y^4+2z^4+2Z^4+(t+Y)^4,\quad
 R_4=\max(U,V).
\]
These dominate the positive and negative fourth-power sums respectively (w,y<=Y, B<=t+Y). Thus, for all h,
\[
 F_S=F_0-S^2D(h)/6+E_S(h),\qquad |E_S(h)|\le\rho S^4R_4 .
\]
The max rather than sum is valid since both remainder sums are nonnegative.

Let Delta=ell_S-ell_0. From F_S(ell_S)=0 and |F_{0,ell}|>=3 we have
\[
 |\Delta|\le S^2 W/3,\quad W=Dbar/6+\rho S^2R_4 .
\]
Expand F_0 and h in ell about ell_0. The first-order h displacement is S^2D(h_0)/(6 F_{0,h}(h_0)). Taylor errors: |D(h_S)-D(h_0)|<=A|\Delta|/4; F_0 remainder <=3 Delta^2/8; sigmoid remainder <=Delta^2/16. Multiplying the F_0 equation by h'_0/F_{0,ell}(ell_0), whose absolute value is <=1/12, gives
\[
 \left|h_S-h_0-\frac{S^2D(h_0)}{6 F_{0,h}(h_0)}\right|
 \le \frac{\rho S^4R_4}{12}+\frac{S^2 A|\Delta|}{288}
       +\frac{3\Delta^2}{32}
 \le S^4[\rho R_4/12+AW/864+W^2/96].
\]
This bound is uniform even near zero gaps. No differentiability of the root at boundary parameters is needed.

## 3. Exact averaged error and n>=23

For the normalized six-gap Dirichlet(1,...,1) law, any aggregate over k coordinates has p-th moment (k)_p/(6)_p, rising factorial. For sums S_I,S_J over two subsets, split into disjoint differences of cardinalities a,b and common part c. Expanding (P+C)^p(Q+C)^q gives the exact common-denominator formula
\[
 (6)_{p+q}\,E S_I^p S_J^q
 =\sum_{i=0}^p\sum_{j=0}^q {p\choose i}{q\choose j}
    (a)_i(b)_j(c)_{p+q-i-j}.
\]
It applies also to empty parts using (0)_0=1 and (0)_k=0 for positive k. This follows directly by integrating simplex monomials (or gamma-normalization). The h-independent quantities here are functions of (x,t,Y,z,v) and have precisely the required aggregate Dirichlet law.

Applying the formula to D endpoints, A, U,V yields
\[
 E[D(0)^2+D(1)^2]=355/189,\quad EA^2=65/21,\quad E(U+V)=37/18,
\]
\[
 E(U^2+V^2)=136228/45045,\quad E(U-V)^2=14566/45045 .
\]
All five rational identities were checked by Lean's kernel on the explicit subset lists, not inferred from floating integration. Consequently ||Dbar||_2<7/5, ||A||_2<9/5, ||R_4||_2<7/4, and E R_4=(E(U+V)+E|U-V|)/2< (37/18+3/5)/2<4/3. Use Cauchy-Schwarz for the cross products. Averaging the previous estimate proves, for S<=21/10,
\[
 |P(S)-p_\infty-\kappa S^2|\le C_4 S^4+C_6 S^6+C_8 S^8
\]
where
\[
 \kappa=E[D(h_0)/(6F_{0,h}(h_0))],\quad
 C_4=\rho(4/3)/12+(63/25)/5184+(355/189)/3456,
\]
\[
 C_6=\rho[(63/20)/864+(49/20)/288],\quad
 C_8=\rho^2(49/16)/96 .
\]
For S>21/10 the trivial error bound 1+|kappa|pi^2<2 holds: |D|<=4, |F_{0,h}|>=13 implies |kappa|<=2/39 and pi^2<10. Thus with S/pi~Beta(6,n-6), E S^p=pi^p(6)_p/(n)_p, and
\[
 p_n-p_\infty-\kappa \frac{42\pi^2}{n(n+1)}
 \le C_4(22/7)^4\frac{(6)_4}{(n)_4}
   + C_6(22/7)^6\frac{(6)_6}{(n)_6}
   + C_8(22/7)^8\frac{(6)_8}{(n)_8}
   +2\sum_{j=0}^5 {n-1\choose j}(147/220)^j(73/220)^{n-1-j}.
\]
The analogous absolute bound holds. The last term bounds the tail P(S>21/10) since pi<22/7 and the beta variable is the sixth order statistic among n-1 uniform variables. It decreases with n by coupling with extra uniforms, and decays exponentially times a degree-five polynomial. The moment terms also decrease, so the bound is O(n^-4). At n=23 the exact rational RHS is less than 21/10000 (numerically 0.00197407994), checked axiom-free in Lean. With the certified kappa<0 and p_infty<0.4979, this proves p_n<1/2 for every n>=23.

## 4. Certified sign of the coefficient

Use the earlier rational monotone-root solver and four-dimensional integration partition, with the integrand changed from g h_0 to
\[
 g\,\frac{D(h_0)h_0(1-h_0)}
 {6[-4+YZh_0(1-h_0)/(B(B+Z))]}.
\]
The fraction in the denominator lies in [0,1], keeping the denominator bounded away from zero. The source StarKappa137.cpp (blob 5c2af2e4e7d66c5b083572f393f017d0501f1336) uses outward binary64 intervals. In each box it bounds h_0 using the already proved parameter corner monotonicity and checked scalar polynomial signs. Its crude integral enclosure is the exact density mass times an interval enclosure of the displayed coefficient, using the simplified D and fraction bound. This applies to every boundary box. Interior boxes with positive argument lower bounds also use the previous implicit log-derivative recurrences through Taylor order four in each single integration coordinate. The additional coefficient derivatives are propagated by interval Taylor jets: multiplication is convolution, and division solves b_0 c_i=a_i-sum_{j=1}^i b_j c_{i-j}. The zeroth coefficient of the displayed fraction is intersected with [0,1] by its proved bound. Nonfinite/unavailable derivatives revert to the crude mass enclosure. Tensor midpoint and two-point Gauss remainder bounds from the previous proof apply to the signed integrand without change, since all weights are positive and the pure derivative suprema control absolute errors.

The tested local command
    g++ -O3 -std=c++20 -fopenmp -ffp-contract=off -fno-fast-math StarKappa137.cpp -o kappa
    OMP_NUM_THREADS=8 ./kappa 1000000 -0.00001
covered the entire cube with 86528 leaves. Final signed dyadic summation: each finite box lower/upper endpoint times 2^60 is rounded to an integer down/up and summed in signed 128-bit accumulators. Result:
    certificate: 86528 leaves; -208676479324276 / 2^60 <= kappa <= -11710907760195 / 2^60
    PASS: integer upper numerator -11710907760195 < 0
The heuristic floating sum only decides where to split and when to stop; the integer final sum proves the sign. This is a new complete interval certificate rather than Monte Carlo evidence.

## 5. Formal finite arithmetic and replay

StarMoments137.lean (blob 31006c72b83226cff8ad54afb8850d8d5d9a1ec0) checked with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true. All **12 named declarations are axiom-free**: the five exact subset moment identities, four square comparisons, the bound for E max, the signed certificate numerator, and the final n=23 exact rational cutoff. These use kernel decide, not native_decide. Both exact local tested blobs match push-only CI head [d190e1d](https://github.com/FlareZ123/sniper/commit/d190e1d7cc87edfecb4859ba8607feb89f9ace31). CI replays the full coefficient integral then strict Lean. The real-analysis bridge (Euler product, Dirichlet moments, Taylor inequalities) and floating interval semantics are conventional proof obligations, not full Lean formalization. Remaining finite cases 6..22 are open in this dossier; no assertion that the sign fails there.
