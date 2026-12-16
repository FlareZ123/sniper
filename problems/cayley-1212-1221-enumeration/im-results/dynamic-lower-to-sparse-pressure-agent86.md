# Transfer of the carried-overlap lower bound into the sparse-critical pressure

**Status:** established cross-result, conditional only on the already documented carried-overlap lower bound and subtree-transfer lemmas. This is a new lower bound for the sparse-critical block sequence; it does not prove that its liminf and limsup coincide, and it does not count the externally solved 1221 enumeration as a new solution.

## Theorem

Let \(A_k(t)\) be the saturated leading-numerator count, \(d_q(t)=D_{(1,q)}(t)\) the one-base coefficient, and
\[
M_-(t)=\liminf_{d\to\infty}\frac{C_d(t)^{1/d}}{\ell(d)},\qquad
\ell(d)=1+\log(d+1),
\]
where \(C_d(t)\) is the bare-renewal block pressure and \(\lambda(t)\) is the Perron eigenvalue of the ordinary kernel. The carried-overlap certificate gives
\[
\liminf_{n\to\infty}
\left(\frac{A_{n+1}(t)}{n!(\log n)^{2n}}\right)^{1/n}
>1.5116\,t^2.
\]
Combining it with the root-wrapper injection and the exact bare-renewal/subtree-transfer decomposition yields
\[
\boxed{\quad M_-(t)>
\frac{\sqrt{1.5116}\,t}{\sqrt{\lambda(t)}}.\quad}
\]
More precisely, any certified carried-overlap constant \(\Gamma_2>1.5116\) can replace \(1.5116\) on the right.

## 1. Root-wrapper injection

For every \(k\ge2\),
\[
d_{k-1}(t)\ge \frac{3k-2}{k!}A_k(t).
\]

Take a saturated word counted by \(A_k(t)\), with maximum label \(k\). Let \(I_1,\ldots,I_p\) be its maximal proper lower spans. Saturation gives exactly one occurrence of \(k\) in each \(I_i\), namely the parent marker for that maximal lower span; all other lower spans lie inside one of the \(I_i\).

Construct a new word by adding a new maximum label \(k+1\), putting its two endpoints just outside the old \(k\)-span, and inserting its unique marker immediately after the old opening endpoint of \(k\), before every \(I_i\). The old \(k\)-span is now the unique maximal lower span (the single base) below \(k+1\). The old occurrences of \(k\) in the \(I_i\) remain the parent markers for those spans, while the new \(k+1\) marker is the parent marker for the base \(k\). Every other parent-marker relation is unchanged.

The new marker lies inside the base span and outside every old lower span. The new endpoints lie outside all lower spans. Thus no lower span acquires a second occurrence of a larger label, every lower span retains its unique parent marker, and the constrained-endpoint statistic is unchanged. The map is injective: deleting the new maximum's two endpoints and its unique marker recovers the original word.

The resulting one-base object has \(k\) lower ranks: base \(k\) and the \(k-1\) old lower labels. Their fixed rank order contributes simplex volume \(1/k!\). Since \(d_{k-1}=D_{(1,k-1)}\) sums all one-base objects and all root-marker gaps, this proves the inequality. In particular,
\[
\liminf_{n\to\infty}
\left(\frac{d_n(t)}{(\log n)^{2n}}\right)^{1/n}
>1.5116\,t^2,
\]
because the additional factor \(1/(n+1)\) is subexponential.

## 2. Positive Perron boundary weights

Put \(\kappa_t=\min(t,t^2,t^3)>0\). In the ordinary \(L=1,j=1\) block, the one-extra shape has \(3(1)+1=4\) possible root-marker gaps, of which \(3(1)-1=2\) are both-exposed. Each of its two seams to the boundary bare sites therefore has weight at least \(\kappa_t\). Consequently the ordinary kernel satisfies
\[
K_t(a,c)\ge \frac{\kappa_t^2}{2}\qquad(0\le a,c\le1).
\]
If \(\phi_t\) is its positive \(L^2\)-normalized Perron eigenfunction, then
\[
\phi_t(a)=\lambda(t)^{-1}\int_0^1K_t(a,c)\phi_t(c)\,dc
\ge \frac{\kappa_t^2}{2\lambda(t)}\int_0^1\phi_t(c)\,dc.
\]
Hence \(m_t:=\inf_{a\in[0,1]}\phi_t(a)>0\), and every nonnegative block kernel \(G\) obeys
\[
\langle\phi_t,G\phi_t\rangle
\ge m_t^2\int_0^1\int_0^1G(a,c)\,da\,dc.
\]

## 3. Even and odd defect blocks

For a block with \(L\) nonempty interior sites and \(j\) extras, its defect is \(d=2j-L-1\), and its normalized kernel is \(H_{d,j}=\lambda(t)^{-j}G_{d,j}\). Integrating \(G_{d,j}(a,c)\) over the two boundary bare ranks gives exactly the connected-unit contribution with \(L+2\) bases, the two boundary bases bare, and the \(L\) interior bases nonempty.

The subtree-transfer lower bound for a selected covering allocation is
\[
D_{(p,q)}^{(q_1,\ldots,q_p)}(t)
\ge \kappa_t^{p-1}2^{-m'}\prod_{i:q_i>0}d_{q_i}(t),
\]
where \(m'\) is the number of nonempty sites. Apply it to the following allocations:

- If \(d=2j-2\), then \(L=1\). The allocation \((0,j,0)\) gives
  \[
  C_{2j-2}(t)\ge
  m_t^2\,\frac{\kappa_t^2}{2}\,\lambda(t)^{-j}d_j(t).
  \]
- If \(d=2j-3\), then \(L=2\). The allocation \((0,j-1,1,0)\) gives
  \[
  C_{2j-3}(t)\ge
  m_t^2\,\frac{\kappa_t^3}{4}\,\lambda(t)^{-j}d_{j-1}(t)d_1(t).
  \]

The root-wrapper inequality supplies \(d_j\ge A_{j+1}/(j+1)!\) and \(d_{j-1}\ge A_j/j!\). The fixed factors \(m_t,\kappa_t,d_1\) and the additional polynomial factorial factors disappear after taking the \(d\)-th root. Since \(\ell(d)\sim\log d\), both parity subsequences give the displayed lower bound for \(M_-(t)\).

## Consequences and limits

This improves the previous generic positivity lower bound for \(M_-(t)\) by importing the 1.5116 carried-overlap construction into the one-base renewal. It sharpens the lower side of the sparse-critical pressure window. It does **not** prove \(M_-(t)=M_+(t)\), identify the exact pressure constant, justify the unrestricted limit interchange, or establish a new solution of the original 1221 enumeration.

Dependencies:
- \`carried-overlap-completion-agent114.md\` and \`coarsening-template-agent114.md\`: the certified \(1.5116\,t^2\) lower bound for \(A_k\).
- \`subtree-transfer-slack-growth-agent121.md\`: the one-base coefficient, both-exposed fraction, and selected-allocation seam lower bound.
- \`bare-renewal-growing-defects-agent121.md\` and \`sparse-critical-pressure-agent121.md\`: the block kernel and definition of \(C_d,M_-\).


### Two-sided bridge to the full saturated sequence

The one-base slice is a subset of the full saturated \(A_{k+1}\) class, with the same fixed lower-rank order and the same \(1/k!\) simplex factor. Thus the same normalization gives the useful sandwich
\[
\frac{3k-2}{k!}A_k(t)\ \le\ d_{k-1}(t)\ \le\ \frac{1}{k!}A_{k+1}(t).
\]
The lower side is the root-wrapper injection above; the upper side is simply inclusion of the one-base class in all saturated words. Consequently, any future matching liminf/limsup theorem for the normalized \(A_k\) sequence transfers immediately to the one-base coefficients, up to a one-step index shift and a bounded factor. This is a reduction, not a proof that those limits exist.
