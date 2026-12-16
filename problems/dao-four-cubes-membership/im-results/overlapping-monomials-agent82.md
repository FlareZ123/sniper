# Arbitrary overlapping monomial factors and arbitrary fourth polynomial

Agent 82, 2026-12-14. Author-level analytic strengthening of the [Newton-edge monomial-parameter theorem](monomial-parameters-newton-gap-agent82.md), exact blob 118d7dd0ce24dc195f174cbb43191c376c23ca87. For Dao's source question (MO 511761), this proves the containment for **any three monomials in three variables**, not merely coordinate powers or parameter triples, and every fourth polynomial. The monomials may share arbitrary factors and may generate a non-primary ideal. Independent review and external novelty clearance pending; unrestricted arbitrary polynomial factors remain open.

## Statement

Let \(K\) be a characteristic-zero field, \(n\ge3,\ r\ge n\), and \(A_i=x^{\alpha_i}\in K[x_1,\ldots,x_n]\) be any \(n\) nonzero monomials, \(1\le i\le n\). For all polynomials \(D\),
\[
 \left(\prod_i A_i\right)^{r-1}D^{r-1}
 \in (A_1^r,\ldots,A_n^r,D^r).
 \tag{1}
\]
Units/scalar multiples and zero factors are immediate. For \(n=r=3\) this is the desired four-cube statement with any three monomial factors and unrestricted fourth factor.

## Proof

Write \(a_{ij}=(\alpha_i)_j\), \(S_j=\sum_i a_{ij}\), \(e=\prod_i A_i^{r-1}\), \(I=(A_i^r)\), \(L=I+(D^r)\).

If any \(A_i^r\) divides \(e\), we are done. Otherwise, each \(i\) has at least one witnessing coordinate \(j\) with
\[
 r a_{ij}>(r-1)S_j.
\]
No coordinate witnesses two distinct \(i\): adding two strict inequalities would give \(r S_j>2(r-1)S_j\), impossible since \(r\ge2\). There are \(n\) factors and \(n\) coordinates, so after permuting variables the witnesses are exactly the diagonal, and
\[
 a_{jj}>(r-1)\sum_{i\ne j} a_{ij}. \tag{2}
\]
In particular every \(a_{jj}\ge1\). Set \(m_j=\max_{i\ne j} a_{ij}\).

It suffices first to prove membership locally at the origin. Choose arbitrarily large integers \(N_j\) with \(N_j>r\max_i a_{ij}\) and \(N_j>(r-1)S_j\), and put \(Q=(x_j^{N_j})\). The truncated ring \(T=R/Q\) has a perfect pairing by extracting the coefficient of \(\prod_j x_j^{N_j-1}\) from a product, as in the preceding theorem. If the image of \(eD^{r-1}\) did not belong to \(LT\), its orthogonal complement would contain some polynomial representative \(E\) satisfying
\[
 E A_i^r\in Q\quad\text{for every }i,\qquad ED^r\in Q,
 \tag{3}
\]
with a nonzero coefficient of \(ED^{r-1}\) at exponent vector
\[
 b_j=N_j-1-(r-1)S_j . \tag{4}
\]
Indeed orthogonality to all multiples of the generators is equivalent, by nondegeneracy, to annihilating the generators in \(T\).

Define
\[
 Q'=(x_j^{N_j-rm_j}),\qquad M=\prod_j x_j^{N_j-ra_{jj}}.
\]
Let \(E_0\) be the sum of those monomials of \(E\) outside \(Q'\), so \(E-E_0\in Q'\). Every monomial \(x^\beta\) of \(E_0\) has \(\beta_j<N_j-rm_j\) for all \(j\). The condition \(EA_i^r\in Q\) is termwise, since \(A_i^r\) is a monomial: for each \(i\) there is some \(j\) with \(\beta_j+ra_{ij}\ge N_j\). If \(j\ne i\), then \(a_{ij}\le m_j\), contradicting \(\beta_j<N_j-rm_j\). Thus the witnessing coordinate is necessarily \(i\), and \(\beta_i\ge N_i-ra_{ii}\) for each \(i\). This proves \(E_0=M E_1\) for a polynomial \(E_1\).

Since \(Q\subseteq Q'\), (3) and \(E-E_0\in Q'\) give \(M E_1D^r\in Q'\). Termwise monomial cancellation yields
\[
 E_1D^r\in (x_j^{r(a_{jj}-m_j)}).
\]
The exponents \(a_{jj}-m_j\) are positive by (2). Apply the already proved [pure-coordinate colon theorem](monomial-parameters-newton-gap-agent82.md) to conclude
\[
 E_1D^{r-1}\in(x_j^{a_{jj}-m_j}).
\]
Consequently each monomial of \(E_0D^{r-1}\) has some coordinate at least
\[
 (N_j-ra_{jj})+(a_{jj}-m_j)=N_j-(r-1)a_{jj}-m_j,
\]
which is strictly greater than \(b_j\) in (4), because the difference is
\[
 1+(r-1)\sum_{i\ne j}a_{ij}-m_j>0.
\]
Thus the coefficient at \(b\) in \(E_0D^{r-1}\) is zero. Also \((E-E_0)D^{r-1}\in Q'\), whereas (4) lies outside \(Q'\): by (2), \(S_j=a_{jj}+\sum_{i\ne j}a_{ij}>r\sum_{i\ne j}a_{ij}\ge r m_j\), so \((r-1)S_j+1>rm_j\). Hence its coefficient at \(b\) is zero as well. This contradicts the choice of \(E\).

We have shown \(eD^{r-1}\in L+Q\) for arbitrarily large \(N_j\). Taking all \(N_j\) to infinity, \(Q\subseteq(x_1,\ldots,x_n)^{\min N_j}\), so Krull intersection in the local quotient by \(L\) gives membership at the origin.

At every other maximal ideal at least one coordinate is a unit. In the localization omit all unit coordinates from the monomial factors. There are fewer than \(n\) remaining coordinates and still \(n\) factors. If no \(A_i^r\) divides \(e\) after omission, the same strict-witness argument gives \(n\) distinct witnessing coordinates, impossible. Therefore one generator divides \(e\) locally, proving (1) at all other maximal ideals. Local membership everywhere proves global ideal membership. QED.

## Formal-local version and limitations

The same argument works for arbitrary formal power series \(D\) in regular local coordinates and unit multiples of the first \(n\) monomials: pass to polynomial representatives in each finite \(Q\)-quotient, and use Krull intersection. Thus in dimension three the result holds at any point where three of the four factors are units times monomials in one common system of regular local coordinates (no independence/disjointness assumption).

This does not justify descent from a log resolution: ideal membership after pullback to a blowup is weaker than membership downstairs. In general the first three polynomial factors need not be simultaneously monomial in local coordinates; their remaining singular interactions are the open part. The proof uses the earlier Newton-edge gap theorem and finite-dimensional monomial pairing, with no numerical search or new assumptions. The scalar domination inequality (2) also isolates the only nontrivial configuration for the monomial-factor regime.
