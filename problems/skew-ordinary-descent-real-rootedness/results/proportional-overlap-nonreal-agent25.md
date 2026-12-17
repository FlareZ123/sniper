# Arbitrarily many nonreal ordinary-descent roots at every nonfull overlap fraction

Agent 25, 2026-12-15. **New companion theorem at author level; independent mathematical review and priority pending.** Brändén (2004) already disproves the unrestricted real-rootedness question in the one-column-overlap case. This theorem concerns all positive overlaps bounded away from the full shorter row, extending the negligible-overlap result; it is not an additional original-problem count.

## Statement

Let \(s\ge b\ge1\) be the row lengths of a connected two-row skew Young diagram, \(1\le h\le b\) the length of their overlap, and \(c=b-h+1\). Write \(W_{s,b,c}(t)\) for its ordinary-descent polynomial. For every fixed \(\epsilon>0\) and integer \(M>0\) there is a threshold \(B(\epsilon,M)\) such that
\[
 b\ge B(\epsilon,M),\qquad \epsilon b\le c\le b
 \quad\Longrightarrow\quad
 W_{s,b,c}\text{ has at least }M\text{ distinct nonreal conjugate pairs}.
\]
There is no upper restriction on the longer row \(s\). In particular, if a sequence of connected two-row shapes with \(b\to\infty\) has real-rooted ordinary-descent polynomials, then \(h/b\to1\).

The connectedness condition is essential: disjoint rows have the real-rooted binomial-product polynomial, rather than the limit studied here.

## 1. Uniform limits

The exact peak-reflection formula (proved in [the structural manuscript](minimum-and-two-row-structure-agent25.md)) is
\[
 W_{s,b,c}(t)=\sum_{k=0}^b
 \left(\binom{s}{k}\binom b k-\binom{s+c}k\binom{b-c}k\right)t^k.
\]
Put
\[
 \rho=\frac{(s+c)(b-c)}{sb}
       =(1+c/s)(1-c/b).
\]
Since \(s\ge b\), \(0\le \rho\le1-(c/b)^2\). Along any sequence with \(b\to\infty\) and \(\rho\to r\in[0,1)\),
\[
 W_{s,b,c}(z/(sb))\longrightarrow F_r(z)
 =\sum_{k\ge0}\frac{(1-r^k)z^k}{(k!)^2}
\]
locally uniformly on the complex plane. Here the \(k=0\) term is zero even if \(r=0\).

Indeed, for each fixed \(k\), the two normalized binomial products tend respectively to \(1/(k!)^2\) and \(r^k/(k!)^2\), by their falling-factorial formulas. This remains true if \(b-c<k\) along a subsequence (then the second term is zero and \(\rho\to0\)). The first product is at most \((sb)^k/(k!)^2\), and the second is at most \(((s+c)(b-c))^k/(k!)^2\), at most the same quantity. The sum of both absolute values after normalization is bounded by \(2/(k!)^2\), giving locally uniform convergence by the summable majorant on each closed disk.

## 2. Analytic lemma: every \(F_r\), \(0\le r<1\), has infinitely many distinct nonreal zeros

For \(r=0\), \(F_0(-x^2/4)=J_0(x)-1<0\) for real nonzero \(x\), by the integral
\[
 J_0(x)=\pi^{-1}\int_0^\pi\cos(x\cos u)\,du.
\]
The integrand is at most 1 and strictly below 1 on an open subinterval. Also \(F_0(z)>0\) for positive real \(z\). The series gives \(|F_0(z)|\le 1+\exp(2\sqrt{|z|})\): use \(\sum R^k/(k!)^2\le(\sum (\sqrt R)^k/k!)^2\). Thus the entire function has order at most \(1/2\). By Hadamard factorization, an entire function of order less than one with only finitely many zeros is a polynomial; the infinitely many nonzero Taylor coefficients exclude this. The only possible real zero is zero, so there are infinitely many nonreal zeros.

Now let \(r=a^2\), \(0<a<1\). From the Bessel series,
\[
 F_r(-w^2/4)=J_0(w)-J_0(aw)=:H_a(w).
\]
We prove that \(H_a\) has infinitely many distinct zeros with positive real part and nonzero imaginary part.

### 2.1 A trigonometric limit has a strictly negative Laguerre defect

Set \(K=a^{-1/2}\) and
\[
 g_a(u)=\cos(u-\pi/4)-K\cos(au-\pi/4).
\]
At \(u_0=\pi/4\), put \(C=\cos((1-a)\pi/4)\). Direct differentiation gives
\[
 (g_a')^2-g_a g_a''=1+a-a^{-1/2}(1+a^2)C.
\]
This is strictly negative. To prove the required inequality, put \(v=\sqrt a\), \(\delta=1-a>0\). Then
\[
 \frac{1-\sqrt a(1+a)/(1+a^2)}{\delta^2}
 =\frac{v^2+v+1}{(1+v^4)(1+v)^2}\ge\frac38.
\]
The last step uses \(1+v^4\le2\) and \(4(v^2+v+1)-3(1+v)^2=(1-v)^2\ge0\). Meanwhile
\[
 C\ge1-\frac{\pi^2}{32}\delta^2>1-\frac38\delta^2.
\]
Consequently \(C>\sqrt a(1+a)/(1+a^2)\), as claimed.

The real entire function \(g_a\) has order at most one, since it is a linear combination of cosines. If all its zeros were real, Hadamard factorization with canonical factors of genus at most one would give, at any real \(u\) not a zero,
\[
 (g_a'/g_a)'(u)=-\sum_j (u-r_j)^{-2}\le0
\]
where the real zeros \(r_j\) are counted with multiplicity (including zero). The linear exponential factor has zero second logarithmic derivative, and the sum converges locally away from the zeros. This yields \((g_a')^2-g_ag_a''\ge0\); at a real zero the same inequality is immediate. The computed strict violation therefore proves that \(g_a\) has a nonreal zero.

### 2.2 Translating the limit into infinitely many Bessel zeros

Choose an increasing sequence of integers \(n_j\to\infty\) such that the distance of \(a n_j\) to the nearest integer tends to zero. For rational \(a\), take multiples of the denominator. For irrational \(a\), the pigeonhole approximation theorem supplies arbitrarily large such integers: among \(0,a,\ldots,Na\) modulo 1, two are at distance at most \(1/N\), and the resulting positive differences must be unbounded as \(N\to\infty\).

Set \(X_j=2\pi n_j\). The standard large-argument Bessel expansion (NIST DLMF 10.17.3 with the complex error bounds in 10.17(iv)) implies, uniformly on every compact set of \(u\in\mathbb C\),
\[
 \sqrt{\frac{\pi X_j}{2}}\,
 [J_0(X_j+u)-J_0(a(X_j+u))]
 \longrightarrow
 \cos(u-\pi/4)-a^{-1/2}\cos(au-\pi/4)=g_a(u).
\]
For clarity, the leading term for fixed \(u\) is
\(\sqrt{2/(\pi(X_j+u))}\cos(X_j+u-\pi/4)\); the error after scaling is \(O(X_j^{-1})\) uniformly on bounded \(u\). The analogous expansion holds for the second Bessel term because \(a>0\) is fixed. The phases converge by the choice of \(n_j\), and the square-root amplitude factors tend uniformly to 1 and \(a^{-1/2}\).

Let \(u_*\) be a nonreal zero of \(g_a\). Take a sufficiently small closed disk around \(u_*\) disjoint from the real axis with zero-free boundary. Rouché's theorem applied to this local uniform convergence supplies a zero of \(H_a\) in each translated disk \(X_j+D\) for all sufficiently large \(j\). Choose a subsequence making the translated disks pairwise disjoint. Their real parts tend to positive infinity and their imaginary parts are bounded away from zero. The corresponding values \(z=-w^2/4\) are distinct nonreal zeros of \(F_r\) (the squaring map is injective on the open right half-plane). This proves the analytic lemma, including \(r=0\).

## 3. Uniform conclusion for finite tableaux

If the stated threshold did not exist, take counterexamples with \(b_j\to\infty\), \(s_j\ge b_j\) and \(\epsilon b_j\le c_j\le b_j\), each with fewer than \(M\) nonreal conjugate pairs. Extract a subsequence with \(\rho_j\to r\in[0,1-\epsilon^2]\) (for \(\epsilon>1\) the assertion is vacuous). The analytic lemma gives \(M\) distinct zeros of \(F_r\) in the upper half-plane. Take pairwise disjoint small closed disks around these zeros contained in that half-plane with zero-free boundaries. The locally uniform convergence in Section 1 and Rouché's theorem give a zero of each rescaled finite tableau polynomial in each disk for all sufficiently large \(j\). Real coefficients yield the \(M\) distinct conjugate partners. This contradicts the counterexample sequence and proves the assertion.

## 4. Consequences and limits

* If \(h/b\le1-\eta\) for any fixed \(\eta>0\), the number of nonreal conjugate pairs tends to infinity uniformly in \(s\ge b\) as \(b\to\infty\).
* Every large connected two-row real-rooted sequence must have \(h/b\to1\). This is only a necessary condition; the exact discriminant classification in the structural manuscript already shows some near-full cases are not real-rooted.
* The theorem is asymptotic and non-effective in the threshold as stated. It does not settle the narrow-overlap-defect regime \(c=o(b)\), or give a rate of divergence.

## Sources and priority

Brändén, *Counterexamples to the Neggers–Stanley conjecture*, Electron. Res. Announc. AMS 10 (2004), 155–158, arXiv:math/0408312, proves the one-overlap case and unbounded numbers of nonreal roots for that family. The original universal question is thus resolved by prior work. The extension to positive overlaps occupying a fixed fraction of either row is not claimed in that theorem. A scoped search for skew ordinary-descent polynomial roots and differences of Bessel functions at different arguments did not find this extension; independent priority review remains necessary.

The only analytic external inputs are classical Hadamard factorization, Rouché's theorem and the standard Bessel asymptotic expansion: https://dlmf.nist.gov/10.17#E3 and https://dlmf.nist.gov/10.17.iv. The proof of the negative Laguerre defect and the recurrent-translation step above is explicit and requires no numerical root calculations.
