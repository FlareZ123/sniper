# Arbitrary-frequency three-term Laurent potentials: complete universal-kernel classification

**Status:** Author-level complete analytic/combinatorial theorem; independent review and external priority not yet assessed. Companion to the bilateral recurrence problem and the [general Laurent resonance theorem](large-exceptional-laurent-agent46.md), not a new counted original problem.

## Theorem

Let \(V(z)=v_0+\sum_{s\in S}v_s z^s\), where \(S\subset\mathbb Z\setminus\{0\}\), \(|S|\le3\), and all \(v_s\) for \(s\in S\) are nonzero complex numbers. Consider the literal recurrence
\[
n(n+k)a_n+v_0a_n+\sum_{s\in S}v_sa_{n-s}=0,\qquad n\in\mathbb Z,
\]
with a nonzero bilateral \(\ell^2\) solution defining an exceptional parameter \(k\).

Every \(k\) in the sector \(0\le\arg k<\pi\) is exceptional if and only if \(v_0=0\) and \(S\) is one-sided (all positive or all negative, including empty). In this case every complex \(k\) is exceptional.

More precisely, if \(v_0=0\) and \(S\) is mixed-sign, let \(\ell\) be the shortest positive zero-sum length of a multiset from \(S\). The first nonzero Riccati mean has index either \(2\ell-1\) or \(2\ell+1\). The former always occurs if the shortest zero-sum multiset is unique. In either case the general Laurent resonance theorem classifies every sufficiently large exceptional parameter, with one simple exception near each large signed integer and no others. There is no bound on the frequencies in this theorem.

The new issue is exact cancellation between several shortest-return monomials. It is settled by a simple-root theorem for their coefficient polynomial and the next nonzero derivative contribution.

## 1. Two leading potentially nonzero means

Use the convention of the [bandwidth-three theorem](laurent-band3-agent46.md):
\[
w_1=-V,\quad w_{j+1}=-\delta w_j-\sum_{a+b=j,\ a,b\ge1}w_aw_b,\quad
H_j=[w_j]_0,\quad\delta=z\,d/dz.
\]
It follows from \(kw+w^2+\delta w+V=0\) and the Fourier gauge \(f'/f=iw\). The general Laurent theorem applies if some \(H_N\ne0\); the signed displacement coefficient is \(-H_N\).

Since \(H_1=-v_0\), suppose \(v_0=0\). A monomial of degree \(h\) in potential factors and total derivative order \(d\) belongs to index \(2h-1+d\) (induction in the recurrence). Its constant term vanishes when \(h<\ell\), even with derivatives, because the Fourier frequencies do not change under differentiation. Consequently \(H_j=0\) for \(j<2\ell-1\), and
\[
H_{2\ell-1}=-C_{\ell-1}[V^\ell]_0,
\]
with \(C_{\ell-1}>0\) the Catalan number. This suffices when the minimum return multiset is unique.

We need a precise formula for the next odd mean if no multiset of length \(\ell+1\) has sum zero. Introduce a formal derivative-counting variable \(\varepsilon\) in \(kw+w^2+\varepsilon\delta w+V=0\). Let \(W_i\) be the coefficient of \(\varepsilon^i\), as a formal series in \(k^{-1}\). Put \(R=k(1-4V/k^2)^{1/2}\) with its indicated formal branch. At derivative orders zero, one and two:
\[
W_0=(-k+R)/2,\qquad
RW_1=-\delta W_0,\qquad
RW_2=-\delta W_1-W_1^2.
\]
Since \(\delta W_0=-\delta V/R\), this gives
\[
W_1=\frac{\delta V}{R^2},\qquad
W_2=-\frac{\delta^2V}{R^3}-5\frac{(\delta V)^2}{R^5}.
\]
The mean of a total derivative is zero. Applying this to \(\delta((\delta V)/R^3)\), using \(\delta R^{-3}=6\delta V/R^5\), yields
\[
[W_2]_0=[(\delta V)^2/R^5]_0.
\]
This formal coefficient calculation needs no analytic convergence. The coefficient of \(V^{\ell-2}k^{-(2\ell+1)}\) in \(R^{-5}\) is
\[
B_\ell=\frac{4^{\ell-2}(5/2)_{\ell-2}}{(\ell-2)!}>0
\qquad(\ell\ge2),
\]
where \((a)_n=a(a+1)\cdots(a+n-1)\) and \((a)_0=1\). At index \(2\ell+1\), contributions with fewer than \(\ell\) factors have zero mean; contributions of degree \(\ell+1\) also vanish by the assumed length gap; degree \(\ell\) has exactly two derivatives. We conclude
\[
H_{2\ell+1}=B_\ell[V^{\ell-2}(\delta V)^2]_0. \tag{1}
\]

## 2. Shortest multisets and the length gap

With a mixed-sign set of three frequencies, reflect them if needed and write
\[
V=a z^p+b z^q+c z^{-r},\qquad 0<p<q,\ r>0,\quad abc\ne0.
\]
The reflection just replaces \(k\) by \(-k\) in the recurrence; alternatively the even-index derivative counts in the two odd means are unchanged.

Let \(i,j,h\ge0\) count the three frequencies in a multiset of length \(L>0\). Its sum is zero iff
\[
i+j+h=L,\qquad (p+r)i+(q+r)j=rL.
\]
In every such solution \(h>0\). Put \(g=\gcd(p+r,q+r)\), \(d=\gcd(g,r)\). Every admissible positive length is a multiple of \(g/d\). Also
\(\ell\le(p+r)/\gcd(p,r)\), using only \(p,-r\).

Suppose there is more than one solution at \(L=\ell\). The differences of two \((i,j)\) solutions are multiples of \((A,-B)\), where
\[
A=(q+r)/g,\quad B=(p+r)/g,\quad C=A-B=(q-p)/g>0.
\]
If \(g=d\), then \(g\mid p,r\), so \(\ell\le(p+r)/g=B<A\), whereas two different solutions have \(i\)-coordinates separated by at least \(A\). This is impossible since \(0\le i<\ell\). Thus \(g/d\ge2\), and **no zero-sum multiset of length \(\ell+1\) exists**. Formula (1) is applicable in every multiple-minimum case.

All solutions at \(L=\ell\) can be enumerated as a consecutive integer interval:
\[
(i_t,j_t,h_t)=(i_0-At,j_0+Bt,h_0+Ct),\qquad t=0,\ldots,M.
\]
Choose \(t=0\) with maximal \(i\); \(M\ge1\) in the multiple-minimum case. Because the feasible set is the intersection of linear nonnegativity inequalities, all intervening integer values are feasible. At the two endpoints:
\[
i_M<A,\qquad j_0<B\ \text{or}\ h_0<C.
\]
Indeed, if \(i_M\ge A\) then \(t=M+1\) is feasible. If both \(j_0\ge B\) and \(h_0\ge C\), then \(t=-1\) is feasible. Nonnegative solutions of positive length automatically have \(h>0\), so no extra strict constraint was omitted.

## 3. An elementary factorial-polynomial simple-root lemma

For \(\alpha>0\), define the coefficient multiplier
\[
T_\alpha\left(\sum_{t=0}^M u_t x^t\right)
=\sum_{t=0}^M\frac{u_t}{(\alpha)_t}x^t.
\]
It takes any real polynomial of degree \(M\ge1\) whose roots are strictly negative to a polynomial whose roots are strictly negative **and simple**.

Here is a self-contained proof. For \(s>0\), let \(E_s=1+s^{-1}x\,d/dx\). After putting \(x=-y\), this acts on a polynomial \(P(y)\) with positive real roots by \(s^{-1}y^{1-s}(y^sP(y))'\). If the distinct positive roots of \(P\) are \(y_1<\cdots<y_h\), with multiplicities \(m_i\), the derivative has multiplicity exactly \(m_i-1\) at \(y_i\) when \(m_i\ge2\), and by Rolle's theorem at least one root in each of \((0,y_1),(y_1,y_2),\ldots,(y_{h-1},y_h)\). This uses continuity at zero of \(y^sP(y)\), which vanishes there. These account for \(M\) roots counting multiplicity; \(E_sP\) has degree \(M\) and nonzero constant coefficient, so there are no others. Each interval root is simple, and the maximum multiplicity drops by at least one until all roots are simple.

The multiplier \(T_\alpha\) itself preserves strictly negative real roots by the finite-product limit
\[
\prod_{j=0}^{m-1}\left(1+\frac{t}{\alpha+j}\right)m^{-t}
=\frac{(\alpha+m)_t}{m^t(\alpha)_t}\longrightarrow\frac1{(\alpha)_t}.
\]
The left side is a composition of \(E_{\alpha+j}\) and positive variable scaling. Coefficient convergence preserves real nonpositive roots in fixed degree, and the nonzero constant and leading coefficients exclude zero roots or degree loss. To obtain simplicity without any strictness assertion about this limit, use the exact multiplier identity
\[
T_\alpha=E_\alpha T_{\alpha+1}.
\]
Iterating \(M\) times expresses \(T_\alpha\) as \(M\) successive positive Euler multipliers applied to \(T_{\alpha+M}\), which already preserves the strictly negative roots. The Rolle argument proves simplicity. Reversed multipliers \(u_t\mapsto u_t/(\beta)_{M-t}\), \(\beta>0\), have the same property by reciprocating the polynomial before and after the operation.

Now consider the positive-coefficient polynomial
\[
P(x)=\sum_{t=0}^M
\frac{\ell!}{(i_0-At)!(j_0+Bt)!(h_0+Ct)!}x^t.
\]
For integers \(J\ge0\), \(D\ge1\),
\[
(J+Dt)!=J!D^{Dt}\prod_{u=1}^{D}((J+u)/D)_t.
\]
Apply it to \(j_t,h_t\) and to \(i_t=i_M+A(M-t)\). The endpoint inequalities guarantee a parameter 1 among the forward factors (from \(j_0<B\) or \(h_0<C\)) and among the reversed factors (from \(i_M<A\)). Extract those \(t!\) and \((M-t)!\); the coefficients of \(P\) are now a positive constant times
\[
\binom Mt \rho^t
\prod_{\alpha\in\mathcal A}\frac1{(\alpha)_t}
\prod_{\beta\in\mathcal B}\frac1{(\beta)_{M-t}},\qquad \rho>0,
\]
where every parameter is positive. There are \(A+B+C-2=2A-2\ge2\) remaining factors, since \(A>B\ge1\). Thus \(P\) is obtained from \((1+x)^M\) by positive scaling and at least one of the forward or reversed multipliers, proving that **all its roots are simple strictly negative real numbers**.

## 4. A cancellation forces a repeated root

The first potentially nonzero mean is proportional to
\[
[V^\ell]_0=a^{i_0}b^{j_0}c^{h_0}P(\tau),\qquad
\tau=b^B c^C/a^A\ne0.
\]
For each multiset indexed by \(t\), let
\[
Q_t=p^2i_t+q^2j_t+r^2h_t=Q_0+Dt,\qquad
D=-Ap^2+Bq^2+Cr^2
=\frac{(q-p)(p+r)(q+r)}g>0.
\]
The coefficient of its monomial in \([V^{\ell-2}(\delta V)^2]_0\) equals its coefficient in \([V^\ell]_0\) times
\[
-\frac{Q_t}{\ell(\ell-1)}.
\]
To see this, regard the \(\ell\) individual frequencies as labelled, then mark the two differentiated factors. Average their product over all ordered pairs of distinct positions. Since their total frequency is zero, the sum of those products is \(-Q_t\), proving the displayed ratio also when some frequencies repeat.

Therefore
\[
[V^{\ell-2}(\delta V)^2]_0
=-\frac{a^{i_0}b^{j_0}c^{h_0}}{\ell(\ell-1)}
\bigl(Q_0P(\tau)+D\tau P'(\tau)\bigr).
\]
If \(H_{2\ell-1}=0\), then \(P(\tau)=0\). If also \(H_{2\ell+1}=0\), equation (1) and the nonzero factors would force \(P'(\tau)=0\). This contradicts the simple-root lemma, including for arbitrary nonreal coefficients. Hence one of these two odd means is nonzero. The earlier Laurent resonance theorem shows that the first nonzero mean is odd, so these exhaust the possibilities for its index. The unique-minimum and two-term cases were already settled by the nonzero single multinomial term.

## 5. Conclusion and scope

If \(v_0\ne0\), \(H_1\ne0\). If \(v_0=0\) and a support of size at most three is mixed, Sections 1–4 produce a nonzero mean; the general Laurent theorem excludes all large parameters away from the integer disks and classifies the ones in the disks. If \(v_0=0\) and the support is one-sided, the downward recurrence in Section 4 of the [bandwidth-three theorem](laurent-band3-agent46.md) works without a bound on the largest shift and includes integer resonances. It gives a nonzero square-summable sequence for all \(k\).

This is a full classification for three nonzero Fourier frequencies of arbitrary magnitudes and signs, including all exact cancellations. It uses no numerical tests or finite frequency cutoff. The remaining general finite Laurent problem involves four or more frequencies with several independent zero-sum coefficient ratios. A complete Lean formalization of the analytic and real-rootedness arguments is not claimed.
