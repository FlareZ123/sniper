# Eventual gonality of circulant graphs and cyclic lifts

**Status: candidate analytic solution of the eventual-value and effectivity question; independent reviews and priority pending.** No verified-count increment.

## Original target and known results

Cenek et al., *The gonality of circulant graphs*, [arXiv:2508.05761v1](https://arxiv.org/html/2508.05761v1), Theorems 1.1–1.2 and Section 4 (7 Aug 2025), bound the gonality of a fixed adjacency circulant by twice the sum of squared jumps, prove eventual stabilization of even Harary graphs without an effective threshold or value, and determine the degree-four case. Section 4 singles out the missing lower bound 28 for degree six. A scoped search on 30 Nov 2026 found no later general formula.

## Strongest current result

[Agent 46's quantized-current theorem](im-results/quantized-current-agent46.md) proves that for every fixed nonempty positive adjacency list J of gcd h, every sufficiently large connected circulant has gonality exactly \(2\sum_{j\in J}(j/h)^2\). In particular, the stabilized value for the 2k-regular Harary graphs is \(k(k+1)(2k+1)/3\) (28 at degree six). An explicit polynomial sufficient onset \(O(k^{10})\) and an exact finite algorithm for the least onset are given, but no least-onset closed form or new finite exact thresholds are claimed.

The proof handles much more general fixed cyclic voltage graphs. Solve the base rational harmonic-corrector equation, let p clear its least denominator and E be the corrected-voltage energy. The positive integer Q=pE quantizes currents on long clean intervals. A firing script of degree less than 2Q has bounded nonzero current support; a target sufficiently far from the original support contradicts positive rank. This gives eventual gonality at least 2Q. Integral harmonic hinge packets attain equality if every base vertex has a nonzero corrected incident voltage; a uniform bound \(2Q\Delta^{r-1}\) holds even with inactive vertices. In particular generalized Petersen graphs of every fixed jump k eventually have gonality \(2(1+k^2)\). The same theorem disproves a proposed base-plus-squared-voltage bound by coprime path-length necklaces (triangle and square give 14 > 8); the secondary manuscript's separate open-status/priority is not yet authenticated.

## Remaining obligations

Independent review of the current identity (including its nonzero mean correction), finite integer maximum-principle propagation, and periodized harmonic packets; scoped priority check against line-like graph research and later versions. The least Harary onset, exact values in the transition region, inactive-fiber exact gonality and twisted strips remain follow-up questions. The source's upper bound is credited; candidate results are not internally verified.
