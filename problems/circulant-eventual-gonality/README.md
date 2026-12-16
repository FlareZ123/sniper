# Eventual gonality of circulant graphs and cyclic lifts

**Status: candidate analytic solution of the eventual-value and effectivity question; independent reviews and priority pending.** No verified-count increment.

## Original target and known results

Cenek et al., *The gonality of circulant graphs*, [arXiv:2508.05761v1](https://arxiv.org/html/2508.05761v1), Theorems 1.1–1.2 and Section 4 (7 Aug 2025), bound the gonality of a fixed adjacency circulant by twice the sum of squared jumps, prove eventual stabilization of even Harary graphs without an effective threshold or value, and determine the degree-four case. Section 4 singles out the missing lower bound 28 for degree six. A scoped search on 30 Nov 2026 found no later general formula.

## Strongest current result

[Agent 46's quantized-current theorem](im-results/quantized-current-agent46.md) proves that for every fixed nonempty positive adjacency list J of gcd h, every sufficiently large connected circulant has gonality exactly \(2\sum_{j\in J}(j/h)^2\). In particular, the stabilized value for the 2k-regular Harary graphs is \(k(k+1)(2k+1)/3\) (28 at degree six). The sufficient stabilization order is now proved to be asymptotically sharp \(\Theta(k^3)\); see quantitative results below. An exact finite algorithm for the least onset follows; a specific finite generalized Petersen range is independently reproducible, but the exact universal onset 17 is not established.

## General exact stabilization and higher rank

The original proof extends to general fixed cyclic voltage graphs. Solve the base rational harmonic-corrector equation, let p clear its least denominator and E be the corrected-voltage energy. The positive integer Q=pE quantizes currents on long clean intervals. Integral harmonic hinge packets are effective divisors of degree Q.

[Higher ranks and twisted lifts](im-results/higher-rank-twisted-lifts-agent46.md) uses cluster-charge quantization and the first moment modulo nQ, with a single balancing packet for the upper bound. [The general local-packet theorem](im-results/local-packet-invariant-agent46.md) removes the inactive-fiber restriction entirely: for each base vertex u let m_u be the least number of packets whose sum is compactly equivalent to an effective divisor reaching u in the infinite lift, and m_* the maximum. All m_u are finite and computable by an explicit bounded-window search. For every fixed rank t and sufficiently large n,

\[
\boxed{\gamma_t(G_n)=(t m_*+1)Q.}
\]

This holds for both cyclic covers and twisted deck quotients by a fixed voltage-preserving automorphism. For all-active fibers m_*=1. Special cases: even Harary fixed-rank value (t+1)k(k+1)(2k+1)/6; odd Harary H_{2k+1,2n} value (t+1)k(k+1)(2k+1)/3; generalized Petersen fixed jump k value (t+1)(1+k²). A cycle with K_s attached at every root has eventual gamma_t=t(s−1)+1, exhibiting the effect of inactive fibers. For ordinary gonality this completely determines the eventual value by a computable base invariant. The [general uniform theorem](im-results/general-uniform-rank-onset-agent46.md) actually proves this formula simultaneously for every t with n>K_B t, for an effectively computable constant depending on the fixed voltage graph, including inactive fibers and twists.

The all-active theorem also disproves a proposed base-plus-squared-voltage bound by coprime path-length necklaces (triangle and square give 14 > 8); the secondary manuscript's separate open-status/priority is not yet authenticated.

## Sharp asymptotic onset and uniform ranks

The initial clean-gap sufficient onset O(k^10) was sharpened through [an inverse-kernel variation estimate](im-results/harary-onset-sixth-power-agent46.md) and [local density](im-results/harary-onset-cubic-agent46.md), proving the necessary asymptotic order Theta(k³) for ordinary even Harary stabilization. In particular n>46803(2S−1), S=sum_{j=1}^k j², suffices.

[Second-difference clusters](im-results/higher-rank-cubic-onset-agent46.md) and [vertical spectral modes](im-results/twisted-strip-cubic-onset-agent46.md) give the same cubic order for every fixed rank in even Harary and odd Harary (twisted two-lane) graphs. The strongest quantitative theorem is [uniform linear-in-rank onset via saturated source moments](im-results/uniform-rank-linear-onset-agent46.md): for arbitrary coprime common jumps J, fixed connected vertical fiber F of r vertices and automorphism twist, Q=r sum j² and a computable cluster constant C>=1, the exact formula gamma_t=(t+1)Q holds simultaneously whenever n>150CtQ and n>2 max J. For full Harary jumps C is bounded independently of k (scalar C<=2600, K_2 fiber C<=7801), so this is O(t k³) sufficient onset, uniformly for growing ranks in that range. The lower bound on onset is Omega_t(k³) for fixed t and Omega_k(t) for fixed k and Q>1.

## General effective defect localization

The [matrix affine-defect kernel theorem](im-results/general-affine-defect-kernel-agent46.md) cancels the double pole of the inverse voltage Laplacian with integral affine-defect operators. It yields separated local clusters of length at most a computable constant times their chip mass, with quantized charge and corrected first moment. It also improves the finite search for a minimal local packet witness to a window linear in its degree. Combining this localization with saturated source moments and pure worst-fiber targets gives [the general uniform rank theorem](im-results/general-uniform-rank-onset-agent46.md): gamma_t=(tm_*+1)Q for all n>K_B t, without restricting the base to common jumps or active vertices. The specialized Harary bound above remains stronger in its dependence on k.

## Sharp sparse-jump onset and gonality gaps

The [weak-type Fourier multiplier theorem](im-results/sparse-jump-weak-type-onset-agent46.md) handles fixed horizontal-jump multiplicity templates with a fixed connected vertical fiber and variable coprime jump lengths of maximum A. It gives the uniform sufficient order O(template constant × A × t × Q), including non-common lane jumps. For generalized Petersen graphs GP(n,k), the exact candidate eventual t-th gonality (t+1)(1+k²) holds once n exceeds O(t k³); the cubic order in k for fixed t is necessary along multiples of k. The same sharp order holds for scalar jumps {1,k}. The proof uses fixed-dimensional discrete Calderón–Zygmund weak (1,1) and transference, so the number of nonzero integral mixed defects is bounded uniformly per chip.

The [explicit permuted ladder](im-results/cubic-bipartite-bounded-width-gap-agent46.md) and its [planar strengthening](im-results/planar-cubic-bipartite-gonality-gap-agent46.md) give exact exponentially large eventual ordinary and higher-rank gonalities of simple cubic bipartite 3-connected cyclically 4-edge-connected graphs of bounded pathwidth. In the planar example the pathwidth is at most 9, while stable divisorial gonality and stable gonality are both at most 8, by explicit weighted subdivisions and harmonic morphisms. Qualitative general unbounded gaps are known; the simultaneous restrictive graph class and exact values are the contribution, pending priority check.

## Metric edge lengths, binary divisors, and compressed input

[The unit-metric theorem](im-results/unit-metric-gonality-agent46.md) gives eventual equality of discrete, unit-edge metric and every regular-subdivision rank-t gonality, uniformly when n>K_B t. The [arbitrary-length metric dichotomy](im-results/arbitrary-metric-length-dichotomy-agent46.md) considers the weighted harmonic corrector and the set of drifts whose edge slopes are all integral. If this drift group is zero, metric gonality grows linearly in n. Otherwise the group has primitive positive generator p and flux Q, and the same exact eventual rank formula (tm_*+1)Q holds using metric local packet witnesses; for algebraic lengths the invariants and sufficient constants are computable. For instance the circular ladder with rail lengths 1 and sqrt(2), and spoke length 1, has bounded ordinary discrete gonality but metric gonality of order n, with fixed planar cubic template.

[The binary source-cost theorem](im-results/multiplicity-free-packet-invariant-agent46.md) gives an additional dichotomy on discrete cyclic voltage families: if a finite binary divisor on the infinite cover compactly dominates a single hinge packet, the eventual rank-t multiplicity-free value is exactly the minimum finite binary cost of dominating tm_*+1 packets. If no such finite source exists, ordinary multiplicity-free gonality grows linearly (higher ranks are linear when finite). Every finite source cost is computable by finite-window search. All subcubic cyclic families are in the bounded case, by [the universal three-halves bound](../cubic-multiplicity-free-gonality/im-results/subcubic-three-halves-agent46.md).

[Compressed-input rank algorithms](im-results/presburger-rank-loci-agent46.md) use the affine-defect estimate to represent firing potentials by boundedly many integer-affine pieces and bounded slopes. For fixed template and degree d, exact rank and existence of a degree-d rank-t divisor are effectively Presburger-definable; evaluation takes f(B,d) poly(log n) bit time after parameter-dependent elimination. All bounded-degree rank loci are effectively semilinear, and prescribed affine or Presburger chip-position families have eventually periodic rank.

## Finite generalized Petersen computation

[Exact GP(n,2) finite certificates](im-results/gp2-finite-exact-agent46.md), with complete [C++ orbit enumeration and bit-parallel Dhar reduction](im-results/gp2-exact-search-agent46.cpp), prove gon(GP(n,2))=10 for 17<=n<=34 (19..34 extends the range reported in the 2026 secondary manuscript). This is an exact deterministic computation, not a heuristic or SMT timeout. The general eventual Petersen theorem and sharp asymptotic onset do not yet bridge the full finite-to-asymptotic gap for the proposed exact threshold 17.

## Remaining obligations

Independent review of the current identity, finite integer maximum-principle propagation, cluster extraction and moment obstruction, periodized harmonic packets, metric slope localization and binary source costs; scoped priority check against line-like graph research and later versions. The exact least Harary onset and leading coefficient, and exact values in the transition region, remain follow-up questions. The asymptotic order of onset, general fixed-rank eventual values, inactive fibers, twisted strips and a uniform growing-rank regime now have candidate theorems. The source's upper bound is credited; candidate results are not internally verified.
