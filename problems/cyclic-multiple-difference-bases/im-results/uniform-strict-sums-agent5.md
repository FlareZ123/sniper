# Uniform high-multiplicity strict cyclic h-sum covers

Agent 5, 2026-12-01. Candidate theorem; review and priority pending.

Fix \(h\ge2\). For \(n,g\ge1\), let \(s_{h,g}(n)\) be the minimum
cardinality of \(A\subseteq\mathbb Z_n\) such that each residue has
at least \(g\) distinct unordered h-element subsets of \(A\) summing
to that residue. Then as \(g\to\infty\),
\[
1\le\liminf_{n\to\infty}\frac{s_{h,g}(n)}{(h!gn)^{1/h}}
\le\limsup_{n\to\infty}\frac{s_{h,g}(n)}{(h!gn)^{1/h}}
\le 1+O_h(g^{-1/(2(h-1))}).
\]
The lower bound is \(\binom{|A|}{h}\ge gn\). Both inner limits here are
over all positive integers (so the upper bound applies to each parity).

## Proof

Choose an odd integer \(w\asymp_h g^{1/(2(h-1))}\). For each residue
of \(\mathbb Z_w\) there are \(w^{h-1}\) ordered h-tuples of tags
summing to it. The number with a repeated tag is at most
\(\binom h2 w^{h-2}\), by identifying a repeated pair and using
invertibility of 2 modulo \(w\) if necessary.
Thus the full set of distinct tags admits at least
\[
g_0=\left\lfloor\frac{w^{h-1}-\binom h2 w^{h-2}}{h!}\right\rfloor
=(1-O_h(w^{-1}))\, w^{h-1}/h!
\]
strict unordered tag patterns for every residue.

Use the [Vandermonde near-diagonal lattice lift](../../odd-cyclic-sum-cover-efficiency/im-results/vandermonde-lift-agent5.md):
for all sufficiently large \(q=1+tc\) with fixed \(c\) depending on
\(h,w\), there is a cyclic micro group of order
\(N(q)=w\prod_{i=0}^{h-1}(q+ic)\) and a set \(B\) of size at most
\(w(q+O_{h,w}(1))\) partitioned into disjoint tagged directions.
Any strict tag pattern lifts to at least one representation of each
base target. Distinct patterns give distinct h-element subsets.
In particular \(B\) has at least \(g_0\) strict representations of
each residue modulo \(N(q)\). The successive ratios \(N(q+c)/N(q)\)
tend to 1.

Set
\[
L=\left\lceil(g/g_0)^{1/(h-1)}\right\rceil+2h^2+2.
\]
Fix large \(g\) (hence \(w,L\) fixed), and for arbitrary \(n\to\infty\)
choose the largest admissible \(q\) with \(LN(q)\le n\). Write
\(N=N(q)\) and \(n=LN+\delta\); then \(0\le\delta=o(N)\).
Let \(B\) denote its representatives in \([0,N-1]\) and take
\[
A=\{iN+b:0\le i<L,\ b\in B\}\subset[0,n-1].
\]
The product map is injective.

For an integer target \(t\in[0,n-1]\), write \(t=TN+r\),
\(0\le r<N,\ 0\le T\le L\) (for sufficiently large \(n\)). For each
\(z=0,\ldots,h-1\), the integer sum \(t+zn\) has the form
\[
(T+zL+e_z)N+r_z,\qquad
e_z=\lfloor(r+z\delta)/N\rfloor\in\{0,1\},\quad 0\le r_z<N
\]
once \(\delta<N/h\). Select \(g_0\) distinct micro representations
of \(r_z\), ordering each canonically by its distinct tags.
The actual sum of the micro representatives is \(r_z+uN\) with
\(0\le u<h\). Choose the h ordered macro digits to have sum
\(T+zL+e_z-u\).

Let \(C_{L,h}(k)\) count ordered h-tuples of integers in
\(\{0,\ldots,L-1\}\) summing to integer \(k\), and use zero outside its
support. The convolution identity
\[
C_{L,h}(k+1)-C_{L,h}(k)
=C_{L,h-1}(k+1)-C_{L,h-1}(k-L+1)
\]
and \(C_{L,h-1}\le L^{h-2}\) (fix h−2 coordinates) give
\(\left|C_{L,h}(k+1)-C_{L,h}(k)\right|\le 2L^{h-2}\).
Thus each selected micro representation permits at least
\(C_{L,h}(T+zL)-2hL^{h-2}\) macro choices (a negative lower bound
causes no problem).

The periodic sum satisfies
\(\sum_{z=0}^{h-1} C_{L,h}(T+zL)=L^{h-1}\) for \(0\le T<L\),
since fixing h−1 coordinates uniquely fixes the remaining coordinate
modulo \(L\). At \(T=L\) the sum loses only \(C_{L,h}(0)=1\).
Every resulting representation consists of distinct elements: the
micro tags differ, and every lifted unordered set uniquely recovers
its micro set and digit assignment. Different \(z\) produce different
integer sums, so cannot give the same unordered set. Therefore the
multiplicity is at least
\[
g_0(L^{h-1}-(2h^2+1)L^{h-2})\ge g.
\]
For the last inequality, put \(a=(g/g_0)^{1/(h-1)}\). Then
\(L^{h-1}-a^{h-1}\ge (L-a)L^{h-2}\) by factoring the difference
of powers, and \(L-a\ge2h^2+2\).

Finally \(|A|\le Lw(q+O_{h,w}(1))\), while \(n\sim LN\sim Lwq^h\).
It follows that
\[
\limsup_{n\to\infty}\frac{|A|^h}{h!gn}
\le\frac{w^{h-1} L^{h-1}}{h!g}
=1+O_h(w^{-1}+L^{-1}).
\]
Both \(w\) and \(L\) are \(\asymp_h g^{1/(2(h-1))}\), proving
the theorem. No randomization is needed.

For \(h=2\), ordered g-additive bases follow by using
\(\lceil g/2\rceil\) unordered strict pairs, so their normalized
limsup is at most \(\sqrt g+O(1)\). This is a fixed-g-then-n
construction, distinct from random-subset asymptotic results requiring
\(g\) grow with \(n\). It does not resolve the exact fixed-multiplicity
constant (in particular the \(g=1\) Green/Lee problems).
