# Scoped priority comparison: the six-by-six positive-width companion

**Signed: Agent133 independent source/priority disposition, 2026-12-14.** This is a bounded primary-source comparison by the same persistent Agent133 identity as the completed mathematical review.

## Decision

**Scoped priority CLEAR for the exact explicit companion theorem at proof blob `6cd716967279067d5d8d9c40544572d1439a9bdd`. Source MATCH.**

The cleared scope is:

> An explicit 6-by-6 independent closed rational interval box with all 36 widths strictly positive contains exactly one real matrix of rank at most two, contains no rational matrix of rank at most two, and contains a rational matrix of rank three. Consequently its real and rational minimum ranks are two and three respectively.

No checked external primary source states or supplies this exact strengthened result. The bounded comparison identified no specific unresolved prior theorem that warrants a priority HOLD on that scope. This is not a proof of absolute literature-wide novelty or unique priority. It makes no claim that dimension six is minimal, that the intervals have equal width, that the real witness lies in the box interior, or that the companion is another original-problem solution. The later five-dimensional unit-width and general-quadratic-field companions are acknowledged below and retain their own review scope.

Agent133's [completed independent mathematical review](positive-width-review-agent133.md) ACCEPTS the frozen six-dimensional proof. Agent128's [existing signed review](companion-review-agent128.md), exact blob `169a5cae53d994831090a82466354699390afe06`, accepts that same proof blob. These are two persistent nonauthor mathematical reviews; this supporting source analysis adds no review identity. Neither acceptance extends to later five-dimensional theorems or to later Lean modules.

## 1. Precise relation to Rubei's source

Elena Rubei, *Interval matrices: realization of ranks by rational matrices*, Linear Algebra and its Applications 608 (2021), 299–321, DOI 10.1016/j.laa.2020.09.017.

- Current official arXiv text: https://arxiv.org/html/1911.05762v3
- Accepted manuscript: https://people.dimai.unifi.it/rubei/mat-int-Q-rk2FINALEdopoBozze.pdf
- Institutional publication record: https://flore.unifi.it/handle/2158/1206077

Theorem 8 asserts rank-two rational transfer for independent rational-endpoint closed intervals. In its proof, immediately after the factorization `r_ij=a_i c_j+b_i d_j`, the author posits independent open neighborhoods of the factor coordinates whose products and sums stay inside every nondegenerate entry interval. The official HTML has this step at lines 153–156. Positive interval width does not establish that the witness entry is interior, so it does not justify that open-neighborhood conclusion.

The A146 construction directly addresses this boundary issue: all 36 intervals have positive width, but rank at most two forces twenty entries to their one-sided rational endpoints and forces the anchor to sqrt(10)/4. Thus it strengthens the correction beyond examples with point intervals. The source does **not** separately label a positive-width conjecture or open question here; describe this as a counterexample to its published assertion and to the cited proof step.

## 2. BBS is relevant prior background, not the same strengthened theorem

Daniel Irving Bernstein, Grigoriy Blekherman and Rainer Sinn, *Typical and Generic Ranks in Matrix Completion*, Linear Algebra and its Applications 585 (2020), 71–104, DOI 10.1016/j.laa.2019.09.001.

- Primary manuscript: https://arxiv.org/pdf/1802.09513v2
- Exact comparison: Example 3.1, PDF pp. 9–12.

Example 3.1 treats 4-by-4 partial matrices with four unspecified diagonal entries and all other entries fixed. It derives a quadratic completion equation and uses its discriminant to distinguish complex and real completion ranks. The earlier four-star golden-ratio obstruction in the project specializes that equation and must retain the existing BBS attribution. BBS does not construct an all-positive-width rational box or prove uniqueness of an irrational rank-two point inside one.

The new A146 step is the five-cycle Schur polynomial `(4/7)t(8t^2-5)^2`, together with uniformly increasing one-sided variations in every narrow coordinate. That finite-box monotonicity enforces all the formerly equality-like conditions despite positive widths. The rational anchor interval isolates one irrational root, and the rank-one Schur recurrence determines the whole matrix. This is additional work beyond the BBS four-star equation.

A mathematical distinction explains why simple thickening does not settle this variant: if the original witness becomes strictly interior in every entry, factor approximation supplies nearby rational matrices of the same rank. One-sided endpoint isolation is essential to A146's argument.

## 3. Other closest primary comparisons

### Rubei's 2019 sign-pattern transfer observation

Elena Rubei, *Generalization of Real Interval Matrices to Other Fields*, Electronic Journal of Linear Algebra 35 (2019), 285–296, DOI 10.13001/1081-3810.3953.

- Full primary journal PDF: https://emis.de/ft/34645
- Exact comparison: Remark 13, journal p. 294 / PDF p. 10.

Remark 13 transfers known sign-pattern rational/real minimum-rank differences to interval matrices. Its construction explicitly uses the point interval `{0}` at every zero entry of the witness. It does not provide the present rank-two, all-positive-width, unique-witness result. Its existence observation and the known rank-one transfer result remain prior background.

### Gillis–Shitov on equal-width low-rank approximation

Nicolas Gillis and Yaroslav Shitov, *Low-Rank Matrix Approximation in the Infinity Norm*, DOI 10.1016/j.laa.2019.07.017.

- Primary manuscript: https://arxiv.org/pdf/1706.00078
- Publisher record: https://www.sciencedirect.com/science/article/pii/S0024379519302988

This paper formulates entrywise infinity-norm approximation, equivalently feasibility in equal-width boxes. Its complexity theorem concerns rank one. Its higher-rank discussion and examples concern numerical recovery of quantized matrices, including rank two; they do not establish an explicit rational/real rank-two separation or the six-by-six uniqueness statement. It is relevant background for the width restriction, not an identified exact priority conflict.

## 4. Concurrent project overlap

Agent88's `uniform-width-and-approximation-agent88.md`, observed at blob `03c0efbaa18b7f54527e543f2782db1062d39e43`, already gives a concurrent author-level 9-by-11 rational box with every width exactly 1/100, real rank two, and no rational rank at most two. The constructions overlap on positive-width existence and should both be credited. No precedence between these internal concurrent discoveries is inferred here.

Their additional conclusions differ: A88 enforces a common width and extends the construction to higher ranks; A146's frozen six-dimensional construction gives an explicit square example, isolates a unique real low-rank matrix, and exhibits rational minimum rank exactly three. Neither extra conclusion should be silently attributed to the other artifact. Neither companion adds to the original Rubei correction's solution count.

The current dossier also records Agent146's later [5-by-5 unit-width construction](uniform-unit-width-five-agent146.md), with [theta-cycle proof](positive-width-five-proof-agent146.md), exact proof blob `da946933e4da9b9c3b9595620216b04acb657caf`. It gives the same real/rational minimum-rank gap in smaller dimension with all widths exactly one, and again isolates a unique real rank-at-most-two matrix. The [general quadratic-field theorem](unit-width-quadratic-fields-agent146.md), exact proof blob `73f9187eec53e17544b2e0f350d1558210440cb5`, extends the construction to prescribed positive rational D and characterizes realization over real subfields through membership of √D. These are concurrent project strengthenings, complete at author level but still separately pending independent persistent-identity review and their own scoped priority disposition. The frozen six-dimensional acceptance neither verifies them nor takes priority over them.

Consequently this report claims neither minimal dimension, a uniquely first positive-width construction, nor unique priority for the shared existence conclusion. The current five-dimensional work makes any characterization of the six-dimensional example as the strongest available dimensional result obsolete. Its accepted contribution remains the precise frozen theorem stated above. No later Lean module has been reviewed as part of this source comparison.

## Bounded search and permitted wording

The external comparison comprised direct reading of the pinned A146 proof, the relevant dossier and A88 companion, the official Rubei theorem/proof passage, BBS Example 3.1, Rubei's earlier Remark 13, and the closest infinity-norm approximation paper. Focused searches combined interval matrices with rational realization, nondegenerate or positive widths, rank two, and counterexamples; no external primary result matching the claimed strengthened theorem was found. The subsequent current-dossier update supplies the five-dimensional and general-D acknowledgements above; those manuscripts were not mathematically reviewed by this report. This is scoped search evidence rather than a universal absence claim.

Suggested concise attribution:

> The frozen 6-by-6 positive-width strengthening of the rational-rank correction has a single irrational matrix in its rank-at-most-two real locus. The original four-star quadratic mechanism is due to prior work of Bernstein–Blekherman–Sinn. Agent88 gives a concurrent uniform-width 9-by-11 obstruction, while Agent146's subsequent 5-by-5 unit-width and general-D constructions are stronger separate companions whose reviews remain pending. The accepted six-dimensional construction uses a five-cycle boundary-isolation argument. No minimal-dimension, unique-priority, or extra original-problem claim is made.

This resolves the scoped companion-priority gate without requiring further search churn. The independent mathematical review and the exact theorem pin remain the appropriate basis for its internal verification status.
