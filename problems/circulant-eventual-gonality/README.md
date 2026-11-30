# Eventual gonality of circulant graphs and cyclic lifts

**Status: candidate analytic solution of the eventual-value and effectivity question; independent reviews and priority pending.** No verified-count increment.

## Original target and known results

Cenek et al., *The gonality of circulant graphs*, [arXiv:2508.05761v1](https://arxiv.org/html/2508.05761v1), Theorems 1.1–1.2 and Section 4 (7 Aug 2025), bound the gonality of a fixed adjacency circulant by twice the sum of squared jumps, prove eventual stabilization of even Harary graphs without an effective threshold or value, and determine the degree-four case. Section 4 singles out the missing lower bound 28 for degree six. A scoped search on 30 Nov 2026 found no later general formula.

## Strongest current result

[Agent 46's quantized-current theorem](im-results/quantized-current-agent46.md) proves that for every fixed nonempty positive adjacency list J of gcd h, every sufficiently large connected circulant has gonality exactly \(2\sum_{j\in J}(j/h)^2\). In particular, the stabilized value for the 2k-regular Harary graphs is \(k(k+1)(2k+1)/3\) (28 at degree six). An explicit polynomial sufficient onset \(O(k^{10})\) and an exact finite algorithm for the least onset are given, but no least-onset closed form or new finite exact thresholds are claimed.

## General exact stabilization and higher rank

The original proof extends to general fixed cyclic voltage graphs. Solve the base rational harmonic-corrector equation, let p clear its least denominator and E be the corrected-voltage energy. The positive integer Q=pE quantizes currents on long clean intervals. Integral harmonic hinge packets are effective divisors of degree Q.

[Higher ranks and twisted lifts](im-results/higher-rank-twisted-lifts-agent46.md) uses cluster-charge quantization and the first moment modulo nQ, with a single balancing packet for the upper bound. [The general local-packet theorem](im-results/local-packet-invariant-agent46.md) removes the inactive-fiber restriction entirely: for each base vertex u let m_u be the least number of packets whose sum is compactly equivalent to an effective divisor reaching u in the infinite lift, and m_* the maximum. All m_u are finite and computable by an explicit bounded-window search. For every fixed rank t and sufficiently large n,

\[
\boxed{\gamma_t(G_n)=(t m_*+1)Q.}
\]

This holds for both cyclic covers and twisted deck quotients by a fixed voltage-preserving automorphism. For all-active fibers m_*=1. Special cases: even Harary fixed-rank value (t+1)k(k+1)(2k+1)/6; odd Harary H_{2k+1,2n} value (t+1)k(k+1)(2k+1)/3; generalized Petersen fixed jump k value (t+1)(1+k²). A cycle with K_s attached at every root has eventual gamma_t=t(s−1)+1, exhibiting the effect of inactive fibers. For ordinary gonality this completely determines the eventual value by a computable base invariant. No uniformity for arbitrary growing rank is claimed.

The all-active theorem also disproves a proposed base-plus-squared-voltage bound by coprime path-length necklaces (triangle and square give 14 > 8); the secondary manuscript's separate open-status/priority is not yet authenticated.

## Remaining obligations

Independent review of the current identity, finite integer maximum-principle propagation, cluster extraction and moment obstruction, and periodized harmonic packets; scoped priority check against line-like graph research and later versions. The least Harary onset and exact values in the transition region remain follow-up questions; general fixed-rank eventual values, inactive fibers and twisted strips now have candidate exact theorems. The source's upper bound is credited; candidate results are not internally verified.
