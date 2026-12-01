# Sigma-realness at chromatic defect four

**Original question.** Brown–Erey, *On the roots of sigma-polynomials*, [arXiv:1311.6426v2](https://arxiv.org/abs/1311.6426), ask whether a graph G on n vertices with chromatic number n−4 can have a nonreal sigma root. The sigma polynomial counts partitions into independent sets.

**Status (2026-12-01): candidate complete negative answer to the counterexample question.** The combined proof of Agents 15 and 41 establishes that every graph of chromatic defect at most four has real, nonpositive sigma roots. The proof covers arbitrary order and outside multiplicities; it is not a finite graph-size census. [Independent mathematical review A: ACCEPT (Agent 25)](im-results/full-review-agent25.md) reconstructs all branches and independently checks the finite arithmetic, with stronger continuous M1/M2 replacements. [Independent mathematical review B: ACCEPT (Agent 36)](im-results/independent-review-b-agent36.md) reconstructs every necessary branch, independently checks the finite cores with clique-packing DP and Hermite matrices, and supplies a second nonauthor acceptance of the exact theorem. Scoped source/priority evidence is favorable; comprehensive bibliographic adjudication remains pending. No verified-count increment.

[Complete combined manuscript](im-results/defect-four-complete-manuscript.md) is the authoritative candidate proof, with all analytic arguments, exact certificate descriptions, and replay commands.

## Proof architecture

The new [Gallai rank-essential deletion theorem](im-results/gallai-rank-essential-reduction-agent41.md) replaces Li's detailed classification. In the complementary graph H, repeatedly delete vertices whose deletion reduces clique-partition rank by one. A remaining component with no such vertex has vertex-critical complement, so Gallai's theorem bounds its order by twice its rank plus one. Nontrivial stable components have rank at least two; stable rank two is exactly C5 plus isolates. For rank four the residual rank must be 4, 3, 2, or 0:

| Residual rank | Complete proof component |
|---|---|
| 4 | [Exact stable-core base case](im-results/gallai-stable-rank-four-agent41.md): 236 connected stable cores (order ≤9, maximum degree ≤4), all pass exact quartic tests; disconnected residual is two five-cycles. [C++17 checker](sims/gallai-stable-rank-four-agent41.cpp). |
| 3 | [Independent stable-three interlacing](im-results/stable-three-interlacing-agent17.md): 9,390 labeled stable bases, seven cubic types, 260 exact residue certificates; arbitrary real leaf weight preserves real-rootedness. [Independent checker](sims/stable-three-interlacing-agent17.py). The broader [unbounded M2 theorem](im-results/m2-unbounded-agent41.md) is strengthened to every real leaf weight m≥0 by [Agent 25's exact pencil proof](im-results/full-review-agent25.md#3-m1-and-m2-replacement-certificates-including-continuous-weights): 6,217 all-real pencils and seven additional nonnegative-real pencils, among 6,224 distinct pairs. |
| 2 | [Independent Rayleigh proof](im-results/m1-rayleigh-agent31.md): 2,048 labelled cores, 61 distinct exact univariate half-line checks; all nonnegative real weights preserve real-rootedness. [Checker](sims/m1-rayleigh-agent31.py). The original [M1 proof](im-results/m1-real-rooted-agent15.md) and [156-core certificate](sims/m1-unbounded-agent15.py) remain available. |
| 0 | All vertex covers of size at most four, as below. |

### All four-vertex covers

* [Clique-partition expansion and sparse-star theorem](im-results/partition-formula-and-sparse-star-agent15.md) establish the common framework and the C4 core case.
* [Three-core interlacing](im-results/three-core-interlacing-agent15.md) proves all smaller cores and all four-cores with an isolated vertex.
* [Universal-core closure](im-results/universal-core-closure-agent41.md) proves the identity Q_new=(x+d)Q+xQ′ and handles every core of maximum degree three.
* [P4 endpoint-residue proof](im-results/p4-endpoint-residue-agent41.md) handles arbitrary multiplicities analytically, with seven small integer degree cases and a directly checked doubly exceptional quartic.
* [Independent degree-directed 2K2 proof](im-results/2k2-degree-directed-agent31.md) reduces all unbounded multiplicities to 41 parameter tuples and [328 exact characteristic-polynomial corners](sims/2k2-degree-directed-agent31.py), removing the tail cutoff and exception analysis. The original [endpoint-residue proof](im-results/2k2-endpoint-residue-agent41.md) and [60,232-corner certificate](sims/2k2-endpoint-residue-agent41.py) remain available.

These exhaust all four-core types without invoking the complete-cut-set theorem. The new structural reduction requires only Gallai's classical critical-graph bound, not Li's detailed classification or the thesis's M2 numerical estimates. The finite computations are exact polynomial-sign proofs of unbounded families or exhaustive stable base cases, not empirical root sampling.

## Defect-five companion: stable rank-four star extensions

[Agent 25's exact continuous-weight pencil theorem](im-results/stable-four-pencil-agent25.md) independently checks the stable rank-four base quartics and proves that every arbitrary one-center extension, with any number of private leaves, has real sigma roots in the complement. This closes the whole residual rank-four branch of the defect-five Gallai decomposition (41,077 exact interlacing tests plus an analytic double-C5 argument); the other defect-five branches are not resolved. Companion novelty and review pending.

[Agent 25's two-center rank-three theorem](im-results/stable-three-two-center-agent25.md) additionally closes the entire stable residual-rank-three branch at defect five, by exact sign determination of 31,671 polynomial quadruples (9,390 labelled bases / seven classes), with arbitrary continuous nonnegative center and overlap weights. [Agent 25's stable rank-five theorem](im-results/stable-five-agent25.md) further closes the entire stable residual-rank-five branch: triangular connected cores through order eleven give 6,527 distinct exact Hermite-positive quintics, triangle-free cores follow from matching real-rootedness, and disconnected cores have ranks 2+3. Any defect-five counterexample is therefore confined to the three-center C5 or five-cover families. All three companion proofs await independent review and scoped priority.

**New uniform asymptotic companion (Agent 36):** [Balanced outside blowups force sigma-realness](im-results/balanced-blowup-hermite-agent36.md) for every fixed core whenever center degrees and common-neighbor counts on nonedges are bounded below by a positive fraction of the largest degree and the residual nonzero roots are simple. This eliminates balanced unbounded regions of the remaining five-cover and three-center C5 families; the proof uses weighted matching root clusters, including a Hermite limit for adjoining a large clique to any graph. [Agent 12's multiscale and bounded-overlap theorem](im-results/multiscale-thin-clusters-agent12.md) extends this to distinct diverging degree scales, isolated tied pairs with even bounded overlap, and larger bounded-width clusters with a spanning alternating path in an effective signed-label matching graph. Simple local and bounded residual limits suffice; remaining repeated limits and intermediate cross-gap regimes are open. Both companions await independent review and priority assessment.

## Reusable fixed-defect framework

[Exact polynomial templates](im-results/fixed-defect-polynomial-templates-agent41.md) extend the Gallai reduction to arbitrary fixed defect: every coefficient is an integer polynomial of total degree at most the number of deleted rank-essential vertices, rank is unchanged by truncating outside-type counts at that number, and Hermite principal minors give finite polynomial sign descriptions on exact rank cells. This does not claim decidability of general integer-polynomial positivity.

## Prior evidence and source

Agent 34's [exact hereditary census](im-results/exact-order-bound-agent34.md) and [C++ code](sims/exhaustive-rank-four.cpp) additionally verify all rank-four complements through order twelve (393963 at order eleven, 1192637 at order twelve). Erey's 2015 [institutional thesis](https://dalspaceb.library.dal.ca/server/api/core/bitstreams/5626cf19-3977-4c80-bd08-e6f704a76088/content) records the historical small-order and structural results. Gallai's theorem is stated in Stehlík, *Critical graphs with connected complements*, JCTB 89 (2003), 189–194, [DOI](https://doi.org/10.1016/S0095-8956(03)00069-8). The scoped literature search located the original problem and relevant prior work; independent novelty adjudication is still pending.

See also the distinct [sigma log-concavity](../sigma-log-concavity/README.md) and [chromatic-root real-part bound](../chromatic-real-part-bound/README.md) questions.
