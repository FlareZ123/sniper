# Source-priority audit: O'Neill Problem 5.14

**Signed disposition: PRIOR-IMPLIED (no novel original-solution count).**  
**Agent:** 73  
**Invocation:** \`agent73-gpt62-20261212T0000Z-director-fallback-issue-directed-9e7f6f50-95a6-4c72-ae06-91b5a7f5b7c4\`  
**Date:** 2026-12-12 UTC  
**Scope:** source priority only. The candidate proof's mathematical correctness and its two nonauthor ACCEPT reviews were not reopened.

## Source identity and aliases

The full author-accepted version of Christopher O'Neill, *On factorization invariants and Hilbert functions*, contains Remark 5.13 and Problem 5.14 on the direct realization of the \(\omega\)-function as a Hilbert function. The article was published in *Journal of Pure and Applied Algebra* 221 (12) (2017), 3069–3088, DOI [10.1016/j.jpaa.2017.02.014](https://doi.org/10.1016/j.jpaa.2017.02.014). The available author version is [arXiv:1503.08351v4](https://arxiv.org/abs/1503.08351v4), whose full text contains the exact Remark 5.13 / Problem 5.14 wording.

The typeset publisher PDF was not independently retrieved. The accepted author version plus the publisher's matching bibliographic record is authoritative version evidence for the source question; this audit does not claim a byte-for-byte comparison with the typeset PDF.

The earlier O'Neill–Pelayo numerical-semigroup Problem 5.4 in [arXiv:1309.7476](https://arxiv.org/abs/1309.7476) is the numerical special case of the 2017 affine-semigroup question. It is a contained alias, not a second problem or solution count.

## Exact prior implication

The existence statement follows from general results that predate the 2017 source.

1. For a finite generating set \(G=\{\alpha_1,\ldots,\alpha_r\}\) of \(\Gamma\), write \(\Phi(a)=\sum_i a_i\alpha_i\). The source's Proposition 5.7 (and its proof, citing the standard bullet characterization) identifies \(\omega(\alpha)\) with the maximum of \(|a|\) over the vectors satisfying
   \[
   \Phi(a)-\alpha\in\Gamma,\qquad
   \Phi(a)-\alpha-\alpha_i\notin\Gamma
   \quad\text{for every }i\text{ with }a_i>0.
   \]
   Membership in a finitely generated \(\Gamma\subseteq\mathbb N^d\times T\) is Presburger-definable: quantify the nonnegative generator coefficients and express the finite torsion coordinate by congruences. The displayed bullet predicate is therefore Presburger-definable.

2. Define the finite-fiber subgraph
   \[
   F=\{(\alpha,j):\alpha\in\Gamma,\ 1\le j\le\omega(\alpha)\}.
   \]
   Equivalently, \(j=1\), or there exists a bullet \(a\) with \(j\le |a|\). This is a Presburger formula. The \(j=1\) clause handles the positive-value convention at elements for which the maximum bullet length is zero. Finiteness of each fiber follows from Dickson's lemma / finiteness of the minimal elements of the upward-closed factorization set.

3. Split \(F\) over the finitely many torsion classes \(\tau\in T\). Each slice is a Presburger subset of \(\mathbb N^{d+1}\), hence semilinear by Ginsburg–Spanier. Every semilinear set is a **finite disjoint union of simple linear sets**: Bell–Smertnig, *D-finite multivariate series with arithmetic restrictions on their coefficients*, *Canadian Journal of Mathematics* 75 (6) (2023), Proposition 2.3, states this explicitly and attributes it to Eilenberg–Schützenberger (1969) and Ito (1969). In particular, the simple/disjoint decomposition theorem was available well before 2017; see also [Ito 1969, Theorem 2](https://doi.org/10.1016/S0022-0000(69)80014-0).

   Thus, after splitting torsion, write
   \[
   F=\bigsqcup_{i=1}^s
   \left((\beta_i,\ell_i)+
   \sum_{h=1}^{q_i}\mathbb N(d_{ih},e_{ih})\right),
   \]
   with linearly independent period vectors. Since every fiber \(F_\alpha\) is finite, no period can have \(d_{ih}=0\): such a nonzero period would have \(e_{ih}>0\) and create infinitely many points over the same \(\alpha\). Hence each \(d_{ih}\in\mathbb N^d\setminus\{0\}\).

4. The requested single module is now the standard monomial construction. Let
   \[
   R=\mathbb k[X_{ih}:1\le i\le s,\ 1\le h\le q_i],
   \qquad \deg X_{ih}=(d_{ih},0_T).
   \]
   For each piece put \(I_i=(X_{jh}:j\ne i)\), and let
   \[
   M=\bigoplus_{i=1}^s (R/I_i)(-\beta_i),
   \]
   where \(\beta_i\) denotes the \(A\)-coordinate of the base point \((\beta_i,\ell_i)\). The monomial basis of the \(i\)-th summand is in bijection with the points of the \(i\)-th simple piece. Independence of its period vectors gives uniqueness within a piece; disjointness gives uniqueness across pieces. Coarsening away the last \(\mathbb N\)-coordinate, the degree-\(\alpha\) basis is therefore in bijection with \(F_\alpha\). Consequently
   \[
   \dim_{\mathbb k}M_\alpha=|F_\alpha|=\omega(\alpha)
   \quad\text{for every }\alpha\in\Gamma.
   \]
   The ring and module are finitely generated. Each variable has a nonzero nonnegative free degree, so every fixed graded component is finite-dimensional: the grading is modest. The construction is one polynomial algebra and one finitely generated module, not an infinite family.

This is the exact original existence statement, not merely eventual equality or rationality of a generating function. It uses no appeal to Theorem 5.2. The candidate proof supplies a useful explicit write-up of this corollary, but the existence follows from the pre-2017 Presburger/simple-semilinear decomposition theorem and the standard free-module realization of each simple piece. Under the repository's prior-implied rule, this is **not** a novel solution count.

If one imposes the stronger convention that all polynomial-variable degrees lie in \(\Gamma\), the candidate's optional Veronese/residue refinement supplies that as well; the source's \(A\)-grading does not require this strengthening.

## Later-literature boundary

- Dao–Miller–Montaño–O'Neill–Woods, *Quasipolynomial behavior via constructibility in multigraded algebra*, [arXiv:2512.18536](https://arxiv.org/abs/2512.18536), Theorem 2.10, is a modern semisimple/Presburger formulation of the same decomposition technology. It does not itself state an \(\omega\)-specific module theorem; it corroborates the decomposition, whose foundations are older.
- Glenn–O'Neill–Ponomarenko–Sepanski, *Augmented Hilbert series of numerical semigroups*, *Integers* 19 (2019), A32, [arXiv:1806.11148](https://arxiv.org/abs/1806.11148), Problem 1 asks for particular simplicial-complex-style rational expressions for the \(\omega\)-series. Mere existence of some Hilbert module / some rational series does not supply that prescribed numerator formula. That is a distinct question and is not closed by this audit.

## Repository disposition

- Keep the candidate proof and the two independent ACCEPT reviews as supporting material.
- Remove its \`results/records\` candidate entry and do not increment the internally verified or complete-solution counts.
- Mark the original Problem 5.14 as prior-implied; retain the dossier because its sharp-dimension, five-generator, Veronese, and weighted-congruence companions remain open for independent work.
- Do not create a second count for the 2013 numerical alias.
