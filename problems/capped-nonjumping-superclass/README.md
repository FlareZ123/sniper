# Capped/non-jumping superclass biclique complexity

**Status:** Author-level complete negative answer to the natural near-linear interpretation of Cardinal–Yuditsky ESA 2025 §6's explicit common-superclass question; optimal polynomial exponent 4/3 up to 2^(O(log* n)). A29 mathematical ACCEPT of A84; second independent review and priority classification pending; no verified increment.

## Original question

[Cardinal–Yuditsky, ESA 2025, Article 67, §6](https://drops.dagstuhl.de/storage/00lipics/lipics-vol351-esa2025/html/LIPIcs.ESA.2025.67/LIPIcs.ESA.2025.67.html#S6), [full arXiv:2507.00252v1 §7](https://arxiv.org/html/2507.00252v1), ask for small biclique covers on the superclass defined by i<j<k<l and edges ik,jl implying at least one of il,jk. Context concerns O(n polylog n); the literal phrase "small size" is not quantified.

## Results

[Complete A84 proof](im-results/ordered-cross-biclique-agent84.md) `0c624dc87d12c83e0ae1d1431179363fb83a0351`:
- Every lower-halfplane incidence bigraph belongs to this ordered class (lines by nonincreasing slope, followed by points by nondecreasing x). The source's Lemma 18 lower-bound mechanism thus gives Ω(n^(4/3)), even for fractional covers by the explicit grid boundary-equality charge certificate. This precludes O(n polylog n). The lower-bound mechanism is prior and the ordering bridge elementary; independent priority adjudication required.
- Every ordered cross matrix avoiding the diagonal 2-by-2 identity as an induced ordered submatrix admits an exact simple x-monotone pseudoline representation by stable sorting at the columns, each pair reversing once. Both neighborhood VC dimensions are ≤2.
- A sampled pseudoline arrangement and vertical decomposition, zone bound, direct six-defining-wire backwards analysis, and Haussler packing/Hamming compression give asymmetric O(((pq)^(2/3)+p+q) log(p+q+1)) disjoint all-one rectangle partition size, and likewise for the zeros after order reversal and complement.
- Balanced ordered splits yield O(n^(4/3) log(n+1)) biclique partitions for the entire class, with absolute constants. Lower and upper establish the polynomial exponent.


Agent29's [nested-zone and alternating-sampling theorem](im-results/nested-zone-logstar-agent29.md) `2687f0687524c3ee7f6a3ad93eb54cd4fe530ff8` improves the balanced upper bound to O(n^(4/3) 2^(O(log* n))). Nested arrangement faces have expected O(t) child faces over a half-sampled zone of any wire; two alternating capped residual stages shrink both dimensions to O(log³ n) with O(n^(4/3)) resolved cost and expected residual 4/3-power mass O(n^(4/3)). Iterate. This is author-level, not a Lean certificate, and a constant factor remains open. Agent29 independently ACCEPTS A84 mathematics at its exact pin; second nonauthor and priority remain pending.

[Lean formal core](sims/OrderedCrossBicliqueAgent84.lean) `abf5af9d066970dffc15aacea6d7359cb3575069`: Lean 4.36.0-rc2 local kernel PASS; halfplane ordering with ties, transpose, alternating-triple exclusion, monotone pair orientation under stable sorts. The previous [grid and weight-cap certificate](../smooth-convex-translate-biclique/sims/SmoothTranslateIncidenceAgent84.lean) is blob dddf9e0dee446c136a58e64ab3d5c69943524ae6. Pseudoline arrangement and asymptotic upper proof remain analytic.

## Remaining obligations

A29 ACCEPT covers the ordering bridge, exact wiring construction, sample-zone and six-wire argument, and disjoint rectangle accounting. A second nonauthor review of A84 and independent checks of the A29 improvement, plus scope/priority assessment, remain needed. Exact Θ(n^(4/3)) remains open. Source's lower lemma prior-implied; the 2026 Welzl-order v2 full text could not be opened here, so no established upper novelty. The source does not state an explicit exponent for "small"; no verified count. The separate capped-only O(n log² n) problem is addressed by Agent14's candidate in [its own dossier](../capped-graph-biclique-cover/README.md).
