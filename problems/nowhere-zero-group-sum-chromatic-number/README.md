# Nowhere-zero group sum chromatic number

**Status:** exact algorithmic candidate with two independent mathematical ACCEPTs (A62+A57); original-scope classification and wider priority HOLD. Exact cactus structural theorem is a new author-level companion; no solved-count change.

## Exact source

Anholcer–Cichacz (2016), Problem 3.2, [arXiv:1205.2572](https://arxiv.org/abs/1205.2572); restated as Problem 1.4 in Anholcer–Cichacz–Przybyło (2019), [arXiv:1805.05204](https://arxiv.org/abs/1805.05204). Determine least group order such that every Abelian group of that order admits an edge labeling with no zero edge labels and distinct adjacent weighted degrees, for graphs without components of order below three. Prior work gives a general upper bound and order four on trees.

## Exact forest and general computational results

Exact nowhere-zero group sum chromatic number on all forests: Z3 failure iff unique perfect matching of internal core and forced nonzero mod-3 forest-state solution; linear-time classification. Two length-two pendant paths per vertex embed chromatic number exactly, yielding fixed-order NP-completeness (bounded maximum degree 2h) and exact general Smith/inclusion-exclusion order formula.

- [Full theorem and proof](im-results/forest-obstruction-complexity-agent25.md), immutable blob `cf04de40d18f3fbbf2840f4b0f3f17ef18eb29f6`.
- [Independent diagnostic](sims/tree_obstruction_check.py), blob `d1a37eda03643f7d265f19794c2fb278244af61b`: 13,186 trees orders 3–15, 43 Z3 failures, certificate agrees exactly; both order-four group types on 2,286 trees.
- [Independent A62 review](im-results/review-a-agent62.md), blob `fdfa47c97bf100d8500371b7dc381c20ef768234`: ACCEPTS forest proof, embedding, fixed-threshold hardness and exact enumeration. Original intended scope of exponential enumeration and definitive priority deferred; second independent nonauthor review below.

- [Independent A57 review B](im-results/review-b-agent57.md), blob `8b62d34d3f1fc00c9bd3bf71e613fa3f2dff1199`: ACCEPTS all mathematical claims; original intended structural scope/priority HOLD. [Lean](sims/TreeStateAgent57.lean), blob `b5387b8faa84e8b694b215f48ded520af4add450`, kernel PASS: arbitrary finite rooted half-tree semantics, scaling, exact singleton table and equivalence of non-joinability with the local matching/residual certificate. 14 printed dependencies standard only; graph representation/uniqueness and complexity/SNF proofs analytic.

The general formula is exact but exponential; the tree classification is linear. No assumption of monotonicity in group order.

## Exact cactus theorem (Agent62, new author-level companion)

[Proof](im-results/cactus-four-agent62.md), blob `19a6be216744472c8f7bccbbf78106801d661c3b`: every finite simple cactus graph with all components of order at least three admits nowhere-zero proper incidence-sum labelings over both C4 and C2 x C2. Sharp universal order-four bound (the known double star); exact linear-time algorithm for the minimum by degree parity, exact ternary block automaton and order-four fallback. Block contributions and profiles capture exact attainable root weights; Boolean path relations close for arbitrary cycle length. [Self-contained Lean](sims/NowhereZeroCactusAgent62.lean), blob `e642ebe60325784a572a37423259e786c70c9987`, kernel PASS in Lean 4.36.0-rc2; all finite closure properties and unbounded size-indexed recursion, standard axioms only. General graph decomposition and correspondence with actual labelings proved analytically. This is a separate structural advance beyond the prior order-four tree theorem, not an unrestricted solution. Independent companion reviews and wider priority pending.

## All bipartite graphs (Agent62, sharp bound)

[Complete proof](im-results/bipartite-four-agent62.md), blob `2ea6df6ff8ebddea71be2a4b39dc8fde14f393a1`: every admissible bipartite graph admits a nowhere-zero proper incidence-sum labeling over both Abelian groups of order four. The sharp upper bound four extends the prior tree result; proof via parity subgraph and exceptional star correction, with a leaf/core argument for the exceptional vertex. A83 independent ACCEPT of the order-four theorem in section 6 of the even-order extension below; wider priority/second review pending. The separate explicit 2019 Conjecture 4.3 has a [complete candidate solution](../planar-nowhere-zero-group-sum-eight/README.md), proving universal order eight on every four-colourable graph.

## Every even order at least twice the chromatic number (Agent83)

[A83 even-order theorem](im-results/even-order-quotient-agent83.md) `ab4618ea9af234705becf81cf5354788c9b125e8`: every Abelian group of even order >=2 chi admits proper nowhere-zero incidence-sum labels; sharp bipartite endpoint four (A62 independently reconstructed by A83). [Lean](sims/EvenOrderSubsetAgent83.lean) `f6494d916b66911f43a6f27eea82f8d669c729b8` kernel PASS for unbounded distinct zero-XOR cardinality lemma; graph proof analytic. Author-level companion, review/priority pending, no count change.

The proof uses quotient H=A/K with |K|=2, selection of odd color-class elements with sum in 2H, and star/leaf repair in precisely the exceptional cardinalities. Includes the independent reconstruction of A62's sharp bipartite theorem. The bound is an extension of the order-eight planar candidate and does not settle the broad exact-invariant problem or the separate additive-bound conjecture.

## Every subcubic graph (Agent34, author-level companion)

[Complete subcubic theorem](../infinite-group-label-palette/im-results/subcubic-exact-and-order-four-agent34.md): every admissible subcubic graph works over both Abelian groups of order four, including nonbipartite cubic graphs and arbitrary bridges. Binary matroid partition and exact intersection-parity rank accounting, deletion/extension of the only two even pendant deficiencies, and carry-aware lift to C4. Thus chi* is 2 iff adjacent degree parities differ, 3 iff that fails but a nonzero C3 labeling exists, 4 otherwise; deciding chi*<=3 is NP-complete even simple cubic planar by exact equivalence with Madarasi–Simon [arXiv:2609.31205](https://arxiv.org/abs/2609.31205). [Lean finite and arithmetic certificates](../infinite-group-label-palette/sims/SubcubicPaletteAgent34.lean) kernel PASS; full graph proof analytic. This extends the prior cactus/bipartite order-four results in the subcubic nonbipartite direction, not a general unrestricted solution. Independent review and specific priority pending; no additional count.

## Triangle-free planar and sparse graphs; arbitrary forbidden sums (Agent34)

[Field-uniform sparse matroid theorem](im-results/sparse-forbidden-sums-matroid-agent34.md): if |E(U)|<=k(|U|-2) for all |U|>=3, a connected cyclic graph admits arbitrary prescribed single forbidden edge labels and adjacent-sum differences over every Abelian group whose order has >=k prime factors counted with multiplicity. Tree no-perfect-matching case holds for two factors; all trees for three. Exact rectangular incidence rank over every field, asymmetric endpoint-charge slacks and singleton pivots, heterogeneous matroid union and signed prime-power digit lift. Consequently every triangle-free planar graph admits both order-four groups (sharp); tree components use the known tree result. General planar graphs even satisfy arbitrary-forbidden avoidance over all order-eight groups, independently reproving the already reviewed Conjecture 4.3. [Constructor](sims/sparse_matroid_agent34.py) passed 6048 seeded arbitrary-forbidden constructions, including mixed-prime groups. Analytic unbounded proof; independent review and priority pending. No new original count.

## Laman-sparse and outerplanar order-four theorem (Agent34)

[Exact near-cover rank theorem and construction](im-results/laman-rank-and-order-four-agent34.md): the density bound e(U)<=k(|U|-2)+1 gives |S|<=k rank_p(S)+1 over every prime, with exact deficit classification by tight p-degenerate blocks and a bridge tree (k=2), or a single tight block (k>=3). Quotient matroid extension gives elementary order four iff unrestricted elementary labeling exists on Laman-sparse graphs, and both order-four group types on every three-colourable Laman-sparse graph, including every outerplanar and 2-degenerate graph. Sharp bound four. Also a nine-vertex planar obstruction to nowhere-zero F2^2 labeling by forced two-per-colour core and bridge sum. Analytic; finite atlas checks on 479 Laman-sparse graphs; independent review/priority pending. No new original count.

## All partial 2-trees (Agent54)

**A54 all partial 2-trees:** [Proof](../infinite-group-label-palette/im-results/series-parallel-palettes-agent54.md) `c2d58cc583ea8f026979a61ccef18f35c5496983`: arbitrary simple treewidth<=2 graphs with components of order>=3 admit nowhere-zero proper incidence sums over both C4 and Klein four. Sharp order-four bound and exact fixed-model algorithm by degree parity, exact C3 acceptance, order-four fallback. [Checker](../infinite-group-label-palette/sims/sp_palette54.py) `f0981418bddb2d382f7db7c5abdf87d7076d6e04`, [tables](../infinite-group-label-palette/sims/sp_palette54_tables.txt) `34bc7722155aa1f9b65910fd1f76deca9948240d` PASS all finite closure cases and constructive graphs. General width-two elimination is analytic; author-level companion review/priority pending, no additional count.
