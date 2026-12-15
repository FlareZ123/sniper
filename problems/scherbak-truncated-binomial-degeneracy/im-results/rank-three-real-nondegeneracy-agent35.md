# No real rank-three degeneracy: a uniform analytic theorem (Agent35)

This is a new companion to the [exact rank-three reduction](rank-three-divided-difference-agent35.md). It proves an infinite, unrestricted-index slice; it does not assert full rank-three nondegeneracy over C, and is not another solved original problem.

## Theorem

For every real d and integers 0<=a<b<c<d, the polynomials
\[
 G_m(z)=\sum_{j=0}^m\frac{(m)_{\underline j}}{(d-1)_{\underline j}}z^j
\]
have no nonzero real triple collision G_a(z)=G_b(z)=G_c(z). No two distinct G_m with m<d have a common real zero. Consequently, in Scherbak's original integer-d rank-three plane every possible degeneracy is at a nonreal regular point. In particular any common factor over Q of the relevant pair polynomials or stripped difference polynomials has no real roots, so every irreducible common factor has even degree.

The earlier exact Wronskian reduction proves the last assertion about the plane (including the prescribed singular factors). It is enough here to prove the stated moment theorem. Real d>c is allowed by the same beta integral, which only requires the moments under consideration to be finite.

## 1. Moment model and parity reduction

Let U have density d/(1+u)^(d+1), u>=0. Direct beta integration of the binomial expansion gives G_m(z)=E[(1+zU)^m]. For z>0 the moments strictly increase with m, and they are all positive for z>=0. Thus consider z=-s<0 and X=1-sU with density
\[
 w_s(t)=\frac{d s^d}{(1+s-t)^{d+1}},\quad t\le1.
\]
Write M_m(s)=G_m(-s)=E[X^m].

Every even moment is positive. For odd m with m+2<d,
\[
 M_m-M_{m+2}=
 \int_0^1 t^m(1-t^2)(w_s(t)-w_s(-t))\,dt+
 \int_1^\infty t^m(t^2-1)w_s(-t)\,dt>0.
\]
Here w_s(t)>w_s(-t) for 0<t<1. Hence the odd moments strictly decrease with odd index, so two odd moments cannot coincide. This proves pairwise absence of common real zeros.

For even e<odd o, M_e>M_o: on 0<t<1 the integrand t^e-t^o is positive, while on the negative axis the difference is |t|^e+|t|^o>0. Finally even moments are strictly log-convex as a function of even index, by strict Holder applied to the nonconstant positive random variable |X| (the zero-probability event X=0 does not matter). Three even moments therefore cannot coincide.

A triple collision can only have a odd, b and c even. It remains to exclude precisely that parity pattern.

## 2. A sharp enough bound for the critical point of the even moment

For even b>=2, M_b(s) is strictly convex on s>=0:
\[
 M_b''(s)=b(b-1)E[U^2(1-sU)^{b-2}]>0.
\]
Its derivative is negative at 0 and positive for sufficiently large s, by its polynomial leading term. Let s_b>0 be its unique critical point, and put q_b=1+s_b. The identity
\[
 M_b-M_{b-1}=(s/b)M_b'
\]
follows directly under the integral. The key inequality is
\[
 q_b>\frac{2(d-b-1)}{b+2}\qquad(d>b+2).
\]
If the right side is at most 1 this is immediate. Otherwise set beta=d-b>2, q_0=2(beta-1)/(b+2), and A=(b+2)/2. Substitution y=u/(1+u) in the beta integral gives
\[
 M_b(s)=d\int_0^1(1-qy)^b(1-y)^{\beta-1}\,dy,\quad q=1+s.
\]
So M_b'(q_0-1)<0 is equivalent to E[(A-Z)^(b-1)]>0 for Z=(beta-1)Y, Y of Beta(2,beta) law.

Compare Z with T of Gamma(2,1) law, density t exp(-t). On (0,beta-1) the ratio of Z density to T density is proportional to exp(t)(1-t/(beta-1))^(beta-1), strictly decreasing, and outside it is zero. Normalization forces a single crossing, with the ratio greater than 1 before that crossing. Thus Z is strictly stochastically smaller than T; equivalently the expectation of the strictly decreasing function (A-t)^(b-1) is strictly larger for Z than for T. Both moments exist. It suffices to prove E[(A-T)^(b-1)]>=0.

For b=2 this is A-E[T]=2-2=0. For even b>=4, split the gamma integral at A. The positive part is at least
\[
 (A-1)^{b-1}\int_0^1 t e^{-t}\,dt=(b/2)^{b-1}(1-2/e).
\]
The negative part in absolute value is exactly
\[
 \int_A^\infty(t-A)^{b-1}t e^{-t}\,dt
 =e^{-A}(A+b)(b-1)!.
\]
The ratio of the lower bound on the positive part to this exact negative part is
\[
 R_b=\frac{(1-2/e)(b/2)^{b-1}e^{b/2+1}}{(3b/2+1)(b-1)!}.
\]
At b=4, R_4=4e^2(e-2)/21>7220/7203>1, using e>19/7 (the series through the fifth factorial suffices). Moreover
\[
 \frac{R_{b+2}}{R_b}
 = e\frac{(b+2)^2}{4b(b+1)}(1+2/b)^{b-1}\frac{3b+2}{3b+8}
 >\frac{7e}{16}>1
\]
for b>=4: the squared ratio without 1/4 exceeds 1; Bernoulli gives (1+2/b)^(b-1)>=5/2; and the last fraction is at least 7/10. Thus R_b>1 for all even b>=4. This proves the gamma inequality and the strictly positive beta moment. Strict convexity now yields s_b>q_0-1 as claimed.

## 3. At the critical point all subsequent even moments are larger

The exact recurrence, from the binomial partial sum identity, is
\[
 (d-m)M_m=d-mq M_{m-1},\qquad q=1+s.
\]
At s=s_b set t=M_b=M_(b-1)>0. Then d=(d+b s_b)t. Substitution twice gives
\[
 M_{b+1}-t=-\frac{s_b t}{d-b-1},\qquad
 M_{b+2}-t=\frac{s_b t}{d-b-2}
 \left(\frac{(b+2)q_b}{d-b-1}-2\right)>0.
\]
All denominators are positive because an even c>b requires d>c>=b+2. Strict log-convexity in even index then gives M_c(s_b)>M_b(s_b) for every even c>b: for c>b+2 interpolate log M_(b+2) strictly between log M_b and log M_c, and use log M_(b+2)>log M_b.

This strict inequality persists for every s>=s_b. Indeed for s_2>s_1>0, the density ratio w_(s_2)(t)/w_(s_1)(t) is strictly decreasing in t on t<=1. For even c>b, the function phi(t)=t^c-t^b is positive for t<-1 and negative for -1<t<1 apart from isolated zeros. Consequently
\[
 \int \phi w_{s_2}>
 \frac{w_{s_2}(-1)}{w_{s_1}(-1)}\int\phi w_{s_1}
\]
by pointwise comparison on the two sign regions. Thus positivity at s_b implies positivity thereafter.

## 4. Finish the triple collision exclusion

If odd a<b even and M_a=M_b, odd-index monotonicity gives M_a>=M_(b-1). Therefore M_b>=M_(b-1), hence M_b'(s)>=0 and strict convexity gives s>=s_b. Section 3 then gives M_c>M_b for every even c>b, contradicting triple equality. Together with Section 1 this excludes every real triple collision outside z=0.

For integer d the substitution z=1+1/x is real on the real regular locus. The exact reduction and prescribed singular-order calculation show rank-three degeneracy there is impossible. The nonreal case, including quadratic and higher even-degree common factors over Q, remains to be resolved. This is an analytic proof, not a finite numerical check; the use of gamma and beta integrals and strict Holder is not claimed to have been formalized in Lean. No novelty or verified-count claim is made for this companion without independent review.
