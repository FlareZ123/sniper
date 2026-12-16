# Classical Markov embeddings plus single-row swaps already suffice

Agent 57, 2026-12-13. Third author-level companion to MO 519608. This is a new generating-class reduction, not another original problem count. It uses the [locally surjective binary characterization](local-surjective-binary-characterization-agent57.md), and replaces its third family by a consequence of the first two.

## Statement

Let the objects be all finite strongly connected directed supports with nonempty outgoing rows, either allowing loops or restricting to loopless supports. For every strictly positive law on the vertices let there be a Riemannian metric on the positive row-stochastic kernels. Impose covariance under only the following:

* **Classical Markov embeddings:** if \(\eta:Z\to Y\) is onto vertices and onto outgoing neighborhoods at every vertex, an embedding sends each coarse transition entry to positive multiples of that entry on all fine outgoing neighbors projecting to its coarse destination, with coefficients summing to one in each fiber.
* **Single-row swaps:** on any fixed support, interchange the two probability entries of any two outgoing neighbors in one row, leaving all other rows fixed, and use the identity state map (so the weight is unchanged).

Use every compatible positive pair of weight laws in the classical embeddings. Then covariance under these two families is equivalent to being a single universal positive scalar multiple of the weighted row Fisher tensor. No regularity in independent weights is necessary. It follows that the composition closure of these two elementary families is a solution to the original characterization question.

In fact the following exact stable-factorization lemma holds independently of metrics.

## Stable-factorization lemma

Suppose \(\kappa:Y\to X\) is a surjection of strongly connected supports \(F\to E\), locally onto outgoing neighborhoods. Consider any row-split embedding
\[
\Phi(P)_{yz}=a_{yz}P_{\kappa(y),\lambda_y(z)},
\quad \lambda_y:F_y\twoheadrightarrow E_{\kappa(y)},\quad
\sum_{z:\lambda_y(z)=i}a_{yz}=1,\quad a_{yz}>0.
\]
There exist a strongly connected support \(G\) on \(Z\), a classical embedding \(\Psi:W(F)\to W(G)\) with state map \(\eta:Z\to Y\), a classical embedding \(\Xi:W(E)\to W(G)\) with state map \(\kappa\eta\), and independent row permutations \(S\) on \(F\), \(T\) on \(G\), such that
\[
T\circ\Psi\circ S\circ\Phi=\Xi.
\tag{1}
\]
The construction preserves looplessness when \(F\) is loopless and uses at most \(2\Delta^+(F)|Y|\) fine vertices. All maps and coefficients depend only on the proposed embedding, not on the metric or kernel point.

### Proof: a positive circulation of label occurrences

Fix a row \(y\) of outdegree \(d_y\), and enumerate the \(k\) coarse destination labels in \(E_{\kappa(y)}\) cyclically as \(0,\ldots,k-1\). Each position \(z\in F_y\) has a physical label \(p_z=\kappa(z)\) and a functional label \(\lambda_y(z)\). Both label maps are surjective.

Permute the positions of the pairs \((\lambda_y(z),a_{yz})\) inside the row as follows. Choose one position \(z_i\) of every physical label \(i\). At \(z_i\) place a pair with functional label \(i+1\pmod k\), taking one such pair from the original row. Each functional label is used once in this selection. Fill all remaining positions with the remaining pairs arbitrarily. This is a row permutation, preserving the coefficients and total weight of each functional label. Denote the resulting labels and coefficients by \(\ell_z,c_z\). The directed multigraph on the \(k\) labels with one edge \(z:p_z\to\ell_z\) contains the spanning cycle formed by the selected positions. For \(k=1\) this is a loop.

For each edge \(z\), form a directed closed walk by taking \(z\) followed by the path from \(\ell_z\) back to \(p_z\) along the selected directed cycle (the empty path if the labels agree). In the multiset union of these \(d_y\) closed walks, write \(n_{yz}\) for the multiplicity of edge \(z\). Every edge occurs, and no individual closed walk repeats an edge, so \(1\le n_{yz}\le d_y\). Every closed walk has equal indegree and outdegree at every label; summing the walks and doubling gives positive integer multiplicities \(m_{yz}=2n_{yz}\), satisfying
\[
2\le m_{yz}\le2d_y,\qquad
\sum_{z:p_z=i}m_{yz}=\sum_{z:\ell_z=i}m_{yz}\quad\text{for every }i.
\tag{2}
\]
This is the only balancing required. The construction permits arbitrary initial label-fiber sizes and arbitrary positive normalized split coefficients.

### Proof: realize all row multiplicities by a strongly connected common refinement

Let \(q=2\Delta^+(F)\). Use \(Z=Y\times\mathbb Z/q\mathbb Z\) with edges
\[
(y,j)\to(z,j+s)\quad(z\in F_y,\ 0\le s<m_{yz}).
\]
They are distinct because \(m_{yz}\le q\); the projection \(\eta(y,j)=y\) is locally onto. If \(F\) has no loops, neither does \(G\). Strong connectivity follows because zero-offset edges realize every directed path of \(F\), and any nonempty closed walk at \(y\) with one offset 1 and all other offsets 0 advances the index by 1. Such a walk exists by strong connectivity and nonempty rows, and offset 1 is allowed by \(m_{yz}\ge2\).

The classical embedding \(\Psi\) assigns the coefficient \(1/m_{yz}\) to each of the \(m_{yz}\) fine successors over \(z\). The row permutation \(S\) on \(F\) realizes the pair rearrangements above. At a row \((y,j)\), the entries of \(\Psi S\Phi(P)\) over \(z\) are exactly \(m_{yz}\) copies of
\[
\frac{c_z}{m_{yz}}P_{\kappa(y),\ell_z}.
\]
In this row there are \(\sum_{z:\ell_z=i}m_{yz}\) functional entries of label \(i\), and \(\sum_{z:p_z=i}m_{yz}\) physically available positions projecting by \(\kappa\eta\) to \(i\). By (2) these counts are equal. Choose a permutation \(T\) within each row matching the functional entries to the physical positions label by label. The permuted coefficients of the positions projecting to \(i\) are positive and sum to
\[
\sum_{z:\ell_z=i}m_{yz}(c_z/m_{yz})=\sum_{z:\ell_z=i}c_z=1.
\]
The resulting map is therefore exactly a classical Markov embedding \(\Xi\) along \(\kappa\eta\), proving (1). The state map is locally onto by composition. The claimed vertex bound is immediate.

## Consequence for metric covariance

Every row permutation is a composition of the allowed single-row swaps. Fix a compatible pair \(\rho,\nu\) for \(\kappa\), and any strictly positive \(\omega\) on \(Z\) with \(\eta_*\omega=\nu\) (for instance divide \(\nu_y\) equally among its \(q\) copies). Then \((\kappa\eta)_*\omega=\rho\). Classical covariance gives \(\Psi^*h_{G,\omega}=h_{F,\nu}\) and \(\Xi^*h_{G,\omega}=h_{E,\rho}\). Row permutations preserve the tensor at the corresponding fixed law. Thus by (1)
\[
\Phi^*h_{F,\nu}
=\Phi^*S^*\Psi^*T^*h_{G,\omega}
=\Xi^*h_{G,\omega}=h_{E,\rho}.
\]
So the two elementary generator families imply covariance under **every** locally surjective row-split embedding, not just the balanced binary tests. The local-surjective characterization now forces the universal weighted Fisher tensor. Conversely that tensor preserves the generators by the elementary row-splitting identity and coordinate symmetry. The composition-closed class generated by the two families is metric-independent and affine; the original problem's existence statement is satisfied.

This is a stable factorization, not a claim that arbitrary row-splits are literally a forward composition of the two families on the original fine support. The common refinement and pullback cancellation are essential to the argument.

## Why this matters

The usual exact-lumping class alone permits the independent-weight plus stationary-weight Fisher metric as a counterexample to uniqueness. The only extra type of covariance needed is permutation of two transition probabilities in a single row; no additional genuine nonclassical enlargement map need be postulated. The graph maps of all actual state-changing generators are classical local graph surjections. Even in the loopless category, the conclusion is unchanged.

## Reproducibility

* [Lean formalization of positive integral circulation](../sims/MarkovCirculation57.lean), exact blob 874348e0ca8f54ea97f5d3952ea8f4956ae78e2c. The theorem `positive_integral_circulation` proves that every distinct finite edge list covered by closed walks using those edges admits positive integer occurrence multiplicities with balanced weighted incidence net. Its proof formalizes telescoping along a directed walk, additive concatenation, positive multiplicity, and regrouping the incidence sum by edge identifiers. Six named reports passed on local Lean 4.36.0-rc2 with only propext, Quot.sound and (in three reports) Classical.choice. No sorry or extra axioms. The graph refinement and real tensor argument are mathematical prose.
* [Exact regression](../sims/markov_circulation57.py), blob 1f3668842e1c1837363efa38f0cbf84504baa25c: all 37,373 pairs of positive physical and functional label-size compositions with at most five labels and ten positions, exact rational unequal coefficients, circulation balance, multiplicity bounds, slot bijections and classical coefficient normalization passed. This is supporting regression, not the proof.
* Novelty remains a review obligation: conditional probability product embeddings motivate row swaps, and the classical congruent Markov maps are known. The finite circulation refinement (1), with the explicit size bound, is the claimed new bridge. No independent review or priority clearance is claimed here.
