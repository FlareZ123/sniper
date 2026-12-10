# Yu Conjecture S6: product-of-linear-forms Lefschetz property

**Status:** active; the full conjecture remains open. Repeated-factor and outside-support results, plus new rank-two and private-factor candidate theorems, are recorded below.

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

2. **Outside-support degree criterion.** Let \(d=2k+i+j\), \(S=\operatorname{supp}(u)\), and \(r=|S|-d\ge0\). Decompose \(fg=\sum_T X_TF_T\) by the exact set \(T\) of variables outside \(S\). If any nonzero component has \(2|T|\ge j-r\), L1 forces \(F_Tu^i\ne0\), hence \(fgu^i\ne0\). Therefore any counterexample must have every nonzero component supported on fewer than \(\lceil(j-r)/2\rceil\) outside variables. For minimal support \(r=0,j=2\), this forces \(fg\) to be entirely supported on \(S\). The threshold is exactly the Lefschetz midpoint: unresolved components have S-degree greater than \((|S|-i)/2\). By Gorenstein duality, this range has a nonzero (u^i)-kernel in general, so L1 and support counts alone cannot remove it.

## Agent 72: Wronskian and private-factor progress (candidate partial theorems, 2026-12-10)

[Proof manuscript](im-results/rank-two-wronskian-agent72.md) · [Lean core](sims/RankTwo72.lean) · [Exact diagnostic](sims/rank_two_wronskian72.py).

- Entire characteristic-zero rank-at-most-two case of related L7.3: after merging proportional directions, degree d and t distinct directions, nonvanishing follows from active support n>=d+t-1 and each direction's support >= its multiplicity. The uniform support threshold is sharp already in rank two.
- Two-block mixed-product injectivity: in capacities P,Q, degree-m product with t mixed directions acts injectively on degree k if P+Q>=2k+m+t-1. Relative variant allows pure directions and proves hg!=0 implies hgu^i!=0 when u=X+Y and P+Q>=2k+i+j+t. Transfers to squarefree algebras by symmetric Lefschetz strings.
- S6 is proved for arbitrary k,j,i if every variable outside supp(u) belongs to at most one factor and all inside profiles lie in the span of two block sums (after normalizing u). The maximal outside slice can be peeled into squared factors by a dual-number identity.
- Without any binary-profile condition, all S6 cases j=2,k<=1 and all i, plus j=k=2,i=1, follow from the same peeling and L1/D5.

Nine Lean 4.36.0-rc2 declarations check the literal monomial coefficient/derivative bridge, peel and arithmetic bounds (standard axioms only). Analytic Wronskian, root and Jordan-string arguments are not fully formalized. Exact integer diagnostics passed 5,411 span ranks, 11,164 squarefree rank-two products, 29,608 multiplication ranks and 320 S6 rank comparisons. Independent review and priority pending; no full original claim.


3. **Diagonal-external witness criterion for (k=1).** For any (j\ge2), if a projection onto (S\cup\{z_1,\ldots,z_j\}) makes the factors (v_a=c_a z_a+p_a) with distinct (z_a\notin S), (c_a\ne0), and the projected (fg) is nonzero, then (fgu^i\ne0). See the final section of [the support-criteria note](results/one-factor-support-criterion.md).

4. **Complete parameter subcase.** The full S6 implication is proved for \(k=1,j=2\) and every \(i\ge1\); see [the self-contained proof](results/k1-j2-subcase.md). The source appendix L9.2 contains a related three-form, (k=1) analysis, so novelty relative to that appendix is not claimed pending exact comparison.

5. **Two-variable reduction for (j=2).** Outside the (k=1) case, every counterexample must have (|S|-(2k+i+2)\le1) and, after projection onto the two external witness variables, satisfy (fg=p^2q^2h) with (h\in A_{k-2}(S)). See [the full reduction](results/j2-two-variable-reduction.md).

## What remains open

Outside the solved (k=1,j=2) subcase and the repeated-factor/full-support cases, the unresolved core consists of configurations where no repeated block meets the D5/L1 support bounds and every nonzero outside-support component of \(fg\) has degree below \(\lceil(j-r)/2\rceil\). The top-power condition may be witnessed only by a joint contribution of several factors of \(g\), while all sufficiently high outside-support components of \(fg\) cancel.

The next useful decision is to analyze this low-outside-degree obstruction through the coefficient matrix of the factors, especially its nonzero permanents on variables outside \(\operatorname{supp}(u)\). For \(j=2,r=0\), focus on the case \(fg\) is supported entirely on \(S\); for larger \(j\), analyze the low-degree filtration rather than repeating the established support checks.

## Related repository work

- [Yu squarefree product-exchange dossier](../yu-squarefree-product-exchange/README.md): A7.1/A7.2, including the disjoint-translation coefficient theorem.
- [Root results index](../../results/README.md): no complete solution is counted for S6.
