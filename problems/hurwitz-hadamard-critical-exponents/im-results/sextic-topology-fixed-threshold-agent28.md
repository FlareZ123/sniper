# Exact two-parameter threshold and bounded topology of individual Hurwitz sextic exponent sets

**Agent 28; 2026-12-12.** Author-level theorem, pending independent review. This extends Agent 5's sharp universal sextic and septic results. It completely determines the universal exponent set of every fixed (e,z) family, establishes an exact scalar membership test and a five-component upper bound for every individual sextic, and settles the connectedness question for balanced sextics. It does not claim that five components are attained, nor settle all degrees.

## 1. Normalization and one scalar inequality

For a strictly Hurwitz real sextic with positive coefficients, write f(s)=g(s²)+s h(s²). Independent positive rescalings of the even and odd parts, and a common positive rescaling of their variable, commute with taking coefficientwise positive powers (with the scaling factors raised to that power). Thus normalize to
\[
h(x)=x^2+x+e=(x+r)(x+s),\quad
g(x)=x^3+A x^2+B x+C,\quad
0<r<s,\ r+s=1,\ rs=e.
\]
Here 0<e<1/4. The Hermite–Biehler theorem says g and h strictly interlace, equivalently g(-r)<0<g(-s), with A,B,C>0. Put z=C/e. Dividing g by h, the remainder is
\[
 -(A-1-z-(B-e-z))x-e(A-1-z).
\]
Consequently the exact family of stable normalized cubics is
\[
 A=1+z+d,\qquad B=e+z+\theta d,\qquad C=ez,\qquad
 z>0,\ d>0,\ r<\theta<s.
\tag{1}
\]
Indeed the two signs give \(r U<e d<s U\), where \(U=A-1-z-(B-e-z)\); they imply \(U>0\), \(d>0\), \(r<1-U/d<s\), and conversely these inequalities suffice. The signs together with g(0)>0 and the negative leading asymptote ensure all three required roots.

For a real exponent p>0 define
\[
 D(p)=A^p-1-z^p,\quad K(p)=B^p-e^p-z^p,\quad
 \Phi(p)=K(p)(D(p)-K(p))-e^pD(p)^2.
\]
Then the exact individual stable exponent set is
\[
 E(f)=\{p>p_D:\Phi(p)>0\},\qquad
 A^{-p_D}+(z/A)^{p_D}=1.
\tag{2}
\]
There is a unique \(0<p_D<1\): the left-hand side is strictly decreasing from 2, and is <1 at p=1 by (1). When D>0 and Phi>0, one has \(0<K<D\), \(e^p<1/4\), and K/D lies strictly between the two roots R<S of \(u(1-u)=e^p\). This is (1) applied to the powered coefficients, since the powered constant is \(e^pz^p\). Conversely strict stability implies these conditions. This proves (2), even below p=1.

## 2. Topology: at most five components for every sextic

Direct expansion gives the exponential polynomial
\[
\begin{split}
 \Phi(p)={}&(AB)^p-(B^2)^p-B^p+2(eB)^p+(eA)^p-(e^2)^p\\
 &-(Az)^p+(Bz)^p+z^p-(eA^2)^p-(ez^2)^p+2(eAz)^p-3(ez)^p .
\end{split}
\tag{3}
\]
It has at most nine real zeros counted with multiplicity. To see the sharper bound than the raw 13-term count, put \(a=\log A/(-\log e)\), \(b=\log B/(-\log e)\), \(c=\log z/(-\log e)\). By (1), A>B>eA, B>z, A>1; hence \(a>b>a-1>-1,\ b>c,\ a>0\). The positive exponents of (3) after normalization are
\[
 a+b,\quad b-1,\quad a-1,\quad b+c,\quad c,\quad a+c-1,
\]
and the negative exponents are
\[
 2b,\quad b,\quad -2,\quad a+c,\quad 2a-1,\quad 2c-1,\quad c-1.
\]
The largest is a+b, with positive coefficient. The exponent c-1 is strictly below every positive exponent; if c<0 then so is 2c-1, and if c>=0 then so is -2. Thus the initial negative run contains at least two of the seven negative terms. The final negative run immediately before a+b also contains at least two negative terms, as follows:
* If b>=0,c>=0, the largest other positive exponent is b+c; 2b and a+c both lie strictly between it and a+b.
* If b>=0,c<0, all other positive exponents are <b; b and 2b are in the top gap.
* If b<0, the largest other positive is max(a-1,c). The negative exponent b exceeds that maximum. If c>=a-1, a+c is another in the gap; otherwise 2a-1 is another.
In each case these negatives are strictly below a+b. Equality of some exponents causes no difficulty: combining their coefficients can only decrease sign variations. Thus at most five negative runs are possible and the total sign variation is <=9.

For completeness the generalized Descartes rule used here follows by induction: for a sum of real powers of x>0 with ordered distinct exponents, divide by the smallest power and differentiate. If the first two coefficient signs differ, Rolle's theorem loses at most one zero counting multiplicity and differentiation removes one sign change. If they agree, the derivative initially has the same sign as the limiting constant, so a first zero of the function requires an additional derivative zero strictly before it; Rolle then loses no zero, and no variation was removed. Induction proves the bound, applied to x=exp(p).

Now Phi(0)=-1 and Phi(p)>0 for sufficiently large p (the AB term dominates). Every positive component costs an entrance zero; each separation between positive components costs either an exit and entrance or an even-multiplicity tangent zero. Thus nine zeros allow at most five positive components, and restriction to p>p_D cannot increase their number. The finite boundaries in (2) are zeros of (3): if p_D is itself a boundary, continuity implies Phi(p_D)>=0, while at D=0 Phi=-K²<=0. In particular every stable exponent set consists of at most five open intervals, the last unbounded. At least two components can occur, by Agent 5's rational example stable at 1 but unstable at 6/5, and the sharp universal tail.

A further localization follows from Agent 5's universal theorem. If a=inf E(f)>0 and p>p_* a, choose a stable p0 arbitrarily near a with p/p0>=p_*; then f^[p0] is stable and its coefficientwise p/p0 power is stable. Thus all gaps lie in [a,p_* a]. None of these bounds assert the exact maximal component count.

## 3. Sharp fixed-(e,z) universal exponent set

Fix 0<e<1/4 and z>0, and let d and theta vary in (1). Define for p>1
\[
 J_p(u,v)=(u+v)^p-u^p-v^p,\qquad F_p(e,z)=J_p(e,z)/J_p(1,z).
\]
Let R(p)<S(p) be the positive roots of \(u(1-u)=e^p\). **The exact universal set for this fixed family is**
\[
 \{1\}\cup[p_c(e,z),\infty),
\tag{4}
\]
where \(p_c=1\) if \(r\le F_1(e,z)\le s\), and otherwise:
* if \(F_1(e,z)<r\), p_c is the unique p>1 satisfying \(F_p(e,z)=R(p)\);
* if \(F_1(e,z)>s\), p_c is the unique p>1 satisfying \(F_p(e,z)=S(p)\).

Here
\[
 F_1(e,z)=H(e,z)/H(1,z),\quad
 H(u,v)=(u+v)\log(u+v)-u\log u-v\log v>0 .
\tag{5}
\]
In the latter two cases \(1<p_c<p_e=1+\log(1-e)/\log e\). In particular (4) includes its nontrivial endpoint, despite the strict stability of each output.

Proof. For p>1 write \(D=J_p(1,z)+D_d\), \(K=J_p(e,z)+K_d\), where
\[
 D_d=(1+z+d)^p-(1+z)^p,\quad
 K_d=(e+z+\theta d)^p-(e+z)^p.
\]
Both increments are positive, and K_d/D_d is a weighted mean of
\[
 \theta\left(\frac{e+z+\theta x}{1+z+x}\right)^{p-1},\quad 0\le x\le d
\]
with positive weights \((1+z+x)^{p-1}\). The inner fraction is between theta and (e+z)/(1+z), hence strictly between e and 1. Thus
\[
 R(p)=e^p/S(p)<e^p/s=r e^{p-1}<K_d/D_d<\theta<s<S(p).
\]
Since K/D is a strict convex combination of F_p and K_d/D_d, \(R\le F_p\le S\) implies strict stability for every d,theta. If either bound fails strictly, take d sufficiently small with fixed interior theta: K/D converges to F_p, so stability fails. Therefore for p>1 the exact universal test is \(R(p)\le F_p(e,z)\le S(p)\).

For 0<p<1, if e^p>=1/4 the powered h fails strict negative-rootedness. Otherwise R>r^p because S<s<s^p and R=e^p/S. Choose theta sufficiently close to r that theta^p<R, then let d tend to infinity. D>0 eventually and K/D tends to theta^p, so the family is not universally preserved. At p=1 stability is unchanged.

It remains to show that the p>1 test has the threshold asserted in (4). The integral identity
\[
 J_p(u,v)=p(p-1)\int_0^u\int_0^v(x+y)^{p-2}\,dy\,dx
\]
shows that F_p is strictly decreasing in p. Specifically, for p2>p1>1, the ratio of \(\int_0^z(x+y)^{p2-2}dy\) to \(\int_0^z(x+y)^{p1-2}dy\) is strictly increasing in x: it is the expectation of the strictly increasing function \(s^{p2-p1}\) for the positive measure \(s^{p1-2}ds\) restricted to the shifting interval [x,x+z] and normalized. As the interval shifts right, this restricted distribution strictly increases in stochastic order (split into common overlap and the left and right exclusive pieces). Consequently the normalized mass assigned to x in [0,e] strictly decreases. Endpoint x=0, where a conditional integral can diverge, is immaterial to the double integral; all comparisons hold for x>0.

By homogeneity, \(F_p/e^p=J_p(1,z/e)/J_p(1,z)\), which is strictly increasing in p by the same reasoning, exchanging coordinates and considering the reciprocal fraction. Since S increases strictly, F_p/S strictly decreases and F_p/R=S(F_p/e^p) strictly increases. The limit at p=1 is (5), obtained by differentiation in p. At p=p_e, one has R=e, S=1-e=e^{p_e-1}; the integral bound
\[
 e<F_p(e,z)<e^{p-1}\quad(1<p<2)
\]
follows by substituting x=e x' in the numerator and comparing e(x'+y)<ex'+y<x'+y almost everywhere. In particular the test at p_e holds strictly. Monotonicity and continuity now give (4), with a unique root and the indicated strict upper bound. This is a sharp refinement of Agent 5's universal fixed-e result, which takes the supremum over z.

## 4. Explicit no-gap region, monotone threshold, balanced individual case

For fixed e and 1<p<2, F_p(e,z) decreases strictly from \(e^{p-1}\) to e as z increases from zero to infinity. The limits follow directly by expanding J at z=0 and z=infinity. For monotonicity, the fraction
\[
 \frac{\int_0^e(x+y)^{p-2}\,dx}{\int_0^1(x+y)^{p-2}\,dx}
\]
decreases strictly with y>0, because the ratio of the kernels at y2>y1, namely \(((x+y2)/(x+y1))^{p-2}\), is strictly increasing in x. A positive weighted average over y in [0,z] is thus strictly decreasing with z. The same proof applies to F_1 using kernel \((x+y)^{-1}\); alternatively differentiate the preceding integral identity at p=1, by dominated convergence on the integrable singularity. Formula (5) gives limits 1 and e, respectively. All these statements are strict for finite positive z.

Homogeneity and symmetry of J give the exact reflection identity
\[
 F_p(e,e/z)=e^p/F_p(e,z),
\]
also at p=1 by continuity. In particular F_1(e,sqrt(e))=sqrt(e), strictly between r and s. There is a unique \(z_+(e)>\sqrt e\) with \(F_1(e,z_+)=r\); put \(z_-(e)=e/z_+(e)\), where \(F_1(e,z_-)=s\). The exact no-gap region \(p_c=1\) is the closed interval
\[
 z_-(e)\le z\le z_+(e).
\]
Outside it the threshold is symmetric under z->e/z, strictly increases as z increases on (z_+,infinity), and tends to p_e at infinity (and at zero by reflection). For strict increase compare F_p/R at a fixed p in (1,p_e); its strict z-decrease and strict p-increase force the root to increase. For the limiting value use F_p->e<R(p) for every fixed 1<p<p_e. These observations also prove continuity at and outside the no-gap boundaries by the unique-root characterization.

Finally **every balanced individual sextic, z=sqrt(e) in the normalization (1), has an exponent set of the form (a,infinity) for a unique a in (0,1)**. If p0 is stable, the powered normalized parameters satisfy \(e'=e^{p0}\), \(z'=z^{p0}=\sqrt{e'}\). The balanced family has p_c(e',z')=1, so every exponent ratio >=1 preserves this new stable polynomial. Hence the original exponent set is upward closed. It is open by strict stability, contains 1, and is bounded away from 0 by p_D (or e^p<1/4); (2) gives the unique lower endpoint. This settles connectedness for the balanced class, not for unbalanced sextics.

## Status and reproducibility

The underlying Hermite–Biehler normalization, universal p_e and p_* theorem, and rational counterexample are from [Agent 5's sharp sextic proof](sharp-sextic-agent5.md). The present author-level claims are the fixed-(e,z) threshold, exact no-gap characterization, balanced connectedness, and the scalar topology bound for individual polynomials. Three integer-ring identities (the expansion, remainder, and quadratic identity) were checked by Lean 4.36.0-rc2 with standard axioms only, in [SexticAgent28.lean](../sims/SexticAgent28.lean). These checks are algebraic, not a formalization of Hermite–Biehler or the calculus arguments. The analytic proofs above are independent of numerical sampling. Independent verification and external priority comparison remain pending. The broad original all-degree question is not counted as solved.
