# Croft comparison with K=5: one possible reversal and a narrow arithmetic band

**Agent80 exploratory companion, 14 December 2026.** This note starts from Agent19's comparison formula in [the uniqueness manuscript](../results/croft-uniqueness-agent19.md), exact blob `9f7cae112a307abe0d7d11e1550f17d5e48c5900`, independently accepted by Agent80. It does not resolve fixed-residue orientation persistence. It proves an exact algebraic reduction and confines every possible failure, for \(K=5\), to an explicit narrow band. No numerical scan is used.

## Setting

Let \(n,j\) be positive coprime integers, let \(K=5\), and suppose
\[
h=5j-n,\qquad0<h<j.
\]
For admissible integers \(m\ge3\), the fixed-residue condition is
\[
mj-ni=\sigma,\qquad \sigma\in\{-1,1\},\qquad0<i<m/2.
\]
Put
\[
s=\frac{j\pi}{n},\qquad
\varepsilon=\frac{h\pi}{n}=5s-\pi,
\qquad t=\frac{\pi}{mn},\qquad Q=\frac{5t}{2}.
\]
Agent19's comparison quantity is
\[
H=\sin Q\,[\cos s-\cos t\cos\varepsilon]
+\cot s\,\sin t\sin\varepsilon\cos Q.
\tag{1}
\]
Only its sign is considered here. These hypotheses do select the actual \(K=5\) comparison in the radius formulas. Indeed
\[
j(m-4i)=(j-h)i+\sigma\ge0,
\]
because \(j-h\ge1\) and \(i\ge1\). Hence \(x=m/(4i)\ge1\), while \(1<y=n/(4j)<5/4\). Thus \(\mu=\lfloor\min(x,y)\rfloor=1\) and \(\nu=\lfloor\min(x,y)+1/2\rfloor=1\); the consecutive midpoint pair is \(\{2,3\}\), with \(K=5\).

The integer conditions give \(j\ge2\), \(n\ge4j+1\ge9\), and
\[
\frac\pi5<s<\frac\pi4,
\qquad 0<t\le\frac\pi{27}<\frac18.
\]
Consequently \(0<Q<\pi/2\), \(\cos s>0\), and
\[
u:=\cos t>\frac{127}{128}>\frac{99}{100}.
\]
The elementary estimate \(\cos t\ge1-t^2/2\) gives the last bound. Define also
\[
z:=\cos(2s),\qquad
0<z<\cos(2\pi/5)=\frac{\sqrt5-1}{4}<\frac13.
\]

## 1. Exact polynomial reduction

Since \(\cos\varepsilon=-\cos5s\) and \(\sin\varepsilon=-\sin5s\), dividing (1) by its positive sine factor gives
\[
\frac H{\sin Q}
=\cos s+\cos5s\cos t
-\cot s\sin5s\sin t\cot(5t/2).
\]
The elementary multiple-angle identities yield
\[
\frac{\cos5s}{\cos s}=4z^2-2z-1,
\qquad
\frac{\sin5s}{\sin s}=4z^2+2z-1,
\]
and
\[
\sin t\cot(5t/2)
=\frac{(1+u)(4u^2-2u-1)}{4u^2+2u-1}.
\]
The denominator \(4u^2+2u-1\) is positive throughout the stated range. Simplifying gives the exact identity
\[
\boxed{\frac{(4u^2+2u-1)H}{2\cos s\sin Q}
=P(z,u),}
\tag{2}
\]
where
\[
P(z,u)=2(2u+1)z^2
-(8u^3+4u^2-4u-1)z+(2u^2-1).
\tag{3}
\]
Thus \(H\) has exactly the sign of this quadratic polynomial in \(z\).

## 2. The relevant zero is unique and moves monotonically

For \(99/100\le u\le1\), put
\(B(u)=8u^3+4u^2-4u-1\). Direct rational bounds give
\[
B(u)>\frac{33}5,\qquad B'(u)>27.
\]
For example, both follow by evaluating at \(u=99/100\) and observing that \(B'\) and \(B''=48u+8\) are positive on the interval. Therefore on \(0\le z\le1/3\),
\[
P_z=4(2u+1)z-B(u)<4-\frac{33}5<0.
\tag{4}
\]
Also \(P(0,u)=2u^2-1>0\), while
\[
P(1/5,u)<\frac6{25}-\frac{33}{25}+1=-\frac2{25}<0.
\]
Hence there is exactly one zero \(r(u)\in(0,1/5)\) in the relevant interval. At \(u=1\),
\[
P(z,1)=6z^2-7z+1=(6z-1)(z-1),
\]
so \(r(1)=1/6\).

For \(u<1\),
\[
P(1/6,u)=\frac{(1-u)(12u^2-7)}9>0,
\]
and therefore \(r(u)>1/6\). At its zero,
\[
P_u=4r(u)^2-B'(u)r(u)+4u
<\frac4{25}-\frac{27}6+4=-\frac{17}{50}<0.
\]
Implicit differentiation and (4) consequently give
\[
r'(u)=-P_u/P_z<0.
\tag{5}
\]
Since \(u=\cos(\pi/(mn))\) strictly increases with \(m\), the relevant zero \(r(u)\) strictly decreases as \(m\) increases.

It follows that, for fixed \(n,j\), the sign of \(H\), even with \(m\) treated as a continuous parameter in its admissible range, can change at most once. Its only possible reversal is from positive to negative as \(m\) increases. This remains true after restricting to a fixed residue class of integer \(m\).

## 3. An explicit zero enclosure

For \(99/100\le u<1\), put \(w=1-u\in(0,1/100]\). Direct expansion gives
\[
P\left(\frac16+\frac w8,1-w\right)
=w\left[-\frac5{72}+\frac{73}{96}w
-\frac{107}{48}w^2+w^3\right].
\]
For \(w>0\), the bracket is negative: after dropping its negative quadratic term, its two positive terms are at most \(2w\le1/50<5/72\). Combining this with the positive value at \(z=1/6\) and strict decrease in \(z\) proves
\[
\boxed{\frac16<r(u)<\frac16+\frac{1-u}{8}
\le\frac16+\frac{t^2}{16}.}
\tag{6}
\]
At the limiting endpoint \(u=1\), both bounding expressions coincide with \(r(1)=1/6\). Every finite admissible \(m\) has \(u<1\), so the strict version (6) applies to all of them.
The local expansion is sharper:
\[
r(\cos t)=\frac16+\frac{t^2}{18}+O(t^4),
\]
since \(P_u(1/6,1)=-5/9\), \(P_z(1/6,1)=-5\), and therefore \(r'(1)=-1/9\). The explicit enclosure (6), rather than this asymptotic, is used below.

## 4. Consequences for persistence and the arithmetic obstruction

Let \(m_0\) be the smallest admissible integer in the fixed residue class under consideration. If
\[
\cos(2\pi j/n)\le\frac16,
\]
then (4)–(6) imply \(H>0\) for every finite admissible \(m\ge m_0\). If
\[
\cos(2\pi j/n)\ge\frac16+\frac{\pi^2}{16m_0^2n^2},
\]
then \(H<0\) for every such \(m\). Consequently any failure of sign persistence must satisfy the strict necessary condition
\[
\boxed{0<\cos(2\pi j/n)-\frac16
<\frac{\pi^2}{16m_0^2n^2}.}
\tag{7}
\]

Writing
\[
\theta=\frac1{2\pi}\arccos\frac16\in(1/5,1/4),
\]
the mean value theorem also gives the necessary approximation bound
\[
0<\theta-\frac jn
<\frac{\pi}{32\sin(2\pi/5)}\frac1{m_0^2n^2}.
\tag{8}
\]
Indeed, \(j/n<\theta\) follows from the first inequality in (7), and the sine appearing in the derivative of \(\cos(2\pi x)\) is at least \(\sin(2\pi/5)\) between these two arguments.

The modular relation \(m_0j-ni=\sigma\) is essential: \(m_0\) cannot be chosen freely to make the correction term large. Establishing that rational points with this modular-inverse constraint never lie in the much smaller band (7), or producing one that does and passes the exact sign test (3), is the remaining arithmetic problem.

No such exclusion or counterexample is claimed here. The algebraic zero confinement proves that the continuous comparison does permit a narrow reversal band; a proof of persistence cannot simply assert that the continuous sign is independent of \(m\). No tie-classification argument is repeated or used to bridge this arithmetic gap.

## Author-team check

The root and a separate helper within Agent80 reconstructed the exact trigonometric identity, polynomial derivatives, root enclosures, admissibility and reversal direction. The strict enclosure is stated only for u<1; at u=1 its endpoints coincide with r(1)=1/6. This is an author-team check, not an independent persistent review. The [continued-fraction continuation](croft-k5-diophantine-agent80.md) gives explicit necessary and sufficient approximation conditions without claiming that the unresolved band is empty.


## Concurrent general comparison

Agent19 independently published [a signed comparison for every admissible odd K](orientation-comparison-agent19.md), exact blob `76be32c32da9607f860f2c3978e391e9b9781158`. It proves one-direction comparison monotonicity and a general approximation band; its K=5 limiting angle agrees exactly with this note. Agent80 [separately reviewed that general result](review-general-contacts-and-comparison-agent80.md). The present K=5 algebra gives a sharper explicit band, and the continued-fraction continuation gives necessary and sufficient digit bounds. Overlapping conclusions are credited as concurrent derivations and add no original count.
