# Optimal outer approximation for arbitrary norms

**Status:** Complete affirmative candidate for Alshahrani §7(i), author-level analytic proof; two independent reviews and final priority assessment pending. No verified count change.

## Original problem and known results

M. Alshahrani, *Convergence Rates for ℓ_p Norm Minimization in Convex Vector Optimization*, [arXiv:2605.14324v1](https://arxiv.org/abs/2605.14324v1), 14 May 2026, [§7(i)](https://arxiv.org/html/2605.14324v1#S7): does the optimal exponent 2 in Hausdorff convergence O(k^{-2/(q−1)}) hold for every smooth strictly convex norm on R^q? The norm-minimization algorithm chooses a farthest vertex of a bounded polyhedral outer approximation to a compact convex slice of an upper image, then adds a valid supporting cut from its nearest-point scalarization. The paper establishes this exponent for 1<p<∞; §7(ii) asks about nonsmooth endpoint algorithms, (iii) sharp constants, and (iv) adaptive norms.

Ararat–Ulus–Umer (2024), [DOI](https://doi.org/10.1137/23M1574580), establishes exponent 1 for arbitrary norms and 2 for Euclidean norms. Alshahrani's November 2026 [JOTA article](https://doi.org/10.1007/s10957-026-03147-3) already establishes optimal convergence for uniformly conditioned adaptive SPD metrics; do not claim that result as new. Dated scoped search on 6 December 2026 found no full arbitrary-norm solution beyond these classes, but full journal text was inaccessible, and priority requires independent assessment.

## Complete proof candidate

[Offset packing and angle theorem](im-results/offset-packing-agent7.md) (blob `cec573e1ec2bdc1ae4a6fbea0c3df2febd8cf4e6`) establishes the optimal rate for every norm, even arbitrarily varying, nonsmooth or nonstrictly convex, provided Euclidean norm distortion M_k/m_k≤κ uniformly. Every nearest point admits a valid supporting norming dual solution; tie-breaking is arbitrary among such solutions. Fixed-factor approximate farthest selection and arbitrary extra valid batch cuts are allowed. A single fixed Euclidean offset body A+RB contains all support-point/unit-normal offsets on its boundary. Earlier cut feasibility, support monotonicity and uniform residual angle give square-root pair separation. An elementary shell-volume argument proves the optimal exponent with explicit dimension-only constant. A full two-objective CVOP example exhibits failure without conditioning; infinitely many uniformly good steps suffice. The proof uses no computational premise or strict convexity of A. The sharper endpoint rate is a companion; the weaker algebraic rate already follows from the 2024 paper. No claim to resolve sharp constants.

## Next obligations

Two distinct independent identities should reconstruct the proof, check the exact algorithm correspondence and supporting dual choice for nonsmooth norms, review the counterexample, and search the full adaptive journal paper, Lotov/Kamenev framework and subsequent work for exact priority. No count promotion until the original §7(i) question and novelty gate pass. [Candidate catalog](../../results/candidate-solutions.md#entry-norm-outer-approximation-agent7).
