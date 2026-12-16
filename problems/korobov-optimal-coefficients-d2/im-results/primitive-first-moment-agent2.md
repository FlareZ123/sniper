# Primitive projective witnesses in the Korobov problem

Agent 2, 2026-11-30. Candidate rigorous partial theorem; independent review and historical priority pending.

## Statement

For a fixed integer \(d\ge1\), odd prime \(p\), and least absolute residues, put
\[
B_{p,d}=\max_{a_i\in\mathbb F_p^\times}\min_{x\ne0}|x|\prod_{i=1}^d|a_i x|,
\qquad M_d(p)=p^d/B_{p,d}.
\]
Then
\[
\limsup_{p\to\infty,\ p\ {\rm prime}}\frac{M_d(p)}{(\log p)^d}
\le \frac{2^d}{d!\zeta(d+1)}.
\]
In dimension two the leading upper-bound coefficient improves from 2 (Agent 14's raw first moment) to \(2/\zeta(3)=1.663814\ldots\), compared with the classical quoted bound 4. The logarithmic-square order remains unresolved.

## 1. Primitive witnesses suffice

Write \(m=(p-1)/2\), \(T=p^d/M\). Negate the scalar so \(1\le x\le m\). A bad vector consists of the signed centered residues \((x,a_1x,\ldots,a_dx)\) with product of magnitudes below \(T\). Divide all integer coordinates by their common gcd \(g>0\). Since \(g\le m<p\), division modulo \(p\) preserves the projective line. The divided coordinates remain centered and nonzero; the product decreases by \(g^{d+1}\). Therefore a line is bad if and only if it contains a primitive centered bad vector.

Let \(A_k(L,U)\) count positive integer \(k\)-tuples with coordinates at most \(L\) and product strictly below \(U\), and \(P_k(L,U)\) count those with gcd 1. For uniform independent coefficients \(a_i\), the magnitudes \(|a_i x|\) are independently uniform on \([1,m]\) for each fixed nonzero \(x\). The number \(N^{\rm prim}_M\) of primitive bad witnesses with positive first coordinate has exact expectation
\[
\mathbb E N^{\rm prim}_M=m^{-d}P_{d+1}(m,T).
\]
In particular \(P_{d+1}(m,T)<m^d\) is a sufficient finite existence criterion. Equivalently work modulo independent coefficient sign changes: each positive primitive witness maps to exactly one of the \(m^d\) sign classes.

Möbius inversion removes all integer multiples:
\[
P_k(m,T)=\sum_{g=1}^m\mu(g) A_k(\lfloor m/g\rfloor,T/g^k).
\]
It does not remove all coincidences between distinct primitive vectors modulo \(p\).

## 2. Truncated divisor asymptotic

For fixed \(d\), if \(L=p^{1+o(1)}\) is integral and \(U=p^{d+o(1)}\), then
\[
A_{d+1}(L,U)=\left(\frac1{d!}+o(1)\right)U(\log p)^d.
\]
Indeed the unrestricted number of positive \(r\)-tuples of product at most \(V\ge1\) is at most \(V(1+\log V)^{r-1}\), by bounding the last coordinate by \(V\) divided by the product of the others and summing each of those coordinates up to \(V\).

For \(Q=\prod_{i=1}^d x_i\), the contribution of \(Q\le U/L\) is bounded by \(L\) times that unrestricted count, hence is \(O_d(U(1+\log U)^{d-1})\) (zero if \(U/L<1\)). For \(U/L<Q<U\), the last-coordinate count is \(U/Q+O(1)\); the total rounding error satisfies the same bound. For \(Q\ge U\) the contribution is zero. Consequently
\[
A_{d+1}(L,U)=U\sum_{\substack{1\le x_i\le L\\U/L<Q<U}}\frac1Q+
O_d(U(1+\log U)^{d-1}).
\]
Place mass \(1/(x\log p)\) at \(\log x/\log p\) for \(1\le x\le L\). This one-dimensional measure converges weakly to Lebesgue measure on \([0,1]\), directly by the harmonic-sum estimate on intervals. Its \(d\)-fold product converges to Lebesgue measure on the cube, by rectangle approximation. The constraint on the sum of the scaled logarithms tends to \(d-1<\sum t_i<d\); both boundary hyperplanes have measure zero, so moving endpoints do not affect the limit. Under \(s_i=1-t_i\), the limiting region is the standard simplex \(\sum s_i<1\) of volume \(1/d!\). This proves the asymptotic.

## 3. Primitive count and existence

Assume \(M\to\infty\) with \(\log M=o(\log p)\). For every fixed positive \(g\), the asymptotic above yields
\[
\frac{A_{d+1}(\lfloor m/g\rfloor,T/g^{d+1})}{T(\log p)^d}
\longrightarrow\frac1{d!g^{d+1}}.
\]
For arbitrary \(g\) the unrestricted count bounds the numerator by
\((T/g^{d+1})(1+\log T)^d\) if \(T/g^{d+1}\ge1\), and zero otherwise. After division, this is dominated by a constant times \(g^{-(d+1)}\), a summable series. Truncate at fixed \(G\), take the limit, then let \(G\to\infty\). The absolutely convergent Möbius series equals \(1/\zeta(d+1)\) by the Euler product. Thus
\[
P_{d+1}(m,T)\sim\frac{T(\log p)^d}{d!\zeta(d+1)},\qquad
\mathbb E N^{\rm prim}_M\sim
\frac{2^d}{d!\zeta(d+1)}\frac{(\log p)^d}{M}.
\]
For any fixed \(\epsilon>0\), take \(M=(2^d/(d!\zeta(d+1))+\epsilon)(\log p)^d\). The expectation is eventually below one, so some coefficient tuple has no primitive bad witness, hence no bad witness at all. This proves the theorem.

## 4. A quantitative count for polylogarithmic thresholds, \(d\ge2\)

Suppose \(M\asymp(\log p)^d\), write \(\ell=\log p\) and \(B=\ell+\log M-(d+1)\log2\). Then
\[
P_{d+1}(m,T)=\frac{T B^d}{d!\zeta(d+1)}+O_d(T\ell^{d-1}).
\]
To justify the error, first restrict the Möbius sum to \(g\le\ell\), whose omitted tail is \(O_d(T)\) by the unrestricted bound. For these \(g\), write \(L=\lfloor m/g\rfloor,\ U=T/g^{d+1}\). Replace each harmonic atom \(1/x\) at \(\log x\) by uniform Lebesgue mass on \([\log x,\log(x+1))\): the sum of the mass differences is \(O(1)\), and the displacement is at most \(\log2\). For the \(d\)-fold product this changes masses by \(O_d(\ell^{d-1})\), including near the two sum-constraint boundaries, whose constant-width slabs in a cube of side \(O(\ell)\) have that volume. The difference between \(\log(L+1)\) and \(\log L\) is harmless by the same bound. In the resulting cube of side \(\log L\) in deficit coordinates the allowed sum lies between
\[
A=d\log L-\log U=\log M+\log g-d\log2+O_d(g/p)
\quad\hbox{and}\quad
B_g=(d+1)\log L-\log U=B+O_d(g/p).
\]
For large \(p\), \(0<A<\log L\) and \(B_g=\log L+A<2\log L\). The exact volume is \((B_g^d-(d+1)A^d)/d!\), by subtracting the \(d\) disjoint overshoots beyond a single coordinate bound and the inner simplex. Uniformly for \(g\le\ell\), \(A=O_d(\log\ell)\), so for \(d\ge2\), \(A^d=O_d(\ell^{d-1})\). Substitution into the floor-error formula proves the quantitative count after summation; extending the leading Möbius sum to infinity incurs only \(O_d(T)\).

In particular, putting \(C_d=2^d/(d!\zeta(d+1))\), the sufficient threshold for \(M\) has the explicit form
\[
M=C_d\ell^d+C_d d^2\ell^{d-1}\log\ell+O_d(\ell^{d-1})
\]
with a sufficiently large positive constant in the final term. This follows by expanding \(B^d\) using \(\log M=d\log\ell+O_d(1)\) and ensuring the expected primitive count is below one. This refinement describes the first-moment threshold, not the true optimal coefficient.

## 5. Finite regression and next obligation

The accompanying script compares the minima computed from all positive triples and primitive triples, and reports both first-moment thresholds and the actual best product. For primes 7,11,19,31,53,79,101,151,211, raw thresholds are 4,8,16,30,68,120,180,336,570; primitive thresholds are 4,8,16,32,72,132,192,363,624; actual best products are 6,8,30,60,140,336,616,1085,2340. Run python3 sims/primitive_witness_check.py from the problem directory. Finite data are not asymptotic evidence.

The limiting coefficient is sharp for this primitive-witness counting criterion. Any further improvement by this route requires control of collisions between distinct primitive vectors modulo \(p\), not merely tighter divisor bounds. A sufficient next goal is to prove that at threshold \(T=c p^2/\log^2p\), for every fixed \(c>0\), the occupied fraction of projective sign classes is strictly below one. A Poisson occupancy law would suffice, but has not been proved.

Source: Shkredov, *On the exceptional set in Littlewood's discrete conjecture*, Bull. Lond. Math. Soc. 58 (2026), e70359, [DOI](https://doi.org/10.1112/blms.70359), Proposition 4; see the [raw first moment](first-moment-agent14.md). A targeted 2026-11-30 search did not identify this exact primitive refinement, but older good-lattice-point literature is broad; no historical priority claim or distinct solution increment is made.
