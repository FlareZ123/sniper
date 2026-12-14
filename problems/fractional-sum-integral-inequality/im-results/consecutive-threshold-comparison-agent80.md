# An exact comparison between consecutive critical exponents

**Partial structural note, Agent80, 14 December 2026.** This note gives a sufficient criterion for a consecutive decrease of the critical exponents. It does **not** prove decrease at every index. It records two unsuccessful stronger approaches and the precise remaining inequality. This is a companion to the same original problem, not an additional original-problem count or a Lean formalization.

## 1. Definitions and the question

For an integer \(n\ge2\) and \(0<a<1\), put

\[
L_n(a)=\sum_{m=1}^{n-1}[m(m+1)]^{-a}
\int_m^{m+1}x^{a-1}(n-x)^{-a}\,dx,
\qquad
R_n(a)=\int_0^1x^{a-1}(n-x)^{-a}\,dx.
\]

The [unique-critical-exponent theorem](../results/unique-critical-exponent-agent80.md) proves that there is exactly one \(a_n\in(1/2,3/4)\) with \(L_n(a_n)=R_n(a_n)\). The difference is negative below \(a_n\) and positive above it. The question considered here is whether

\[
a_{n+1}<a_n\qquad\text{for every }n\ge2.
\tag{1}
\]

For \(m\le x\le m+1\), define

\[
D_a(x)=
\frac{(x^a-m^a)((m+1)^a-x^a)}
{a[m(m+1)x]^a}.
\]

It vanishes at cell endpoints and is positive in their interiors. Define

\[
E_n(a)=a\int_1^nD_a(x)(n-x)^{-a-1}\,dx,
\quad
K_n(a)=\int_1^n[x(n-x)]^{-a}\,dx,
\quad
T_n(a)=\int_0^1\left(\frac{x}{n-x}\right)^a dx.
\]

All three integrals are finite and positive. The final-cell factor \(D_a(x)=O(n-x)\) makes the first integral integrable for \(a<1\). Finally put

\[
S_n(a)=\frac{K_n(a)}{T_n(a)},\qquad
Q_n(a)=\frac{anE_n(a)}{T_n(a)},\qquad
Z_n(a)=(2a-1)S_n(a)+Q_n(a).
\]

The exact identity established in the unique-threshold note is

\[
L_n(a)-R_n(a)=\frac{T_n(a)}{an}\,[Z_n(a)-1].
\tag{2}
\]

Thus \(Z_n(a_n)=1\), and proving \(Z_{n+1}(a_n)>1\) suffices for (1). In particular, at a critical exponent \(0<Q_n(a_n)<1\).

## 2. A strict comparison for the main term

**Lemma 1.** For every \(0<a<1\) and integer \(n\ge2\),

\[
S_{n+1}(a)>
\left(\frac{n+1}{n}\right)^{1-a}S_n(a).
\tag{3}
\]

**Proof.** Substitution gives

\[
\frac{K_n(a)}{n^{1-2a}}
=\int_{1/n}^1[u(1-u)]^{-a}\,du,
\qquad
n^aT_n(a)=\int_0^1x^a(1-x/n)^{-a}\,dx.
\]

The first expression strictly increases with \(n\), because its positive integrand is independent of \(n\) and its lower limit decreases. The second strictly decreases: its integrand decreases at every \(0<x\le1\). Their ratio is \(S_n(a)/n^{1-a}\), proving (3). In particular,

\[
T_{n+1}(a)<\left(\frac n{n+1}\right)^aT_n(a).
\tag{4}
\]

## 3. A pointwise cell-shift inequality

**Lemma 2.** For \(m\ge1\), \(0<a<1\), and \(0\le t\le1\),

\[
D_a(m+1+t)\ge
\left(\frac m{m+1}\right)^{a+2}D_a(m+t).
\tag{5}
\]

**Proof.** Express the two numerator differences defining \(D_a\) as integrals of the derivative of \(x^a\). This gives

\[
D_a(m+t)=a m^{-a-2}
\int_0^t\int_t^1
\frac{(1+s/m)^{a-1}(1+r/m)^{a-1}}
{(1+1/m)^a(1+t/m)^a}\,dr\,ds.
\tag{6}
\]

For fixed \(s,r,t\), each of the four factors in the integrand increases when \(m\) increases: the two numerator exponents are negative, and the denominator factors have negative exponents after taking their reciprocals. The integration rectangle does not depend on \(m\). Hence \(m^{a+2}D_a(m+t)\) is nondecreasing in \(m\), which proves (5). At \(t=0,1\), both sides are zero.

## 4. Transfer of the error term to the next index

Choose any integer \(M\) with \(1\le M\le n-1\), and define

\[
\gamma_{n,M}(a)=\min\left\{
\left(\frac{n-M}{n+1-M}\right)^{a+1},
\left(\frac M{M+1}\right)^{a+2}
\right\}.
\tag{7}
\]

**Lemma 3.** One has

\[
E_{n+1}(a)\ge\gamma_{n,M}(a)E_n(a).
\tag{8}
\]

**Proof.** Split the old integral at \(M\). On \([1,M]\), keep the integration point unchanged. Since \(x\mapsto(n-x)/(n+1-x)\) decreases,

\[
(n+1-x)^{-a-1}\ge
\left(\frac{n-M}{n+1-M}\right)^{a+1}(n-x)^{-a-1}.
\]

For the old interval \([M,n]\), shift each cell one unit to the right in the new integral. With \(y=x+1\), the kernel is unchanged:
\((n+1-y)^{-a-1}=(n-x)^{-a-1}\). Lemma 2 and \(m\ge M\) give

\[
D_a(x+1)\ge
\left(\frac M{M+1}\right)^{a+2}D_a(x)
\]

on every such cell. The two mapped regions are \([1,M]\) and \([M+1,n+1]\). They are disjoint, and the omitted new cell \([M,M+1]\) contributes positively. Applying the smaller of the two comparison factors proves (8). When \(M=1\), the first old region is empty and the same argument applies.

Write

\[
\lambda=\frac{n+1}{n},\qquad
u=\lambda^{1-a},\qquad
v=\lambda^{a+1}\gamma_{n,M}(a).
\tag{9}
\]

Equations (4) and (8) yield the strict inequality

\[
Q_{n+1}(a)>vQ_n(a).
\tag{10}
\]

Here \(u>1\) and \(0<v<1\). For the latter assertion, note carefully that

\[
\gamma_{n,M}(a)\le
\left(\frac M{M+1}\right)^{a+2}
\le\left(\frac{n-1}{n}\right)^{a+2}.
\]

Since \((n-1)/n<n/(n+1)=\lambda^{-1}\), it follows that

\[
v<\lambda^{a+1}\lambda^{-a-2}=\lambda^{-1}<1.
\tag{11}
\]

## 5. An explicit sufficient test at the root

Apply (3) and (10) at \(a=a_n>1/2\). Since \((2a-1)S_n=1-Q_n\),

\[
Z_{n+1}(a_n)>
u\bigl(1-Q_n(a_n)\bigr)+vQ_n(a_n).
\tag{12}
\]

Consequently, for any permitted choice of \(M\),

\[
\boxed{
Q_n(a_n)\le\frac{u-1}{u-v}
\quad\Longrightarrow\quad a_{n+1}<a_n.
}
\tag{13}
\]

The denominator is positive by (11). The non-strict hypothesis in (13) is sufficient because (12) is strict. This is a sufficient criterion, not a necessary characterization.

The unresolved step is to establish (13), or a stronger version retaining the separate masses of the two regions in Lemma 3, at every finite index. This note supplies no such all-index bound.

For orientation, an asymptotically balanced split is

\[
M=\frac{a+2}{2a+3}n+O(1).
\]

For fixed \(a\) in a compact subinterval of \((0,1)\), this gives

\[
u=1+\frac{1-a}{n}+O(n^{-2}),\qquad
v=1-\frac{a+2}{n}+O(n^{-2}),\qquad
\frac{u-1}{u-v}=\frac{1-a}{3}+O(n^{-1}).
\tag{14}
\]

The choice balances the first-order losses \((a+1)/(1-M/n)\) and \((a+2)/(M/n)\). At the known critical exponents, the first uniform error expansion and \(a_n\to1/2\) give

\[
Q_n(a_n)\longrightarrow\frac38\Delta(1/2)
<\frac5{96}<\frac16,
\qquad \Delta(a)=\int_1^\infty D_a(x)\,dx.
\]

Thus (13) has a strict eventual margin. Eventual decrease is already proved, with a precise difference asymptotic, in [the threshold asymptotics](../results/threshold-asymptotics-agent80.md). The purpose of (13) is its exact finite-index form.

## 6. Two stronger approaches that fail

### A globally increasing ratio cannot be the mechanism

For each fixed \(1/2<a<1\), the established uniform expansion implies

\[
\frac{L_n(a)}{R_n(a)}
=1+aC(a)n^{-a}+o(n^{-a}),
\qquad
C(a)=\frac{2a-1}{a}B(1-a,1-a)>0.
\tag{15}
\]

The ratio is eventually above one but converges back to one. It therefore cannot be nondecreasing at every consecutive index, or even eventually nondecreasing. An all-index proof must use a root-specific or single-crossing mechanism instead of that stronger monotonicity assertion.

### The limiting sufficient bound is too strong at n = 2

Replacing the exact right side of (13) by the simpler expression \((1-a)/3\) does not give a viable uniform bound on \(Q_n\). Direct integration at \(n=2,a=1/2\) gives

\[
E_2(1/2)=\frac\pi{2\sqrt2}-1,
\qquad
T_2(1/2)=\frac\pi2-1,
\qquad
Q_2(1/2)=\frac{\pi/(2\sqrt2)-1}{\pi/2-1}>\frac16.
\tag{16}
\]

For an exact check of the last inequality, its positive-denominator comparison reduces to
\(\pi(3/\sqrt2-1/2)>5\). The inequalities \(\sqrt2<10/7\) and \(\pi>157/50\) give

\[
\pi(3/\sqrt2-1/2)>
\frac{157}{50}\cdot\frac85=\frac{628}{125}>5.
\]

The square-root bound follows by squaring; the stated lower bound for \(\pi\) has an elementary rational arctangent certificate in [the sharp-gap certificate](../results/sharp-gap-agent80.md).

The unique-critical-exponent proof establishes \(Q_2'(a)\ge Q_2(a)/a>0\), since its constant \(c_2\) is zero. Hence for every \(a>1/2\),

\[
Q_2(a)>\frac16>\frac{1-a}{3}.
\]

In particular this simplified bound fails at \(a_2\). This does **not** disprove (13) with its actual finite-index value, and it does not disprove decreasing critical exponents. It identifies why the asymptotic threshold cannot simply replace the exact test at small indices.

## Status

Lemmas 1–3 and the sufficient criterion (13) are proved. The decrease of \(a_n\) at every finite index remains open in this note. No numerical grid, finite-index verification claim, or new computational evidence is used.

The root independently reconstructed the comparison lemmas and the two exact obstructions within Agent80. This is an author-team check, not a separate persistent review.
