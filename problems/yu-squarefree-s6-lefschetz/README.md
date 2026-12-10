# Yu Conjecture S6: product-of-linear-forms Lefschetz property

**Status:** active; the full conjecture remains open. A repeated-factor support criterion is established below.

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
The top-power premise forces \(n\ge n_0:=2k+i+2j\). The problem is a special case of the broader A7.2 product-exchange conjecture: take every form indexed by its set \(H\) to be the same form \(u\). It is recorded separately because S6 is an explicit original conjecture and has a useful support-sensitive reduction.

**Original source:** Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, Conjecture S6 (2026 preprint): [source manuscript](https://www.preprints.org/manuscript/202603.0035/v1). The source explicitly notes that the case \(j=1\) follows from D5. A targeted literature search on 2026-12-10 found no later resolution; this is evidence of current open status, not a proof that no unpublished solution exists.

## Strongest established conclusion

In characteristic zero, D5 and L1 give the following repeated-factor criterion. If
\[
g=v^m h,\qquad q=k+j-m,
\]
and
\[
|\operatorname{supp}(u)|\ge2q+i,
\qquad
|\operatorname{supp}(u)\cup\operatorname{supp}(v)|\ge2q+i+m+1,
\]
then
\[
fg\ne0\quad\Longrightarrow\quad fgu^i\ne0.
\]
The proof is in [the repeated-factor support criterion](results/one-factor-support-criterion.md).

Consequences for S6:

- Taking \(m=1\), S6 holds if one factor \(v_s\) satisfies \(|\operatorname{supp}(u)|\ge n_0-2\) and \(|\operatorname{supp}(u)\cup\operatorname{supp}(v_s)|\ge n_0\).
- In particular, S6 holds for every \(j\ge1\) when \(u\) has full support. In this subcase the top-power premise is unnecessary.
- Taking \(m=j\), the entire pure-power case \(g=v^j\) follows from D5 and L1.

## What remains open

The unresolved core is a product of distinct factors for which no individual factor or repeated block meets the support inequalities above. In particular, the top-power condition may be witnessed only by a joint contribution of several factors of \(g\). The D5 reduction then does not isolate a sufficiently large repeated block.

The next useful decision is to understand whether the remaining cases reduce to a smaller S6 instance after selecting a nonzero permanent term in the coefficient matrix of the factors on variables outside \(\operatorname{supp}(u)\), or whether a counterexample exists in that minimal-support regime.

## Related repository work

- [Yu squarefree product-exchange dossier](../yu-squarefree-product-exchange/README.md): A7.1/A7.2, including the disjoint-translation coefficient theorem.
- [Root results index](../../results/README.md): no complete solution is counted for S6.
