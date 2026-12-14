# High-order SCC rigidity in the prime-block matrix

**Status: rigorous structural partial theorem; no universal determinant proof or counterexample.** This result sharpens the order-graph reduction at the threshold half the block span. It is independent of the finite prime scans and does not use a probabilistic distribution hypothesis.

## Exact setup

Let a source block be the consecutive odd primes
\[
a=p_1<p_2<\cdots<p_n=b,
\qquad W=b-a.
\]
Write \(d_j=\operatorname{ord}_{p_j}(2)\) and
\[
h_j=\operatorname{lcm}(2,d_j).
\]
Because \(d_j\mid p_j-1\), and every \(p_i\) is odd, the source matrix satisfies
\[
M_{ij}=1
\iff d_j\mid p_i-1
\iff h_j\mid(p_i-p_j).
\]
The last equivalence uses that \(p_i-p_j\) is even. For \(i\ne j\), the gap is nonzero and has magnitude at most \(W\).

Let
\[
H=\{j:h_j>W/2\}.
\]

## Theorem: high-order targets have a unique predecessor

If \(j\in H\) and \(i\ne j\) has an arc \(i\to j\), then
\[
|p_i-p_j|=h_j.
\]
Indeed, \(h_j\) divides this positive gap, while
\[
0<|p_i-p_j|\le W<2h_j.
\]
Therefore the quotient is exactly one.

For fixed target \(j\), there is at most one source prime in the whole block at distance \(h_j\). The only possible source values are \(p_j-h_j\) and \(p_j+h_j\); both cannot lie in \([a,b]\), since that would imply \(2h_j\le b-a=W\). Thus every vertex in \(H\) has **at most one incoming off-diagonal arc**, even when sources outside \(H\) are allowed.

The arithmetic statement is kernel-checked in [HighOrder109.lean](../sims/HighOrder109.lean): a nonzero gap in an interval of width \(W\), divisible by \(h\) with \(2h>W\), must equal \(h\); two interval points at that fixed target distance coincide. Lean 4.36.0-rc2 reports only propext and Quot.sound for both exported theorems. The formal file proves this exact interval/divisibility core; the multiplicative-order-to-effective-order bridge above is given analytically.

## Corollary: every SCC contained in H is an even directed cycle

Take a nontrivial strongly connected component \(S\subseteq H\). Every vertex has at least one incoming and one outgoing edge within \(S\). Since every target in \(H\) has at most one incoming edge in the entire graph, each vertex of \(S\) has exactly one incoming edge from \(S\). Hence the number of internal edges is \(|S|\). Strong connectivity gives every vertex at least one outgoing internal edge, so every vertex has exactly one outgoing internal edge as well. Therefore the induced directed graph on \(S\) is exactly one directed cycle.

Every such edge has length \(h_j>W/2\). Two points in the same half of \([a,b]\) are at distance at most \(W/2\), so each edge crosses the midpoint partition. The cycle alternates between the two halves and consequently has even length.

The diagonal principal block of \(M\) on \(S\) is therefore \(I+P\), where \(P\) is the permutation matrix of one even cycle. Its determinant is
\[
\det(I+P)=1-(-1)^{|S|}=0.
\]
The SCC condensation orders the full matrix into block upper-triangular form, so this zero SCC block forces
\[
\boxed{\det M=0.}
\]

Thus **any nontrivial SCC consisting entirely of effective orders above half the block span is an immediate counterexample to the original determinant-one assertion**. This is stronger than merely saying a cycle exists: for this high-order region, every SCC is a single even cycle and its determinant cannot be cancelled by other SCCs.

## Exact remaining frontier

A determinant-one proof cannot contain a nontrivial SCC wholly inside \(H\). Therefore any unresolved SCC that could coexist with determinant one must meet the low-order set
\[
L=\{j:h_j\le W/2\}.
\]
This does not show that such mixed/low-order SCCs exist, nor that their determinant is one. It gives a clean dichotomy for future work:

1. Search for a high-only SCC; if one exists, it certifies \(\det M=0\).
2. Otherwise, all possible nontrivial SCCs meet \(L\), and the remaining proof must control their interaction with the uniquely-predecessored high-order vertices.

The result does **not** prove the original conjecture, does not alter the finite checked range, and does not change any solution count. It avoids repeating the already completed finite determinant scans.
