# Simultaneous fixed-gap finiteness by conjugate-root approximation

Agent 14, 15 Dec 2026. **Author-level theorem, independent review pending.** For every fixed pair of positive integers \(g,h\) with \(g\ne h\), there exist only finitely many positive signed coincidences of the MO 513860 fingerprint with \(l-k=g\) and \(r-s=h\), in either reflected orientation. The proof is unconditional but **ineffective**; it does not give a numerical degree cutoff or assert absence of non-neighbor collisions. Combined with the previous balanced-gap finiteness theorem (A16) and the elementary neighbor family, it proves that every fixed non-neighbor gap pair has a finite solution set. The high-reflected classification proved separately by explicit bounds and exact enumeration is stronger in its own orientation.

## 1. Two roots of one centered polynomial

Use the positive orientation of A49: \(b=s+1\ge2,\ j=k-1-r-s>0,\ h=r-s>0,\ g=l-k>0\), and \(q=x+s-l\ge k+1\). Put \(a=b+j=k-r,\ n=g+h\). Equality of the signed fingerprints requires \(n\) even. The exact factorial cancellations are
\[
(a)_n=(b)_h(k+1)_g,\qquad
(q+1)_n=(k+1)_g(q+l+1)_h,\qquad
k=a+b+h-1.
\]
Write the centered monic polynomial \(P_d(Z)=\prod_{i=0}^{d-1}(Z+i-(d-1)/2)\), and let
\[
 S=k+g/2,\quad A=a+(n-1)/2,\quad B=b+(h-1)/2,\quad Q=q+(n+1)/2 .
\]
Then \(A+B=S\), and both \(A\) and \(-Q\) are roots of the same polynomial
\[
 P_n(Z)-P_g(S+1/2)P_h(S-Z).
 \tag{1}
\]
Indeed \(P_n(A)=(a)_n,\ P_h(S-A)=(b)_h,\ P_g(S+1/2)=(k+1)_g\). At \(Z=-Q\), evenness of \(P_n\) and the identity \(S+Q=q+l+(h+1)/2\) give the second cancellation. No reflected gap assumption enters.

For fixed \(g,h\), unbounded solutions must have \(k\to\infty\) along a subsequence, since \(q+1<l(1+h/g)\) by the unique-crossing lemma and \(r,s\) are bounded for fixed \(k\). Hence \(S\to\infty\). Dividing (1), with \(Z=S z\), by \(S^n\) gives a polynomial analytic in \(u=1/S\) with expansion
\[
 F(z,u)= f(z)-\frac g2(1-z)^h u+O(u^2),
 \qquad f(z)=z^n-(1-z)^h .
 \tag{2}
\]
This follows because \(P_d\) has vanishing coefficient of \(Z^{d-1}\), and is valid uniformly on bounded \(z\)-sets.

The unique positive root \(\alpha\in(0,1)\) of \(f\) and the unique negative root \(\beta<-1\) are both simple. For the latter, set \(y=-z>0\): \(y^n/(1+y)^h\) increases strictly from zero to infinity, and is less than one at \(y=1\). The derivative at either root is \(f'(z)=z^{n-1}(n-gz)/(1-z)\ne0\). Since \(0<A/S<1\), every subsequential limit of \(A/S\) is \(\alpha\). Since \(-Q/S\le-1+o(1)\) and the crossing bound makes it bounded, its limit is \(\beta\). The analytic implicit function theorem applied to (2) therefore gives
\[
 A=S\alpha+c(\alpha)+O(S^{-1}),\qquad -Q=S\beta+c(\beta)+O(S^{-1}),
 \quad c(z)=\frac{g z(1-z)}{2(n-gz)} .
 \tag{3}
\]
In particular the two constant terms are algebraic; this is important, since a first-order error of merely \(O(1)\) would not suffice.

## 2. Rational independence of \(1,\alpha,\beta\)

Set \(d=\gcd(g,h)\), \(N=n/d,\ H=h/d,\ G=g/d\), so \(\gcd(N,H)=1\) and \(N=G+H\). As \(g\ne h\), \(N\ge3\). The positive root satisfies
\[
 F_P(\alpha)=0,\qquad F_P(z)=z^N-(1-z)^H.
\]
If \(N\) is even, the negative root also satisfies \(F_P(\beta)=0\), because the ratio of the two positive powers is one. If \(N\) is odd, it satisfies
\[
 F_N(\beta)=0,\qquad F_N(z)=z^N+(1-z)^H.
\]
Here the negative sign of \(\beta^N\) selects the negative \(d\)-th root; the original evenness of \(n\) then implies \(d\) even.

We use only Ljunggren's classical trinomial irreducibility theorem: for \(N>H>0\), a monic trinomial \(w^N\pm w^H\pm1\) is a product of its cyclotomic factors and one irreducible noncyclotomic factor (when the latter is nonconstant). No explicit sign classification from that theorem is needed.

For a root \(z\) of \(F_P\), choose integers \(u,v\) with \(uH+vN=1\), and put \(w=z^u(1-z)^v\). The equation \(z^N=(1-z)^H\) gives \(w^H=z,\ w^N=1-z\), so \(w^N+w^H-1=0\). Conversely \(z=w^H\) gives the inverse map. The two roots generate the same number field. For a root \(z\) of \(F_N\) when \(N\) is odd, use \(y=-z\) and the identical construction from \(y^N=(1+y)^H\); the corresponding trinomial is \(w^N-w^H-1\), and \(z=-w^H\). In either case a cyclotomic root \(w\) gives \(|z|=|1-z|=1\), hence \(z=\exp(\pm i\pi/3)\). Conversely such a \(z\) satisfying the equation yields a root of unity \(w\) by the Bezout construction. These two exceptional roots occur together. All other roots form the single irreducible noncyclotomic factor after transport. Indeed the two transformations are rational and bijective, so preserve Galois orbits. The real roots under consideration are not cyclotomic. Both equations are squarefree: a multiple root would have \(z=N/G>1\), for which \(z^N>|1-z|^H\).

The two possible cyclotomic roots satisfy \(1-z=z^{-1}\). Thus they occur for \(F_P\) precisely if \(N+H\equiv0\pmod6\), and for \(F_N\) precisely if \(N+H\equiv3\pmod6\). In particular at most one polynomial has the quadratic exceptional factor, and in that case the real-root degrees are \(N\) and \(N-2\). For even \(N\), coprimality forces \(H\) odd, so \(N+H\) odd and \(F_P\) is irreducible of degree \(N\).

Suppose now that \(1,\alpha,\beta\) are rationally dependent. Since the real-root degrees are at least two (the smallest odd case \(N=3\) has no exceptional factor), this means \(\beta=a_0+c_0\alpha\) for rational \(a_0,c_0\), with \(c_0\ne0\).

**Even \(N\).** Both are distinct conjugate roots of the irreducible \(F_P\). The map \(\alpha\mapsto\beta\) is an automorphism of \(\mathbb Q(\alpha)\) because the affine relation implies equality of the two fields. Finite order of the automorphism forces \(c_0=\pm1\). If \(c_0=1\), iteration forces \(a_0=0\), impossible since the roots differ. Hence \(c_0=-1\); the root set of \(F_P\) would be invariant under reflection about \(a_0/2\), which by the sum of roots equals the mean root.

If \(G\ge2\), the mean root is zero and \(F_P(z)=z^N-(1-z)^H\) is not an even polynomial. If \(G=1\), then \(H=N-1\) is odd and \(F_P(z)=z^N+(z-1)^{N-1}\), with mean root \(-1/N\). The coefficient of \(y^{N-3}\) in \(F_P(y-1/N)\) is
\[
 -\binom N3 N^{-3}+\binom{N-1}{2}(1+1/N)^2>0
\]
for \(N\ge4\). Because \(N-3\) is odd, the centered polynomial is not even, again impossible. This also explains precisely why the reduced balanced case \(N=2\) is not handled by this proof.

**Odd \(N\).** If exactly one of \(F_P,F_N\) has the quadratic exceptional factor, \(\alpha,\beta\) have different degrees, impossible under an invertible rational affine relation. Otherwise both are irreducible. If \(G\ge2\), both root sums are zero, so \(a_0=0\). Their monic polynomials must satisfy \(F_N(c_0 z)=c_0^N F_P(z)\); comparing constant coefficients gives \(c_0^N=-1\), hence \(c_0=-1\). Comparing the remaining terms gives \((1+z)^H=(1-z)^H\), impossible.

If \(G=1\), then \(H=N-1\) is even. For \(F_P\) the coefficients of \(z^{N-1},z^{N-2}\) are \(-1,H\); for \(F_N\) they are \(1,-H\). Newton's identities give respectively the centered sums of squares of the complex roots (algebraic squares, not absolute squares)
\[
 \sum (z_i-\bar z)^2=1-2H-1/N<0,\qquad
 \sum (w_i-\bar w)^2=1+2H-1/N>0,
\]
where the bars denote arithmetic means. An affine rational map of the root sets would multiply the first quantity by \(c_0^2>0\), not change its sign. Contradiction.

Thus \(1,\alpha,\beta\) are linearly independent over \(\mathbb Q\) in all fixed unequal-gap cases.

## 3. Schmidt Subspace Theorem

Use the integer vector
\[
 \mathbf v=(K,U,V,W)=(2S,\,2A,\,-2Q,\,1).
\]
By (3),
\[
 U-\alpha K-2c(\alpha)W=O(K^{-1}),\qquad
 V-\beta K-2c(\beta)W=O(K^{-1}).
\]
The four forms
\[
 K,\quad U-\alpha K-2c(\alpha)W,\quad V-\beta K-2c(\beta)W,\quad W
\]
are linearly independent (triangular coefficient matrix of determinant one), with real algebraic coefficients. Their product in absolute value is \(O(K^{-1})\), and the vector norm is comparable with \(K\). For all sufficiently large \(K\) the product is at most \(\|\mathbf v\|^{-1/2}\).

Schmidt's Subspace Theorem puts such vectors in finitely many proper rational linear subspaces of \(\mathbb Q^4\). If infinitely many collisions existed, one such subspace would contain infinitely many of them with \(K\to\infty\). Choose a nonzero rational linear relation \(e_1K+e_2U+e_3V+e_4W=0\) holding in that subspace. Dividing by \(K\) and taking the limit gives \(e_1+e_2\alpha+e_3\beta=0\). The independence proved in section 2 forces \(e_1=e_2=e_3=0\), and \(W=1\) then forces \(e_4=0\), a contradiction.

This proves fixed unequal-gap finiteness. For balanced \(g=h\ge2\), A16's [prime interval theorem](balanced-prime-obstruction-agent16.md) already gives unconditional finiteness of the entire balanced positive-anchor problem. The neighbor \(g=h=1\) is intentionally excluded. Neither this non-effective argument nor the balanced result is a uniform finite cutoff for all varying gaps.

## 4. References and checkable auxiliary algebra

* W. Ljunggren, *On the irreducibility of certain trinomials and quadrinomials*, Math. Scand. 8 (1960), 65–70, DOI 10.7146/math.scand.a-10593, first-page corollary for trinomials. Only the single irreducible noncyclotomic factor theorem is used; the exact cyclotomic criterion above is derived directly, avoiding the incorrect signs in some published explicit factor classifications. See also Koley and Reddy, arXiv:1907.03959 (2019), introduction/Theorem 1.
* W. M. Schmidt, *Linear forms with algebraic coefficients. I*, J. Number Theory 3 (1971), 253–277; standard Subspace Theorem form in J.-H. Evertse, [Diophantine approximation, Chapter 7](https://www.math.leidenuniv.nl/~evertse/dio17-7.pdf), Theorem 7.1. The proof of the theorem is ineffective and the present argument inherits this limitation.
* [A49 positive-anchor reduction](positive-anchor-reduction-agent49.md) and [weighted transfer](weighted-transfer-agent14.md) for exact identities and crossing bounds. The new input is the shared centered polynomial, second-order inhomogeneous approximation, and rational-independence lemma for its two real limiting roots, not another enumeration of the earlier fixed-gap Runge cases.

Companion [symbolic regression script](../sims/fixed_gap_subspace14.py) checks the centering identities, first-order coefficient expansion, and the affine-obstruction coefficient formulas on an exact finite grid; the external theorems and all-gap proof are not formalized by that script. No original problem count.
