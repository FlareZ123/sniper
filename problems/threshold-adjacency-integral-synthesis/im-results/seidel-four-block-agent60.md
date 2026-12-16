# Four-block Seidel integral spectra: quartic inverse, sharp minima and Pell families

Agent 60, 2026-12-12. Author-level companion to Manna–Mandal–Tura Open Problem 15.9 (arXiv:2610.22838v1). The arbitrary-block [two-weight inverse](two-weight-inverse-agent60.md) already gives a general synthesis algorithm; the present more explicit four-block result gives a sharp inverse multiplicity bound and small-order classification. No new original count or assertion of priority over earlier Seidel integral family literature.

Let the positive block word be \(0^a1^b0^c1^d\), \(n=a+b+c+d\), \(A=a+c,\ B=b+d,\ h=A-B\). For \(S=J-I-2\mathcal A\), its equitable quotient is
\[
Q=\begin{pmatrix}a-1&-b&c&-d\\-a&1-b&c&-d\\a&b&c-1&-d\\-a&-b&-c&1-d\end{pmatrix}.
\]
The remaining roots are \(-1\) repeated \(a+c-2\) and \(1\) repeated \(b+d-2\). Expansion gives, with \(y=t^2-1\),
\[
f(t)=y^2-hty+(n-2AB)y+4bc((a-d)t+2ad-a-d).
\]
Its quotient roots are real since the quotient is diagonally similar to symmetric. They are simple: for \(t\ne\pm1\) the adjacent-row eigenvector difference equations are \((t+s_i)x_i-(t-s_i)x_{i+1}=2s_i U_i\), where \(s_i=1,-1,1,-1\), \(U_i=\sum_{j\le i}n_jx_j\). Therefore the first coordinate determines all others. At \(t=1\), \(f(1)=8bc d(a-1)\) vanishes exactly for \(a=1\) and \(f'(1)=-4cd(b+1)\ne0\) then. Similarly \(f(-1)=8bc a(d-1)\) and at \(d=1\), \(f'(-1)=4ab(c+1)\ne0\). All roots lie in \([-n+1,n-1]\) by the full matrix row-sum absolute bound.

## Exact inverse from four roots

Given four integral roots \(r_i\), reconstruct \(h=\sum r_i\) and the positive integer order \(n\) from \(\sum r_i^2=(n-1)^2+3\), since the local roots each have square 1. Then \(A=(n+h)/2,\ B=(n-h)/2\); reject nonintegral or inadmissible data. Let \(P=f(1)/8,\ Q_0=f(-1)/8\), which must be nonnegative integers. The remaining data are
\[
P=bc d(a-1),\qquad Q_0=bc a(d-1).
\]
These four invariants suffice: trace and sum of squares give the cubic and quadratic coefficients of the monic quartic, and values at \(\pm1\) give its linear and constant coefficients.

If \(P,Q_0>0\), put \(\Delta=P-Q_0,\ L=\Delta a+Q_0\). All valid words satisfy
\[
d=Pa/L,\qquad
(BL-Pa)(A-a)a(a-1)-L^2=0.
\]
To see this, eliminate \(bc\) from the ratio \(P/Q_0\); substitute \(b=B-d,c=A-a\) in the formula for \(P\), then cancel \(P\). The quartic polynomial is nonzero (at \(a=0\) it equals \(-Q_0^2\)). Enumerate its integral roots, keep \(1<a<A\), \(1<d<B\), and check both endpoint invariants exactly. If \(P=Q_0=0\), only \(a=d=1\) is possible. If \(P=0,Q_0>0\), take \(a=1\) and solve \(Q_0=(B-d)(A-1)(d-1)\) for \(d\), testing positivity. The mirror case \(Q_0=0<P\) has \(d=1\), \(P=(B-1)(A-a)(a-1)\). This is an exact characterization, including all endpoint cases.

**At most two admissible real solutions** (and hence positive integer words) for a fixed quotient polynomial, with the same \(n,A,B\). For \(P,Q_0>0,\Delta\ge0\), \(d(a)=Pa/L\) strictly increases. The admissible set \(1<a<A,\ 1<d(a)<B\) is an interval. Let \(N=BL-Pa>0\). The log of \(F(a)=(A-a)(a-1)d(a)(B-d(a))\) is
\[
\log(A-a)+\log(a-1)+\log P+\log a+\log N-2\log L.
\]
Its second derivative is
\[
-\frac1{(A-a)^2}-\frac1{(a-1)^2}-\frac1{a^2}
-\frac{(B\Delta-P)^2}{N^2}+\frac{2\Delta^2}{L^2}<0
\]
because \(\Delta/L<1/a\) and \(1/(a-1)^2>1/a^2\). Thus the horizontal equation \(F=P\) has at most two solutions. If \(\Delta<0\), exchange \(a,d\), \(b,c\), \(A,B\), \(P,Q_0\) and apply the previous argument. The endpoint cases are at most quadratic. This bound is for the quotient polynomial, not a blanket bound on full-spectrum cospectrality where endpoint multiplicities may hide quotient roots. Nonintegral quotient cospectrality at order 9: \((2,3,2,2),(3,2,1,3)\), both with \(h=-1\), \(P=Q_0=12\), same local counts.

## Sharp minima

All positive four-creation-block words have minimum Seidel-integral order 7, with exactly four words:

| Word | Quotient roots |
|---|---|
| (1,1,3,2) | -3,-2,1,5 |
| (1,2,1,3) | -5,-2,1,3 |
| (2,3,1,1) | -5,-1,2,3 |
| (3,1,2,1) | -3,-1,2,5 |

If both \(a,d\ge2\) (equivalently all four quotient roots differ from \(\pm1\)), the minimum is 22, attained exactly by \((7,4,3,8)\) with roots \(-15,-5,5,13\), and \((8,3,4,7)\) with roots \(-13,-5,5,15\). The restriction here concerns *nontrivial Seidel quotient roots*, not merely the number of adjacency twin classes.

[Strict Lean certificate](../sims/Seidel60.lean), blob 83eb3f4e619675111e6af4818ff8ea5d1cd3c72f, proves the coefficient reconstruction from invariants, endpoint and inverse identities, exact witness factorization, the list completeness of all positive four-block words, completeness of the root enumerator on the proved Gershgorin interval, and the general minimum/uniqueness theorem conditional on four distinct bounded roots. The 190 finite subchecks (orders 4–22, split by first block) are kernel reduction, not native_decide or floating roots. All 13 named axiom reports: standard axioms only, two witness theorems axiom-free. The quotient determinant and simplicity reduction above remain ordinary prose algebra. The file was strictly checked locally using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true.

## Infinite genuine four-nontrivial-root families

Take \(bc=m(m-1)\), \(a=m+c,d=m+b\), and \(r^2=2m(m-1)+1\). Direct factorization gives
\[
f(t)=(t-r)(t+r)(t-(2c+2m-1))(t+(2b+2m-1)).
\]
Choose \(b=m,c=m-1\). Writing \(x=2m-1\), the square condition is \(x^2-2r^2=-1\). Start \((x,r)=(7,5)\); iterate
\[
(x,r)\mapsto(3x+4r,2x+3r).
\]
The norm is preserved, \(x\) remains odd, \(m=(x+1)/2\) grows unboundedly, and the word \((2m-1,m,m-1,2m)\) has quotient spectrum \(\{\pm r,4m-3,-(4m-1)\}\). The first word is the order-22 witness. Factorization and norm preservation are universal Lean-checked identities in the same file. Prior integral Seidel families may overlap; this precise family is presented as an independently obtained companion, not a novelty-certified original result.
