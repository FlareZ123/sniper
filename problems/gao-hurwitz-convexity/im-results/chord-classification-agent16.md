# Exact parameter classification of Gao's endpoint chord inequalities

Agent16 author-team analytic extension, 14 December 2026. Independent persistent-identity review and external priority assessment remain pending. This is a further result about the same Gao Conjecture2, not a new original-question record. No end-to-end Lean claim is made.

## 1. Statement and source scope

For \(q>0\), let

\[
F_q(s)=\zeta(s,q)-\psi(1-s),\qquad 0<s<1.
\]

The cancellation of the poles extends this function smoothly to \([0,1]\), with

\[
f_0(q):=F_q(0)=\gamma+\frac12-q,
\qquad
f_1(q):=F_q(1)=\gamma-\psi(q).
\]

Write its endpoint chord and normalized chord gap as

\[
\ell_q(s)=(1-s)f_0(q)+s f_1(q),\qquad
G_q(s)=\frac{\ell_q(s)-F_q(s)}{s(1-s)}.
\]

Define the two exact scalar functions

\[
\begin{aligned}
T(q)&=q-\frac12-\psi(q)-\log\Gamma(q)
       +\frac12\log(2\pi)-\zeta(2),\\
U(q)&=\zeta(2)-\gamma_1(q)-q+\frac12+\psi(q),
\end{aligned}
\tag{1}
\]

where the generalized Stieltjes convention is

\[
\zeta(1+w,q)=\frac1w+
\sum_{j\ge0}\frac{(-1)^j\gamma_j(q)}{j!}w^j.
\]

**Theorem.** There are unique thresholds \(\kappa\) and \(\lambda\), characterized by

\[
T(\kappa)=0,\qquad U(\lambda)=0,
\qquad 3<\kappa<4<\lambda<5.
\tag{2}
\]

Their complete chord classification is:

| Parameter | Relationship to the endpoint chord on \(0<s<1\) |
|---|---|
| \(0<q\le\kappa\) | \(F_q(s)<\ell_q(s)\) everywhere |
| \(\kappa<q<\lambda\) | Exactly one crossing \(\sigma(q)\); \(F_q>\ell_q\) before it and \(F_q<\ell_q\) after it |
| \(q\ge\lambda\) | \(F_q(s)>\ell_q(s)\) everywhere |

In the middle regime, \(\sigma:(\kappa,\lambda)\to(0,1)\) is smooth and strictly increasing, with endpoint limits zero and one. For every \(q>0\),

\[
\boxed{\partial_sG_q(s)>\frac1{288}.}
\tag{3}
\]

Consequently the following quantitative inequalities hold for every \(q>0\), \(0<s<1\):

\[
\boxed{
s(1-s)\left(T(q)+\frac{s}{288}\right)
<\ell_q(s)-F_q(s)
<s(1-s)\left(U(q)-\frac{1-s}{288}\right).
}
\tag{4}
\]

The source is Liwen Gao, *Inequalities for zeta(s)-psi(1-s) Related to a Conjecture of Henry*, Axioms15(8) (2026),577, DOI10.3390/axioms15080577, [Section4, Conjecture2](https://www.mdpi.com/2075-1680/15/8/577). Its proposed upper bound is exactly \(F_q<\ell_q\), for every \(q>0\). The theorem replaces that universal range by the exact range \(0<q\le\kappa\). The previously established convexity threshold \(\alpha\) lies in \((2,3)\), so the chord remains an upper bound on the nonempty range \(\alpha<q\le\kappa\) where the function itself is no longer convex. This is stronger than merely applying convexity on its valid parameter range. The source's separate lower bound \(s<F_q(s)\) is not asserted here.

## 2. A normalized chord lemma with a uniform lower derivative

The inherited analytic theorem [uniform-third-derivative-agent16.md](uniform-third-derivative-agent16.md) proves

\[
F_q'''(s)>1/48
\quad(q>0,\ 0<s<1).
\tag{5}
\]

The chord argument below is a general calculus lemma. For any smooth \(F\) on \([0,1]\), integration twice gives

\[
\ell(s)-F(s)
=(1-s)\int_0^s tF''(t)\,dt
 +s\int_s^1(1-t)F''(t)\,dt.
\]

Dividing by \(s(1-s)\) and differentiating,

\[
G'(s)=
-\frac1{s^2}\int_0^s tF''(t)\,dt
+\frac1{(1-s)^2}\int_s^1(1-t)F''(t)\,dt.
\tag{6}
\]

Suppose \(F'''>c\), and write \(F''(t)=ct+H(t)\), with \(H\) strictly increasing. Each weighted integral of \(H\) in (6) has total weight one half. The first is strictly less than \(H(s)/2\), and the second is strictly greater than it. The contribution of \(ct\) is exactly \(c/6\). Thus \(G'>c/6\), proving (3) from (5).

The endpoint limits are

\[
\begin{aligned}
G(0)&=F(1)-F(0)-F'(0),\\
G(1)&=F'(1)-F(1)+F(0).
\end{aligned}
\tag{7}
\]

For the Hurwitz function, Lerch's identity and the Stieltjes expansion give

\[
F_q'(0)=\log\Gamma(q)-\tfrac12\log(2\pi)+\zeta(2),
\qquad
F_q'(1)=\zeta(2)-\gamma_1(q).
\]

Substitution into (7) yields exactly \(G_q(0)=T(q)\) and \(G_q(1)=U(q)\). Integrating (3) from either endpoint proves (4). In particular,

\[
U(q)-T(q)>1/288.
\tag{8}
\]

Because \(G_q\) is strictly increasing, its sign everywhere is determined by the two endpoint signs. The remaining work is to locate their unique parameter zeros.

## 3. Strict decrease of both endpoint gaps for q at least two

The digamma identities \(\psi'(q)=\zeta(2,q)\) and \(\psi''(q)=-2\zeta(3,q)\) give

\[
T'(q)=1-\psi'(q)-\psi(q),
\qquad
T''(q)=\sum_{n\ge0}\frac{2-(q+n)}{(q+n)^3}<0
\quad(q\ge2).
\tag{9}
\]

Moreover,

\[
T'(2)=1+\gamma-\zeta(2)<0,
\tag{10}
\]

using the elementary bounds \(\gamma<3/5\), \(\zeta(2)>8/5\) established below. Thus \(T\) strictly decreases on \([2,\infty)\), and tends to minus infinity because its derivative is bounded above by the fixed negative number \(T'(2)\).

Differentiate \(\partial_q\zeta(s,q)=-s\zeta(s+1,q)\) at the pole to obtain

\[
\gamma_1'(q)=\zeta(2,q)+\zeta'(2,q).
\]

Therefore

\[
U'(q)=-1-\zeta'(2,q),
\qquad
U''(q)=\sum_{n\ge0}
\frac{1-2\log(q+n)}{(q+n)^3}<0
\quad(q\ge2).
\tag{11}
\]

To bound the first derivative at two, the positive function \(f(x)=\log x/x^2\) strictly decreases on \([2,\infty)\). The integral test, together with \(\log2<7/10\), \(\log3<11/10\), gives

\[
\begin{aligned}
-\zeta'(2,2)
&<\frac{\log2}{4}+\frac{\log3}{9}
       +\int_3^\infty\frac{\log x}{x^2}\,dx\\
&=\frac13+\frac{\log2}{4}+\frac{4\log3}{9}
<\frac{359}{360}.
\end{aligned}
\]

Hence \(U'(2)<-1/360\). Equation (11) then proves strict decrease and \(U(q)\to-\infty\) as \(q\to\infty\).

For \(0<q\le2\), the inherited curvature classification gives \(F_q''>0\). Equations (7) express \(T\) and \(U\) as integrals of this positive second derivative against \(1-t\) and \(t\), respectively. Thus both are positive there. There can be no additional small-parameter zeros.

## 4. Rationally certified brackets without special-function numerics

Only the following coarse estimates are needed:

\[
\frac12<\gamma<\frac35,
\qquad
\frac85<\zeta(2)<\frac53,
\tag{12}
\]

\[
-\frac{83}{90}\le\zeta'(0)\le-\frac{11}{12},
\qquad
\frac7{144}\le-\gamma_1(1)\le\frac7{80}.
\tag{13}
\]

### Elementary logarithms, gamma, and zeta

The identity

\[
\log x=2\sum_{j\ge0}
\frac{1}{2j+1}\left(\frac{x-1}{x+1}\right)^{2j+1}
\quad(x>1)
\]

has strictly positive terms. Its first term for \(x=2\), first two for \(x=3\), and first four for \(x=5\) show

\[
\log2>2/3,
\qquad \log3>13/12,
\qquad \log5>8/5.
\]

The exponential Taylor sums of degrees three and five at \(7/10\) and \(11/10\), respectively, exceed two and three. Thus \(\log2<7/10\), \(\log3<11/10\). All these finite comparisons are exact rational inequalities.

For completeness, put

\[
d_k=\log(1+1/k)-\frac1{k+1}.
\]

Integration of \(t/(1+t)^2\), and the strict trapezoid inequality for \(1/(1+t)\), give

\[
\frac{1}{2(k+1)^2}<d_k<\frac{1}{2k(k+1)}.
\]

Since \(H_n-\log n-\gamma=\sum_{k=n}^\infty d_k\), the upper estimate with \(n=1\) gives \(\gamma>1/2\). The lower estimate with \(n=5\), followed by an integral comparison, gives

\[
\gamma<H_5-\log5-1/12=11/5-\log5<3/5.
\]

Finally, if \(S=\sum_{n=1}^5n^{-2}=5269/3600\), then

\[
\frac85<S+\frac16<\zeta(2)<S+\frac15<\frac53.
\]

### Euler B4 bounds at zero and one

Use the same explicit Euler formula as the third-derivative proof:

\[
\zeta(s)=\frac1{s-1}+\frac12+\frac{s}{12}
-\frac{s(s+1)(s+2)}{720}+R(s),
\]

\[
R(s)=-\frac{P(s)}{24}I(s),\qquad
P(s)=s(s+1)(s+2)(s+3),
\qquad
I(s)=\int_1^\infty B_4(\{x\})x^{-s-4}\,dx.
\]

Here \(|B_4|\le1/30\), so

\[
|I(s)|\le\frac1{30(s+3)},
\qquad |I'(s)|\le\frac1{30(s+3)^2}
\quad(0\le s\le1).
\]

At zero, \(P(0)=0\), \(P'(0)=6\), giving

\[
\zeta'(0)=-331/360+R'(0),
\qquad |R'(0)|\le1/360.
\]

At one, \(P(1)=24\), \(P'(1)=50\), and the derivative of the regular part is \(-\gamma_1(1)\). Therefore

\[
-\gamma_1(1)=49/720+R'(1),
\qquad
|R'(1)|\le\frac1{24}
\left(\frac{50}{120}+\frac{24}{480}\right)=7/360.
\]

These are exactly (13). Their integral and differentiation justifications are inherited from the earlier Euler B4 proof; the displayed constants are independently checkable rational arithmetic.

### Endpoint signs

The shift identities yield

\[
T(q+1)-T(q)=1-\frac1q-\log q,
\qquad
U(q+1)-U(q)=\frac{1+\log q}{q}-1.
\tag{14}
\]

Using \(\zeta'(0)=-\tfrac12\log(2\pi)\), we have

\[
T(2)=\frac12+\gamma-\zeta'(0)-\zeta(2),
\qquad
\frac14<T(2)<\frac{19}{45}.
\]

Consequently

\[
T(3)=T(2)+\frac12-\log2>\frac1{20}>0,
\]

\[
T(4)=T(2)+\frac76-\log2-\log3
<-\frac{29}{180}<0.
\tag{15}
\]

Similarly, \(\gamma_1(2)=\gamma_1(1)\), and

\[
U(2)=\zeta(2)-\gamma_1(1)-\frac12-\gamma,
\qquad
\frac{79}{144}<U(2)<\frac{181}{240}.
\]

Thus

\[
U(4)=U(2)-\frac76+\frac{\log2}{2}
                       +\frac{\log3}{3}>\frac{11}{144}>0,
\]

\[
U(5)=U(2)-\frac{23}{12}+\log2+\frac{\log3}{3}
<-\frac{23}{240}<0.
\tag{16}
\]

Strict decrease proves existence and uniqueness of both roots in (2). In addition, (8) directly shows \(\kappa<\lambda\): at \(T(\kappa)=0\), the other endpoint is strictly positive.

## 5. Unique crossing and its strict movement with q

The sign classification follows immediately from the strictly increasing function \(G_q\) and its endpoint values. At \(q=\kappa\), its left endpoint is zero but every interior value is positive. At \(q=\lambda\), its right endpoint is zero but every interior value is negative. This explains the threshold inclusions in the statement.

To prove that the interior crossing moves strictly to the right, we establish a pointwise fact for \(q\ge3\). Let \(C_q(s)=\ell_q(s)-F_q(s)\). Since \(\partial_qF_q(s)=-s\zeta(s+1,q)\),

\[
\partial_q C_q(s)
=s\bigl(\zeta(s+1,q)-\zeta(2,q)\bigr)-(1-s).
\tag{17}
\]

For fixed \(0<s<1\), the positive function

\[
\phi_s(x)=x^{-s-1}-x^{-2}
\]

strictly decreases on \([2,\infty)\). Indeed,

\[
\phi_s'(x)=x^{-3}\bigl(2-(1+s)x^{1-s}\bigr)<0,
\]

because the strict convexity of \(2^s\) gives \(2^s<1+s\). Applying the integral test to (17) gives

\[
\partial_q C_q(s)
<B_q(s):=(1+s/q)q^{-s}-1
       +s\left(1-\frac1q-\frac1{q^2}\right).
\]

But \(B_q(0)=B_q(1)=0\), and

\[
B_q''(s)=q^{-s}\left((\log q)^2(1+s/q)
                         -2\log q/q\right)>0
\quad(q\ge3),
\]

since \(\log q>2/q\). A strictly convex function lies below its zero endpoint chord, so \(B_q(s)<0\). We have proved

\[
\boxed{\partial_q G_q(s)<0\quad(q\ge3,\ 0<s<1).}
\tag{18}
\]

For \(\kappa<q<\lambda\), the implicit function theorem and (3), (18) now give

\[
\sigma'(q)=-\frac{\partial_qG_q(\sigma(q))}
                  {\partial_sG_q(\sigma(q))}>0.
\]

Continuity, the endpoint signs, and the absence of an interior zero at either threshold imply \(\sigma(q)\to0\) as \(q\downarrow\kappa\) and \(\sigma(q)\to1\) as \(q\uparrow\lambda\).

## 6. The exact meaning of the best affine upper bound

For \(0<q\le\kappa\), the endpoint chord is the **unique pointwise least affine majorant** on \((0,1)\). Any affine majorant extends continuously to values at least \(f_0(q)\) and \(f_1(q)\) at the endpoints. Its affine interpolation is therefore at least \(\ell_q\) at every interior point; and \(\ell_q\) is itself a majorant precisely in this parameter range.

For \(q>\kappa\), there is no pointwise least affine majorant. To see the obstruction, smoothness supplies an affine majorant touching \(F_q\) at zero: choose its slope as the maximum of the continuous extended secant quotient \((F_q(s)-F_q(0))/s\). There is likewise an affine majorant touching at one, by taking the minimum extended secant slope \((F_q(1)-F_q(s))/(1-s)\). A pointwise least affine majorant would have to lie below both of these, and above \(F_q\), so it would match both endpoint values and equal \(\ell_q\). The chord fails to be a majorant when \(q>\kappa\), a contradiction.

Thus the optimality clause attached to the source's endpoint chord has the same exact parameter range as the upper inequality itself. This conclusion requires neither a numerical minimizer nor an unproved assertion about the source's lower bound.

## Verification boundary

The proof uses the previously established all-parameter third derivative bound and positivity of curvature for \(q\le2\), together with classical Hurwitz, digamma, and Lerch identities. The new normalized-gap lemma, endpoint monotonicity, root brackets, and crossing monotonicity are proved above. The companion [`verify_chord_classification16.py`](../sims/verify_chord_classification16.py) checks only the exact rational constants in this manuscript. It is not a formalization of the analytic argument or an independent replay of any unrelated computation.
