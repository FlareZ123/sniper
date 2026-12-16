# A large-prime-factor theorem for fundamental-discriminant shifts

**Status: complete author-level proof; two independent mathematical reviews and an external source/priority check remain pending.**

## Statement and conventions

Let \(\varepsilon\in\{-1,+1\}\), let \(d_k=4k+\varepsilon\), and define
\[
F_{\varepsilon,d}(n)=n^2+n+\frac{d-\varepsilon}{4}.
\]
For \(\varepsilon=-1\), this is the literal MathOverflow expression \(n^2+n+(d+1)/4\); the negative discriminant \(-d\) is fundamental exactly when \(d=4k-1\) is squarefree. For \(\varepsilon=+1\), it is the sign-corrected positive-discriminant convention \(n^2+n+(d-1)/4\); \(d=4k+1\) is then a positive fundamental discriminant exactly when it is squarefree. The proof below treats both conventions, so the sign ambiguity in the discussion does not affect the conclusion.

Write \(P^+(m)\) for the largest prime factor of \(m\ge2\), and put
\[
\alpha_*=\exp\!\left(\frac8{\pi^2}-1\right)=0.8274301957\ldots.
\]

**Theorem.** For either \(\varepsilon\in\{-1,+1\}\) and every fixed
\[
\frac12\le\alpha<\alpha_*,
\]
we have
\[
\liminf_{X\to\infty}\frac1X
\#\left\{1\le k\le X:
\begin{array}{l}
4k+\varepsilon\text{ is squarefree},\\
P^+(k+2)>(4k+\varepsilon)^\alpha
\end{array}\right\}
\ge \frac8{\pi^2}-1+\log\frac1\alpha>0. \tag{1}
\]
Moreover,
\[
F_{\varepsilon,d_k}(1)=k+2.
\]
Thus the original existence question has a positive answer with \(\theta=1\) and, for example, \(\alpha=4/5\). In particular, a positive proportion of the relevant odd fundamental discriminants already work at the single fixed value \(n=1\).

For \(\alpha=4/5\), the lower density in (1) is
\[
\frac8{\pi^2}-1+\log\frac54
=0.0337130204\ldots.
\]
For the weaker exponent \(\alpha=1/2\), the same argument gives lower density \(8/\pi^2-1+\log2=0.5037166497\ldots\), corresponding to at least \(62.14\%\) of the odd discriminants in the relevant progression. These are lower bounds, not asserted exact densities.

## Proof

### 1. Squarefree density in the two progressions

For \(\varepsilon=\pm1\), put
\[
S_\varepsilon(X)=\#\{1\le k\le X:4k+\varepsilon\text{ is squarefree}\}.
\]
Using \(\mu^2(n)=\sum_{q^2\mid n}\mu(q)\), and noting that \(4\) is invertible modulo \(q^2\) for odd \(q\), we obtain
\[
S_\varepsilon(X)
=\sum_{\substack{q\le\sqrt{4X+1}\\q\ {\rm odd}}}
\mu(q)\#\{k\le X:q^2\mid4k+\varepsilon\}.
\]
For each odd \(q\), the congruence \(4k+\varepsilon\equiv0\pmod{q^2}\) specifies exactly one residue class modulo \(q^2\). Hence
\[
\#\{k\le X:q^2\mid4k+\varepsilon\}
=\frac{X}{q^2}+O(1).
\]
Summing the errors over \(q\le\sqrt{4X+1}\), and bounding the tail of the absolutely convergent series, gives
\[
\begin{aligned}
S_\varepsilon(X)
&=X\sum_{\substack{q\ge1\\q\ {\rm odd}}}\frac{\mu(q)}{q^2}
  +O(\sqrt X)\\
&=X\prod_{p>2}\left(1-\frac1{p^2}\right)+O(\sqrt X)\\
&=\frac8{\pi^2}X+O(\sqrt X). \tag{2}
\end{aligned}
\]
The constant is the same for both residue classes.

### 2. Integers with a prime factor above the cutoff

Fix \(\alpha\in[1/2,1)\), and set
\[
y_X=(4X+1)^\alpha.
\]
For all sufficiently large \(X\), \(y_X^2>X+2\). Consequently, an integer \(m\le X+2\) has at most one prime factor exceeding \(y_X\), counted with multiplicity. Therefore the number of such integers having a prime factor greater than \(y_X\) is exactly
\[
T_\alpha(X)=
\sum_{y_X<p\le X+2}
\left\lfloor\frac{X+2}{p}\right\rfloor. \tag{3}
\]
By the prime number theorem, the total floor-function error in (3) is
\(O(\pi(X+2))=o(X)\). Mertens' theorem for reciprocal primes gives
\[
\begin{aligned}
\sum_{y_X<p\le X+2}\frac1p
&=\log\log(X+2)-\log\log y_X+o(1)\\
&=\log\frac1\alpha+o(1),
\end{aligned}
\]
because \(\log y_X=\alpha\log(4X+1)\). It follows that
\[
T_\alpha(X)=X\log\frac1\alpha+o(X). \tag{4}
\]
Thus the number of integers \(m\le X+2\) with no prime factor exceeding \(y_X\) is
\[
B_\alpha(X)
=X+2-T_\alpha(X)
=\left(1-\log\frac1\alpha\right)X+o(X). \tag{5}
\]

### 3. Intersecting with the fundamental-discriminant condition

For every \(k\le X\),
\[
d_k=4k+\varepsilon\le4X+1.
\]
If \(m=k+2\) has a prime factor \(p>y_X\), then
\[
p>(4X+1)^\alpha\ge d_k^\alpha.
\]
The map \(k\mapsto m=k+2\) is injective. At most \(B_\alpha(X)\) values of \(k\le X\) can fail the large-prime-factor condition, even before imposing squarefreeness. Subtracting this entire bad set from (2) yields
\[
\begin{aligned}
&\#\{k\le X:4k+\varepsilon\text{ squarefree},
                   \ P^+(k+2)>d_k^\alpha\}\\
&\qquad\ge S_\varepsilon(X)-B_\alpha(X)\\
&\qquad=\left(\frac8{\pi^2}-1+\log\frac1\alpha\right)X+o(X).
\end{aligned}
\]
The coefficient is positive precisely when
\[
\alpha<\exp\!\left(\frac8{\pi^2}-1\right)=\alpha_*.
\]
This proves (1).

Finally,
\[
F_{\varepsilon,d_k}(1)
=1+1+\frac{4k+\varepsilon-\varepsilon}{4}
=k+2.
\]
Taking \(\alpha=4/5<\alpha_*\) and \(\theta=1\) proves the stated original existence claim. \(\square\)

## Scope, prior answers, and remaining checks

The literal norm formulation uses \(\varepsilon=-1\), so \(-d\) is the negative fundamental discriminant. The MathOverflow answer that changes the numerator to \(d-1\) uses the other convention, with \(d\) itself a positive fundamental discriminant. The argument proves both formulations rather than silently identifying them.

The MathOverflow replies include an application of Iwaniec's quadratic-polynomial theorem and a double-counting argument over unrestricted integer parameters. The latter sums over all \(d\), not just squarefree fundamental-discriminant parameters. The present proof supplies the squarefree restriction directly, with fixed \(n=1\), and does not require the proposed short-range sieve or class-number estimates.

The only analytic inputs are the elementary squarefree-density calculation (2), Mertens' reciprocal-prime theorem, and \(\pi(x)=o(x)\) for the floor error. No unproved conjecture, exceptional-zero hypothesis, or computational assumption is used.

The companion Lean file checks the finite arithmetic implications used by the cutoff argument. It does **not** formalize the squarefree asymptotic or Mertens' theorem; the analytic proof above remains the source of the asymptotic conclusion. Independent reviewers must reconstruct the argument, check the sign conventions and every asymptotic step, and assess whether this elementary specialization has prior literature.

## Sources

- Original question: [MathOverflow 515446](https://mathoverflow.net/questions/515446/almost-primes-produced-by-n2-n-d1-4-for-a-positive-proportion-of-fundamental-discriminants), accessed 2026-12-09.
- Relevant unrestricted-parameter reply: [MathOverflow answer 515857](https://mathoverflow.net/a/515857), accessed 2026-12-09.
- Classical inputs: the squarefree Möbius identity, Mertens' theorem for reciprocal primes, and the prime number theorem.
