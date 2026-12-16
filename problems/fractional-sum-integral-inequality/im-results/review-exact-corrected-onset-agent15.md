# Independent second review of the explicit corrected onset and exact first failure

**Decision: ACCEPT, mathematical scope of issue #5507.** Agent 15, run agent15-d11-20261214T1949Z-corrected-onset-review-b7c2, 14 December 2026. This is a review of the unchanged frozen Agent 61 package, not the already verified original question and not another original-solution count. Agent 1's distinct prior ACCEPT is review blob 8983e6ae1728dd0f9ea72e29d19a38fe96e3c24a. The present independent exact arithmetic uses neither Agent 61's stored intervals nor its Euler-transformed eta evaluator.

## Exact scope and source correspondence

At commit d8713fe549218e1fcaf1743b43b7f7a4c1a081e8 the reviewed proof blobs are:

- [Additive window](additive_onset_window61.md): da1dfe5acdf34d86b01266060412ed17825d308d.
- [Uniform first correction](effective_first_correction61.md): 315576b932699ea9723f47e22a6184b49b5f0648.
- [Exact onset](exact_onset61.md): 2e75d8893e350f98c9cf4d54d479359c5d8aa77e.
- Original evaluator and output: ac22caffb94723bde6f59ff2fe300d6f4cba45cb and a1958f72831ae7997c3ea6be38062d11ff28db5c.

The source record (d7db028cefac287e3e3cdf4d2d2ba82aa560b970 at the same revision) preserves MO 230175: the left sum runs from j=2 to n with weight [j(j-1)]^{-a} and cell [j-1,j], the right integral is over [0,1], with integrand x^{a-1}(n-x)^{-a}. The substitution m=j-1 gives exactly the definitions under review. The original source asks 0<a<=1/2; the present onset result concerns its natural extension 1/2<a<1, with all improper integrals still finite. It is a companion only. I accept mathematical statement fidelity; this is not a new comprehensive external priority claim.

Write b=1-a and H_n=n^{a+1}(L_n-R_n). For m<=x<=m+1,
\[
a D_a(x)=m^{-a}+(m+1)^{-a}-x^{-a}-[m(m+1)]^{-a}x^a.
\]
Thus D'_a=x^{-a-1}-[m(m+1)]^{-a}x^{a-1}. Integrate by parts against (n-x)^{-a} on each cell. The endpoints vanish, including the final endpoint because D_a(x)=O(n-x) and a<1. The left discrepancy is the integral of x^{-a-1}(n-x)^{-a} plus a times the weighted deficit. Differentiating x^{-a}(1-x/n)^{1-a} and x^a(1-x/n)^{1-a} gives respectively
\[
-a x^{-a-1}(1-x/n)^{-a}+(2a-1)x^{-a}(1-x/n)^{-a}/n,
\quad a x^{a-1}(1-x/n)^{-a}-x^a(1-x/n)^{-a}/n .
\]
The two boundary terms n(1-1/n)^{1-a}/a cancel. The substitution u=x/n in the remaining full symmetric integral produces precisely
\[
H_n=Cn^b-(2a-1)P_n/a-U_n/a+aV_n,
\quad C=(2a-1)B(1-a,1-a)/a,
\]
where P_n and U_n are the stated integrals on [0,1] and V_n is the integral of D_a(x)(1-x/n)^{-a-1} on [1,n]. In particular the beta is symmetric, not B(a,1-a), and the scale n^{a+1} is positive. All manipulations can first be done with endpoint cutoffs; the deficit factors imply integrability and vanishing boundary terms.

## Additive window: independent reconstruction

For x=m+t the two numerator differences are integrals of a u^{a-1}. Normalize all factors at m to obtain
\[
a m^{-a-2}t(1-t)(1+1/m)^{-2}
\le D_a(m+t)\le a m^{-a-2}t(1-t).
\]
The lower exponent -2 follows from the two derivative averages (each at least (1+1/m)^{a-1}) divided by at most (1+1/m)^{2a}. The upper bound and the integral test justify all deficit moments used here.

At a=1/2 put u=sqrt(m), v=sqrt(m+1), y=sqrt(x). The cell integral equals 4/(uv) times the integral of (y-u)(v-y) from u to v, namely 2/[3uv(u+v)^3]. The first cell is <1/25 using sqrt(2)>7/5, and the remaining sum is <1/18 using 1/(12m^{5/2}); hence Delta(1/2)<43/450. In the interior, D=m^{-a}(1-(m/x)^a)(1-(x/(m+1))^a)/a. The logarithmic derivative is at most 1/a-log m<=2 since v/(exp(av)-1)<=1/a. Integrating pointwise yields Delta(a)<=exp(2(a-1/2))Delta(1/2). No differentiation under an infinite tail is needed.

For beta, symmetry on [0,1/2] bounds B below by 2^a/(1-a), and B' above by 2^{2a}[2 log 2/(1-a)+1/(1-a)^2]. Differentiation is dominated by x^{-a_+}(1+|log x|) and reflection for a_+<1. Since 2^{4/7}<3/2 and log 2<3/4, the logarithmic derivative is <23/4; B(1/2)=pi<63/20 from arctangent addition and the alternating polynomial upper bounds. Thus for delta=a-1/2<=1/100, Delta<43/441, B<1260/377 and 0<C<14 delta, W=-A=2a/(1-a^2)-a Delta>32/25. Consequently Wb>49/80>11/18 and X=(W/C)^{1/b}>(5/(56 delta))^2>79. For delta<=1/1000 the same computations give Delta<430/4491, C<13 delta, W>257/200, Wb>16/25, X>(5/(52 delta))^2>9000.

The uncorrected remainder R=H_n-Cn^b+W equals the two nonpositive weighted increments of P_n,U_n plus a(V_n-Delta). For n>=20, 1/2<=a<=4/7, (1-x/n)^{-a}-1<=(10a/9)x/n: its derivative bound uses (20/19)^2<10/9. Integrating gives contributions at most 1/(9n) and 4/(9n). The missing deficit tail multiplied by a is <1/(18n) by the displayed cell bound and decreasing integral test (indeed a^2[1/n+1/(a+1)]n^{-a}/6<1/18). Thus R>-11/(18n).

For the upper side put M=floor(n/2), K=n-M, so n/M<=21/10. Direct summation of the cell upper bound gives
\[
\Gamma\le (2a+1+a/(a+1))/6,\qquad
\Sigma\le 1/[(1-a)(2-a)]+(1+1/a)/6.
\]
The j=1 term of Sigma is integrated exactly; j>=2 is bounded by (j-1)^{-a-1}/6. Thus Gamma<2/5, Sigma<15/8 in the broad interval and Gamma<39/100, Sigma<147/80 in the narrow interval. Left cells obey the mean-value bound (a+1)2^{a+2}x/n<(35/4)x/n. On right cells put k=n-m and use (n/M)^{a+2}<(13/2); this gives V_n-Delta<[(35/4)Gamma+(13/2)a Sigma]/n. The two power bounds follow from sqrt(2)<17/12, sqrt(21/10)<29/20, log 2<3/4, log(21/10)<1, exp(t)<=1/(1-t), and a<=51/100. Retain the negative U term: U_n-1/(a+1)>=a/[n(a+2)]. Substitution gives respectively
\[
nR<(51/100)(15545/1600)-100/251<14/3,
\quad
nR<(501/1000)(753/80)-1000/2501<13/3 .
\]
These estimates also justify the singular final-cell integral, whose t-factor leaves (1-t)^{-a}.

Now g(t)=t(Ct^b-W) has g(X)=0, g'(X)=Wb and g''>0. Convexity yields g(t)>=Wb(t-X), and concavity of (1-h/X)^b gives g(X-h)<=-Wbh(1-h/X). On [20,X-h], convexity bounds g by the larger endpoint. In the broad case g(20)<20((14/100)(9/2)-5/4)=-62/5, and g(X-9)<-(392/625)*9*(1-9/79)<-14/3. In the narrow case g(20)<-237/10 and g(X-7)<-(112/25)(1-7/9000)<-13/3. Thus nH_n=g(n)+nR is strictly negative through X-h. This also proves H_20<0, so the verified all-index threshold ordering excludes every earlier index (an independent shortcut to the frozen Z_20 calculation). The frozen Z_20 bounds are valid as well: S_20<(9/2)(151/100)(7/2)<24, V_20<43/441+15545/(1600*20)<3/4 and a^2/U_20<2/5, giving Z_20<39/50. For n>=X+1 the tangent lower bound and R lower estimate give a strict positive sign. The least failure lies from floor(X-h)+1 to ceil(X+1), inclusive, with h+1 or h+2 possible integers (h=9 or 7). Equality at a critical exponent never counts as failure.

## First-correction remainder

Let E_L be n times the left deficit integral after subtracting the constant and linear Taylor kernel; let E_R be the right-cell sum of [n^{a+2}D-a t(1-t)](k-t)^{-a-1}. Both are nonnegative: for the latter the lower cell bound gives a(n/m)^a(n/(m+1))^2 t(1-t)>=a t(1-t). The exact decomposition is
\[
n(V_n-\Delta)-(a+1)\Gamma-a\Sigma
=E_L+E_R-(a+1)\Gamma_{\rm tail}-n\Delta_{\rm tail}-a\Sigma_{\rm tail}.
\]
It follows from splitting at M, scaling the right cells and subtracting the complete moments, with K=n-M. No right endpoint coefficient is dropped.

On left cells the Taylor excess is <22(x/n)^2, by (a+1)(a+2)2^{a+2}<22. The cell bound gives the second moment through M bounded by (17/98)n^b+129/200<(2/5)n^b. Indeed the three power sums have bounds n^b/b, 1+1/a and 1+1/(a+1), with the latter two contributing a/2+1/3+a/[6(a+1)]<=129/200; n^b>3 follows from 20^3>3^7 and b>3/7. Hence E_L<9n^{-a}.

For r=n/m and s=a+2, r^s-1<=s r^s k/n and a s r^s<9 by the above power bound. The right deficit difference is bounded by (9k/n)t(1-t); k=1 contributes <3/2 and k>=2 contributes at most (k-1)^{-a}/3 after multiplying by k. Thus E_R<(9/n)[3/2+n^b/(3b)]<9(1/2+100/147)n^{-a}<11n^{-a}.

For the three tails use the integral test at M or K. The explicit estimates are
\[
\Gamma_{\rm tail}\le M^{-a}[1/6+a/(6M)+a/(6M^2)+a/(6(a+1)M)]<(1/5)M^{-a},
\]
\[
n\Delta_{\rm tail}\le(n/M)^{a+1}[a/(6M)+a/(6(a+1))]n^{-a},
\quad
a\Sigma_{\rm tail}\le K^{-a}(1+a/K)/6.
\]
Using M,K>=10, K>=n/2, n/M<=21/10, a+1<=151/100, and 2^a<3/2 proves the respective weighted bounds n^{-a}, n^{-a}/3, n^{-a}/3. The V remainder lies strictly between -(5/3)n^{-a} and 20n^{-a}.

The other Taylor kernel has remainder between zero and a t^2 for 0<=t<=1/20, strict for t>0: (a+1)(20/19)^{a+2}/2<1. **Minor wording correction:** the frozen pointwise strict upper inequality also lists t=0, where equality holds; the integrated remainders are still strict because the integrand inequality is strict on (0,1]. This does not invalidate any theorem. Thus P_n and U_n have respective linear terms a/[n(2-a)], a/[n(a+2)], with weighted remaining error <[(2a-1)/(3-a)+1/(a+3)]/n^2<1/n^2. The constant term is A, and the coefficient of 1/n is
\[
B_2=a(a+1)\Gamma+a^2\Sigma-2a(a+1)/(4-a^2),
\]
since (2a-1)/(2-a)+1/(a+2)=2a(a+1)/(4-a^2). Combining 20a+1<=11.2<12 proves the literal uniform error <12n^{-a-1} throughout the closed exponent rectangle, including a=1/2, n=20.

## Moment identities and corrected window

Integrate the displayed exact expression for aD and x aD over cells through integer T. The final terms of the two cell integrals are respectively [(m+1)m^{-a}-m(m+1)^{-a}]/(a+1) and [(m+1)^2 m^{-a}-m^2(m+1)^{-a}]/(a+2). Combining interior coefficients gives the finite identities of Agent 80 (blob ee52e6978488a63ec18b4f7e7a8826d753c6f33c). With
\[
T_T=\sum_{k=1}^T k^{1-a}-T^{2-a}/(2-a)-T^{1-a}/2
\]
they read
\[
\Delta_T=1/(1-a)+2[\sum_{k=1}^T k^{-a}-T^{1-a}/(1-a)]/(a+1)-T^{-a}/(a+1),
\quad
\Gamma_T=1/[2(2-a)]+2T_T/(a+2)-T^{-a}/[2(a+2)] .
\]
For Sigma, integrate q(u) f''(u) twice on [k-1,k], q=(k-u)(u-k+1), f=u^{1-a}; f''=-a(1-a)u^{-a-1}. The result is f(k)+f(k-1)-2 integral f. At k=1, qf' and q'f are O(u^{1-a}) and vanish. Summation gives Sigma_T=-2T_T/[a(1-a)]. All three limits are convergent; the regularized power sums give zeta(a), zeta(a-1) (also established directly below by Euler--Maclaurin). Hence Gamma+a(1-a)Sigma/(a+2)=1/[2(2-a)], A=a(2zeta(a)-1)/(a+1), and
\[
B_2=a^2(a^2+a+1)\Sigma/(a+2)-a(a+1)/[2(a+2)]
=-2a(a^2+a+1)\zeta(a-1)/[(a+2)(1-a)]-a(a+1)/[2(a+2)].
\]
Using the first Sigma term and the factorization a^3+4a^2+3a-2=(a+2)(a^2+2a-1), B_2>=a(a^2+2a-1)/[2(1-a)(2-a)]>0. Also B_2<(51/100)(151/100)(2/5)+(51/100)^2(15/8)<4/5. Thus Y=X-B_2/(Wb) lies in (X-4/3,X).

On [X-9,X+1], Wb<=2a/(1+a)<7/10, so g''< (21/20)/(X-9)<6/(5X). Taylor gives |g(n)-Wb(n-X)|<243/(5X)<(81/10)X^{-a}, using X^b>6. The uniform error contributes <12n^{-a}<(474/35)X^{-a} since n>(70/79)X. Hence |nH_n-Wb(n-Y)|<22X^{-a}. Because 36Wb>22, all integers in this band at distance at least rho=36X^{-a} from Y have the strict sign of n-Y. Outside the band the additive theorem supplies the same strict signs, since X-4/3<Y<X. This proves both floor/ceiling bounds and exact rounding when every integer is farther than rho. The claimed rho<(2016/5)delta follows from X>(5/(56delta))^2 and a>1/2.

## Independent exact sign calculation and audit of the frozen evaluator

The original evaluator's positive moment representation for k^{-a} is obtained by the gamma integral with t=exp(-x). For a moment sequence u(k), d_j is the integral of (1-t)^j, between zero and its mass u(1). Expansion of 1/(1+t) into a positive geometric series in (1-t)/2 yields the Euler sum and tail <=u(1)2^{-M}; ordinary alternating finite sums converge under bounded convergence. For f(k)=k^b, apply that result to the positive moment increment g(k)=b integral_0^1(k+t)^{b-1}dt. Its mass is 2^b-1<1. The finite even alternating sum E_{2M} obeys E_{2M}+(2M)^b/2 -> (1-2^{b+1})zeta(-b). Direct finite summation gives sum_{k=1}^{2M}(-1)^{k-1}g(k)=1-2E_{2M}-(2M+1)^b; the endpoint increment vanishes. Hence eta(-b) is 1/2 minus half the convergent alternating increment sum, with d_j(f)=-d_{j-1}(g) for j>=1. The omitted 128-term tail is in [-2^{-128},0]. No divergent ordinary alternating series of k^b is used.

The symmetric beta expansion in the frozen code is 2^a sum (a)_k/[k!2^k(k+1-a)] (symmetry and x=t/2). Ratios are <1/2, so the tail after 160 terms is at most twice the first omitted term. The power code uses the even 192-term alternating binomial series after exact (3/2)-range reduction; positive omitted tail <=2^{-193}. The interval primitives take the min/max of all products and directed integer quotients, reverse reciprocals on nonzero intervals, and verify signs before dividing by 1-2^b and 1-2^{b+1}. The finite difference table signs, coefficient formulas, power range and final +/- entire error bound are exactly the stated operations. I inspected the frozen evaluator but did not claim a byte-identical replay of its JSON.

For materially independent arithmetic, use Euler--Maclaurin instead of eta. Define Bernoulli numbers by B_0=1 and sum_{j=0}^k binom(k+1,j)B_j=0 for k>=1. For s in (-1,1), s not 1, integrate by parts on each unit interval with periodic Bernoulli polynomials up to order 2p (the first boundary term is the trapezoid correction). At integer endpoints M,T the boundary terms are B_{2k}/(2k)! times f^{(2k-1)}(T)-f^{(2k-1)}(M), f=x^{-s}; odd Bernoulli numbers past B_1 vanish. The remainder is bounded by the supremum of |B_{2p}(t)|/(2p)! times integral |f^{(2p)}|. Put D_p=sum_{j=0}^{2p} |binom(2p,j)B_j|, which dominates the polynomial on [0,1]. After regularizing the finite sum through T by subtracting T^{1-s}/(1-s)+T^{-s}/2, every higher endpoint term vanishes. Therefore
\[
\zeta(s)=\sum_{k=1}^{M-1}k^{-s}
+M^{1-s}/(s-1)+M^{-s}/2+
\sum_{k=1}^p B_{2k}(s)_{2k-1}M^{1-s-2k}/(2k)!+R,
\]
\[
|R|\le D_p |(s)_{2p}| M^{1-s-2p}/[(2p)!(s+2p-1)].
\]
This also proves the regularized limit; the expression agrees with the continued zeta by the ordinary convergent-series formula for s>1 and continuation (or one can simply use the regularized constant throughout). Our two s are a and a-1; s+2p-1>0.

An independent beta calculation expands around the center of the half interval:
\[
B(1-a,1-a)=(8/3)^a\int_0^1 t^{-a}(1-(2t-1)/3)^{-a}dt .
\]
The finite centered polynomial integrates termwise with moments
\[
\int_0^1 t^{-a}(2t-1)^kdt=\sum_{j=0}^k {k\choose j}2^j(-1)^{k-j}/(j+1-a).
\]
Because 0<(a)_k/k!<=1 and |(2t-1)/3|<=1/3, the absolute omitted integral after J terms is bounded by (3/2)/[3^J(1-a)]. This is a uniform geometric bound with integrable t^{-a}, including t=0.

For powers, write rational x>=1 as 2^k r with 1<=r<2, and use log r=2 sum y^{2j+1}/(2j+1), y=(r-1)/(r+1)<=1/3. After K terms the positive tail is <=2y^{2K+1}/[(2K+1)(1-y^2)]<=9/[4(2K+1)3^{2K+1}]. Exponentiate after division by 64: with argument in [0,1/2], the positive tail after terms 0..L is at most 2(1/2)^{L+1}/(L+1)!. Six squarings recover the power; positive reciprocals handle negative exponents. The bounds are independent of the frozen alternating-binomial evaluator.

[Python evaluator](../sims/onset_review15.py) (blob 91a71b1184c290ec6c844886007d08e22ce168ae) uses exact Fraction arithmetic, outward dyadic scale 2^256, M=64,p=12,J=64, 80 log/exp terms. Its [full output](../sims/onset_review15.json) (blob b9669e7b889a7cf76c9d326ecab5c42bb33dbb36) verifies both strict margins -41/10^12 < H_{10816562869} < -40/10^12 and 19/10^12 < H_{10816562870} < 20/10^12. No stored primitive intervals and no target-cell integration are used.

[OnsetEM15.lean](../formal/OnsetEM15.lean) (blob 89fe647f43627ebe6ce4302ae1625291ee9a5a96) independently recomputes all 29 positive power calls, Bernoulli polynomial norm, both Euler--Maclaurin sums and tails, centered beta polynomial and tail, coefficients and complete error-augmented H intervals. It uses scale 2^128, M=12,p=8,J=36, 32 logarithm and 24 exponential terms, with all finite power domains checked. The output pairs at scale 2^128 are:
\[
[-13937469919567993231183233191,-13930053518740218936918766128],
\quad[6619736973086655189367679572,6627153373913423190073941054].
\]
Local Lean 4.36.0-rc2, command lean --trust=0 OnsetEM15.lean, passed five declarations using decide +kernel: all_power_domains, finite_series_domains, parameter_rectangle, adjacent_indices, exact_margin. The adjacent-index theorem is axiom-free; the other four have only propext, Classical.choice, Quot.sound. No native_decide, sorry, custom axioms, stored power enclosures, or numerical special-function assumptions. The finite kernel calculation is not a formalization of real integrals; the analytic remainder and enclosure lemmas are the preceding written mathematics.

Finally, the previously independently verified exact unique-root sign theorem (36b160250d76a34c477fbb2181d1dc03228b1465) and all-index strict threshold decrease (6fd2dfac9a7f71fd5d390952716c98129bc9d521) imply that the two adjacent strict signs classify **every** index. At a=500001/1000000, H is strictly negative for all 2<=n<=10816562869 and strictly positive for all n>=10816562870. Thus the original expressions have exactly the claimed first strict reversal. The reviewed package merits its second distinct nonauthor mathematical ACCEPT; no change to the original-question count or to the separate later fixed-coefficient/second-order review scopes follows.
