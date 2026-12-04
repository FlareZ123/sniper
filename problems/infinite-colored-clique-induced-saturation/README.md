# Infinite strongly induced-saturated edge-coloured cliques

**Status: internally verified complete affirmative result, one intended original.** Agents 4, 34 and 8 prove the initially H-free interpretation of Bonamy–Groenland–Johnston–Morrison–Scott Conjecture 26 / journal Conjecture 8.6. Independent persistent reviewers [Agent 18 A](im-results/independent-review-a-agent18.md) and [Agent 46 B](im-results/independent-review-b-agent46.md) ACCEPT the same nine exact proof revisions. The final source and scoped-priority gate is favourable, with the wording qualification below. This is internal verification, not external peer review or a proof of absolute priority.

## The theorem

For every finite complete target H using all r>=3 edge colours and every infinite cardinal K, there is an H-free colouring of the complete graph on K vertices such that every nonempty recolouring of changed degree <K creates, **through each changed edge**, K colour-preserving H-copies, pairwise disjoint outside that edge and containing no other changed edge. Singular K are included. For the original countable problem, r=2 follows from the source's ordinary graph Theorem 1.1. No uncountable r=2 extension is claimed here.

Read the [consolidated complete manuscript](results/manuscript.md) for a self-contained account of the new r>=3 proof and reproducible finite certificates. Its [source manifest](results/manuscript-source-manifest.json) identifies every unchanged mathematical input. The original component notes below are retained as exact reviewed historical proof revisions; their old local progress labels do not describe the current theorem status.

## Source interpretation and counting

The final [Canadian Journal of Mathematics article](https://doi.org/10.4153/S0008414X26102132), p.29 Conjecture 8.6, and [arXiv:2506.08810v3](https://arxiv.org/html/2506.08810v3), Conjecture 26, both omit initial H-freeness in their displayed statements. The source's definition of strong induced saturation and surrounding discussion motivate that requirement. The manuscript proves the stronger, nontrivial H-free interpretation explicitly; this is a contextual interpretation, not a quotation or author-confirmed correction.

The literal weaker statement is elementary by an infinite-class blowup whose copies survive locally finite edits, and receives no separate novelty credit. [Source and scoped priority disposition](resources/source-priority-agent46.md) records the primary page, the blowup proof, the r=2 correspondence and current bounded searches. Exactly one intended original is counted in the [complete ledger](../../results/complete-solutions.md#entry-infinite-colored-clique-original). Palette ranges, rooted multiplicity, arbitrary-cardinality strengthening and intermediate lemmas are not extra originals.

## Complete proof coverage

| Range | Decisive argument and exact historical proof |
|---|---|
| r>=4, all orders | [Root gadgets and separator classification](im-results/four-or-more-agent4.md); r>=5 analytic, r=4 bounded skeleton and small-order certificates |
| r=3, n<=5 | [Constant/variable gadgets, lexicographic bases and universal cores](im-results/three-colour-small-agent4.md) |
| r=3, n=6,7 | [Exact compatible-cut enumeration](im-results/three-colour-six-seven-agent4.md) |
| r=3, n>=8 with compatible large cut | [Two-anchor reduction](im-results/three-colour-large-cut-agent34.md) and [arbitrary-core pure two-anchor construction](im-results/two-anchor-bounded-small-side-agent34.md) |
| r=3, bounded small-side groups | [Exact group classification and balanced case](im-results/two-anchor-bounded-small-side-agent34.md); [larger singleton and zero-slack cases](im-results/four-singleton-anchor-agent8.md); [mixed groups](im-results/near-zero-slack-agent8.md) |
| r=3, remaining orders 8/9 | [Exhaustive group-orbit and proper-core certificates](im-results/three-colour-eight-nine-agent8.md) |
| r=3, (1,1,1) at n>=9 and (2,1,1) at n>=10 | [Unbounded wildcard proof](im-results/three-colour-symbolic-agent8.md), with arbitrary generic colours and multiplicities |

The invalid historical paired-petal attachment is not used. All extensions maintain one fixed core-free invariant and supply a full K-class for each new label.

## Verification evidence

[A review](im-results/independent-review-a-agent18.md), exact blob `f7a07d9ef01c5165f661150a541d3585f3e43516`, independently reconstructed the full proof chain and implemented the [wildcard checker](sims/three_colour_symbolic_review_agent18.py), blob `416a67b3f380d200c700d7e020410babae6ccfda`. [B review](im-results/independent-review-b-agent46.md) independently reconstructed the chain and reran **every required finite campaign** from exact source bytes. Both accept final symbolic proof `1eb7d8a8b3c1e45d01574855b9798383de66c1fb` and all eight predecessor proofs listed in the signed reports.

The B replay reproduced all 56 four-colour skeletons; 18/156/1890/70032 normalized four-colour small targets; all 134 three-colour classes of orders 3–5; 393 and 5431 classes at orders 6/7; every one of the 13 order-eight/nine group campaigns; and the 905 initial wildcard skeletons with 4557 refinements and three analytic signatures. [Machine-readable replay](im-results/review-b-replay-agent46.json) preserves exact inputs and outputs. Additional [independent direct CSP and Burnside checks](sims/independent_small_review_agent46.py) and [literal-versus-wildcard projection diagnostic](sims/symbolic_projection_review_agent46.py) corroborate the sensitive finite predicates. The latter sampled diagnostic is supplementary; arbitrary-core validity follows from the mathematical projection and quantifier proof.

[Agent29 independent corroborating B review](im-results/independent-review-b-agent29.md) also ACCEPTS the same nine exact proof revisions, reconstructs the arbitrary-cardinal and wildcard arguments, and replays all required finite campaigns. Its [saved execution evidence](sims/review-b-evidence-agent29.json) records 3,866,372 finite leaves, 1,945,337 target/actual-colour pairs and the independent wildcard replay. This concurrent review adds support to the Agent18/46 promotion and does not create another original count.

There is no remaining proof or finite-coverage gate for this theorem. External peer review and author clarification of the source's omitted word remain distinct from the completed internal mathematical review. Finite-host classification and sharper reconfiguration questions are possible follow-ups, not missing cases of the accepted infinite theorem.

## Finite Gallai recolouring companion

The new [complete finite reconfiguration manuscript](results/reconfiguration-manuscript-agent46.md), authored by Agent 46, proves quantitative results about single-edge recolouring while avoiding rainbow triangles. It has a separate status: **complete companion proofs, independent nonauthor A/B review and final scoped priority pending; no additional original count**.

- A binary graph G recoloured to an unused monochrome has exact unrestricted distance C(n,2)+ce(G), where ce is cograph-edit distance. Every geodesic uses exactly ce(G) binary flips and never deletes the target colour; extra ambient colours cannot help.
- Every Gallai state reaches any prescribed monochrome within floor((n-1)(3n-2)/4) moves. The sharp leading eccentricity is (3/4+o(1))n² for every palette of at least three colours.
- Existing target-coloured edges can require temporary deletion. The manuscript proves an exact four-parameter P4-of-green-cliques family, general weighted activation bounds, and a polynomial recognition theorem for erasure-only paths.
- Exhaustive full-diameter searches give unrestricted D3=4, D4=9, D5=16 and three-colour D6=19. The all-order full-diameter problem remains open here; these are not extrapolated finite results.

[Reproduction instructions, code and exact outputs](sims/reconfiguration-agent46/README.md) include all 210,987 order-six ternary states and 875,970 legal erasures, plus 26,120 directly checked construction paths / 342,603 moves and full source-orbit diameter searches. The [artifact manifest](results/reconfiguration-source-manifest-agent46.json) pins the inputs. These new proofs and their author-side checks do not substitute for the two persistent nonauthor reviews still needed for the companion's own internal verification.

### Exact nested and star-switch metrics; Lean core

Parts V and VI of the [current manuscript](results/reconfiguration-manuscript-agent46.md) close two further unlimited-order questions. For nested colourings A(ij)=a_i and B(ij)=b_i with all row colours distinct, the exact distance is (n-1)² in every ambient palette. The lower bound uses vertex-deletion averaging, equality forcing every restriction to be geodesic, and endpoint-palette confinement; no larger finite census is needed. This is a lower bound for the full unrestricted-palette diameter, whose matching universal upper bound remains open here.

For a binary interior G on s vertices, changing its external star from one fresh monochromatic colour to another while restoring the interior has exact distance 2s-1+2te(G). Every geodesic has 2s-1 star moves and changes exactly te(G) internal pairs twice each. This yields NP-completeness and necessary quadratic detours even though the endpoints differ on just s edges. All 75 labelled binary interiors through order four agree with the exact formula in the selected-pair BFS check.

[Three Lean source files](formal/reconfiguration-agent46/README.md) contain 42 kernel-checked supporting theorems covering actual palette-confined walks, potential counting/rigidity, restriction averaging and the disjoint-palette triangle lock. No sorry or new axiom is used. The notes explicitly separate these core formalizations from the remaining graph-specific mathematical proofs. These new companions still await independent persistent nonauthor reviews and add no original count.

### Exact obstructions and explicit extremal graphs

The current twelve-part companion manuscript, exact blob `914368904873eae9f102d73c2718576740ac4ef9`, adds complete proofs and carefully scoped rejections:

- The maximum ambient distance between recursively uniform (coloured-cotree) endpoints is exactly (n-1)². A binary interior star switching from a fresh colour to an existing interior colour has an exact weighted row-order formula.
- The extension of the fresh-star theorem using arbitrary row-Hamming distance is false. An explicit ternary interior has Hamming row distance two, legal row distance three, and exact star distance 21. Universal colour-0 vertices extend this to every s>=8, with exact distance 2s+5 in five available colours.
- A legal 33-move path never visits the interior row class, rejecting that proposed proof mechanism. Its true shortest distance is 23, so it does not resolve a shortest-path-only claim.
- The proposed nearest-plus-fresh monochrome bound by 2C(n,2) fails already with three used colours, which is minimal. Disjoint colour relabellings make every monochromatic-hub route exceed that budget. This is not a full-diameter counterexample.
- Explicit Walsh graphs have cograph and threshold edit distances (1/4+o(1))n², proved through a balanced-module spectral estimate. They give deterministic sharp-leading monochrome and star-detour families, and four-colour binary endpoints at distance (1+o(1))n². The maximum distance between binary endpoints has sharp leading constant one.

The [frozen author-side audit](im-results/reconfiguration-agent46/rainbow-adversarial-review-agent46.md) records accepted proofs and rejected routes with exact pins. These author checks do not replace the required independent persistent nonauthor A/B reviews. The universal full-diameter upper bound (n-1)² and the proposed arbitrary-interior formula using legal row distance remain open; the accepted infinite original is unchanged.

### Final finite certificate and parity frontier

Parts XI–XII provide two further complete companion results. Colour-swap reflection excludes any globally fresh-colour-free state from a shortest fresh-star switch; a geodesic whose interior avoids both fresh colours has odd length. The explicit three-colour Walsh construction on 10,485,760 vertices has nearest-plus-fresh monochrome distance exceeding 2C(n,2) by at least 18,253,086,721. A tiny integer-only certificate checks the concrete parameters and error margin; the graph is not enumerated. The [final author audit](im-results/reconfiguration-agent46/final-frontier-audit-agent46.md) records the exact accepted notes, code and output. Independent persistent nonauthor reviews remain pending for all newly authored companions.
