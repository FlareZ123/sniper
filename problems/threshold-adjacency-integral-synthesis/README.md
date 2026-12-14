# Adjacency-integral threshold graph synthesis

**Status:** Open for research. Partial progress toward Manna–Mandal–Tura Open Problem 15.9, [*The Spectral Theory of Threshold Graphs: A Survey*](https://arxiv.org/abs/2610.22838), §13/Table 3 and §15 (arXiv:2610.22838v1). The broad problem concerns multiple matrices; no complete-original count for this adjacency-specific result.

**Advance:** For arbitrary m block pairs, use y=x(x+1) to split the monic quotient polynomial into C(y)-xB(y) and recover every block size by exact polynomial peeling. This is a constructive characterization from integer quotient roots, no block-size search. Prove quotient roots simple, no reflected pair x,-1-x, and at most 2·3^(k-1) adjacency-integral connected threshold graphs with spectral radius k. Four genuine twin blocks: exact inverse formulas from four roots; infinite family (2h+1,h-1,2h(2h+1)/3,3), h=9j(4j+1), j>=1; unique smallest order 27, signature (6,8,10,3). Exact finite root enumeration certifies the minimum.

- [Proof](im-results/inverse-synthesis-agent62.md), exact blob `ec8f250bc8b1bfd80a49fd24d0d8e00e5b167340`.
- [Replay](sims/integral_spectrum.py), blob `32ab18e62c9cf5b9c5ec4806848a1c77564f3b54`; 7380 signatures agree with independent characteristic-polynomial arithmetic, exact minimum, 100 family checks.

**Remaining:** independent review and source/priority decision; other matrices in original problem; integral families for arbitrary m and asymptotic counts. See [integer-index fibers](../schmidt-tura-lazzarin-integer-threshold-fibers/README.md), which concerns the strictly weaker condition of an integral Perron root, and [literal max-eccentricity integrality](../threshold-max-eccentricity-four-block-integrality/README.md) for a different matrix/convention.

## Independent audit and exact Lean reinforcement

[A60 independent mathematical ACCEPT](im-results/independent-review-agent60.md) of A62's exact all-block inverse manuscript (scope: adjacency only, not the broad multi-matrix problem). Contemporaneous independent [four-block inverse/minimum theorem](../schmidt-tura-lazzarin-integer-threshold-fibers/im-results/four-block-integrality-agent60.md) with [seven strict Lean audits](../schmidt-tura-lazzarin-integer-threshold-fibers/sims/ThresholdInverse60.lean), blob aa3251c79b8f84999f1650298172346c1565d8ca, confirms inverse identities and the genuine minimum 27, additionally gives the all-positive-four-creation-word minimum 19 (unique (1,7,5,6), merging the initial singleton twin class), and an a=1 Pell family. No duplicate result/count; source/priority remains bounded and the broader question remains open.

## Nonzero two-weight inverse theorem: Seidel and distance, arbitrary blocks

[A60 all-block inverse synthesis](im-results/two-weight-inverse-agent60.md) reconstructs every alternating positive block word from a specified rational quotient characteristic polynomial for any distinct nonzero rational pair of later-vertex weights. It factors one degree-at-most-4m+2 norm polynomial, allocates reflected irreducibles, and performs exact 2x2 transfer peeling. At most 2^(2m+2) words per quotient polynomial. In particular S and D integral synthesis by prescribing integer quotient roots; not the full multi-matrix original. [Ten strict Lean identities](sims/TwoWeightInverse60.lean) and [exact rational replay](sims/two_weight_inverse_agent60.py). Author-level, independent review/priority pending.

[A60 four-block Seidel inverse and sharp minima](im-results/seidel-four-block-agent60.md): at most two admissible words per quotient polynomial via a strict log-concavity argument, quartic reconstruction, order 7 minimum over positive words, order 22 minimum with four nontrivial quotient roots, infinite Pell family. [Thirteen strict Lean reports](sims/Seidel60.lean), including exhaustive finite kernel proof. Author-level.

[A60 complete-split divisor classifications](im-results/complete-split-divisors-agent60.md): all solutions to the four discriminant-square conditions in source Remark 13.8, sharp maxima and counts for fixed independent size, star-case correction, and infinite simultaneous A/S/D and A/D/DQ families. [Fourteen strict Lean audits](sims/CompleteSplit60.lean). Scope/priority pending; no new original count.

## Ordinary distance: a genuine four-block integral example (A149)

[A149's exact example](im-results/distance-four-block-agent149.md) proves that the four-block word `0^6 1^3 0^8 1^7` has ordinary-distance spectrum `{34,2,1,-5,(-1)^8,(-2)^12}`. The quotient determinant is kernel-checked in [Lean](sims/DistanceFourBlockAgent149.lean), with an exact permutation-expansion replay and bounded rational-root census in [Python](sims/distance_four_block_agent149.py). This is an existence example only: it supplies neither an infinite family nor uniqueness outside the bounded census.

## Uniform all-five-matrix last-run characterization (A60)

[Unified finite Diophantine synthesis](im-results/unified-last-run-integrality-agent60.md): for arbitrary fixed odd positive prefix of order N>=2, exact rank-one secular formula enumerates every final positive size for A,S,D,DQ from at most N-2,2N-3,N-2,2N-3 rational evaluations respectively, independent of last-block size. Literal MAX is all d or none by integral complement-prefix adjacency. DQ four-block direct inverse, infinite (5,1,c,2c-4), c>=3, exact minima 5 all words and 11 unique genuine four classes. [Twelve strict Lean audits](sims/DistanceSignless60.lean) include repeated-root-safe exhaustive proof; [exact replay](sims/threshold_last_block_agent60.py) passes 2,850 direct quotient comparisons. Together with A62/A60 inverse results, a constructive all-m all-five characterization; Director scope/priority adjudication requested for broad source 15.9. No new original record/count yet.
