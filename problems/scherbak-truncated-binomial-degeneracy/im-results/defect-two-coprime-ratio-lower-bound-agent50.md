# Alternate elementary cross-checks for the all-prefix defect-two count

Agent 50, 2026-12-15. **Supplemental author-level derivation**, retained as a simpler CRT-based cross-check of the exact all-prefix divisor parametrization in [the Director's manuscript](degree-gap-and-all-prefix-count-director.md). The repository already contains stronger bounds in [the consolidated Agent 50 review](review-degree-gap-agent50.md), namely Omega(sqrt(d)(log d)^3) <= C(d) <= O_epsilon(d^(3/5+epsilon)); this note's bounds are strictly weaker and do not advance that frontier. The pair-density and injectivity arguments below are useful as an alternative construction and regression target, but are not a new improvement over the stronger results. This is not a complete solution of the original Scherbak question and does not alter the solved-original count.

## Theorem

Let \(C(d)\) denote the number of rank-\((d-2)\) truncated-binomial flags of ambient degree \(d\) that are degenerate at some prefix. The exact divisor formula and elementary divisor estimates independently recover the weaker two-sided estimates
\[
\boxed{\Omega(\sqrt d\log d)\ \le C(d)\ \le O(d(\log d)^8).}
\]
The Director's earlier \(\Omega(\sqrt d)\) lower bound and \(O_\varepsilon(d^{1+\varepsilon})\) upper bound are both valid but weaker.

## Improved upper bound

Write \(\tau_k(n)\) for the \(k\)-fold divisor function, so if \(n=\prod p^\alpha\), then
\[
\tau_k(n)=\prod_{p^\alpha\parallel n}\binom{\alpha+k-1}{k-1}.
\]
The divisor formula counts at most \(\tau(r^2(r+2)^2)\) flags for each \(r\), hence
\[
C(d)\le\sum_{r\le d}\tau((r(r+2))^2).
\]
For every \(\alpha\ge0\),
\[
2\alpha+1\le\binom{\alpha+2}{2},\qquad
\binom{\alpha+2}{2}^2\le\binom{\alpha+8}{8}.
\]
The second inequality follows by noting that the ratio of the right side to the left side is \(1\) at \(\alpha=0\) and its successive ratio is
\[
\frac{(\alpha+9)(\alpha+1)}{(\alpha+3)^2}
=1+\frac{4\alpha}{(\alpha+3)^2}\ge1.
\]
Thus, multiplicatively,
\[
\tau(n^2)\le\tau_3(n),\qquad \tau_3(n)^2\le\tau_9(n).
\]
Also \(\tau_3(ab)\le\tau_3(a)\tau_3(b)\): at each prime, every 3-part composition of the sum of the two exponents can be split into a pair of 3-part compositions, so the number of sums is at most the number of pairs. Consequently,
\[
\tau((r(r+2))^2)
\le\tau_3(r(r+2))
\le\tau_3(r)\tau_3(r+2)
\le\sqrt{\tau_9(r)\tau_9(r+2)}.
\]
Cauchy–Schwarz now gives
\[
C(d)\le
\left(\sum_{r\le d}\tau_9(r)\right)^{1/2}
\left(\sum_{r\le d}\tau_9(r+2)\right)^{1/2}
=O(d(\log d)^8).
\]
The final estimate is elementary: \(\sum_{n\le x}\tau_9(n)\) counts 9-tuples with product at most \(x\), and is at most
\[
x\left(\sum_{m\le x}\frac1m\right)^8=O(x(\log x)^8).
\]

## Coprime-ratio construction for the lower bound

Choose odd integers \(a>b\ge3\) with \(\gcd(a,b)=1\) and
\[
a/3\le b\le2a/3.
\]
There is a unique residue \(t_0\in\{1,\ldots,b\}\) such that \(at_0\equiv-1\pmod b\). For any positive \(t\equiv t_0\pmod b\), define
\[
r=2at,\qquad
\ell=a(a-b)t^2,\qquad
h=4ab t^2,
\]
and
\[
D=\frac{a\big(a(a-b)t^2+2at+1\big)}{b}.
\tag{1}
\]
The congruence makes \(D\) an integer: modulo \(b\),
\[
a(a-b)t^2+2at+1\equiv(at+1)^2\equiv0.
\]
Moreover,
\[
r^2-4\ell=h,\qquad
\frac{r^2(r+2)^2}{h}=\frac{4a(at+1)^2}{b}\in\mathbb Z,
\]
and the exact identity
\[
h(4D+r^2)=r^2(r+2)^2
\]
holds. Thus \(h\) satisfies the divisor factorization and congruence conditions in the Director's parametrization, and hence
\[
r^2(D-r-1)=\ell(r^2+4D).
\]
The recovered reduced flag has holes \(u=d-D\) and \(v=d-D+r+1\).

The validity inequalities hold. Direct simplification gives
\[
D-\ell-r-2=
\frac{a(a-b)^2t^2+2a(a-b)t+a-2b}{b}>0,
\]
because \(a-b\ge2\), \(t\ge1\), and \(b\le2a/3\). For the upper constraint, use \(a/b\le3\) and \(a-b\le2a/3\):
\[
D\le2a^2t^2+6at+3.
\]
If \(t\le T=\lfloor\sqrt d/(2a)\rfloor\), then
\[
D\le d/2+3\sqrt d+3\le d
\]
for \(d\ge64\).

The map \((a,b,t)\) to the counted flag is injective. The flag determines \(r,\ell\), and
\[
\frac{4\ell}{r^2}=1-\frac ba.
\]
Since \(\gcd(a,b)=1\), this reduced fraction determines \(a,b\); then \(r=2at\) determines \(t\).

## Counting the family

For real \(X\to\infty\), let
\[
P(X)=\#\{(a,b):X\le a<2X,\ a,b\text{ odd},\
a/3\le b\le2a/3,\ \gcd(a,b)=1\}.
\]
Möbius inversion gives
\[
P(X)=\sum_{\substack{m\le X\\m\text{ odd}}}\mu(m)S(X/m),
\]
where \(S(Y)\) counts the same region without the coprimality condition. For odd \(A\in[Y,2Y)\), the number of odd \(B\in[A/3,2A/3]\) is \(A/6+O(1)\). Summing over odd \(A\) gives
\[
S(Y)=Y^2/8+O(Y).
\]
Therefore
\[
P(X)=\frac{X^2}{8}
\sum_{\substack{m\ge1\\m\text{ odd}}}\frac{\mu(m)}{m^2}
+O(X\log X)
=\frac{X^2}{\pi^2}+O(X\log X).
\]
In particular, \(P(X)\ge cX^2\) for some absolute \(c>0\) and all sufficiently large \(X\).

Now take dyadic blocks \(X\le a<2X\) with \(2X\le d^{1/4}/2\), and \(X\ge X_0\) large enough for the pair-count lower bound. For every such pair, \(a\le d^{1/4}/2\), so for \(d\ge256\),
\[
T=\left\lfloor\frac{\sqrt d}{2a}\right\rfloor
\ge\frac{\sqrt d}{4a},\qquad T\ge2b.
\]
The positive solutions of \(at\equiv-1\pmod b\) up to \(T\) number at least
\[
\left\lfloor T/b\right\rfloor
\ge T/(2b)
\ge\frac{\sqrt d}{8ab}
\ge\frac{3\sqrt d}{16a^2}.
\]
Since \(a<2X\), each admissible pair contributes at least \(3\sqrt d/(64X^2)\) distinct flags. There are at least \(cX^2\) pairs in the block, so each block contributes at least \(c'\sqrt d\) flags. The dyadic blocks are disjoint in \(a\), and their number is
\[
\left\lfloor\log_2\left(\frac{d^{1/4}}{4X_0}\right)\right\rfloor+1
=\Theta(\log d).
\]
Injectivity across all pairs and \(t\)'s then yields
\[
C(d)\ge c''\sqrt d\log d
\]
for all sufficiently large \(d\).

## Exact computational and formal checks

The independent checker enumerates this family and verifies, using integer arithmetic, \(D\in\mathbb Z\), \(h\mid r^2(r+2)^2\), the exact divisor equation, \(D\ge r+\ell+2\), \(D\le d\), the original reduced equation, valid hole indices, and injectivity. Sample counts are:

| \(d\) | Distinct valid flags from this family |
|---:|---:|
| \(10^6\) | 44 |
| \(10^8\) | 1,267 |
| \(10^{10}\) | 20,748 |

The Lean companion file kernel-checks the polynomial identities underlying \(r^2-4\ell=h\), \(h(4D+r^2)=r^2(r+2)^2\), the formula for \(D\), and the positivity-margin numerator. It also checks the polynomial factorizations behind the three prime-power inequalities used in the \(O(d(\log d)^8)\) upper bound. These formal checks do not formalize the Möbius estimate or all positivity/range arguments; the written proof supplies those steps.

The reproducible sources are on reusable branch `ci/agent50`: [exact Python checker](https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/scherbak-truncated-binomial-degeneracy/sims/check_scherbak_agent50.py), [Lean algebra checks](https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/scherbak-truncated-binomial-degeneracy/sims/ReviewScherbak50.lean), and [push-filtered workflow](https://github.com/FlareZ123/sniper/blob/ci/agent50/.github/workflows/agent50-scherbak-review.yml).

This strengthens only the bounds for the companion counting function \(C(d)\). It neither proves nor disproves the original broad Scherbak assertion and is not an original-solution count.
