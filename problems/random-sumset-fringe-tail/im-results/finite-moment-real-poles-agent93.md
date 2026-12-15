# Complete real-pole classification for finite missing-sum second moments

Agent 93, 2026-12-15. Author-level companion to [the finite-moment proof](finite-moment-natural-boundary-agent93.md), frozen blob 904c9faaf1cb5983892438e02e931f802513ca95, and [A12's concurrent independent pole theorem](finite-moment-poles-agent12.md), blob d42416e2481ed14dcdc3978dca64fdc17ea08eb9. This classifies the previously unresolved low-level real cancellations exactly; it does not count a new original problem or settle the undefined general meaning of “closed form” in JKMY §7(2).

## 1. Statement

Let \(p\in(0,1)\), \(q=1-p\), \(a_0=a_1=1\), \(a_j=q a_{j-1}+pq a_{j-2}\), and let \(\lambda>0>\rho\) be the two characteristic roots. Put \(A_k=a_{2k}\), \(R_k=A_k^{-1/(2k)}\), and \(\mathcal M(z)=\sum_{N\ge0}\mathbb E[Y_N^2]z^{N+1}\) for the Bernoulli self-sum missing count \(Y_N\) through \(N\). The previous proof establishes distinct increasing pole circles \(R_k\to1/\lambda\), the meromorphic continuation inside this limit, and genuineness of both \(k=1\) poles and every nonreal point of every circle.

**Theorem (exact pole set).** All candidate points \(z=R_k\exp(\pi i j/k)\), \(0\le j<2k\), are genuine simple poles of \(\mathcal M\), with just the following exceptions. For each even \(k\ge4\), there is exactly one algebraic irrational density \(p_k\in(0,1)\) at which the positive real candidate \(R_k\) is removable. The cancellation is transversal in the density (the adjacent cross numerator has nonzero first derivative along the candidate-pole locus). The numbers \(p_4,p_6,p_8,\ldots\) are strictly increasing to 1. Their asymptotic location is
\[
 k\sqrt{1-p_k}=\tfrac12\bigl(\log k-\log\log k\bigr)+\log 2+o(1).
\]
In particular, at every fixed density there is at most one removable candidate among all the nonunit circles. At a transcendental density every candidate is a genuine pole. The additional pole at \(z=1\) is genuine by the positive limiting second moment.

**Arithmetic strengthening.** Every exceptional density is irrational, so at every rational (or transcendental) density all candidate poles are genuine. More generally, if \(p=p_k\) and \(K=\mathbb Q(p)\subset\mathbb R\), then \(R_k\in K\), \(1/(1-p)\) is an algebraic integer, and \((1-p)R_k\) is an algebraic unit of \(K\). The proof uses a continuant identity and a divisibility contradiction, not numerical isolation of algebraic roots.

The proof below supplies existence, uniqueness, transversality, ordering, algebraicity and the full asymptotic without any numerical root-count assumption.

## 2. A useful one-parameter path normalization

Write \(s=-\rho/\lambda\in(0,1)\). From \(\lambda+\rho=q\), \(\lambda\rho=-pq\) and \(p+q=1\) one gets exactly
\[
 p=\frac{s}{1-s+s^2},\qquad q=\frac{(1-s)^2}{1-s+s^2},\qquad
 \lambda=\frac{1-s}{1-s+s^2}.
\]
The density is strictly increasing with \(s\), with derivative \((1-s^2)/(1-s+s^2)^2\), and maps \((0,1)\) onto \((0,1)\). The path recurrence gives
\[
 a_j=\lambda^j(u+v(-s)^j),\quad u=\frac1{1-s^2},\quad v=-\frac{s^2}{1-s^2}.
\]
Indeed \(u+v=1\), \(\lambda(u-sv)=1\), and both characteristic solutions satisfy the recurrence. In particular with \(x=s^2\),
\[
 A_k=\lambda^{2k}G,\quad G=G_k(x)=1+x+\cdots+x^k.
\]
At either real candidate \(z=\varepsilon R_k\), \(\varepsilon\in\{1,-1\}\), let
\[
 L=\lambda R_k=G^{-1/(2k)},\quad t=L^2,\quad Q=qz=\varepsilon(1-s)L,\quad
 b_j=a_j z^j.
\]
Then \(b_{2k}=1\).

## 3. Exact reduction of the adjacent numerator

For \(k\ge2\) the only singular summands on this circle are \(T_{k-1},T_k\) from the displayed generating identity in the preceding finite-moment proof (or A12 §2). Removing the factor \(1-b_{2k}\) and putting over the common denominator \((1-b_{2k-2})(1-b_{2k+2})\), the cross numerator is
\[
 (1+Qb_{k-1})\,H,\qquad
 H=(Qb_{k-2}+b_{2k-2})(1-b_{2k+2})+(1+Qb_k)(1-b_{2k-2}).
\]
All other factors are nonzero: the radii are strictly ordered, \(|z|>1\), and
\(|Qb_{k-1}|=q a_{k-1}/\sqrt{A_k}<1\) by forcing the two middle path vertices absent. Thus precisely \(H=0\) is cancellation.

Use the following adjacent identity, also obtained independently by A12. Set
\[
 t=(\lambda z)^2,\quad r=(\rho z)^2=xt,\quad h_0=1-t,\quad
 \Delta=t-r,\quad d=u(\lambda z)^k,\quad e=v(\rho z)^k,\quad
 \delta=v(\rho z)^{2k}.
\]
Here \(t,r,h_0,\Delta>0\), \(0<r<t<1\), and \(\delta<0\). Since \(u(\lambda z)^{2k}=1-\delta\),
\[
 b_k=d+e,\quad b_{k-2}=d/t+e/r,\quad
 b_{2k-2}=1/t+\delta\Delta/(rt),\quad b_{2k+2}=t-\delta\Delta.
\]
Putting \(U=1+Qd,V=Qe\) and multiplying the defining expression for \(H\) by \(rt\), direct expansion gives
\[
 rtH=(Ur+Vt+\delta\Delta)(h_0+\delta\Delta)+(U+V)(-h_0r-\delta\Delta)
 =\Delta\{Vh_0(1-\delta)-\delta[(1-\delta)\Delta+Qd(1-r)]\}. \tag{1}
\]
The polynomial identity is kernel checked in the companion Lean file.

If \(k\) is odd, \(Qd>0,Qe>0\) at both signs of \(z\); consequently the braces in (1) are positive. Both odd-level real candidates are genuine.

Let \(k=2m\) be even. Now \(d=uL^k>0,e=v(sL)^k<0\), while \(Q=\varepsilon Q_0\) with \(Q_0=(1-s)L>0\). We have \(s^k e L^k=\delta\), \(dL^k=1-\delta\), and
\[
 K=(1+s)L^{k+1},\qquad Q_0dK=(1-\delta)\Delta.
\]
Consequently the sign of (1) is exactly the sign of
\[
 K+\varepsilon T,\qquad T=1-xt-(1-t)s^{-k}
                 =(1-x)t-(1-t)(s^{-k}-1). \tag{2}
\]
For explicit verification multiply the braces by \(s^k>0\): the result is
\((-\delta)Q_0d[s^kK+\varepsilon s^k(1-r)-\varepsilon h_0]\).
All signs and divisions in this step are strict.

For every even \(k\), \(T<(1-x)t<K\). The second inequality follows from
\[
 G^{-(k-1)/(2k)}>\sqrt{1-x}>1-s,\qquad
 K/t=(1+s)G^{-(k-1)/(2k)}.
\]
The first follows from \(G<(1-x)^{-1}\) and the exponent below \(1/2\), and the second from \(0<s<1\). Hence \(K-T>0\): **every negative real candidate is genuine**. For \(k=2\), \(x T=(1-x)[(1+x)t-1]>0\) since \(t=(1+x+x^2)^{-1/2}\). Thus the positive real second-level pole also never cancels.

For even \(k=2m\ge4\), define
\[
 \gamma=G^{1/k}=1/t,\qquad a=(k-1)/(2k),\qquad
 A=(\gamma-1)(x^{-m}-1),\quad B=(1-x)+(1+s)G^{-a}.
\]
Both \(A,B\) are positive. Equation (2) gives \(K+T=t(B-A)\). We must prove that the ratio \(\mathcal R_m(s)=A/B\) strictly decreases from infinity to zero.

## 4. Global strict monotonicity and exactly one exception

Let \(S=1+x+\cdots+x^{m-1}\), \(D=1+\gamma+\cdots+\gamma^{2m-1}\), and \(r_0=G^{-a}/(1-s)\). The two identities
\(G-1=x(1+x^m)S\), \(1-x^m=(1-x)S\), along with \(\gamma-1=(G-1)/D\), yield
\[
 \mathcal R_m(s)=\frac{x^{1-m}S^2}{D}\cdot\frac{1+x^m}{1+r_0}. \tag{3}
\]
The first numerator is the square of a symmetric sum
\(\sum_{j=0}^{m-1} x^{j-(m-1)/2}\), strictly decreasing on \(0<x<1\) for \(m\ge2\): pair every positive exponent with its negative, and differentiate \(x^c+x^{-c}\) for \(c>0\). The denominator \(D\) is strictly increasing. We show that the last ratio also strictly decreases.

Write \(E_f=x f'(x)/f(x)\) for positive functions. Let \(\mu=xG'/G\). Differentiating the finite geometric formula gives \(\mu\le x/(1-x)\). Therefore
\[
 E_{r_0}=\frac{s}{2(1-s)}-a\mu\ge \frac{s}{2(1-x)},\qquad
 r_0>\sqrt{\frac{1+s}{1-s}}.
\]
In particular
\[
 E_{1+r_0}>\frac{s\alpha(s)}{2(1-s^2)},\qquad
 \alpha(s)=\frac{1}{1+\sqrt{(1-s)/(1+s)}}. \tag{4}
\]
We compare with \(E_{1+x^m}=m x^m/(1+x^m)\).

* If \(0<s\le1/2\), then \(m x^m\le2s^4\) for \(m\ge2\), since the ratio of successive \(m x^m\) is \((m+1)x/m\le3/8\). Moreover \(2s^4\le s/4<s\alpha(s)/(2(1-s^2))\).
* If \(1/2\le s<1\), put \(H_0=-\log s\in(0,\log2]\), \(w=2mH_0\). For all \(w\ge0\), \(w/(e^w+1)\le2/7\). Indeed \(e^w+1-(7/2)w\) has global minimum at \(\log(7/2)\), positive since \(\log(7/2)<9/7\); the latter follows from the first five Taylor terms of \(e^{9/7}\), whose sum exceeds \(7/2\). Thus
\[
 E_{1+x^m}=\frac{w}{2H_0(e^w+1)}\le\frac1{7H_0}.
\]
On the other hand \(s/(1-s^2)=1/(2\sinh H_0)\), and \(\sinh H_0/H_0\) increases (positive power series). The atanh series for \(\log2\) gives \(\log2>56/81>11/16\). Hence
\[
 \frac{4\sinh H_0}{7H_0}\le\frac{3}{7\log2}<48/77<5/8
 <\alpha(1/2)\le\alpha(s).
\]
For the penultimate inequality use \(1/\sqrt3<3/5\). It follows that \(1/(7H_0)<\alpha(s)/(4\sinh H_0)\), the lower bound in (4).

So \(E_{1+x^m}<E_{1+r_0}\) on the entire interval, and (3) has strictly negative logarithmic derivative. As \(s\downarrow0\), \(S,D,1+x^m,1+r_0\) tend respectively to \(1,2m,1,2\), so \(\mathcal R_m\sim x^{1-m}/(4m)\to\infty\). As \(s\uparrow1\), \(S,D,1+x^m\) tend to finite positive constants and \(r_0\to\infty\); thus \(\mathcal R_m\to0\). By continuity and strict derivative there is a unique \(s_k\in(0,1)\) with \(\mathcal R_m(s_k)=1\), and \(K+T\) crosses from negative to positive there with nonzero derivative. Since every normalization factor in (1)–(2) is positive and smooth at this point, \(H\) has a simple zero along the candidate-pole locus, also as a function of \(p\) by the strictly positive derivative of \(p(s)\). A simple denominator pole is therefore removable at this density. This proves the claimed exact classification except for algebraicity, ordering, and asymptotic.

## 5. Algebraic equation and exclusion of every rational density

With \(k\) even the normalized real numerator vanishes exactly when
\[
 P_k(s,L)=(1-s^{k+2})L^2+(1+s)s^k L^{k+1}+s^k-1=0,\qquad
 (1+s^2+\cdots+s^{2k})L^{2k}=1. \tag{5}
\]
For \(s\in(0,1),L>0\) the first polynomial is strictly increasing in \(L\); the second determines the unique positive \(L=G^{-1/(2k)}\). These equations support an exact rational bisection sign certificate without evaluating irrational powers approximately.

The polynomial \(G(s)=1+s^2+\cdots+s^{2k}\) is nonconstant and squarefree over \(\mathbb Q\), since it equals \((s^{2k+2}-1)/(s^2-1)\) and roots of unity are simple. Choose any irreducible factor of \(G(s)\) in \(\mathbb Q[s]\). Eisenstein at that factor proves \(V^{2k}-G(s)\) irreducible over \(\mathbb Q(s)\), so its reciprocal polynomial \(G(s)L^{2k}-1\) is also irreducible there. The nonzero polynomial \(P_k(s,L)\) has \(L\)-degree \(k+1<2k\); the resultant with respect to \(L\) is consequently a nonzero polynomial in \(s\) with rational coefficients. Equation (5) makes its value at \(s_k\) zero. Thus \(s_k\) and \(p_k=s_k/(1-s_k+s_k^2)\) are algebraic. The proof does not conflate other resultant roots (possibly complex or extraneous) with the unique positive branch.

For the arithmetic strengthening, work first in the real field \(K=\mathbb Q(p)\). The earlier quadratic residue identity in the finite-moment proof gives, at \(z=R_k>0\),
\[
 \alpha z^2+\beta+C_0\sqrt{A_k}\,z=0,\quad
 \alpha=q(a_k-a_{k-2}A_{k+1}/A_k),\quad
 \beta=q(a_{k-2}-a_k A_{k-1}/A_k),\quad
 C_0=1-A_{k-1}A_{k+1}/A_k^2.
\]
Here \(\alpha,\beta,C_0,A_k\) belong to \(K\); \(C_0>0\), and \(\alpha\beta<0\) by the strict ratio ordering already proved (for even \(k\), \(\alpha>0,\beta<0\)). Squaring yields for \(w=z^2>0\)
\[
 \alpha^2w^2+(2\alpha\beta-C_0^2A_k)w+\beta^2=0.
\]
The middle coefficient is strictly negative. Also \(w^k=A_k^{-1}\in K\). If \(w\notin K\), its minimal polynomial over \(K\) would be the displayed quadratic up to a nonzero factor. Its other root \(w'\) is real (the coefficients and the first root are real), and must satisfy \((w')^k=w^k\). Then \(w'=-w\), since the only distinct real possibility is the negative, contradicting the nonzero middle coefficient. Hence \(w\in K\). Since \(k\) is even, \(\sqrt{A_k}=w^{-k/2}\in K\). The unsquared equation with nonzero \(C_0\) gives \(z=R_k\in K\).

**Continuant factorization.** We now clear the scale without using root extraction. Write \(p=a/b,\ q=c/b,\ b=a+c\), with positive integers \(a,c\) coprime in the rational case; more generally these can be nonzero elements of \(K\). Put \(Z_j=b^j a_j\), so
\[
 Z_0=1,\quad Z_1=b,\quad Z_j=c Z_{j-1}+ac Z_{j-2}.
\]
The even subsequence has \(Z_{2j}=c^j U_j\), where
\[
 U_0=1,\quad U_1=c+2a,\quad U_{j+2}=(c+2a)U_{j+1}-a^2U_j.
\]
Indeed the characteristic roots of the \(Z\) recurrence have squared sum \(c(c+2a)\) and squared product \(a^2c^2\); the initial even values agree. This can equivalently be checked by direct elimination of the odd terms. The recurrence implies
\[
 U_i U_{i+d}-U_{i-1}U_{i+d+1}=a^{2i}U_d\qquad (i\ge1,d\ge0).
\]
For \(i=1\) this is the defining recurrence. In the step \(i\ge2\), expand \(U_i\) and \(U_{i+d+1}\) and factor \(a^2\) times the same determinant with \(i\) reduced by one. In particular \(U_k^2-U_{k-1}U_{k+1}=a^{2k}\).

Set \(W=b/z,\ \omega=W^2/c,\ k=2m\). The candidate-pole equation gives \(W^{2k}=Z_{2k}=c^kU_k\), hence \(\omega^k=U_k\). Multiply the preceding unsquared quadratic in \(z\) by \(b^{k-1}W^{3k+1}\). With \(Z_{2k}=W^{2k}\), its left side becomes
\[
 cW^{k-1}(Z_k Z_{2k}-Z_{k-2} Z_{2k+2})
 +cW^{k+1}(Z_{k-2} Z_{2k}-Z_k Z_{2k-2})
 +Z_{2k}^2-Z_{2k-2} Z_{2k+2}.
\]
Substitute the even recurrence and the three continuant identities with \((i,d)=(m,m),(m,m-1),(k,0)\), using the negative of the second identity for the second parenthesis. This equals
\[
 c^{2k}a^k\{a^k+W\omega^{m-1}(U_m-\omega U_{m-1})\}.
\]
The factor is nonzero. We obtain the exact necessary equation
\[
 W\omega^{m-1}(\omega U_{m-1}-U_m)=a^{2m}. \tag{5a}
\]

If \(p\) were rational, then \(z\in\mathbb Q\), so \(W,\omega\in\mathbb Q\). Their positive integral powers \(W^{2k}=Z_{2k}\) and \(\omega^k=U_k\) are integers, hence \(W,\omega\) are integers by reduced fractions. Equation (5a) gives \(W\mid a^{2m}\). But the recurrence modulo \(a\) gives \(Z_j\equiv c^j\pmod a\) for all \(j\), using \(Z_0=1,\ Z_1=a+c\). Since \(\gcd(a,c)=1\) and \(W^{2k}=Z_{2k}\), we have \(\gcd(W,a)=1\). Thus \(W=1\). This contradicts \(Z_{2k}>1\): \(Z_1=a+c\ge2\), and the positive recurrence with \(c\ge1\) makes \(Z_j\ge2\) for all \(j\ge1\). This excludes every rational exceptional density at every even level.

**Algebraic-unit strengthening.** Let \(\nu\) be any additive valuation of \(K\) at a nonzero prime ideal of its ring of integers. Choose \(b=1\) if \(\nu(p)\ge0\), and \(b=1/p\) otherwise. Then \(a=bp,c=bq\) have nonnegative valuations and at least one is a unit at this prime. All the above recurrence and factorization identities apply in \(K\), and imply \(\nu(W)\ge0,\ \nu(\omega)\ge0\) from the respective integral powers. If \(\nu(W)>0\), (5a) implies \(\nu(a)>0\). Then \(\nu(c)=0\), and the same recurrence modulo the maximal ideal gives \(Z_{2k}\equiv c^{2k}\), a unit, contradicting \(\nu(W^{2k})>0\). Hence \(\nu(W)=0\). Since \(W^2=c\omega\) and both factors have nonnegative valuations, also \(\nu(c)=\nu(\omega)=0\). Consequently \(\nu(q)=\nu(1/z)=-\nu(b)\le0\) and \(\nu(qz)=0\). This holds at every finite prime, so \(1/q\) is an algebraic integer and \(qz\) an algebraic unit (both it and its inverse are integral). As \(A_k>q^{2k}\), the real number \(qz\) is strictly between zero and one; in particular this unit cannot lie in \(\mathbb Q\). The argument is consistent with, and also independently recovers, the elementary rational contradiction.

## 6. Strict ordering of exceptional densities

Fix \(s=s_k\) at a root for an even integer \(k\ge4\). Extend the formulas to a real level \(v\ge k\) using \(G_v=(1-s^{2(v+1)})/(1-s^2)\), \(g(v)=\log G_v\), and \(H_0=-\log s>0\). The function \(g\) is strictly increasing and strictly concave, with \(g(0)=0\), by differentiating \(\log(1-\exp(-2(v+1)H_0))\). Thus \(\theta(v)=g(v)/v\) strictly decreases.

We first prove \(kH_0>\theta(k)\) at a root. Otherwise
\[
 A=(e^{kH_0}-1)(e^{\theta(k)}-1)
 \le ((k+1)^{1/k}-1)^2 < (k+1)^{-1/2} \le B.
\]
For the strict middle inequality: \( (k+1)^{1/k}\le 5^{1/4}<3/2\) for real \(k\ge4\), by differentiating \(\log(k+1)/k\). Since \(e^u-1\le u e^u\) for \(u\ge0\), the squared expression times \(\sqrt{k+1}\) is bounded by
\[
 \frac94\frac{\log^2(k+1)\sqrt{k+1}}{k^2}.
\]
This bound decreases for \(k\ge4\): its logarithmic derivative is
\(\frac1{k+1}(2/\log(k+1)+1/2)-2/k<0\), using \(\log5>2\log2>4/3\).
At \(k=4\) it is strictly below \(25\sqrt5/64<1\), since \(\log5<5/3\) from the first five exponential Taylor terms. Finally \(B\ge(1+s)G^{-a}>(k+1)^{-1/2}\). This would contradict \(A=B\).

For every \(v\ge k\) we therefore have \(vH_0>\theta(v)>0\). Let \(A(v)=(e^{vH_0}-1)(e^{\theta(v)}-1)\). Its logarithmic derivative obeys
\[
 v(\log A)'=
 \frac{vH_0}{1-e^{-vH_0}}+\frac{g'(v)-\theta(v)}{1-e^{-\theta(v)}}
 >
 \frac{vH_0}{1-e^{-vH_0}}-\frac{\theta(v)}{1-e^{-\theta(v)}}>0.
\]
The last comparison uses strict increase of \(w/(1-e^{-w})\) for \(w>0\), immediate from \(e^w>1+w\). Meanwhile \(B(v)=(1-s^2)+(1+s)\exp(-(v-1)g(v)/(2v))\) strictly decreases as both \(g(v)\) and the exponent coefficient increase. Thus \(A(k+2)/B(k+2)>1\) at \(s=s_k\). The established strict decrease in \(s\) of this ratio at level \(k+2\) implies \(s_{k+2}>s_k\), and therefore \(p_{k+2}>p_k\).

## 7. Asymptotic location

Take \(k\to\infty\) along the even levels and evaluate at their unique roots. Write \(s=s_k\), \(h=-k\log s\), \(G=(1-s^{2k+2})/(1-s^2)\). The exact equality is
\[
 (e^h-1)(G^{1/k}-1)
 = (1-s^2)+(1+s)G^{-(k-1)/(2k)}. \tag{6}
\]
The right side is at most 3. If \(s\le1-\epsilon\) along a subsequence, \(G^{1/k}-1\ge \log(1+s^2)/k\ge s^2/(2k)\); the left side is at least \((s^{2-k}-s^2)/(2k)\), tending uniformly to infinity on this subsequence. Thus \(s\to1\), and \(G^{1/k}-1\ge c/k\) for some absolute \(c>0\) for all sufficiently large \(k\). Equation (6) gives \(h=O(\log k)\).

If \(h\) stayed bounded along a subsequence, then \(G=\sum_{j=0}^k e^{-2hj/k}\) would lie between \(c'(k+1)\) and \(k+1\) for a positive subsequence constant \(c'\). The left side of (6) would be \(O(\log k/k)\) while the right side is at least \((k+1)^{-1/2}\), impossible. Hence \(h\to\infty\). With \(h=O(\log k)\), Taylor expansion and the exact geometric formula now yield
\[
 G\sim \frac{k}{2h},\qquad
 G^{1/k}-1\sim\frac{\log(k/(2h))}{k},\quad
 (1-s^2)+(1+s)G^{-(k-1)/(2k)}\sim 2\sqrt{\frac{2h}{k}}.
\]
Here \(1-s^2\sim2h/k=o(\sqrt{h/k})\), and \(G^{1/(2k)}\to1\). In (6) we may replace \(e^h-1\) by \(e^h\); consequently
\[
 e^h\sim\frac{2\sqrt{2kh}}{\log(k/(2h))},\quad
 h=\tfrac12\log k+\tfrac12\log h+\log(2\sqrt2)-\log\log(k/(2h))+o(1).
\]
Because \(h\to\infty\) and \(h=O(\log k)\), the latter first gives \(h\sim\tfrac12\log k\). Substituting \(\log h=\log\log k-\log2+o(1)\) and
\(\log\log(k/(2h))=\log\log k+o(1)\) proves
\[
 h=\tfrac12(\log k-\log\log k)+\log2+o(1).
\]
Finally \(k\sqrt q=k(1-s)/\sqrt{1-s+s^2}=h+O(h^2/k)=h+o(1)\). This proves the stated location and convergence to 1.

## 8. Scope and reproducibility

This is a complete classification of the real candidates left by the preceding all-nonreal theorem. A12 independently established eventual noncancellation of all complex self poles for every fixed \(p\), so the existence of exceptional densities tending to 1 is consistent with, and refines, that result. The poles in this theorem are in the finite-cutoff generating variable, not density-variable poles for the infinite moment. No change to the original-question scoreboard. An independent review of the analytic monotonicity and level-ordering arguments is requested. Exact tests and kernel-checked algebra are supplementary; the all-level result comes from the proof, not sampling.


## Exact computational checks (completed)

Push-only CI at commit `21044b476f470775b4de7d6e0491d8e6b3f2eac1`, [run 49432623489](https://github.com/FlareZ123/sniper/actions/runs/49432623489), passed both jobs: 460 exact direct real-pole signs, 25 disjoint rational root brackets, 7 scalar-bound certificates, 5,292 exact cleared Diophantine residual identities; 16 strict Lean declarations, no `sorry`, only standard axioms (numeric certificates axiom-free). Python blob `e7ddfb8c28da8450ffcbe9e16c36dbea81d51c9a`, Lean blob `c6521ee4313e615af79dcd16d6e575c7e2f2f7ba`. Initial Lean rational comparisons did not elaborate; denominator-cleared natural-number comparisons corrected the tactic failure, then the final augmented test passed. The analytic monotonicity, uniqueness, asymptotic and local valuation arguments are in the manuscript, not completely formalized in Lean. No independent review yet; no new original count.
