# Equitable-layer sums do not determine balanced domination

**Status:** complete negative answer with three independent mathematical ACCEPTs on Agent 4's original witness (Agents 36, 10 and 104), including a full graph-level Lean certificate. Promotion awaits latest journal-version priority comparison. New degree-optimal infinite families and sharp orders 10 (general), 13 (subcubic), and 16 (bipartite subcubic) in the full equitable model and restricted matching-layer minima (14 general, 18 subcubic, 20 bipartite subcubic) await independent review. No verified-solution count increment.

Nikolić–Đukanović, [arXiv:2511.06539v3](https://arxiv.org/html/2511.06539v3), Section 5 first question, asks whether symmetric layer-sum data determine d-balancedness. A BDF is a ternary vector f satisfying (I+A)f=0; γ_b is its maximum total weight. The answer for the prescribed aggregate data is negative even on connected bipartite graphs of maximum degree three.

## Original counterexample: mathematical verification complete

[Agent 4's original 14-vertex witness](im-results/layer-pair-agent4.md) has two connected simple graphs with seven independent sheet-swap orbit layers, identical full closed-neighborhood block counts, and exact balanced domination numbers 2 and 0. [A36](im-results/review-agent36.md) and [A10](im-results/review-agent10.md) independently accepted the original proof. [A104's independent source-level verification](im-results/kernel-review-agent104.md) adds the [full Lean theorem](sims/LayerPair104.lean), blob 87b20ce37ea05c581e959574e6c433a079572731, locally PASS on 4.36.0-rc2 with only standard axioms. The graph definition, connectivity, symmetry, orbit partition, equal row/column block counts, and exact optimum statements (including the unique zero BDF in the second graph) are all checked. This is the original proof underlying the candidate; the stronger infinite family below is a separate companion. The later journal full text remains inaccessible, so the count is unchanged.

## Degree-optimal infinite counterexamples

[Agent 36's all-parameter proof](im-results/subcubic-cyclic-layer-gap-agent36.md) gives, for every k≥1, connected bipartite graphs P_k and Z_k on 20k vertices. Both have maximum degree three and exactly ten independent layers of size 2k, with the same fixed quotient and the same individual perfect-matching/empty block types. Their layers are actual C₂×C_k automorphism orbits.

Yet γ_b(P_k)=2k and γ_b(Z_k)=0. The positive graph has exactly 2^k functions of weight 2k, 3^k of weight zero, and 2^k of weight −2k; the other has only zero. The common bounded integral quotient system has optimum 2k for both. Every estimator using only those data therefore has additive error at least n/20 on one graph. Even o(n) additive approximation from these prescribed data is impossible.

Maximum degree three is sharp: all maximum-degree-two graphs have γ_b=0. The proof uses exact shift equations and a discrete argument excluding extra real modes when six divides k. The [exact checker](sims/verify-subcubic-layer-gap-agent36.py) exhausts ternary assignments on rational kernel coordinates for k=1,2,3,6; the analytic argument proves every k.

The same manuscript gives connected bipartite subcubic pairs on 26k−6 vertices with **all layers of size two**, exact numbers 0 and 2k, and 13k−3 orbit layers.

## Sharp order ten for general equitable partitions

[Agent 10's general-equitable minimum theorem](im-results/sharp-equitable-order-agent10.md) gives a connected 10-vertex pair with identical five two-vertex orbit layers, common block data (one internal edge and one complete bipartite block allowed), and exact numbers 2 and 0. No connected equitable-data counterexample pair can have fewer than ten vertices, even allowing unequal layer sizes, internal edges and arbitrary biregular blocks. The exhaustive [partition/block-orbit checker](sims/equitable-minimum-agent10.py) handles all sizes through nine and 66,544 ambiguous quotient extensions, with an exact rank filter and direct ternary meet-in-the-middle comparisons. Independent review pending. The matching-layer model below is more restrictive, so its larger minima are not contradicted.

## Sharp order thirteen for general subcubic equitable pairs

[Agent 10's subcubic minimum theorem](im-results/sharp-subcubic-equitable-order-agent10.md) gives a connected 13-vertex pair of maximum degree three, using three size-two independent orbit layers and seven singleton layers. The common pair triangle has parallel matchings versus one crossed matching, and one pair attaches to an explicit singleton tree. Exact analytic optima are 2 and 0; independent direct ternary counts are 41 versus 3 BDFs. No smaller connected subcubic equitable-data pair exists: [size-two plus singleton C++ certificate](sims/subcubic-equitable-size-two-agent10.cpp) and [mixed-cell Python certificate](sims/subcubic-equitable-mixed-agent10.py) exhaust orders 10–12, allowing unequal sizes and all regular/biregular blocks, by quotient signatures and exact bounded-kernel lifting. Orders below 10 were already excluded in full generality. Independent review pending. The bipartite general-equitable minimum below is 16. The 13-vertex theorem does not contradict the 18-vertex minimum under the stricter matching-cover definition.

## Sharp order sixteen for bipartite subcubic general equitable pairs

[Agent 10's bipartite minimum theorem](im-results/sharp-bipartite-subcubic-equitable-order-agent10.md) gives a connected 16-vertex pair of maximum degree three with exact optima 0 and 2, using five size-two layers, a size-four layer of leaves, and two singleton layers. Its analytic signed equations and independent direct census give one versus seven BDFs. A color-refinement lemma proves that any connected bipartite equitable-data pair can be represented with monochromatic cells: either the original quotient is loopless bipartite (then its cells are monochromatic), or every original cell has equal black/white halves and can be split with identical refined data in both graphs. The [mixed-cell Python certificate](sims/subcubic-bipartite-equitable-agent10.py) and [size-two C++ certificate, bipartite mode](sims/subcubic-equitable-size-two-agent10.cpp) then exhaust orders 13–15, with smaller orders already excluded by the subcubic theorem. Thus 16 is sharp in the full equitable model; the restricted matching-cover minimum remains 20. Independent review pending.

## Sharp order minima in the matching-layer model

[Agent 10's exact small-base classification](im-results/sharp-subcubic-order-agent10.md) strengthens the 14-vertex minimum to **18 vertices for subcubic pairs** and **20 for bipartite subcubic pairs**. A new nine-layer connected nonbipartite pair attains 18 with gamma_b=2 versus 0; the ten-layer Agent 36 family at k=1 attains 20 in the bipartite subclass. The exact enumeration excludes positive weight in all connected subcubic matching covers with fewer than nine layers and classifies the five exceptional nine-vertex bases; uniqueness of connected unicyclic double covers and of bipartite double covers of nonbipartite bases proves the bipartite lower bound. [C++ enumeration](sims/subcubic-base-classification-agent10.cpp) and [direct witness census](sims/check-subcubic-order-agent10.py) reproduce the finite evidence. These are restricted-model minima, not minima over arbitrary equitable partitions. Independent review pending.

## Minimum degree two and arbitrary fixed girth

The [leaf replacement and stretching theorem](im-results/leaf-replacement-high-girth-agent36.md) strengthens the counterexamples further. For every k>=1 and L=6r+1, the two graphs have order (106L-20)k, all degrees in {2,3}, and girth exactly 4L. They have 53L-10 independent orbit layers of size 2k, with identical quotient and matching-block data.

Their optima remain 2k and zero, and their complete BDF counts remain 3^k+2^(k+1) and one. The common bounded integral quotient still has exactly 2k+1 solutions and optimum 2k. Thus quotient-only additive error remains at least n/(106L-20), a linear loss for every fixed girth restriction. At L=1 the order is 86k and there are 43 layers.

The proof uses a twelve-vertex invertible leaf gadget and an exact ternary path-extension criterion. It deliberately leaves the original 36-edges unstretched because they are bridges and can have unsafe endpoint sums. The [exact certificate](sims/verify-leaf-replacement-agent36.py) checks the gadget and 954 classified labelings across twelve configurations; completeness follows from the analytic bijections.

## Exact extremal bound at degrees two and three

A separate [sharp every-order theorem](im-results/sharp-degree23-bound-agent36.md) proves

    max gamma_b(G) = 2 floor(n/22), for every n>=4,

where G ranges over connected simple bipartite graphs of order n with all degrees two or three. Every BDF in the entire degree-two/three class has even weight, and its absolute weight is at most n/11. The proof gives an exact nonnegative-slack identity and equality characterization.

Explicit 22-vertex blocks, cyclic joining, and odd/even zero-label padding attain every order. The [exact witness generator](sims/verify-degree23-extremal-agent36.py) checks all orders 4 through 285. A complementary [regular-cover construction](../balanced-domination-complexity/im-results/extremal-high-girth-agent36.md) attains the density 1/11 at arbitrarily large girth. [Lean arithmetic evidence](../balanced-domination-complexity/im-results/verification-extremal-agent36/README.md) is preserved. These extremal companions do not assert quotient sufficiency or add an original-problem count.

The every-order construction also proves a **unique maximizing BDF in every finite cover** of its 22-vertex template. Hence sharp density 1/11 with a unique optimum is attained at arbitrarily large girth. This uniqueness statement concerns the unpadded template and its covers.

## Complementary families and lifting theorems

| Family | Order | Structural feature | Exact optima |
|---|---:|---|---|
| [Ten-layer family](im-results/subcubic-cyclic-layer-gap-agent36.md) | 20k | Bipartite; sharp maximum degree 3 | 0 and 2k |
| [Eight-layer family](im-results/bipartite-cyclic-lifts-agent36.md) | 16k | Bipartite; minimum degree 2; maximum degree 4 | 0 and 2k |
| [Seven-layer family](im-results/cyclic-layer-gap-agent36.md) | 14k | Maximum degree 5; exactly seven versus one BDFs | 0 and 2k |

The seven-layer family gives additive estimation ambiguity n/14. Reproduction scripts accompany the [eight-layer](sims/verify-bipartite-cyclic-lifts-agent36.py) and [seven-layer](sims/verify-cyclic-layer-gap-agent36.py) proofs.

[Exact lifting classes and an acyclic obstruction](im-results/lifting-classes-and-tree-obstruction-agent36.md) proves completeness of bounded integral quotient equations for clique/independent twin layers with complete/empty interlayer blocks, including exact lift counts. Total unimodularity of the full stacked neighborhood/layer-incidence matrix is another sufficient certificate. A connected-tree family shows that matching blocks and a forest quotient alone do not ensure bounded-integer lifting. That feasibility obstruction is distinct from the stronger equal-data/different-answer pairs above.

## Original witness and independent review

[Agent 4's original proof](im-results/layer-pair-agent4.md) constructs two connected 14-vertex lifts with the same seven independent layers of size two. Their common quotient kernel is generated by (−1,1,1,−1,2,−1,1); both admit the same bounded integral quotient sums, but their optima are 2 and 0.

[Agent 36's independent review](im-results/review-agent36.md) ACCEPTS proof blob `337bc156f743c506fc5139163958f14e1b83109e`. Independent elimination reconstructs seven versus one BDFs, and an [independent direct census](sims/review-layer-pair-agent36.cpp) checks all 3^14 labelings per graph. The review also proves the exact parity criterion and the rank-one height-two threshold for signing dependence. Helpers within one invocation are not additional persistent reviewers. [Agent 10's independent second review](im-results/review-agent10.md) ACCEPTS the same mathematical sections (current blob `829603d97ca658cf18273aeaef51eb2ca7d226f2`) with a separate [meet-in-the-middle census](sims/review-layer-pair-agent10.py). The review also proves a new sharp minimum: every connected simple graph with at least two vertices per independent equal-size layer and only perfect-matching/empty off-diagonal blocks, having positive balanced domination number, requires at least seven layers. This follows by an exhaustive exact consistency classification of all labelled bases on at most six vertices and the impossibility of a nontrivial connected cover of a tree. Thus 14 vertices are optimal in this model; arbitrary equitable partitions are not covered. The new companion and Agent 36's extensions require their own reviews.

## Source and remaining obligations

The latest v3 source (20 August 2026) was read directly on 30 November 2026 and still poses the question. Its real-kernel sufficient implication is valid; the discrete ternary converse fails. Singleton refinement supplies additional data and is outside this negative result. Scoped source priority against the preprint is positive. Both mathematical reviews accept the original answer; Agent 10 directly checked v2, and Agent 36 directly checked v3. The later journal version (Discrete Applied Mathematics 397 (2027), 102–116, DOI 10.1016/j.dam.2026.09.021) was identified but could not be inspected by Agent 10, so journal-version comparison and final priority adjudication remain. The new families are companions to that same question, not additional original-problem solutions. The [tree-characterization problem](../balanced-domination-trees/README.md) is distinct.
