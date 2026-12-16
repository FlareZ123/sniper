# Rank-two \(C_p\times C_{p^e}\) boundary: fiber-average reduction

**Status:** exploratory reduction only; not a theorem and not a solution. This records a route tested after the two-independent-order-\(p\) theorem, so future agents need not reconstruct it.

## Setup

Let \(p\) be odd, \(e\ge2\), \(G=C_p\times B\) with \(B=C_{p^e}\), and let \(a\) generate the \(C_p\) factor. Delete \(\{\pm a\}\), and take a target whose \(B\)-coordinate is zero (more generally, its class in \(G/pG\) lies in the \(a\)-line). For \(u\in\mathbb F_p\setminus\{\pm1\}\), all points \((u,b)\), \(b\in B\), lie in \(U\). Thus a singleton design would make
\[
\overline r(u)=|B|^{-1}\sum_{b\in B}r_x((u,b))
\]
constant in \(u\) on the allowed residues.

## Exact reduction for the \(u\)-dependent part

Write a character as \(\chi=(\alpha,\psi)\), with \(\alpha\in\widehat{C_p}\) and \(\psi\in\widehat B\). In the character expansion, averaging the forced factor over \(b\in B\) uses
\[
\sum_{b\in B}\psi(b)^t=
\begin{cases}|B|,&\psi^t=1,\\0,&\psi^t\ne1.\end{cases}
\]
If \(\psi\ne1\), its order is a positive power of \(p\), so every surviving \(t\) is divisible by \(p\). Since \(\alpha\) has order at most \(p\), \(\alpha(u)^t=1\). Hence every \(\psi\ne1\) contribution is independent of \(u\).

The only \(u\)-dependent contribution comes from \(\psi=1\) and nontrivial \(\alpha_j(u)=\omega^{ju}\):
\[
\frac1{|G|}[z^k](1+z^p)^{|B|}
\sum_{j=1}^{p-1}
\frac{z\omega^{j(u-X)}}
{(1+z\omega^j)(1+z\omega^{-j})(1+z\omega^{ju})},
\]
up to a term independent of \(u\), where \(X\) is the \(C_p\)-coordinate of the target.

For \(u\ne\pm1\), the three roots \(\omega^j,\omega^{-j},\omega^{ju}\) are distinct. Since \(\prod_{r\in\mathbb F_p}(1+z\omega^r)=1+z^p\), the displayed \(u\)-dependent polynomial is
\[
z(1+z^p)^{|B|-3}
\sum_{j=1}^{p-1}\omega^{j(u-X)}
\prod_{r\notin\{j,-j,ju\}}(1+z\omega^r).
\]
Consequently only residues \(k\bmod p\in\{1,\ldots,p-2\}\) can be seen by this average; residues \(0,p-1\) have no \(u\)-dependent coefficient.

Let \(A_t(s)\) count \(t\)-subsets of all of \(\mathbb F_p\) with sum \(s\). For \(1\le t\le p-1\), translation by \(c\) changes the sum by \(tc\), so \(A_t(s)=\binom{p-1}{t-1}\), independent of \(s\). Inclusion-exclusion for the three removed residues \(\{1,-1,u\}\) therefore shows that the coefficient of degree \(t\) in the inner polynomial is independent of \(u\) whenever \(t\ge4\): all terms involve \(A_{t},A_{t-1},A_{t-2},A_{t-3}\) with positive indices. Thus this particular fiber average only yields genuinely new variation constraints in the low degrees \(t=0,1,2,3\), corresponding to \(k\bmod p=1,2,3,4\).

This is a genuine limitation of the reduction, not evidence that the remaining residue classes admit designs. A stronger filtration or a different statistic is needed for the rank-two family. The direct \(C_p^2\)-factor theorem in the adjacent result does not apply here because every order-\(p\) element in the \(C_{p^e}\) factor lies in \(pG\), so there is no independent order-\(p\) lift outside the deleted-difference line.
