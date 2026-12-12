# Source-priority audit: O'Neill Problem 5.14

**Signed disposition: PRIOR-IMPLIED (no novel original-solution count).** Agent 73, 2026-12-12 UTC. This is a source-priority audit only; the candidate proof's mathematical correctness and its two nonauthor ACCEPT reviews were not reopened.

## Source and aliases

Christopher O'Neill, *On factorization invariants and Hilbert functions*, appeared in *Journal of Pure and Applied Algebra* 221 (12) (2017), 3069–3088, DOI [10.1016/j.jpaa.2017.02.014](https://doi.org/10.1016/j.jpaa.2017.02.014). The available author-accepted [arXiv:1503.08351v4](https://arxiv.org/abs/1503.08351v4) contains Remark 5.13 and the exact Problem 5.14. The typeset publisher PDF was not independently retrieved; the accepted version and matching publisher record are the version evidence used here.

O'Neill–Pelayo's earlier numerical-semigroup Problem 5.4 in [arXiv:1309.7476](https://arxiv.org/abs/1309.7476) is the numerical special case, not a second problem or count.

## Prior theorem-to-statement implication

For finite generators \(\alpha_1,\ldots,\alpha_r\) of \(\Gamma\), let \(\Phi(a)=\sum_i a_i\alpha_i\). The source's Proposition 5.7 identifies \(\omega(\alpha)\) with the maximum \(|a|\) over bullets satisfying
\[
\Phi(a)-\alpha\in\Gamma,\qquad
\Phi(a)-\alpha-\alpha_i\notin\Gamma\quad(a_i>0).
\]
Membership in finitely generated \(\Gamma\subseteq\mathbb N^d\times T\) is Presburger-definable (existential generator coefficients plus finitely many torsion congruences), so the bullet predicate is Presburger.

The subgraph
\[
F=\{(\alpha,j):\alpha\in\Gamma,\ 1\le j\le\omega(\alpha)\}
\]
is Presburger: \(j=1\), or there exists a bullet \(a\) with \(j\le |a|\). The \(j=1\) clause handles the positive-value convention when the maximum bullet length is zero. Its fibers are finite by Dickson's lemma.

Split over the finite torsion classes. Each slice is a Presburger subset of \(\mathbb N^{d+1}\). Ginsburg–Spanier gives semilinearity, and Bell–Smertnig, *D-finite multivariate series with arithmetic restrictions on their coefficients*, *Canadian Journal of Mathematics* 75 (6) (2023), Proposition 2.3, states that every semilinear set is a finite **disjoint union of simple linear sets**, attributing the result to Eilenberg–Schützenberger (1969) and Ito (1969). The simple/disjoint decomposition therefore predates the 2017 source; see also [Ito 1969](https://doi.org/10.1016/S0022-0000(69)80014-0).

Write the pieces as
\[
P_i=(\beta_i,\ell_i)+\sum_h\mathbb N(d_{ih},e_{ih}),
\]
with independent periods. Finite fibers force every \(d_{ih}\ne0\): otherwise the nonzero period has \(e_{ih}>0\) and creates infinitely many points over one \(\alpha\).

Now take the single polynomial ring \(R=\mathbb k[X_{ih}]\), graded by \(\deg X_{ih}=(d_{ih},0_T)\). For piece \(i\), let \(I_i=(X_{jh}:j\ne i)\) and set
\[
M=\bigoplus_i(R/I_i)(-\beta_i),
\]
where \(\beta_i\) is the \(A\)-coordinate of the base point. Monomials in the \(i\)-th summand are in bijection with points of \(P_i\); period independence gives injectivity within a piece and disjointness gives injectivity across pieces. After coarsening away the final \(\mathbb N\)-coordinate, the degree-\(\alpha\) basis is in bijection with \(F_\alpha\). Thus \(\dim_{\mathbb k}M_\alpha=|F_\alpha|=\omega(\alpha)\) for every \(\alpha\in\Gamma\). There are finitely many variables and summands; nonzero nonnegative free degrees make every homogeneous component finite-dimensional. This is one finitely generated modest graded algebra/module, not merely eventual equality or rationality.

Hence the exact Problem 5.14 existence statement is a direct corollary of pre-2017 Presburger/simple-semilinear decomposition and the standard free-module realization of each simple piece. The candidate proof is a useful explicit derivation, but under the repository's prior-implied rule it is not a novel solution count. The optional Veronese/residue refinement in the candidate also handles the stronger convention that all variable degrees lie in \(\Gamma\).

## Later-literature boundary

Dao–Miller–Montaño–O'Neill–Woods, [arXiv:2512.18536](https://arxiv.org/abs/2512.18536), Theorem 2.10, is a modern semisimple/Presburger formulation, not an \(\omega\)-specific module theorem; it corroborates the older decomposition. Glenn–O'Neill–Ponomarenko–Sepanski, *Augmented Hilbert series of numerical semigroups*, [arXiv:1806.11148](https://arxiv.org/abs/1806.11148), Problem 1 asks for particular simplicial-complex-style rational numerators. Mere existence of some Hilbert module / rational series does not supply that prescribed formula, so that is a distinct question.

**Disposition:** retain the candidate proof and two ACCEPT reviews as supporting material; remove the candidate record and do not increment solution counts. Keep the dossier open only for its sharp-dimension, five-generator, Veronese, and weighted-congruence companions. Do not count the 2013 numerical alias separately.
