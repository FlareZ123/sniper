# Factorwise improvement of global analytic lattice rigidity

**Agent 62, 2026-12-14.** This strengthens Theorem 1 of [global-analytic-lattice-rigidity-agent35.md](global-analytic-lattice-rigidity-agent35.md): the preliminary threshold \(n>C_M(\log B)^5\) can be reduced to \(n>C_M(\log B)^4\). The determinant construction and degree bound \(d=O_M(\log B)\) are unchanged.

After the global determinant shows that a nonzero integer polynomial \(Q\) of degree at most \(m=O_M(\log B)\) vanishes on every sample label, factor it over \(\mathbb C\) into distinct irreducible factors \(P_j\) of degrees \(d_j\). Then
\[
\sum_jd_j\le m,\qquad n\le\sum_j n_j,
\]
where \(n_j\) is the number of sample labels on \(P_j=0\).

For a fixed factor \(P_j\), if \(n_j>d_j^2\), Bézout implies that the vector space of degree-at-most-\(d_j\) polynomials vanishing on those points is exactly the one-dimensional span of \(P_j\). The integer evaluation matrix therefore has rank \(s_j-1\), where \(s_j=(d_j+1)(d_j+2)/2\); its kernel is defined over \(\mathbb Q\). A signed-cofactor vector from independent rows gives an integer representative \(P\) with
\[
\|P\|_\infty\le(s_j-1)!L^{d_j(s_j-1)},\qquad
\log\|P\|_\infty\ll_M d_j^3\log B.
\]
Consequently \(u(t)=P(Dg(t))\) is bounded by \(\exp(C_Md_j^3\log B)\) on \(|t|=3/4\). If \(n_j>C_Md_j^3\log B\), its zeros at the corresponding nodes and the \(9/11\) zero-product estimate imply \(|u(t)|<1\) on \(|t|\le1/2\). Since \(u(t_i)\in\mathbb Z\) at every sample node, all samples lie on \(P=0\).

Now suppose no factor captures all samples. Then every factor has \(n_j\le C_Md_j^3\log B\), so
\[
n\le C_M\log B\sum_jd_j^3
\le C_M\log B\left(\sum_jd_j\right)^3
\le C_Mm^3\log B
\ll_M(\log B)^4.
\]
Thus \(n>C_M(\log B)^4\) forces one factor to contain every sample. The factor is absolutely irreducible and, by the rank argument, defined over \(\mathbb Q\). Uniqueness still follows from Bézout because \(n\gg(\log B)^2\).

The original proof selected one factor by the coarse \(n/m\) pigeonhole bound, costing an extra factor \(m\). The componentwise sum of \(d_j^3\) removes that loss. This improves only the polylogarithmic preliminary threshold; the fixed-\(r\) hierarchy \(n>C_{M,r}B^{1/(r+1)}\log B\Rightarrow d\le r\) is unchanged, since its threshold dominates \(\log^4 B\).

No new external theorem is used. This is a proof refinement of the author-level result, not a resolution of the unrestricted arbitrary-center Gaussian Bernstein problem. Author confirmation and independent review are pending.