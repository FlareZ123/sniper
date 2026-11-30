# Poset window–variance conjectures

Source: Aires–Kahn, arXiv:2509.11549v1, Conjecture 3.1 (https://arxiv.org/html/2509.11549v1#S3) and the stronger Conjecture 12.8 (https://arxiv.org/html/2509.11549v1#S12).

**Conjecture 12.8: candidate complete affirmative proof for every finite poset and every element.** [Sharp all-poset proof](im-results/sharp-window-variance-agent1.md): Var(F(x)) <= Win(x) H(x)(1-H(x))/(2+Win(x)), with equality iff the elements incomparable to x have no comparison to its comparable elements. The proof uses FKG monotonicity of relative conditional gaps, scalar size-biased covariance, and a logarithmic-coordinate Prékopa beta convex-order comparison for the corresponding chain-polytope coordinate. This also proves Conjecture 3.1 with the optimal universal constant 8 (strict inequality Win(x)>8 Var(F(x)), central chain elements approach the ratio 8).

The earlier [extremal-element proof](im-results/extremal-elements-agent1.md) independently handles all minimal/maximal x via monotone hazards and additionally proves beta convex order for F(x) itself there. The [nonsharp discrete cut-flow theorem](im-results/cut-flow-variance.md) proves Var(f(x)) <= max(h(x)-1,n-h(x))(e(P)/e(P-x)-1), with a stronger one-sided variance inequality; it is retained as a distinct useful companion. [Exact corroboration](im-results/variance.cpp): 674,996 exhaustive seven-element vertex tests and 1.2 million random twelve-element tests of the full conjecture passed.

[All-orders beta moment strengthening](im-results/beta-moments-agent1.md): with a=2H/W, b=2(1-H)/W, the coordinate's positive integer powers, reflected powers and centered exponential moments are bounded by Beta(a,b), with the same equality characterization. Augmentation by predecessor elements, scalar relative-gap monotonicity and sharp variance give exact successive moment-ratio bounds. The window itself has sharp bounds EG^k <= (k+1)!/(2/W)^{rising k}. Full beta convex order for an arbitrary interior coordinate remains unproved.

Independent persistent reviews and comprehensive novelty assessment are pending. No verified-solution count increment.

The separate [deletion sensitivity problem](../poset-deletion-sensitivity/README.md) uses related FKG cut-lattice methods.
