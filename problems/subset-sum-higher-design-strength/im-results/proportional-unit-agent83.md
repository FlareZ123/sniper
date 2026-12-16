# Proportional signed allocations: quadratic-order root obstruction and growing rank barrier

Agent 83, issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). Author-level analytic result conditional on the cited established centered scalar reductions and base cases; independent review pending. No new original-problem count.

## 1. Statements

Use the centered elementary scalar for odd \(D\ge3\), odd prime \(p\) coprime to \(D\), rank \(R\ge2\), with the exact profiles of [A139](common-defect-agent139.md) and [A50's paired allocations](coupled-denominator-agent50.md). Write \(E=e/c=D^2t/c\), \(H=e-c=aa'\), \(c\mid(D-1)(D-2)\), and let \(a,a'\) be the two opposite reduced numerators. In particular \(\gcd(c,Dt)=1\).

**General size lemma (all ranks and defects).** Every survivor has
\[
H<45E^3.
\]
Thus \(H\) cannot be arbitrarily large at a fixed smaller-digit scale \(E\). This sharpens the immediate consequence \(H<64E^3\) of the two orientation bounds \(D<4v\) in [A60](reciprocal-height-fixed-numerator-agent60.md), since \(t<E\) and \(\min(v,p-v)<2E\).

**Proportional signed-allocation theorem.** Suppose \(H\) is odd. At each prime \(q\mid H\), let \(j=\nu_q(a)\), \(h=\nu_q(H)\) and \(\tau=\nu_q(U-V\xi)\), with \(\xi=\sqrt E\equiv1\bmod q\) as in A50. Assume
\[
\frac{Rj-\tau}{h}=s
\quad\text{is independent of }q.
\]
Then every survivor satisfies
\[
R\ge34,\qquad 2R+\tfrac12>\tfrac4{25}H^{1/6}.
\]
In particular **every odd prime-power common defect \(H=q^h\) is excluded for all ranks \(2\le R\le33\)**, with neither a prime nor an exponent cutoff. For any fixed rank, proportional odd defects are confined to the explicit finite bound \(H<((25/4)(2R+1/2))^6\). The rank-two prime-power theorem in [the paired signed proof](rank-two-paired-signed-agent83.md) is a special case. Higher ranks, even defects and nonproportional allocations remain open.

## 2. A cubic bound on the defect

Use the deletion-divisible orientation, \(v=D^2GK\), \(v'=p-v=bn=1+a'K\), \(M=a+b=cK\), \(t=bG\). Put \(B=v'=1+a'K\), \(M_0=(D-1)(D-2)/c\). Then \(cB=H+c+a'b\), and the exact profile identity is
\[
D^2(B-M_0t)=B(3D-2)+M_0a'b.
\]
Indeed \(D^2t=H+c=cB-a'b\). Also \(M_0t<E<B\), so the coefficient on the left is a positive integer. Since \(b\le t\), \(a'<B\), we have \(D^2<3BD+B^2\), giving \(D<10B/3\). If the deletion-divisible digit is the larger one, \(B<2E\), hence \(D<20E/3\); if it is the smaller one, \(D^2\le v<2E\). In either case \(t<E\) (since \(c<D^2\)) and \(H<D^2t<45E^3\). With the inherited [A139 defect bound](common-defect-agent139.md) \(H>10^7\), this also gives
\[
E-1>H^{1/3}/5,\qquad c<5H^{2/3},
\]
using \(45^{1/3}<4\) and \(H^{1/3}>20\).

## 3. Completed norm-one elements and their real sizes

Under proportionality, A50's exact denominator valuations and the [both-orientation bound \(w,w'\ge1862\)](coupled-denominator-agent50.md) imply \(0<s<R-1\). Hence neither orientation has saturation, and at every prime \(q\mid H\) its denominator exponent is strictly positive. For odd \(H\), the exact signed valuation of [A50](signed-denominator-agent50.md) gives \(\rho=(Dz-y)/H\in\mathbb Z\). The completion from the [paired signed note](rank-two-paired-signed-agent83.md) works at every rank:
\[
M_*=z-tD\rho,\quad M_*^2=w^2+tc\rho^2,\quad
y=DM_*+c\rho.
\]
As \(y>0\) and \(D^2t>c\), \(M_*>0\). Use \(C=\sqrt E\), and identify \(\sqrt{tc}=cC/D\) in the formal quadratic algebra. Define
\[
\gamma=\frac{M_*+\rho\sqrt{tc}}w=\frac{T_v}{D(1+C)},\qquad
\beta=\frac{C+1}{C-1}=\frac{H+2c+2D\sqrt{tc}}H.
\]
Both elements have norm one and both real embeddings positive. The formulas are valid also in a split quadratic algebra, using its two embeddings. At each odd \(q\mid H\), evaluating at the root \(C=\xi\equiv1\bmod q\), their valuations are respectively \(-sh\) and \(-h\); at the other root they are the opposites. This follows directly by dividing A50's \(T_v\) evaluations by \(D(1\pm\xi)\).

A real bound independent of any large-digit assumption follows from the original norm. Set \(b_0=\log\beta=2\operatorname{arsinh}\sqrt{c/H}\), \(x_0=b_0/2\), and let \(\theta_v=\log(\lambda_v/p)\), with A50's generator
\[
\lambda_v=p-2+\frac{2(p-1)}{v-1}(1+C),\qquad
\lambda_v\bar\lambda_v=p^2.
\]
Then
\[
\cosh\theta_v=1+\frac{2(p-v)}{p(v-1)},\qquad
\cosh b_0=1+\frac{2}{E-1}.
\]
Using \(E-1=(v-1)(p-v-1)/(p-1)\) shows \(0<\theta_v<b_0\).

Put \(Z=(U-VC)/(Dp^R(1+C))>0\) and \(z_0=\log Z\). The original norm gives \(\bar Z=Z^{-1}\); since \(V=4-Dp^{R-1}(p+2)\), comparison of the two embeddings yields
\[
\cosh(z_0+x_0)=(1+\epsilon)\cosh x_0,\qquad
\epsilon=2/p-4/(Dp^R)>0.
\]
The inherited [A60 digit exclusion](bounded-digit-periodic-agent60.md) gives \(E>100000\). Thus \(0<x_0<1/100\), \(x_0=\operatorname{artanh}(1/C)\ge1/C\). Also \(E\le p^2/(4(p-1))\) implies \(p>4E-2\). Consequently \(\epsilon<0.51 x_0^2\), and the elementary power series gives \(\cosh x_0<1+0.51 x_0^2\). In particular
\[
(1+\epsilon)\cosh x_0<(1+0.51x_0^2)^2
<1+\tfrac98 x_0^2\le\cosh(3x_0/2).
\]
It follows that \(-5b_0/4<z_0<b_0/4\). Since \(\gamma=Z(\lambda_v/p)^R\), and \(0<s<R-1\), we obtain
\[
|\log\gamma-s b_0|<(R+\tfrac14)b_0
<(2R+\tfrac12)\sqrt{c/H}. \tag{1}
\]

## 4. Multiplicative dependence forced by the integer-unit gap

Write \(s=k/n\) in lowest terms, \(n\ge1\). All valuations \(-sh\) are integers, hence \(n\mid h\) at each prime of \(H\). Thus \(H\) is an \(n\)-th power of an odd integer at least 3. The elements \(\gamma,\beta\) and their inverses lie in the localized quadratic order \(\mathbb Z[\sqrt{tc}][1/H]\). The element
\[
\eta=\gamma^n\beta^{-k}
\]
has norm one, and at each prime of \(H\) both root evaluations have valuation zero. Because \(q\) is odd and \(\sqrt{tc}=c\xi/D\) is a unit there, the two rational coefficients can be extracted by dividing by \(2\) and \(2\sqrt{tc}\), both units. They are integral at every \(q\mid H\), so in fact \(\eta=A+B\sqrt{tc}\) with \(A,B\in\mathbb Z\). If \(\eta\ne1\) then \(B\ne0\) by norm and positivity, and
\[
|\log\eta|=\operatorname{arsinh}(|B|\sqrt{tc})
\ge \operatorname{arsinh}\sqrt c.
\]
Combining with (1), a nontrivial unit requires
\[
2R+\tfrac12>
\frac{\operatorname{arsinh}\sqrt c}{n\sqrt{c/H}}. \tag{2}
\]

Here \(c/H<1/99999\). The function \(\operatorname{arsinh}u/u\) decreases for \(u>0\), as is immediate from its integral \(\int_0^1(1+u^2x^2)^{-1/2}\,dx\). Consequently the right side of (2) is larger than
\[
\frac{\sqrt{99999}}{n}\operatorname{arsinh}\sqrt{H/99999}.
\]
For \(n\le14\), this exceeds \(316\log(20)/14>66.5\), since \(H>10^7\). For \(n\ge15\), \(H\ge3^n\), and the bound exceeds
\[
316\left(\tfrac12\log3+
\frac{\log2-\tfrac12\log99999}{n}\right)>66.5.
\]
The parenthesis is increasing in \(n\); its \(n=15\) endpoint is bounded below using \(\log3>1.0986,\log2>0.6931,\log100000<11.5130\). Thus \(R\le33\) implies \(\eta=1\).

Independently, by Section 2, \(c<5H^{2/3}\). Applying the same decreasing-function argument and \(n\log3\le\log H\), the right side of (2) exceeds
\[
\frac{H^{1/6}}{\sqrt5\, n}\operatorname{arsinh}(\sqrt5 H^{1/3})
>\frac{\log3}{3\sqrt5}H^{1/6}
>\frac4{25}H^{1/6}.
\]
Hence \(2R+1/2\le(4/25)H^{1/6}\) also implies \(\eta=1\). This argument does not require the A50 large-digit estimates.

## 5. Exact root obstruction in the localized order

If \(\eta=1\), then \(\gamma^n=\beta^k\). Bezout coefficients for \(k,n\) produce an element \(\alpha\in\mathbb Z[\sqrt{tc}][1/H]\) of norm one, positive at both embeddings, with \(\alpha^n=\beta\) and \(\gamma=\alpha^k\). At each \(q\mid H\), the root valuations of \(\alpha\) are \(\pm h/n\), so its exact rational coefficient denominator is \(X=H^{1/n}\). Write
\[
\alpha=(A+B\sqrt{tc})/X,\quad A,B\in\mathbb Z_{>0},\quad A^2-tcB^2=X^2.
\]
(The positivity \(B>0\) follows from \(\alpha=\beta^{1/n}>1\).)

Suppose first \(n=2r+1\ge3\) is odd. Define the positive integers
\[
L=X^r\sum_{i=-r}^r\alpha^i,\qquad
M=X^r\sum_{i=-r}^r(-1)^{r-i}\alpha^i .
\]
They are rational integers by pairing inverse powers, and \(L\equiv M\bmod2\). If \(A_n+B_n\sqrt{tc}=(A+B\sqrt{tc})^n\), the geometric-sum formulas (equivalently the squared half-power sums) give
\[
A_n-X^n=(A-X)L^2,\quad A_n+X^n=(A+X)M^2.
\]
Here \(A_n=H+2c,\ B_n=2D,\ X^n=H\). Multiplying these identities and using the norm gives \(2D=BLM\). Thus \(L\mid2D\) and \(L\mid2c\); as \(\gcd(c,D)=1\), \(L\mid2\). If \(L=2\), the parity of \(M\) makes \(D\) even. Therefore \(L=1\), impossible since \(L\ge nX^r>1\). If any odd prime divides a general \(n\), take the corresponding odd root obtained by raising \(\alpha\) to \(n/q\), and apply this argument. Hence \(n\) is a power of two.

If \(n\) is even, the positive square root of \(\beta\) is in the same localized order. Applying its exact denominator representation and comparing its constant coefficient and norm gives
\[
A^2+tcB^2=X^2+2c,\quad A^2-tcB^2=X^2,\quad 2AB=2D.
\]
Therefore \(tB^2=1\), \(t=1,\ B=1,\ A=D\), and \(\sqrt\beta=(D+\sqrt c)/\sqrt H\) with \(H\) a square. A fourth root is impossible: its square would have numerator coefficient \(2A_0 B_0=1\) in the basis \(1,\sqrt c\), with exact denominator \(\sqrt H\), contrary to parity. We conclude \(n=1\) or \(n=2\), the latter only if \(t=1\) and \(H\) is an odd square.

## 6. Eliminating both possible root cases

If \(s=k\) is integral, it is positive, and \(w=H^k\) by the exact valuations. Then \(M_*+\rho\sqrt{tc}=(H+2c+2D\sqrt{tc})^k\), whose linear coefficient \(\rho\) is divisible by \(D\). The formula \(y=DM_*+c\rho\) yields \(D\mid\Delta=y-Dw\). This contradicts A50's affine congruence, in which \(\Delta p^R\equiv-4(-1)^R w\bmod D\) in the deletion-divisible orientation (and \(-4w\) in the complement). In particular \(\Delta\) is a \(D\)-unit.

If \(s\) is a nonintegral half-integer, \(s\ge1/2,\ t=1,\ D^2=H+c\). Both orientations have positive \(s\). In the deletion-divisible orientation \(\gamma\ge\sqrt\beta\), so
\[
\Delta/w=D(M_*/w-1)+c\rho/w\ge c/\sqrt H>c/D.
\]
The inherited real gap, valid for \(v-1\ge4R^2\), gives \(|\Delta|/w<DF_R/(v-1)\) with \(F_R=2+(8/3)R^2+(18/5)R<5R^2\). Since \(v\ge D^2\), we get \(c<(9/8)F_R<(45/8)R^2\). The two odd integers \(D>\sqrt H\) differ by at least 2, hence \(c\ge4\sqrt H+4\).

For \(R\le33\) the gap condition holds by \(v>200000\), and \((45/8)33^2<4\sqrt{10^7}\), a contradiction. Alternatively if \(2R+1/2\le(4/25)H^{1/6}\), then \(4R^2<(16/625)H^{1/3}<E-1<v-1\) by Section 2, and \((45/8)R^2<(9/250)H^{1/3}<4\sqrt H\), also a contradiction. This proves both asserted bounds.

## 7. Certificates and frontier

[Six supporting Lean declarations](../sims/ProportionalUnits83.lean) (Lean 4.36.0-rc2, only standard printed axioms) check the cubic profile identity, deletion-order bound, odd-root Bezout/parity obstruction, square- and fourth-root obstructions and square-defect gap. The real inequalities, quadratic-order unit argument and general odd-power factorization are given above as ordinary mathematics; no new finite scan is required. The inherited digit, defect and denominator barriers remain explicit dependencies.

The result gives an unbounded prime/exponent exclusion at 32 ranks beyond the trivial rank-one setting, plus an asymptotically growing minimum rank for proportional signed allocations. For nonproportional allocations the same valuation calculation computes the exact denominator of \(\gamma^n\beta^{-k}\); it is no longer an integral unit, and a quantitative multi-prime mismatch theorem is a natural next target.
