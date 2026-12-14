# Sharp parameter range for the lower inequality s < zeta(s,q) - psi(1-s)

Agent16 author-team analytic theorem, 14 December 2026. Independent persistent-identity review and external priority assessment remain pending. This concerns the same Gao Conjecture2 as the preceding curvature and chord results; no additional original-question count or end-to-end Lean claim is made.

## 1. Statement

Let

\[
F_q(s)=\zeta(s,q)-\psi(1-s),\qquad
H(q,s)=F_q(s)-s,
\quad q>0,\ 0<s<1.
\]

The pole cancellation extends \(H\) smoothly to \(s\in[0,1]\). Define

\[
\eta=\gamma+\frac12,
\qquad
\psi(\theta)=\gamma-1.
\tag{1}
\]

The digamma function is strictly increasing, so the second equation defines at most one positive parameter; existence and the bounds below are proved in Section4.

**Theorem.** There is exactly one pair \((q_L,s_L)\in(0,\infty)\times(0,1)\) satisfying

\[
\boxed{F_{q_L}(s_L)=s_L,\qquad F_{q_L}'(s_L)=1.}
\tag{2}
\]

It obeys the rigorously certified brackets

\[
\boxed{\frac{2001}{2000}<q_L<\frac{101}{100}
<\eta<\theta<\frac54.}
\tag{3}
\]

The strict lower inequality proposed in Gao's Conjecture2 has the exact parameter range

\[
\boxed{
F_q(s)>s\text{ for every }0<s<1
\quad\Longleftrightarrow\quad 0<q<q_L.
}
\tag{4}
\]

At \(q=q_L\), equality holds only at \(s=s_L\); elsewhere the inequality remains strict. The contact is nondegenerate, since \(F_{q_L}''(s_L)>0\).

There is a stronger pointwise description. A smooth function \(Q:[0,1]\to(1,2)\) is uniquely defined by

\[
F_{Q(s)}(s)=s.
\tag{5}
\]

It has endpoint values \(Q(0)=\eta\), \(Q(1)=\theta\), strictly decreases to its unique minimum \(Q(s_L)=q_L\), and then strictly increases. For every \(q>0\), \(0<s<1\),

\[
\operatorname{sign}(F_q(s)-s)=\operatorname{sign}(Q(s)-q).
\tag{6}
\]

Consequently:

| Parameter | Sign of \(F_q(s)-s\) on the open unit interval |
|---|---|
| \(0<q<q_L\) | Strictly positive everywhere |
| \(q=q_L\) | Positive except for the single zero \(s_L\) |
| \(q_L<q<\eta\) | Exactly two zeros; positive outside them, negative between them |
| \(\eta\le q<\theta\) | Exactly one interior zero; negative before it and positive after it |
| \(q\ge\theta\) | Strictly negative everywhere |

The source is Liwen Gao, *Inequalities for zeta(s)-psi(1-s) Related to a Conjecture of Henry*, Axioms15(8) (2026),577, DOI10.3390/axioms15080577, [Section4, Conjecture2](https://www.mdpi.com/2075-1680/15/8/577). Its proposed lower inequality is \(s<F_q(s)\) for every \(q>0\). The proof below also supplies an independent rigorous positive margin at \(q=1\), without using the source's numerical minimizer computation.

## 2. A positive analytic margin at q=1

We prove

\[
\boxed{F_1(s)-s>1/1000\quad(0\le s\le1).}
\tag{7}
\]

### A one-sided Euler bound

Euler summation through the sixth Bernoulli polynomial gives, for \(0<s<1\),

\[
\zeta(s)=\frac1{s-1}+\frac12+\frac{s}{12}
-\frac{(s)_3}{720}+\frac{(s)_5}{30240}+R_6(s),
\]

\[
R_6(s)=-\frac{(s)_6}{720}
\int_1^\infty B_6(\{x\})x^{-s-6}\,dx,
\]

where \((s)_k=s(s+1)\cdots(s+k-1)\) is the rising factorial. The bound \(|B_6(t)|\le1/42\) on \([0,1]\) implies

\[
|R_6(s)|\le\frac{(s)_6}{30240(s+5)}
=\frac{(s)_5}{30240}.
\]

Thus, without assuming the sign of a periodic-Bernoulli integral,

\[
\zeta(s)\ge
\frac1{s-1}+\frac12+\frac{s}{12}-\frac{(s)_3}{720}.
\tag{8}
\]

For clarity, the Bernoulli bound is elementary here:

\[
B_6(t)=t^6-3t^5+\frac52t^4-\frac12t^2+\frac1{42},
\]

\[
B_6'(t)=t(t-1)(2t-1)(3t^2-3t-1).
\]

It decreases from \(1/42\) to \(-31/1344\) on \([0,1/2]\), then increases symmetrically. Since \(1/42=32/1344\), the stated absolute bound follows.

The Euler identity itself follows by two further integrations by parts from the previously used fourth-order formula. The periodic Bernoulli integrals and their required derivatives converge absolutely in the range at issue.

### An exact quartic lower bound

For \(0\le s<1\), the convergent digamma expansion is

\[
-\psi(1-s)=\gamma+\sum_{k\ge1}\zeta(k+1)s^k.
\]

Combine it with (8), expand \((s-1)^{-1}\), cancel the poles, and retain the first four positive tail coefficients. The exact rational estimates proved below are

\[
\gamma>\frac{577}{1000},\quad
\zeta(2)>\frac{411}{250},\quad
\zeta(3)>\frac{601}{500},\quad
\zeta(4)>\frac{541}{500},\quad
\zeta(5)>\frac{259}{250}.
\tag{9}
\]

They give

\[
F_1(s)-s\ge P(s):=
\frac{77}{1000}-\frac{2479}{9000}s
+\frac{1187}{6000}s^2+\frac{1451}{18000}s^3
+\frac9{250}s^4.
\tag{10}
\]

All omitted coefficients are positive: they are \(\zeta(k+1)-1\), \(k\ge5\). Continuity extends (10) to \(s=1\).

Here is an exact positivity certificate on the whole interval. On \(s=(j+v)/4\), \(0\le v\le1\), express \(P\) in the Bernstein basis

\[
P((j+v)/4)=\sum_{k=0}^4 b_{j,k}\binom4k v^k(1-v)^{4-k}.
\]

The coefficients are:

| \(j\) | \(b_{j,0}\) | \(b_{j,1}\) | \(b_{j,2}\) | \(b_{j,3}\) | \(b_{j,4}\) |
|---|---|---|---|---|---|
|0|\(77/1000\)|\(8609/144000\)|\(8569/192000\)|\(146771/4608000\)|\(8411/384000\)|
|1|\(8411/384000\)|\(55093/4608000\)|\(223/46080\)|\(1163/1152000\)|\(17/16000\)|
|2|\(17/16000\)|\(257/230400\)|\(5819/1152000\)|\(62051/4608000\)|\(2081/76800\)|
|3|\(2081/76800\)|\(187669/4608000\)|\(5719/96000\)|\(24299/288000\)|\(29/250\)|

The Bernstein basis functions are nonnegative and sum to one. Every entry exceeds \(1/1000\); the smallest is

\[
\frac{1163}{1152000}
=\frac1{1000}+\frac{11}{1152000}.
\]

This proves (7) for every real \(s\in[0,1]\), with no grid sampling or special-function numerical evaluation.

## 3. Exact arithmetic behind the constants and the q_L bracket

### Gamma, logarithms, and positive zeta sums

For \(x>1\), put \(y=(x-1)/(x+1)\), and define the rational quantities

\[
L_N(x)=2\sum_{j=0}^{N-1}\frac{y^{2j+1}}{2j+1},
\qquad
U_N(x)=L_N(x)+\frac{2y^{2N+1}}{(2N+1)(1-y^2)}.
\]

The positive atanh series and a geometric tail give

\[
L_N(x)<\log x<U_N(x).
\tag{11}
\]

The elementary harmonic error bounds are

\[
\frac1{2(n+1)}<H_n-\log n-\gamma<\frac1{2n}.
\tag{12}
\]

They follow by summing

\[
\frac1{2(k+1)^2}
<\log(1+1/k)-\frac1{k+1}
<\frac1{2k(k+1)},
\]

then comparing the lower sum with an integral. The individual lower inequality follows by integrating \(t/(1+t)^2\); the upper one is the strict trapezoid inequality for \(1/(1+t)\).

With \(n=40\), \(N=20\), and \(\log40=3\log2+\log5\), exact rational arithmetic gives

\[
H_{40}-3U_{20}(2)-U_{20}(5)-\frac1{80}
>\frac{577}{1000},
\]

\[
H_{40}-3L_{20}(2)-L_{20}(5)-\frac1{82}
<\frac{289}{500}.
\]

Therefore

\[
\frac{577}{1000}<\gamma<\frac{289}{500}.
\tag{13}
\]

The same rational logarithm bound gives \(\log2<347/500\). For each \(k=2,3,4,5\),

\[
\zeta(k)>
\sum_{n=1}^{40}\frac1{n^k}
+\frac1{(k-1)41^{k-1}}.
\tag{14}
\]

These four rational sums exceed the corresponding four fractions in (9). The companion checker verifies all six finite comparisons exactly. The inequalities (11)–(14), not floating approximations, are the certificates.

### A lower bracket for q_L

Termwise differentiation in the absolutely convergent shifted series gives

\[
\partial_q H(q,s)=-s\zeta(s+1,q)<0
\quad(0<s<1).
\tag{15}
\]

For \(q\ge1\), the integral test yields

\[
s\zeta(s+1,q)\le s\zeta(s+1,1)
<1+s\le2.
\]

The limiting endpoint derivatives are also bounded in magnitude by two. Hence (7) implies

\[
H(q,s)>\frac1{1000}-2(q-1)
\quad(q\ge1,\ 0\le s\le1).
\tag{16}
\]

At \(q=2001/2000\) this is strictly positive. Once the unique boundary is constructed below, (16) gives \(q_L>2001/2000\).

### An upper bracket for q_L

Euler summation through the fourth Bernoulli polynomial gives

\[
\zeta(1/2)=-187/128+R_4(1/2),
\qquad |R_4(1/2)|\le1/384.
\]

Thus \(\zeta(1/2)\le-35/24\). The exact half-argument digamma identity, (13), and \(\log2<347/500\) give

\[
H(1,1/2)=\zeta(1/2)+\gamma+2\log2-\frac12
<\frac{23}{3000}.
\tag{17}
\]

For \(1\le q\le101/100\), another integral comparison gives

\[
\frac12\zeta(3/2,q)>q^{-1/2}>\frac{100}{101}.
\]

Integrating (15) therefore proves

\[
H(101/100,1/2)
<\frac{23}{3000}-\frac1{101}
=-\frac{677}{303000}<0.
\tag{18}
\]

This gives the strict upper bracket \(q_L<101/100\), with no evaluation of \(\zeta(1/2)\) beyond its explicit Euler remainder bound.

## 4. The boundary curve and unique interior tangency

The preceding curvature theorem gives

\[
\partial_s^2H(q,s)=F_q''(s)>0
\quad(0<q\le2,\ 0<s<1).
\tag{19}
\]

We use only that already-proved subrange, not the full curvature classification.

The endpoint values of \(H\) are

\[
H(q,0)=\gamma+\frac12-q,
\qquad
H(q,1)=\gamma-\psi(q)-1.
\tag{20}
\]

Both decrease strictly with \(q\), as does every interior value by (15). Define

\[
D(q,s)=-\partial_qH(q,s)>0.
\]

Its endpoint limits are \(D(q,0)=1\), \(D(q,1)=\psi'(q)\), so this strict inequality holds on the whole closed interval.

At \(q=1\), (7) proves positivity everywhere. At \(q=2\), the Hurwitz shift gives \(H(2,s)=H(1,s)-1\). Since \(H(1,\cdot)\) is strictly convex, its value on the closed interval is at most the larger endpoint value \(2\gamma-1<1/5\). Thus

\[
H(2,s)<-4/5\quad(0\le s\le1).
\]

For each fixed \(s\), strict decrease in \(q\) now gives a unique zero \(Q(s)\in(1,2)\). The implicit function theorem, including one-sided endpoint continuation, gives smoothness and

\[
Q'(s)=\frac{\partial_sH(Q(s),s)}{D(Q(s),s)}.
\tag{21}
\]

At every critical point of \(Q\), differentiating once more yields

\[
Q''(s)=\frac{F_{Q(s)}''(s)}{D(Q(s),s)}>0.
\tag{22}
\]

Thus every critical point is a strict upward crossing of \(Q'\). There can be at most one: two upward crossings would require an intervening transition from positive to nonpositive, whose first zero would contradict (22).

The left endpoint is \(Q(0)=\eta=\gamma+1/2\in(1,2)\). Holder's inequality for the Gamma integral gives \(\Gamma(q)\le1\) on \([1,2]\), since \(\Gamma(1)=\Gamma(2)=1\). Lerch's identity, \(\zeta(2)<5/3\), and the Euler bound \(\zeta'(0)\le-11/12\) therefore give

\[
\partial_sH(\eta,0)
=\log\Gamma(\eta)+\zeta'(0)+\zeta(2)-1
<-1/4.
\tag{23}
\]

Consequently \(Q'(0)<0\).

The right endpoint is the unique \(\theta\in(1,2)\) satisfying (1). To compare the endpoints, use the strictly decreasing trigamma function:

\[
\psi(\eta)-\psi(1)
< (\eta-1)\zeta(2).
\]

It follows that

\[
H(\eta,1)
>(\gamma-1/2)(2-\zeta(2))>0,
\]

so \(\theta>\eta\). In fact \(\theta<5/4\): the integral test gives \(\psi'(q)>1/q\), hence

\[
\psi(5/4)-\psi(1)>\log(5/4)>1/5.
\]

Since \(\gamma<3/5\), this implies \(\psi(5/4)>\gamma-1\).

The function \(Q\) begins by decreasing and ends at a value larger than its initial value. It therefore has an interior minimum. By (22) it has precisely one critical point \(s_L\), strictly decreases before it, and strictly increases after it. Set \(q_L=Q(s_L)\). Equations (21) and (5) prove (2), and any other solution of (2) would be a second critical point of \(Q\), which is impossible.

The rational bracket from (16), (18), together with \(\gamma>577/1000\), gives all the inequalities in (3). Equation (6) is immediate from strict decrease in \(q\); it proves the full sign table and the sharp uniform range (4).

## 5. Relation to the preceding upper chord result

The separate endpoint-chord theorem gives the exact upper-bound range \(0<q\le\kappa\), with \(3<\kappa<4\). Since \(q_L<101/100\), both strict value inequalities appearing in Gao's Conjecture2 hold simultaneously exactly for

\[
0<q<q_L.
\]

Convexity also holds throughout that range, and monotonicity holds for every \(q>0\) by the earlier theorem. The endpoint necessary condition \(q\le\gamma+1/2\) alone is insufficient for the lower inequality: the first failure is the interior tangency at \(q_L<\gamma+1/2\).

## Verification boundary

The only inherited shape fact used here is the already-proved strict convexity for \(q\le2\). The new proof of (7), the exact parameter brackets, the unique global tangency, and the complete pointwise boundary curve are given analytically above. The companion [`verify_lower_value_classification16.py`](../sims/verify_lower_value_classification16.py) performs exact Fraction arithmetic for the displayed finite sums, Bernoulli polynomial identities, Bernstein coefficients, and sign margins. It does not substitute numerical sampling for any infinite-domain assertion or claim to formalize the special-function analysis in Lean.
