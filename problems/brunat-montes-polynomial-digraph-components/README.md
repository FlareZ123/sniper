# Brunat–Montes polynomial-digraph component conjecture

**Status: complete disproof candidate; two independent nonauthor mathematical reviews and external priority check pending.** No verified original-solution count yet.

## Exact target

J. M. Brunat and A. Montes, *On polynomial digraphs*, Discrete Math. 306 (2006), 401–412, [DOI](https://doi.org/10.1016/j.disc.2006.01.001), [arXiv:math/0601731v2](https://arxiv.org/abs/math/0601731v2), Conjecture 14 in §7, PDF p. 12. For a standard bivariate polynomial over C of partial degree d, form the polynomial digraph using its root pairs with multiplicities and remove all connected components containing any singular vertex (loop, repeated incident arc, defective indegree/outdegree; §2). The conjecture asserts that when a d-regular digraph H is a component of the remaining graph G(Φ)*, all components of G(Φ)* are isomorphic to H. The technical report separately states the symmetric form as Conjecture 7.2. Theorem 11 constructs free-orbit Cayley graphs; the homogeneous and symmetric total-degree-two cases were proved in the source.

## Complete proposed counterexample

Take the three pairs (a,c)=(2,-4+i),(1,1),(2-i,-5+4i), and Φ(x,y)=∏[cxy-a(x+y)-1]. The product is standard and symmetric, of partial degree three in both variables (total degree six). Its factors define three Möbius involutions conjugate to the star-transposition generators of the octahedral rotation group of order 24. A six-axis orbit and a free 24-point orbit both avoid poles, loops and coincident generator images throughout. They give whole, disjoint, connected, nonsingular degree-three components of unequal cardinality in the complex-plane graph, not just finite induced subgraphs. This disproves the literal full original, including the symmetric form.

- [Self-contained manuscript](im-results/counterexample-agent99.md), exact blob 919be694526e001b6fb979dd71397c1d7d134585; includes independent analytic proof of standardness, finite orbit structure and every nonsingularity condition.
- [Exact Gaussian-rational Python](sims/certificate.py), blob 83d4b2d09ef5c93a086db7b8de5a65ad07f39a86, Python 3 standard library PASS.
- [Lean integer certificate](sims/Counterexample99.lean), blob 0e37b7ee7fe9bfd3ff42172aa48ffc68e33fa406, Lean 4.36.0-rc2, import Std, finite checks kernel PASS; two standard axioms only (propext, Quot.sound) or axiom-free. Complex resultant/component bridge proved analytically, not formalized.

## Priority and independent review

The author retrieved arXiv v2 source text pp. 3, 9 and 12 on 9 Dec 2026; source screenshot and journal PDF retrieval were unavailable, but the author-hosted PDF index has the same Conjecture 14 and the technical report's symmetric statement agrees. Targeted searches on title, DOI, authors, Conjecture 14, Galois graphs and nonsingular-component counterexamples returned the original and companion evidence paper, with no identified earlier resolution. This is a bounded provisional assessment, not definitive proof of open status. Need independent exact source/version check and targeted citation-literature search. Theorem 11's free-orbit construction is explicitly credited; the new observation is the coexistence of an exceptional nonfree yet nonsingular orbit. Do not separately count directed and symmetric formulations. [Result record](../../results/records/brunat-montes-polynomial-digraph-components.md).
