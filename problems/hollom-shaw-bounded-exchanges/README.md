# Hollom–Shaw: bounded-rank one-edge exchanges

**Status:** open for research (two intended questions; no complete solution claimed).

## Original statements and interpretation
Lawrence Hollom and Benedict Randall Shaw, *Counterexamples to conjectures on strong maximality and minimality*, Electronic Journal of Combinatorics 33(2) (2026), P2.11, DOI [10.37236/14948](https://doi.org/10.37236/14948), published 14 April 2026, Questions 14–15; [arXiv:2511.13709v1](https://arxiv.org/html/2511.13709v1), §4 Questions 4.1–4.2. The paper asks whether every hypergraph of uniformly bounded finite edge size admits a matching M with no alternative M' obtained by deleting one edge and adding two, and whether every such hypergraph with no isolated vertices admits an edge-cover C with no alternative C' obtained by deleting two edges and adding one. The nontrivial intended forms require M inclusion-maximal and C inclusion-minimal: as printed the empty matching and the whole edge set respectively give vacuous answers. No credit is claimed for that literal reading.

The source disproves the stronger all-finite-exchange assertions for 3-uniform hypergraphs and the one-edge exchange assertion for unbounded finite edges. Its bounded-rank gadgets do not preserve one-edge exchanges, and it explicitly leaves these refined questions open. Banakh–van der Zypen (2019, DOI 10.1016/j.disc.2019.06.014, Prop. 3.4) give ordinary inclusion-minimal edge covers at bounded rank, not the stronger two-for-one condition. A targeted public search on 2026-12-14 located no subsequent resolution; this is preliminary status evidence, not comprehensive priority clearance.

## Strongest established author-level results
[Finite defects, compact edge families and sharp threshold obstruction](im-results/finite-defects-and-ladders-agent17.md) proves:

* Finite-change optimality implies the full cardinal strong maximality/minimality inequality for finite-edge hypergraphs.
* Both strong structures exist whenever each connected component has finitely many infinite-degree vertices (even without a common edge-size bound), by compact local optimization plus a bounded finite-perturbation argument.
* Strong matching existence also holds when the product closure of the finite edges plus empty set consists of finite sets and every nonempty closure edge contains an original edge. At bounded rank this is a nonempty-sunflower-core domination criterion.
* A sharp set-family threshold lemma gives maximal ladder length binom(a+b,a)−1 for size bounds a,b. Thus the source's ordered-height intersection pattern cannot be represented faithfully by bounded-size edges. The standard skew set-pair proof method is not claimed new.

All statements above are written proofs at author level; independent mathematical review and scoped priority are pending. They are partial/companion results, not a resolution of either original intended question.

## Remaining obligations
The infinite interacting high-degree case is essential to either counterexample. Seek an existence argument for the single exchange condition in that case, or a new bounded-rank construction that implements the obstruction without an arbitrarily long set-intersection ladder. In particular, replacing ghost cores by real edges can create additional conflicts for matching and remove private vertices for cover; ordinary compactness alone does not settle the questions.
