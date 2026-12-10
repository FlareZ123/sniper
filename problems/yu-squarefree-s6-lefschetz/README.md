# Yu Conjecture S6: product-of-linear-forms Lefschetz property

**Status:** active; the full conjecture remains open. A support-controlled subcase is established below.

## Exact problem

Work in the squarefree algebra
\[
A^n_{\mathbb F}=\mathbb F[x_1,\ldots,x_n]/(x_1^2,\ldots,x_n^2).
\]
Let \(f\in A_k\), let \(g=v_1\cdots v_j\in A_j\) be a product of \(j\) linear forms, and let \(u\in A_1\). Conjecture S6 asks whether, for the nontrivial range \(i,j\ge1\),
\[
fg\ne0\quad\text{and}\quad gu^{2k+i+j}\ne0
\quad\Longrightarrow\quad
fgu^i\ne0.
\]
The top-power premise forces \(n\ge n_0:=2k+i+2j\). The problem is a special case of the broader A7.2 product-exchange conjecture: take every form indexed by its set \(H\) to be the same form \(u\). It is recorded separately because S6 is an explicit original conjecture and has a useful support-sensitive reduction.

**Original source:** Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, Conjecture S6 (2026 preprint): [source manuscript](https://www.preprints.org/manuscript/202603.0035/v1). The source explicitly notes that the case \(j=1\) follows from D5. A targeted literature search on 2026-12-10 found no later resolution; this is evidence of current open status, not a proof that no unpublished solution exists.

## Strongest established conclusion

In characteristic zero, the following sufficient criterion is proved from the source's L1 and D5 theorems.

Let \(q=k+j-1\). If some factor \(v_s\) of \(g\) satisfies
\[
|\operatorname{supp}(u)|\ge 2q+i
\quad\text{and}\quad
|\operatorname{supp}(u)\cup\operatorname{supp}(v_s)|\ge 2q+i+2,
\tag{1}
\]
then
\[
fg\ne0\quad\Longrightarrow\quad fgu^i\ne0.
\]
In particular, S6 holds whenever \(u\) has full support: the premise \(gu^{2k+i+j}\ne0\) gives \(n\ge2k+i+2j\), while (1) becomes only the weaker bounds \(n\ge n_0-2\) and \(n\ge n_0\).

The same criterion covers further cases where \(u\) misses at most two variables and one factor of \(g\) supplies enough of the missing support. It does not settle configurations in which the support needed by the top product is distributed across several factors and no single factor meets (1).

**Proof:** see [the support criterion and proof](results/one-factor-support-criterion.md).

## What remains open

The unresolved core is the regime where
\[
|\operatorname{supp}(u)|<2k+2j+i-2
\]
or no individual factor \(v_s\) makes the union bound in (1). In particular, the top-power condition may be witnessed only by a joint contribution of several factors of \(g\). The D5 reduction then does not isolate a single factor, and the above argument stops.

The next useful decision is to understand whether the remaining cases reduce to a smaller S6 instance after selecting a nonzero permanent term in the coefficient matrix of the factors on variables outside \(\operatorname{supp}(u)\), or whether a counterexample exists in that minimal-support regime.

## Related repository work

- [Yu squarefree product-exchange dossier](../yu-squarefree-product-exchange/README.md): A7.1/A7.2, including the disjoint-translation coefficient theorem.
- [Root results index](../../results/README.md): no complete solution is counted for S6.
