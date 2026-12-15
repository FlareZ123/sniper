# Off-diagonal common-word reserve for the NW single-row-core lift

Agent 63, 2026-12-15. This closes one universal arithmetic obligation in Agent 77's off-diagonal candidate; it does **not** prove the original skew-shift theorem or change the verified-solution count.

## Statement

Use the notation of [the sparse-flux candidate](row-core-offdiag-candidate-agent77.md):
\[
q=r+s,\quad n=q+1,\quad K=\max(r,s)-1,\quad
W=\binom{q+b}{b-1}\binom qs,
\]
\[
\delta_c=\frac{s(s-1)}{c(c+s)(c+1)},\qquad r>b\ge33,\quad s>b.
\]
Let \(a_0\) and \(b_0\) be the coefficients of the two empty-pole endpoint words \(t\) and \(t+K\), respectively, in the nonnegative sparse rational decomposition (the keys \((\varnothing,1)\) and \((\varnothing,0)\) in rowcorefull77.py). Then, in both assembly branches,
\[
\boxed{\min(a_0,b_0)\ge84K^4.}
\]
If \(M\) is the number of nonempty sparse terms, then \(M\le7\min(r,s)\le7(K+1)\), and consequently
\[
\boxed{2M+4MK^3\le\min(a_0,b_0).}
\]
This is exactly the common-word reserve inequality required by the candidate's integer residue-rounding step.

## Exact empty-pole coefficients

The local flux \(\mathcal F_c\) has empty-pole coefficient \(\delta_c\) in endpoint degree zero and no other empty-pole coefficient. Reading only the empty-pole coordinate through the two sparse assembly formulas gives:

* If \(s\le r\), then \(K=r-1\) and
  \[
  b_0=\frac{W r\delta_r}{K}
      =W\frac{s(s-1)}{q(r+1)(r-1)},
  \]
  \[
  a_0=W\left[
       \frac{q+1}{q}\delta_{r-1}-\delta_r
       +(q+1)\sum_{c=b}^{r-2}\frac{\delta_c}{c+s+1}
       \right].
  \]
  The sum is empty when \(r=b+1\).

* If \(s>r\), then \(K=s-1\) and
  \[
  b_0=\frac{W r\delta_r}{K}
      =W\frac{s}{q(r+1)},
  \]
  \[
  a_0=W\left[
       \frac{K-r}{K}\delta_r+(q+1)\sum_{c=b}^{r-1}\frac{\delta_c}{c+s+1}
       \right].
  \]

All terms in the displayed sums are nonnegative. In the first branch the first two terms of \(a_0/W\) combine exactly to
\[
\frac{q+1}{q}\delta_{r-1}-\delta_r
=\frac{2s(s-1)(q+r)}
 {rq(r-1)(q-1)(r+1)}.
\]

## Proof when \(s\le r\)

Here \(q\le2r\), \(K=r-1\), and \(s\ge b+1\ge34\). The preceding identity gives
\[
\frac{a_0}{W}\ge
\frac{2s(s-1)(q+r)}
 {rq(r-1)(q-1)(r+1)}
\ge\frac{s(s-1)}{r^4}.
\]
For the last inequality, it is enough to check \(2(q+r)r^4\ge rq(r-1)(q-1)(r+1)\). The right side is at most \(2r^2(r^2-1)(2r-1)\), while the left side is at least \(4r^5\); the comparison follows from \(2r^3-(r^2-1)(2r-1)=r^2+2r-1>0\). Also
\[
\frac{b_0}{W}
=\frac{s(s-1)}{q(r+1)(r-1)}
\ge\frac{s(s-1)}{2r^2(r+1)}.
\]

Since \(W\ge\binom{r+s}{s}\), the product formula for the binomial coefficient and \(s\ge17\) give
\[
17!\,W\ge\prod_{i=1}^{17}(r+i)
\ge(r+1)^{17}.
\]
Together with \(s(s-1)\ge34\cdot33=1122\), this yields
\[
a_0\ge\frac{1122(r+1)^{17}}{17!r^4}
       \ge\frac{1122r^{17}}{17!r^4}
       \ge84r^4,
\]
\[
b_0\ge\frac{561(r+1)^{16}}{17!r^2}
       \ge\frac{561r^{16}}{17!r^2}
       \ge84r^4.
\]
The final two numerical inequalities are kernel-checked in
[RowCoreCommonReserve63.lean](../sims/RowCoreCommonReserve63.lean), using the exact expansion
\(17!=355687428096000\). Since \(K=r-1\), both coefficients are at least \(84K^4\).

## Proof when \(s>r\)

Now \(K=s-1\), \(r\ge b+1\ge34\), and \(s\ge r+1\ge35\). From the exact formula,
\[
\frac{b_0}{W}=\frac{s}{q(r+1)}\ge\frac1{2s},
\]
because \(q=r+s\le2s\) and \(r+1\le s\). Also
\[
\frac{a_0}{W}\ge\delta_b
=\frac{s(s-1)}{b(b+s)(b+1)}
\ge\frac1{2r}.
\]
Each summand has multiplier (q+1)/(c+s+1) >= 1 because c <= r-1. For the last step, use \(b\le r-1\) and the exact nonnegative factorization
\[
2s(s-1)-(r-1)(r+s)=(s-r)(2s+r-1)\ge0.
\]

Again using the product formula,
\[
W\ge\binom{r+s}{r}
\ge\prod_{i=1}^{34}\frac{s+i}{i}
\ge\frac{(s+1)^{34}}{34!}
\ge168s^5.
\]
The last numerical inequality holds for \(s\ge35\), since
\(s^{29}\ge35^{29}>168\cdot34!\). The exact constant check is in the Lean file. Therefore
\[
a_0\ge W/(2r)\ge84s^5/r\ge84s^4,
\qquad
b_0\ge W/(2s)\ge84s^4.
\]
As \(K=s-1\), this is stronger than the claimed \(84K^4\) bound.

## From the reserve to integer rounding

There are at most \(m\) singleton pole sets and \(m-1\) adjacent two-pole sets, where \(m=\min(r,s)\). A singleton set contributes at most three endpoint indices and an adjacent pair at most four, so
\[
M\le3m+4(m-1)<7m\le7(K+1).
\]
For \(K\ge33\), \(K+1\le2K\), hence \(M\le14K\). The Lean theorem reserve_bound_of_core proves
\[
2M+4MK^3\le84K^4\le a_0,b_0.
\]

For each nonempty term, the pole set has size one or two and the excess degree is one. Its quotient residues are integers of the form
\[
\frac{(-k)^j(K-k)^{d-j}}
 {\prod_{\ell\in S\setminus\{k\}}(\ell-k)},
\qquad d=|S|+1\le3.
\]
The denominator is one because the two-pole sets are adjacent. Each term therefore contributes at most \(K^3\) in absolute value at each of at most two poles. Flooring its rational multiplicity leaves a total residual pole mass at most \(2MK^3\).

A negative unit residue at \(k\) is repaired by shifts \(k-1,k+1\); a positive one by two copies of \(k+1\), with the upper endpoint repaired by two copies of \(K-1\). The repair shift sum \(z_{\rm rep}=x+y-k\) satisfies \(0\le z_{\rm rep}\le K+1\). The available empty-word capacities are \(a_0+b_0\) in leading degree and \(Kb_0\) in constant degree.

Here is the remaining affine-completion check, including the fractional word constants. For every nonempty word, its constant is \(z=(d-j)K-\sum S\), where \(d=|S|+1\le3\), \(0\le j\le d\), and \(S\) is a singleton or adjacent pair. Thus \(-2K\le z\le3K\). If \(F\) is the sum of the fractional parts of the \(M\) nonempty multiplicities, \(T\) their signed constant contribution, \(R\) the total absolute residual pole mass, and \(Z\) the total repair constant cost, then
\[
0\le F\le M,\quad |T|\le3KM,\quad
R\le2MK^3,\quad 0\le Z\le(K+1)R.
\]
The remaining affine polynomial is \(At+C\), with
\[
A=a_0+b_0+F-R,\qquad C=Kb_0+T-Z.
\]
Using \(a_0,b_0\ge2M+4MK^3\) gives
\[
A\ge a_0+b_0-R\ge0,
\]
\[
C\ge Kb_0-3KM-(K+1)2MK^3
 \ge MK(2K^3-2K^2-1)\ge0,
\]
and
\[
KA-C=Ka_0+KF-KR-T+Z
 \ge Ka_0-2MK^4-3MK
 \ge MK(2K^3-1)\ge0.
\]
All final inequalities hold for \(K\ge33\). Hence \(0\le C\le KA\). Write \(C=qK+u\), \(0\le u<K\). If \(u=0\), use \(q\) copies of \(t+K\) and \(A-q\) copies of \(t\). If \(u>0\), use \(q\) copies of \(t+K\), one copy of \(t+u\), and \(A-q-1\) copies of \(t\). This is a nonnegative integer completion using only permitted shifts \(0,\ldots,K\).

Thus the universal common-word reserve, residual-residue budget, and real affine capacity inequalities are proved. If the total leading and constant coefficients \(W\alpha,W\gamma\) in the candidate's exact pole identity are integers, then \(A,C\) are integers after subtracting the integral floor and repair contributions, and the displayed Euclidean decomposition gives the final integer word completion. That upstream integrality is not yet independently derived from the original determinant/normalization. The coefficientwise top/previous comparison is now proved separately in [offdiag-top-previous-comparison-agent63.md](offdiag-top-previous-comparison-agent63.md). The exact local binomial-flux identity, determinant-to-pole identity and original-normalization correspondence remain independent obligations. No full theorem or verified-solution count is claimed.

## Reproducibility

Run python3 rowcore_common_reserve63.py in this directory. The script compares the two closed formulas above against the actual empty-pole entries produced by rowcorefull77.sparse, then checks the exact lower bounds, term-count bound, and required reserve on a deterministic parameter grid. The Lean file kernel-checks the core integer reserve implication and the three large numerical margins; the binomial product lower bounds are proved in the text above and exercised by the exact regression.
