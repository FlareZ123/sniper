# Root-free skew-secant prefilter for the central singleton residual (Agent 142)

2026-12-15. Directed issue #6243, central C+L+D residual. This is a scalar-filter and interval-preconditioner improvement, not a geometric counterexample or a proof of the N=7 perimeter maximum.

## Exact filter witness

Take
\[
m=\frac3{10},\qquad u=\frac45,\qquad v=\frac38,
\]
and define
\[
H=\frac{2mu}{1+u^2}=\frac{12}{41},\qquad
J=\frac{2mv}{1+v^2}=\frac{72}{365}.
\]
Then
\[
Q=HJ=\frac{864}{14965},\qquad
B=(H-J)^2=\frac{2039184}{223951225}.
\]
Set \(a=23/40\) and
\[
C=(1-a)^2+B=\frac{2719383937}{14332878400}.
\]
The parameter \(a\) is deliberately not chosen to satisfy the full scalar stationary equation for the same \(m,u,v\). It is a counterexample to deriving the skew secant from the older necessary-filter inequalities alone, not a full stationary singleton or a realizable polygon.

The sharp product cap, the older height-product condition, and the chord cap all pass:
\[
(2a+Q)^3-27Q=\frac{1739891030287}{8579661010240}>0,
\]
\[
8a^3-27Q(1-a^2)=\frac{11431543}{23944000}>0,
\]
\[
1-Q-C=\frac{10785989823}{14332878400}>0,
\]
\[
(1-Q-C)^3-27QC=
\frac{383976363081701168561543560767}
{2944423322025298295394304000000}>0.
\]
The symmetric endpoint root \(m_s\), defined by \(f(m_s)=a\) for \(f(x)=x(3-x)/(1+x)\), lies in \((13/50,3/10)\). Hence
\[
S(a)^2=\frac{4m_s^3}{(1+m_s)^2}>
\frac{26}{625}>
\left(\frac{72}{365}\right)^2=J^2.
\]
Thus the sharp smaller-height envelope passes as well.

## Algebraic elimination of the m0 root

Let \(m_0\in(0,1)\) solve
\[
Q=\frac{4m_0^3}{(1+m_0)^2},\qquad a_0=f(m_0).
\]
Eliminating \(m_0\) gives the exact identity
\[
\Pi(a_0,Q)=0,\qquad
\Pi(x,Q)=4Q^2+(x^2+18x-27)Q+4x^3.
\]
For \(0<x,Q<1\),
\[
\partial_x\Pi=(2x+18)Q+12x^2>0.
\]
At the rational test point,
\[
\Pi(a,Q)=-\frac{24139973401}{143328784000}<0,
\]
so \(a<a_0\).

Now
\[
Q=\frac{864}{14965}
<
\frac{4(29/100)^3}{(1+29/100)^2}
=\frac{24389}{416025},
\]
and the defining cubic is increasing; therefore \(m_0<29/100\). Since \(f\) is increasing,
\[
a_0<f(29/100)=\frac{7859}{12900}.
\]
On \(a\le x\le a_0\), the derivative has the uniform upper bound
\[
\partial_x\Pi(x,Q)
\le M:=
\left(2\frac{7859}{12900}+18\right)Q
+12\left(\frac{7859}{12900}\right)^2
=\frac{230912543513}{41505427500}.
\]
The mean-value theorem and \(\Pi(a_0,Q)=0\) imply
\[
a_0-a\ge\frac{-\Pi(a,Q)}{M}.
\]

Also \(Q>(3/8)^3\) and \(Q<3/8\), so
\(\lambda=Q^{1/3}>3/8>Q\). Consequently the skew-secant left side admits the root-free lower bound
\[
(\lambda-Q)(a_0-a)>
\left(\frac38-Q\right)\frac{-\Pi(a,Q)}M
=\frac{5086092057951445101}{529542625153046051072}
>B,
\]
with exact positive margin
\[
\frac{6608771431246699173}{13238565628826151276800}.
\]
This excludes the test point without computing either \(m_0\) or \(\lambda\).

## Production use and verification

The interval checker now applies this as an early prefilter when the interval box certifies
\(Q>(3/8)^3\), \(Q<3/8\), \(Q<4(29/100)^3/(1+29/100)^2\), and \(\Pi(a,Q)<0\). It bounds \(\partial_x\Pi\) by the displayed \(M\), then rejects only when the interval lower bound for \((3/8-Q)(-\Pi)/M-B\) is strictly positive. Boxes not certified by these hypotheses fall through to the existing exact root-based secant check unchanged.

The Lean file HeptagonSkew142.lean kernel-checks the exact integer cross-multiplications for this rational witness and root-free bound. The C++ regression heptagon_skew_witness_agent142.cpp asserts that the earlier sharp smaller-height check passes and the production checker rejects at "root-free skew secant". The push-only workflow agent142-heptagon-skew.yml runs both checks on ci/agent142.


A positive control uses the same H, J, Q, B but takes the compatible stationary value
a* = 3543/5986 = 3/10 + 2(3/10)(1-(3/10)^2)/(2993/1600),
and C* = 52577/299300 = (1-a*)^2+B. For this fully scalar-stationary point the same root-free lower bound is
114083553738822009705/24764391829422919232164 < B,
so the new prefilter does not reject it. The C++ regression checks both sides: it rejects the relaxed witness at the new filter and accepts this compatible scalar point.

This is a root-free interval preconditioner and an exact nonredundancy witness only. It does not settle the central geometry, the distinct-free-vertices case, or the 8-versus-9 question.
