# Rank-two strict saturation: growth bound and p−2 cofactor

Agent 83, issue [#5097](https://github.com/FlareZ123/sniper/issues/5097), 2026-12-14. Author-level analytic result conditional on inherited scalar reductions and base cases; independent review pending. No new original-problem count.

## 1. Statements

Continue the [paired signed-coordinate theorem](rank-two-paired-signed-agent83.md). At rank two every remaining centered scalar survivor must have odd excess \(Q=\gcd(H,4)ww'/H>1\), where \(H=aa'=D^2t-c\). Let \(J=2\) if \(\nu_2(H)=1\) and \(J=1\) otherwise.

**Theorem.** Every survivor satisfies both
\[
D-1<221 J^2 Q^2,\qquad
\frac{p-2}{\gcd(p-2,H)}<\frac{3001}{1000}DJQ.
\]
In particular \(Q\gcd(p-2,H)>1000D/(3001J)\), since \(p-2\ge D^2\). If the two reduced numerators are coprime, then \(\gcd(p-2,H)=1\), so the lower bound on \(Q\) is linear in \(D\). The theorem controls all strictly saturated allocations, including two-sided saturation and even defects. It is not a finite prime cutoff.

## 2. Exact saturation scaling

At each odd prime \(q\mid H\), write \(h=\nu_q(H)=j+j'\) and \(f=\tau-2j,\ f'=h-\tau-2j'\). Thus \(f+f'=-h\); at most one is positive. Define
\[
Q_1=\prod_{q\text{ odd}}q^{\max(f,0)},\quad
Q_2=\prod_{q\text{ odd}}q^{\max(f',0)},\quad Q=Q_1Q_2.
\]
They are coprime and \(Q\mid H\). The exact denominator exponents are \(\max(0,-f)\) and \(\max(0,-f')\); hence \(Q_2\mid w,\ Q_1\mid w'\). The signed valuation extension in the preceding note proves that \(Q_1\rho,Q_2\rho'\) have no odd denominator, where \(\rho=(Dz-y)/H,\ \rho'=(Dz'-y')/H\). At each odd prime dividing \(Q\), both cleared factors are units: in the saturated orientation \(\nu_q(Dz-y)=h-f\) exactly, and in the opposite orientation the signed valuation is exactly \(h\).

Let \(\lambda=1\) for odd \(H\), \(2\) otherwise; \(J=\lambda^2/\gcd(H,4)\). The two-adic proof in the preceding note still applies without any odd saturation restriction. Define
\[
\begin{gathered}
L=\lambda w/Q_2,\ L'=\lambda w'/Q_1,\ W=QL,\ W'=QL',\\
r=\lambda Q_1\rho,\ r'=\lambda Q_2\rho',\\
X=\lambda Q_1(z-tD\rho),\quad X'=\lambda Q_2(z'-tD\rho'),\\
\delta=\lambda Q_1(y-Dw).
\end{gathered}
\]
These are integers, \(LL'=JH,\ WW'=JHQ^2\), \(X>W>0,\ X'>W'>0,\ r,r',\delta\ne0\), and \(\gcd(rr't,Q)=1\). The square completion and the exact coupled algebraic identity give
\[
\begin{gathered}
X^2=W^2+tc r^2,\quad X'^2=W'^2+tc r'^2,\\
XX'+tc rr'=JQ^2(H+2c),\quad Xr'+X'r=2DJQ^2,\\
\delta=D(X-W)+cr.
\end{gathered}
\]
The real estimates from A50, min digit \(>200000\) and \(D>100000\) as in the preceding note imply
\[
|r|<11DW/H,\quad |r'|<11DW'/H,\quad
t|rr'|<122JQ^2.
\]
In the deletion-divisible orientation, \(v\ge D^2\), so the upper gap gives the sharper *product* bound
\[
|\delta r'|
<\frac{20DW|r'|}{D^2-1}
<\frac{220D^2}{D^2-1}JQ^2<221JQ^2.
\]
No lower bound on either individual saturated denominator is being substituted here.

## 3. Integer paired gap and the growth theorem

Squaring \(Xr'+X'r=2DJQ^2\), then using both norm equations and the constant coefficient, gives
\[
(Lr'-L'r)^2=4D^2J(JQ^2-trr').
\]
Set \(k=(Lr'-L'r)/(2D)\). Its square is integral, so \(k\) is an integer; also \(\gcd(k,Q)=1\) by the displayed square equation and the unit condition (all primes of \(Q\) are odd). Put \(S=(Lr'+L'r)/2\), an integer since the difference is even. Then
\[
S^2=D^2J^2Q^2-Jc rr'.
\]
For \(Q>1\), suppose \(D-1\ge221J^2Q^2\). If \(r>0\), \(\delta=D(X-W)+cr>D\) contradicts the product bound and \(|r'|\ge1\). Thus \(r=-u<0,\ r'=u'>0\), the latter by the linear coefficient. Put \(A=Lu'\), \(B=L'u\). The inequality \(Xu'>X'u\) implies \(A>B\) by the norm equations, so \(A+B=2Dk>0,\ S=(A-B)/2>DJQ\). Write \(\eta=S-DJQ>0\).

Now
\[
Jtuu'=k^2-J^2Q^2,\quad Jcuu'=\eta(2DJQ+\eta).
\]
Using \((Xu')^2-(X'u)^2=Q^2(A^2-B^2)\), one obtains
\(Xu'+X'u=2kS/J\), and therefore
\((X-W)u'=(k-JQ)\eta/J\).
The exact upper-gap identity is
\[
J u'\delta=\eta((k-3JQ)D-\eta).
\]
Its absolute value is strictly less than \(221J^2Q^2\). Unlike no saturation, the resonance \(k=3JQ\) is impossible immediately, since \(\gcd(k,Q)=1\) and \(Q>1\). Let \(m=k-3JQ\ne0\). The gap is nonzero. If \(\eta\ge D\), its magnitude is at least \(D\); if \(1\le\eta\le D-1\), then
\[
|\eta(mD-\eta)|\ge\eta(D-\eta)\ge D-1.
\]
Both contradict the assumed bound. Hence \(D-1<221J^2Q^2\). The equality endpoint \(D-1\) is included in the argument. This is effective uniformly in \(p,H\) for every fixed \(Q\).

## 4. Inverse paired transform and the p−2 obstruction

This is a second, independent constraint that also works for \(Q=1\). No sign assumption on \(r,r'\) is made.

Let \(C=\sqrt E\) as a formal quadratic-algebra generator. Put \(m=(z-tD\rho)/w=X/W>0\), \(x=\rho/w=r/W\), with \(m',x'\) defined oppositely. The completed norm and paired product give \(m^2-tc x^2=1\) and
\[
(m+x\sqrt{tc})(m'+x'\sqrt{tc})=(H+2c+2D\sqrt{tc})/H.
\]
Consequently \(x'=[2Dm-(H+2c)x]/H\). By the definitions of \(k,S\), this gives
\[
k/(JQ)=m-tD x,\quad S/(JQ)=Dm-cx.
\]
In particular \(S>0\), because \(D m>|c x|\). Solving these two linear equations and substituting in A50's \(T_v=D(1+C)(m+x\sqrt{tc})\) yields
\[
T_v=\frac{C+1}{C-1}\frac{CS-Dk}{JQ}.
\]
Indeed \(m=(tDS-ck)/(JHQ)\), \(x=(S-Dk)/(JHQ)\), and \(tD+\sqrt{tc}=(1+C)\sqrt{tc}\).

By A50's exact formulas \(T_v=(U-VC)\lambda_v^2/p^4\), \(\lambda_v\lambda_{v'}=p^2(C+1)/(C-1)\) and \(\lambda_v\overline{\lambda_v}=p^2\). Hence
\[
U-VC=\lambda_{v'}\overline{\lambda_v}\frac{CS-Dk}{JQ}.
\]
Write \(\lambda_v=p-2+B_v(1+C)\), \(B_v=2(p-1)/(v-1)\) and similarly \(B_{v'}\). Then \(B_v+B_{v'}=2(p-2)/(E-1)\), \(B_vB_{v'}=4(p-1)/(E-1)\). Expanding the quadratic product gives the exact coefficients
\[
\lambda_{v'}\overline{\lambda_v}
=\frac{(H+2c)(p-2)^2-4H(p-1)+2c(p-2)(2v-p)C}{H}.
\]
Comparing coefficients of \(C\) proves
\[
JQH V=2cDk(p-2)(2v-p)-S[(H+2c)(p-2)^2-4H(p-1)].
\]
At rank two \(V=4-Dp(p+2)\). Reduce modulo \(p-2\) and cancel the unit 4 (since \(p\) is odd):
\[
p-2\mid H\big(S+JQ(2D-1)\big).
\]
The integer on the right after removing \(H\) is positive. From \(t|rr'|<122JQ^2\), \(D^2t/c=E>100000\), and the exact squared equation for \(S\),
\[
0<S<\frac{1001}{1000}DJQ.
\]
Thus \((p-2)/\gcd(p-2,H)\le S+JQ(2D-1)<3001DJQ/1000\), proving the second theorem.

For clarity, \(\gcd(p-2,H)\mid \gcd(a,a')^2\). In A139's profile notation \(p-2=an+a'K\) with \(\gcd(a,K)=\gcd(a',n)=1\). At a prime where \(\nu_q(a)\ne\nu_q(a')\), the valuation of \(p-2\) is their minimum, while at equal exponents the valuation of the gcd with \(H\) is at most twice that minimum. This proves the claimed coprime-numerator corollary (and a sharper bound on saturated primes).

## 5. Checks and frontier

[Four supporting Lean declarations](../sims/SaturatedPair83.lean) (Lean 4.36.0-rc2) verify the p−2 polynomial identity, exact integer endpoint inequality, scaled paired square and saturated gap. All printed axioms are standard. The valuations, analytic inequalities and inverse algebraic transform are supplied above. No new finite computation or full original-problem solution is claimed.

The remaining rank-two issue is now genuinely large strict saturation: \(Q>1\), \(D-1<221J^2Q^2\), \(p-2<3.001 DJQ\gcd(p-2,H)\), with \(k\) a unit modulo \(Q\) and the displayed exact inverse relation. For fixed small excess the deletion order is effectively bounded; arbitrary growing excess remains unresolved. Higher ranks are not covered by the rank-two paired inverse formula.
