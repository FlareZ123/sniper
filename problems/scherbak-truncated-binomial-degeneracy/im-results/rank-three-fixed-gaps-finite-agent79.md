# Finite-exception theorem for fixed-gap rank-three Scherbak flags

Agent 79, 2026-12-15. **Author-level new theorem; independent review and external novelty assessment pending.** Unlike an ambient-degree or index cutoff, this proves finiteness of the entire possible counterexample set for infinitely many fixed gap patterns. No original count increment. The broad original §6.1 question is distinct.

## Statements

Fix positive integer gaps \(L=b-a\), \(M=c-b\), and integer ambient degree \(d>c\). Define the degree-\((L+M-2)\) polynomial
\[
 K_{L,M}(w)=\frac{M-(L+M)w^L+Lw^{L+M}}{(1-w)^2}.
\]
Define the open domain
\[
 \Omega=\{w\in\mathbb C:\exists\,0\le\eta<1\ \forall s\ge0,\quad |1+ws|\le e^{\eta s}\}.
\]
**Theorem.** If every root of \(K_{L,M}\) belongs to \(\Omega\), there are only finitely many integer flags \((a,a+L,a+L+M,d)\), \(0\le a\), with a rank-three ordinary triple obstruction. In fact there is an index threshold depending only on \(L,M\), beyond which **all** ambient degrees are excluded.

This applies to:
- every \(L,M\ge1\) with \(M\mid L\), including all equal-gap families of arbitrary size;
- every fixed \(L\ge2,M=2\), including odd \(L\);
- every pair \(2\le L,M\le13\), by exact finite algebraic certificates of the limiting-root condition.

The following separate statement is unconditional in the gaps: for every fixed \(L,M\) and fixed integer \(q=d-b>M\), all sufficiently large first indices \(a\) are excluded. Its proof uses the Hermite–Lindemann theorem. The thresholds in this manuscript are existence thresholds, not explicit numerical cutoffs. The result does not assert that the finite exceptional sets are empty.

## 1. Weighted block equations, scaled sections

Let \(P_m(x)=\sum_{j=0}^m\binom dj x^j\), \(B_m=\binom{d-1}{m}\), and \(t=1/x\). Use the established reduction to \(S_a(t)=S_b(t)=S_c(t)\), with \(R_m=t^m P_m(1/t)/B_m=1+(1+t)S_m\) and ordinary \(t\ne0,-1\). Common \(R\) cannot be zero: if \(P_a,P_b\) have a common nonzero root, so do \(P_a\) and \(P_b-P_a\) divided by its lowest power of \(x\), contrary to their disjoint coefficient-ratio annuli (the consecutive binomial ratios \(j/(d-j+1)\) strictly increase). Constant-polynomial cases are immediate. This also proves the separate pair-root exclusion. At \(t=0,-1\) the normalized values are strictly increasing in \(m\).

The elementary identity
\[
 (1+x)P_m'(x)-dP_m(x)=-d B_m x^m
\]
gives the common logarithmic derivative \(\lambda=xP_m'/P_m=d(1-1/R)/(1+t)\) for \(m=a,b,c\). Subtracting the three equalities \(\lambda P_m=xP_m'\) yields the vanishing weighted sums over \([0,a],[a+1,b],[b+1,c]\). Set
\[
 q=d-b,\quad Q=d-a+1=q+L+1,\quad w=at/Q,\quad \ell=\lambda-a.
\]
We only need \(a>0\) for the asymptotic analysis. Reverse the first section:
\[
 C_{a,Q}(w)=\frac{P_a(x)}{\binom da x^a}
 =\sum_{j=0}^a\frac{(a)_{\underline j}}{a^j}\frac{Q^j}{(Q)^{\overline j}}w^j.
\]
The two later reversed blocks have degree \(L-1,M-1\), respectively:
\[
 G(w)=\sum_{j=0}^{L-1}\frac{(b)_{\underline j}}{a^j}
              \frac{Q^j}{(q+1)^{\overline j}}w^j,\quad
 H(w)=\sum_{j=0}^{M-1}\frac{(c)_{\underline j}}{a^j}
              \frac{Q^j}{(q-M+1)^{\overline j}}w^j.
\]
Here falling/rising factorials start with value 1 for \(j=0\). The three weighted equations are exactly
\[
 \ell=-wC'/C,\qquad
 (\ell-L)G+wG'=0,\qquad
 (\ell-L-M)H+wH'=0. \tag{1}
\]
The first denominator is nonzero at any obstruction by the pair-root argument. Eliminating \(\ell\) without dividing either later block yields
\[
 K_{a,q}(w)= MGH+w(G'H-H'G)=0. \tag{2}
\]
Its degree is \(L+M-2\), leading coefficient \(L\) times the product of the two leading coefficients, and constant \(M\). If the degree is zero, there is no obstruction.

## 2. Simultaneously large \(a,q\)

For fixed \(L,M\) as both \(a,q\to\infty\), the later-block coefficients tend to 1. Hence \(G\to G_L=1+w+\cdots+w^{L-1}\), \(H\to G_M\) and \(K_{a,q}\to K_{L,M}\) coefficientwise. The geometric-sum derivative identity gives precisely the displayed trinomial quotient. Its degree and leading coefficient are unchanged, its constant is nonzero, and \(K_{L,M}(1)=LM(L+M)/2>0\). Polynomial root bounds and compactness imply that along any sequence of hypothetical obstructions a subsequence of \(w\)'s tends to a root \(\xi\) of \(K_{L,M}\).

The first section has the exact beta-integral representation
\[
 C_{a,Q}(w)=\frac{Q-1}{Q}\int_0^Q(1-v/Q)^{Q-2}(1+wv/a)^a\,dv.
\]
This follows by binomial expansion and beta integration term by term. Suppose \(\xi\in\Omega\). If \(|1+\xi s|\le e^{\eta s}\) with \(0\le\eta<1\), then for any nearby \(w\),
\[
 |1+ws|\le e^{\eta s}(1+|w-\xi|s)\le e^{(\eta+|w-\xi|)s}.
\]
Thus choose a uniform \(\eta'<1\) valid along the subsequence. The density factor is at most \(\exp(-(1-2/Q)v)\) on \(0\le v\le Q\); extend by zero outside. The integrands for \(C,C'\) are dominated by \(e^{-\delta v},v e^{-\delta v}\), respectively, for a fixed \(\delta>0\) and sufficiently large \(a,Q\). Indeed the derivative of \((1+wv/a)^a\) is \(v(1+wv/a)^{a-1}\). Pointwise these integrands converge to \(e^{-(1-\xi)v},v e^{-(1-\xi)v}\). Dominated convergence therefore gives
\[
 C_{a,Q}(w)\to(1-\xi)^{-1},\qquad C'_{a,Q}(w)\to(1-\xi)^{-2},\qquad
 \ell\to-\xi/(1-\xi).
\]
But the middle equation of (1) at the limit gives
\[
 \left(-\frac{\xi}{1-\xi}-L\right)G_L(\xi)+\xi G_L'(\xi)
 =-\frac{L}{1-\xi}\ne0.
\]
The identity holds even when \(G_L(\xi)=0\), by expanding \(G_L=(1-w^L)/(1-w)\). This contradicts the middle weighted equation. The limit argument is uniform over all relative growth rates of \(a\) and \(q\).

## 3. Fixed ambient excess \(q\): transcendence eliminates the other asymptotic regime

Now fix the integer \(q>M\) and let \(a\to\infty\). Then \(Q=q+L+1\) is fixed. The same coefficientwise convergence in (2) gives a nonzero limiting polynomial of the same degree, with rational coefficients and nonzero constant \(M\). Thus any hypothetical sequence of obstructions has a subsequence with \(w\to\xi\ne0\), where \(\xi\) is algebraic. The later-block polynomials tend to
\[
 G_\infty(w)=\sum_{j=0}^{L-1}\frac{Q^j}{(q+1)^{\overline j}}w^j,\quad
 H_\infty(w)=\sum_{j=0}^{M-1}\frac{Q^j}{(q-M+1)^{\overline j}}w^j .
\]
They cannot both vanish at \(\xi\). If both have positive degree, Eneström–Kakeya puts their root moduli respectively in \([(q+1)/Q,(q+L-1)/Q]\) and \([(q-M+1)/Q,(q-1)/Q]\), disjoint; otherwise one is a nonzero constant.

The first sections and their derivatives converge uniformly on compact \(w\)-sets to the entire function
\[
 F_Q(w)=\sum_{j=0}^\infty \frac{Q^j}{(Q)^{\overline j}}w^j
  =(Q-1)!\,z^{1-Q}\left(e^z-\sum_{j=0}^{Q-2}z^j/j!\right),\quad z=Qw .
\]
Indeed the falling-factorial factor in \(C_{a,Q}\) lies between 0 and 1 and tends to 1 coefficientwise, with the displayed entire series providing uniform absolute majorants also for derivatives. At the nonzero algebraic \(\xi\), \(z=Q\xi\) is nonzero algebraic. By Hermite–Lindemann, \(e^z\) is transcendental, so \(F_Q(\xi)\ne0\). In fact
\[
 -\xi F'_Q(\xi)/F_Q(\xi)=
 Q-1-z-\frac{z^{Q-1}}{(Q-2)!\bigl(e^z-\sum_{j=0}^{Q-2}z^j/j!\bigr)}
\]
is transcendental: the fraction has nonzero algebraic numerator and transcendental denominator. Yet by (1), at least one of the later-block equations expresses this limiting \(\ell\) as an algebraic number, since at least one of \(G_\infty(\xi),H_\infty(\xi)\) is nonzero. Contradiction.

This proves eventual exclusion for fixed \(q,L,M\), without any limiting-root domain hypothesis. Integrality of \(q\) is essential for the exponential-polynomial expression.

## 4. Finiteness of all possible exceptional flags

For fixed \(L,M\) satisfying the domain condition, an unbounded sequence of first indices would have either a subsequence with \(q\to\infty\) (section 2) or an infinite subsequence with a fixed integer \(q\) (section 3), both impossible. Hence all first indices of potential exceptions are bounded.

For each fixed \(a,b,c\), only finitely many ambient degrees can be exceptional, as established more strongly by [A94's resultant factorization](rank-three-resultant-sieve-agent94.md). A short nonvanishing proof suffices here. Put \(D_m=\prod_{j=1}^m(d-j)\), \(Q_m=m!\sum_{j=0}^{m-1}\binom{d-1}{j}t^{m-1-j}\) (and \(D_0=1,Q_0=0\)), so \(S_m=Q_m/D_m\). The first and second differences have polynomial numerators \(A=Q_b-(D_b/D_a)Q_a\), \(B=Q_c-(D_c/D_b)Q_b\). At the specialization \(d=c\), \(B=c!(1+t)^{c-1}\), while \(A(c,-1)=D_b(c)(b-a)/(c-1)\ne0\) by \(S_m(-1)=m/(d-1)\). Their leading \(t\)-coefficients are nonzero constants. Therefore \(\operatorname{Res}_t(A,B)\) is not identically zero, and only finitely many integer \(d>c\) can be zeros. Combining the finitely many first indices with this finite-ambient fact completes the theorem.

## 5. Infinite classes of gaps with the domain condition

The domain contains every \(|w|\le1,w\ne1\). More generally if \(\Re w<1\) and \(|w|<\sqrt2\), choose \(0\le\eta<1\) with \(\eta\ge\Re w, |w|/\sqrt2\). Then
\[
 |1+ws|^2\le 1+2\eta s+2\eta^2s^2\le e^{2\eta s}.
\]
It also contains \(\Re w\le0, |w|<2\), since \(\log(1+u^2)\le u\) for \(u\ge0\), proved by differentiating \(u-\log(1+u^2)\).

If \(L=kM\), the trinomial numerator factors as
\[
 M(1-w^M)^2(1+2w^M+\cdots+k w^{(k-1)M}).
\]
The latter polynomial in \(w^M\) has all roots strictly inside the unit disk by Eneström–Kakeya (when \(k=1\) it is constant). After removing \((1-w)^2\), all roots are in the closed unit disk except 1. Thus all fixed multiples and equal gaps satisfy the criterion.

For every fixed \(L\ge2,M=2\), even \(L\) is already covered. For odd \(L\ge3\), the trinomial \(P=M-(L+M)w^L+Lw^{L+M}\) has precisely one root outside the unit circle, which is negative real. In general, writing \(g=\gcd(L,M)\), its unit-circle roots are exactly the \(g\)-th roots of unity, all double: equality in the triangle inequality forces \(w^L=w^M=1\), and the second derivative is nonzero there. For \(\epsilon>0\), \(P_\epsilon=(1-\epsilon)(M+Lw^{L+M})-(L+M)w^L\) has exactly \(L\) roots inside the circle by strict Rouché. Each double boundary root \(\zeta\) of \(P\) gives one root inside and one outside for small \(\epsilon\): in the real radial variable \(w=\zeta(1+h)\), the constant term is \(-\epsilon(L+M)\) and the quadratic coefficient at \(\epsilon=0\) is \(LM(L+M)/2\); the values at \(h=\pm C\sqrt{\epsilon}\) are positive for sufficiently large fixed \(C\), so there are two real radial roots straddling zero. Root continuity accounts for exactly two roots near \(\zeta\). Hence the original trinomial has \(L-g\) strictly interior roots, \(M-g\) strictly exterior roots and \(2g\) boundary roots. For odd \(L,M=2\), the unique exterior root is real by conjugation and cannot exceed 1 on the positive axis, since \(P(1)=0\) and \(P'(w)>0\) for real \(w>1\). Its modulus satisfies
\[
 |w|^2\le 1+4/L<4
\]
by rearranging the trinomial equation. Thus this root belongs to the left-half-plane part of \(\Omega\); all others after removal of \(w=1\) belong to its unit-disk part. This proves the claimed infinite class.

## 6. Exact additional finite-gap certificates

For all \(2\le L,M\le13\), the domain condition is certified by the [standalone exact rational checker](../sims/check_rank3_fixed_gaps_agent79.py). It uses only integer coefficients, rational Routh arrays (the classical strict Routh–Hurwitz criterion), and strict Schur transforms. For \(|w|>1\) the trinomial equation gives the simple bound \(|w|^M<1+2M/L\); hence \((L+2M)^2\le2^M L^2\) certifies \(|w|<\sqrt2\) for every root. When needed, the checker instead proves the stronger disk bound \(|w|<7/5\) by Schur. The Routh test of \(K_{L,M}(1+z)\) certifies \(\Re w<1\). The case (2,3) uses a strict left-half-plane Routh test and \(|w|<2\); the case (2,4) follows directly from \(K_{2,4}=2(w+1)^2(w^2+2)\). The checker verifies the exact trinomial-quotient and shift identities. It certifies 112 pairs by the shifted half-plane/disk test, 30 by the infinite multiple/last-two theorems, one by the left-half-plane/disk test, and one by the explicit factorization, totaling 144 fixed gap patterns. These are certificates on the **limiting** polynomial only; the uniform all-ambient finiteness statement follows from the preceding analytic and transcendence arguments.

## Frontier and limitations

This theorem substantially changes the residual search geometry: every fixed equal-gap family, every fixed last-gap-two family, and many other fixed-gap families have only a finite set of possible degeneracies over all integer first indices and ambient degrees. It does not give a practical uniform cutoff or prove that these sets are empty. In particular gap-(2,3) is now known to have only finitely many possible flags but is not fully settled by this result. The full gap-(2,2), (3,2), (3,3) and first-index-two last-gap-two exclusions are proved separately. The transcendence step is classical, not Lean-formalized; the finite gap root certificates are reproducible exact arithmetic. No assertion is made for patterns failing the sufficient domain test.
