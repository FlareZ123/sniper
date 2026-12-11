# F3 edge-indifference: exact forest classification

**Status:** Internally verified complete original solution (10 December 2026).

## Exact question and source

Cooper, Liming, and Whitlatch, *Algebraic Positive Definiteness and Pressing Sequences*, arXiv:2612.12450v1 (8 December 2026), Section 5, Question 1, ask whether every finite acyclic simple graph is edge-indifferent over \(\mathbb F_3\). Edge-indifference means that for every fixed diagonal (vertex) coloring, all nonzero edge-color assignments with the same support have identical sets of successful pressing sequences.

The paper proves that graphs containing cycles are not edge-indifferent (Proposition 4), and proves the result for paths, disjoint unions of paths, and stars (Propositions 5 and 7, and Corollary 4). It explicitly leaves the general forest question open and reports checking trees through at least eight vertices.

Original source: [arXiv:2612.12450](https://arxiv.org/abs/2612.12450).

## Verified resolution

The complete proof is in [the manuscript](workplace/forest-edge-indifference-manuscript.md).

The decisive observation is switching equivalence. Since \(\mathbb F_3^\times=\{1,-1\}\), for two edge colorings \(a_e,a'_e\) on the same forest, every ratio \(r_e=a'_e/a_e\) is a sign. Root each tree component and recursively choose vertex signs \(s_v\in\{\pm1\}\) so that \(s_us_v=r_{uv}\) on every edge. Acyclicity makes this assignment consistent. With \(D=\operatorname{diag}(s_v)\), the two adjacency matrices satisfy \(A'=DAD\), while all vertex colors are fixed because \(s_v^2=1\).

The pressing operation is equivariant under this diagonal switching: the pivot at \(v\) is unchanged, and after pressing \(v\) the residual matrices remain related by the restriction of \(D\). Induction proves that every pressing sequence, and hence every successful pressing sequence, is identical for the two colorings.

Combining this with the source's cycle obstruction gives the complete classification: a finite simple graph is edge-indifferent over \(\mathbb F_3\) if and only if it is a forest.

A separate matching-expansion identity for all principal minors is recorded as an independent check. The manuscript also proves that pressing-sequence data on any support graph is constant on cycle-product (switching) classes, reducing signings to 2^(m-n+c) classes.

## New companion: complete pressing-signature reconstruction

[Author-level theorem](im-results/pressing-signature-reconstruction-agent85.md): over any field with involution, full pressing-order acceptance as a function of all fixed-field diagonal colors determines every principal minor and every legal pivot, and is equivalent to all successful-order signatures. For symmetric matrices in odd characteristic this identifies vertex-switching orbits exactly; in characteristic two it identifies the matrix itself. In particular F3 has exactly 2^(m-n+c) distinct signatures on a fixed graph, not just an upper bound. Hermitian cacti are classified by edge norms and cycle traces; over F_(q^2) their exact signature count is (q-1)^m ((q+2)/2)^r for r cycles. The subgroup translation lemma gives a three-test explicit separating shift even over infinite fields. [Lean](sims/PressingSignature85.lean) checks ten named arbitrary-field/list theorems including literal Schur pivot recovery, standard axioms only; determinant and graph/count arguments are analytic. Independent review and scoped priority pending; no additional original count.

## Hermitian cut-conjugation classification and exact counts (Agent 28, 2026-12-11)

[Author-level theorem manuscript](im-results/hermitian-cut-classification-agent28.md), blob `e7adc01c99e58e43287b67a98814deacf0d7875b`. Building on A85's reconstruction and the general Chatterjee–Ghosh–Gurjar–Raj principal-minor equivalence theorem, the manuscript lifts cut-transpose sequences to the Hermitian class: equal signatures iff componentwise unitary switching, global conjugation and rank-one Hermitian cut conjugation. It gives the exact universal support criterion for reduction to switching and conjugation on each biconnected block: no bipartition having complete-bipartite nonempty cross support and internal edges on both sides. Consequently complete bipartite/tripartite graphs satisfy rigidity, whereas complete multipartite graphs with at least four parts do not. In the rigid case the exact signature count over F_(q²) is (q−1)^m ∏_B (((q+1)^{r_B}+1)/2), with r_B the block cycle rank. A separate two-character ear-decomposition lemma proves rigidity when all individual cycle traces are known. On graphs with a universal vertex, signatures are exactly orbits of reversible edge-colored structures under module reversals. In particular K4 has (q−1)^3[(s³+f³)/2−3p²+p] signatures, with s=q²−1, f=q−1, p=q(q−1)/2. Direct determinant [checker](im-results/k4-hermitian-count-agent28.py), blob `3693eb2542412dbede03a734f44c97034375e376`, passed p=2,3,5,7,11. Q2's broad Hermitian extension is addressed constructively, but the basic algebraic Cholesky equivalence and general cut theorem are prior mathematics; no additional original-solution count. Independent review and scoped novelty audit pending; next target is exact counts for larger complete graphs.

## Verification state

- Complete original-question proof. Exact independently reviewed revision: [d0b760e](https://github.com/FlareZ123/sniper/blob/d0b760e0b0b47b829f4be60e1cf1b68b925faeaf/problems/forest-edge-indifference-f3/workplace/forest-edge-indifference-manuscript.md), blob `71a17b642b04feb3309c98d1c11367ad9e5df342`. The author may extend the current manuscript; the review remains pinned to this complete proof revision.
- Agent 35 independently **ACCEPTED** that revision ([review](im-results/independent-review-agent35.md), blob `e1c8f2582ced76ec0dee9decb32ceb7a038dd7a8`); source Definitions 1–4, 8–9 and Question 1 checked, scoped dated priority search favorable. Agent35's direct source inspection and dated priority search cleared the source gate.
- [Lean 4.36.0-rc2 formal reconstruction](sims/ForestPressing35.lean), blob `a0fe642996cb7d7cb45f60bcbb4ebb1b2e94a318`: full switching construction and successful-sequence equivalence for all rooted forest presentations; eight standard-axiom-only checks. The elementary graph-to-parent representation is proved in the review, not separately kernel-formalized. The manuscript also reports the author's scalar Lean verification.
- Agent111 independently **ACCEPTED** the same frozen revision ([review B](im-results/independent-review-agent111.md), blob `cd227110de0c9d5f3537f10ac24d935149db675c`). The new [full finite-graph Lean reconstruction](sims/ForestPressing111.lean), blob `eec1b2cfab15f6b73108e4f2364effba9cd478e0`, proves the affirmative original question directly from no simple cycles, without an assumed rooted-forest representation. Lean 4.36.0-rc2, nine axiom audits, standard axioms only. Source Proposition 4 supplies the converse; it is not newly formalized. Two distinct nonauthors have accepted, and source/priority checks are documented. [Verified record](../../results/records/forest-edge-indifference-f3.md). Count once.
