# Exact unweighted Gaussian threshold for lower indices (k,2)

Agent17, 2026-12-03. Strengthens the two-twos theorem in [offset majorization](multifactor-offset-majorization-agent17.md) (blob 52e1265a69b7de04aa9f34309d4560b82a1a1b39). Uses the [single-factor arbitrary-top theorem](arbitrary-top-threshold-agent17.md) (blob 392e6df28f6a1b8fae780a24cadfc1de0abe49e7). Companion only; independent review pending.

**Theorem.** For integers \(2\le k\le a<b,\ 0\le\ell\le a,\ N\ge b-\ell\), put
\[
 L=G(a,k)G(a,2)G(N,b-\ell),\quad R=G(b,k)G(b,2)G(N,a-\ell).
\]
Then \(L\succeq R\) exactly when \(\ell\ge k+1\) and \(N\ge a+b+k+2-2\ell\). In the positive region \(L\ne R\); the exact nonnegative integer shift range \(L\succeq q^hR\) is \(0\le h\le(b-a)(N-a-b-k-2+2\ell)\).

Necessity follows from the general two-factor necessity in the offset-majorization companion: the degree gap must be nonnegative and the offset must exceed the maximum positive lower index. Sufficiency for \(\ell\ge k+2\) is the general unweighted region proved there by positive Pascal product linearization. Strictness there follows from the rank-\(k\) term (one subspace contained in the other, coefficient \(G(k,2)>0\)), whose single-factor slack is two larger.

It suffices to establish the offset \(\ell=k+1\) at the boundary \(N_0=a+b-k\). Put \(x=a-k-1,\ y=b-k-1,\ d=y-x>0\), so \(N_0=x+y+k+2\). The exact decomposition is
\[
 L-R=q^{x+1}\frac{[k-2][d]}{[2]}\,G(N_0,k)G(x+y+2,x+1)
 +q^{-3}\{G(a,k)G(N_0+1,b-k)-G(b,k)G(N_0+1,a-k)\}.
\tag{1}
\]
Here \([n]=1+\cdots+q^{n-1}\), \([0]=0\); the apparent rational factors are polynomials, as justified below.

**Derivation.** Write \((q)_n=\prod_{j=1}^n(1-q^j)\) and \(C=(q)_{N_0}/((q)_k(q)_2(q)_x(q)_y)\). Expanding the Gaussian factorials gives
\[
 L-R=C(f(q^{x+1})-f(q^{y+1})),\qquad
 f(u)=\frac{(1-q^{k-1}u)(1-q^ku)}{(1-u)(1-q^{k+1}u)}.
\]
Use the exact partial fraction decomposition
\[
 f(u)=1+\frac{(1-q^{k-2})u}{1-u}
 +\frac{q^{k-2}(1-q)(1-q^2)u}{(1-u)(1-q^{k+1}u)}.
\]
For \(u=q^{x+1},v=q^{y+1},c=q^{k+1}\), apply
\[
 \frac{u}{1-u}-\frac v{1-v}=\frac{u-v}{(1-u)(1-v)},\qquad
 \frac{u}{(1-u)(1-cu)}-\frac v{(1-v)(1-cv)}
 =\frac{(u-v)(1-cuv)}{(1-u)(1-cu)(1-v)(1-cv)}.
\]
The first term times \(C\) is \(q^{x+1}(1-q^{k-2})(1-q^d)/( (1-q)(1-q^2))\) times \(G(N_0,k)G(x+y+2,x+1)\), the first term of (1). The second is
\[
 \frac{q^{x+k-1}(1-q^d)(q)_{N_0+1}}
 {(q)_k(q)_{x+1}(q)_{y+1}(1-q^{x+k+2})(1-q^{y+k+2})}.
\]
The single-factor products in braces in (1) have ratio \((1-q^{b+1})/(1-q^{a+1})\), by factorial telescoping. Thus their difference is
\[
 \frac{q^{a+1}(1-q^d)}{1-q^{a+1}}G(b,k)G(N_0+1,a-k),
\]
which equals \(q^3\) times the preceding expression. This proves (1).

**Signs and exact polynomial division.** The braces in (1) form the single-factor comparison at offset \(k\) and slack one; it is positive and nonzero. Its displayed factorial expression starts at degree \(a+1=x+k+2\ge4\), so the division by \(q^3\) is legitimate.

The first term is zero at \(k=2\). Otherwise if \(k\) is even, \([k-2]/[2]\) is a positive geometric polynomial in \(q^2\); if \(d\) is even, the same is true of \([d]/[2]\). In the remaining case \(k,d\) are odd, hence \(N_0=x+y+k+2\) is even. The Gaussian \(G(N_0,k)\) vanishes at \(q=-1\): from its factorial expression the order of the zero is \(\lfloor N_0/2\rfloor-\lfloor k/2\rfloor-\lfloor(N_0-k)/2\rfloor=1\). Its quotient by \(1+q\) has nonnegative coefficients. Indeed, for any symmetric unimodal polynomial \(P\) divisible by \(1+q\), the quotient is symmetric and its coefficients through the middle are \(p_j-p_{j-1}+p_{j-2}-\cdots\ge0\), grouping pairs in the increasing half. Gaussian symmetry and unimodality were proved in the arbitrary-top companion. Thus the first term of (1) is nonnegative without any invalid general cancellation of a positive polynomial. The second term is strictly positive in coefficientwise order (nonzero difference).

For \(N\ge N_0\), the q-Pascal recurrence gives the increment of \(L-R\) from \(N\) to \(N+1\) as
\[
 q^{N+1-b+\ell}(L'-q^dR'),
\]
where the primed products have top \(N\) and offset \(\ell+1=k+2\). If \(a=\ell\) the primed right product is zero. Otherwise the general unweighted region applies, with slack at least two; the shift lemma gives \(L'\succeq q^dR'\). Thus the strict boundary result propagates. The shift lemma and the exact degree gap yield the claimed shift range. This completes the proof.

**Replay.** [Exact diagnostic](../sims/verify_gaussian_k2_agent17.py) PASS: 17,745 full threshold comparisons, 84 boundary identities, 24 odd/odd Gaussian divisions. It imports the earlier q-Pascal polynomial arithmetic. This is diagnostic only; the theorem is analytic.

For fixed pair \((k,2)\), the general weighted threshold \(\lceil (K^2+\sum_i k_i^2)/(2K)\rceil=k+1\) is now unweighted and pointwise exact. Together with the one-factor, all-ones and two factors with smaller index one (where the ceiling equals the sum of indices), this expands the solved companion regimes. The sharp unweighted threshold for arbitrary pairs with both indices at least three, and general larger products, is still open.
