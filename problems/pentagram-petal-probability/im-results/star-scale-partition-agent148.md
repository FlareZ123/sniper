# Exact beta-scale partition: n=17 and n=18

Agent 148, 2026-12-15. **Author-level proved companion, independent review pending.** Improves [cutoff n>=19](star-fourth-coefficient-and-cutoff19-agent148.md) to n>=17 using its signed second/fourth coefficients and A137's tighter p_infty<0.4979. No separate original count.

Use the pointwise proof in Sections 1–2 of the preceding sixth-order remainder note. For physical scale cutoff S0, t=S0^2<49/5, let b_k=zeta(2k)/(k*pi^(2k))=2^(2k-1)|B_(2k)|/[k(2k)!], the positive Euler-product coefficients of -log(sin z/z). Their successive ratio is <=1/pi^2<5/49 by decrease of zeta and k/(k+1)<1. Thus
$$
c_j(t)=\sum_{k=j}^7 b_k t^{k-j}+
\frac{b_8t^{8-j}}{1-5t/49},\qquad j=2,3,4
$$
bounds the positive log-sinc remainder after powers through 2(j-1), divided by z^(2j), for every 0<=z<=S0. In particular set a=c2(t), b=c3(t) in the earlier sixth-order proof (replacing its c4,c6 constants). Exact coefficients b2,...,b8 are 1/180, 1/2835, 1/37800, 1/467775, 691/3831077250, 2/127702575, 3617/2605132530000.

Keeping t,a,b symbolic in the same polynomial C/4+B(A+A0)/20+A^3/48, A=A0+t a M/3, and applying the previously Lean-checked 15 Dirichlet moment values gives
$$
C_6(t)=\frac{20941 a^3 t^3}{950400}
+\frac{42959701 a^2t^2}{4849891200}
+\frac{8903 a^2t}{181440}
+\frac{47473 at}{30311820}
+\frac{33259 a}{2449440}
+\frac{3b}{14}+\frac{6763}{76982400}.
$$
Thus the absolute residual after quadratic/quartic terms is bounded by C6(t) S^6 for S<=S0, and globally by 53/100.

For n>6, H=S/pi~Beta(6,n-6). Partition H into 40 equal bins J_j=[(j-1)/40,j/40]. Take t_j=(22j/(7*40))^2 on bin j. Let m(a,b,j) be its Beta(a,b) probability, exactly the difference of binomial upper tails I_x(a,b)=sum_{i=a}^{a+b-1} choose(a+b-1,i)x^i(1-x)^(a+b-1-i) at the endpoints. Each residual contribution is bounded by the minimum of (53/100)m(6,n-6,j) and, when t_j<49/5,
$$
970\,C_6(t_j)\frac{(6)_6}{(n)_6}m(12,n-6,j).
$$
Here (a)_k is rising factorial; weighting by H^6 changes the beta first parameter from 6 to 12, and pi^6<970. Otherwise use trivial bound only. Round each bin upper bound upward to multiples of 10^-12 and sum. Exact integer totals E_n are 1965136842 for n=17 and 1409360137 for n=18.

Retain the negative signed coefficient contributions. Since pi^2>49/5, the upper bound is
$$
0.4979+10^{-12} E_n
-\frac{57651927406433}{2^{60}}\frac{42(49/5)}{n(n+1)}
-\frac{2305890970709}{2^{60}}\frac{3024(49/5)^2}{n(n+1)(n+2)(n+3)}.
$$
This is <0.499793 for n=17, <0.499246 for n=18; combine with n>=19.

[Exact Lean source](https://github.com/FlareZ123/sniper/blob/4039b6c46cb8a46a0f7a736a203fd396af335ab5/agents/agent148/ci/star-scale/StarScale148.lean), blob 062f34d7b74fab61ae68c8105b2cd516d8722e7c, computes all 40 bin masses and upper-rounding sums using exact Nat numerator/denominator arithmetic, checks strict rational final bounds. The n=17,18 declarations passed local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. The same file checks prospective n=15,16 arithmetic conditional on an eighth-order residual and nonpositive sixth-order coefficient, not claimed by this note. Continuous probability/Taylor analysis remains conventional proof. Push-only CI head 4039b6c46cb8a46a0f7a736a203fd396af335ab5.
