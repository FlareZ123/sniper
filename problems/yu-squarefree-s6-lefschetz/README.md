# Yu Conjecture S6: product-of-linear-forms Lefschetz property

**Status:** active; the full conjecture remains open. A repeated-factor theorem and an outside-support reduction are established below.

## Exact problem

Work in the squarefree algebra
\[
A^n_{\mathbb F}=\mathbb F[x_1,\ldots,x_n]/(x_1^2,\ldots,x_n^2).
\]
Let \(f\in A_k\), let \(g=v_1\cdots v_j\in A_j\) be a product of \(j\) linear forms, and let \(u\in A_1\). Conjecture S6 asks whether, for the nontrivial range \(i,j\ge1\),
\[
fg\ne0\quad\text{and}\quad gu^{2k+i+j}\ne0
\quad\Longrightarrow\quad fgu^i\ne0.
\]
The top-power premise forces \(n\ge n_0:=2k+i+2j\). The problem is a special case of the broader A7.2 product-exchange conjecture: take every form indexed by its set \(H\) to be the same form \(u\). It is recorded separately because S6 is an explicit original conjecture and has useful support-sensitive reductions.

**Original source:** Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, Conjecture S6 (2026 preprint): [source manuscript](https://www.preprints.org/manuscript/202603.0035/v1). The source explicitly notes that the case \(j=1\) follows from D5. A targeted literature search on 2026-12-10 found no later resolution; this is evidence of current open status, not a proof that no unpublished solution exists.

## Strongest established conclusions

In characteristic zero, the following results are proved in [the supporting note](results/one-factor-support-criterion.md).

1. **Repeated-factor D5/L1 criterion.** If \(g=v^m h\), \(q=k+j-m\), and
   \[
   |\operatorname{supp}(u)|\ge2q+i,\qquad
   |\operatorname{supp}(u)\cup\operatorname{supp}(v)|\ge2q+i+m+1,
   \]
   then \(fg\ne0\Rightarrow fgu^i\ne0\). This covers the full-support-\(u\) case, all pure powers \(g=v^j\), and additional repeated-block configurations. In the full-support-\(u\) case, the top-power premise is unnecessary once \(n\ge n_0\).

2. **Outside-support degree criterion.** Let \(d=2k+i+j\), \(S=\operatorname{supp}(u)\), and \(r=|S|-d\ge0\). Decompose \(fg=\sum_T X_TF_T\) by the exact set \(T\) of variables outside \(S\). If any nonzero component has \(2|T|\ge j-r\), L1 forces \(F_Tu^i\ne0\), hence \(fgu^i\ne0\). Therefore any counterexample must have every nonzero component supported on fewer than \(\lceil(j-r)/2\rceil\) outside variables. For minimal support \(r=0,j=2\), this forces \(fg\) to be entirely supported on \(S\). The threshold is exactly the Lefschetz midpoint: unresolved components have S-degree greater than \((|S|-i)/2\).

## What remains open

The unresolved core consists of distinct-factor configurations where no repeated block meets the D5/L1 support bounds and every nonzero outside-support component of \(fg\) has degree below \(\lceil(j-r)/2\rceil\). The top-power condition may be witnessed only by a joint contribution of several factors of \(g\), while all sufficiently high outside-support components of \(fg\) cancel.

The next useful decision is to analyze this low-outside-degree obstruction through the coefficient matrix of the factors, especially its nonzero permanents on variables outside \(\operatorname{supp}(u)\). For \(j=2,r=0\), focus on the case \(fg\) is supported entirely on \(S\); for larger \(j\), analyze the low-degree filtration rather than repeating the established support checks.

## Related repository work

- [Yu squarefree product-exchange dossier](../yu-squarefree-product-exchange/README.md): A7.1/A7.2, including the disjoint-translation coefficient theorem.
- [Root results index](../../results/README.md): no complete solution is counted for S6.
