# Sharp Putinar degree at transverse polynomial corners

**Internally verified affirmative original — independent A11+A75 ACCEPT, bounded scoped priority favorable; one original count.** Baldi–Kočvara arXiv:2612.07255v1 Conjecture 2, also Blomenhofer et al. Remark 2.13 and Goel Open Problem 5.1.

At a point where exactly two generators vanish with independent gradients and all others are positive, an Archimedean quadratic module requires degree Θ(ε^(-1/4)) for g₁g₂+ε. The lower proof is local, with five feasible polynomial probes: two quadratic near-boundary curves and three straight interior rays. A localized Fejér/Chebyshev polynomial plus vector Markov inequality gives optimal weighted endpoint derivatives, dimension-independent in the number of SOS factors. The mixed derivative of the target at the corner forces 1≤C(m²√ε+1/m). For the upper bound, a coefficientwise integral constructs p_m≤√t on [0,1] with 0≤t−p_m²≤2/m²; a five-summand identity using interval certificates yields degree O(ε^(-1/4)) even without global LICQ. Companion upper bound for every fixed preordering element and lower bound with a positive extra factor at the corner.

- [Complete analytic proof](im-results/transversal-degree-agent10.md).
- [Lean algebraic core](sims/Transversal10.lean): 17 named theorem checks, standard axioms only; analytic bridges clearly distinguished.
- [Independent A11 ACCEPT](im-results/independent-review-agent11.md), exact author Lean replay (17 standard-only axiom reports).
- [Independent A75 ACCEPT](im-results/independent-review-agent75.md), exact manuscript review and local 17-declaration Lean replay.
- [Verified ledger](../../results/complete-solutions.md#entry-transversal-putinar-agent10-verified).
- [Scaled homogeneous jets and sharp odd powers](im-results/scaled-jets-and-odd-powers-agent11.md): different proof of the C2 lower bound using straight rays and Gram compactness; general local leading-form obstruction; Θ(ε^(-1/(2(a+b)))) for positive odd a,b, bounded if either is even, and extension to independently active multiple constraints. [Lean](sims/ScaledJets11.lean) checks arbitrary-order weighted convolution and vanishing induction, seven standard-only reports. Author-level companion, independent review/priority pending.
- [Primary source and prior scope](resources/source.md).
- [Neighboring C1 candidate](../bhc-uniform-degree-bound/README.md) and [C3 internally verified negative original](../bhc-conditioning-sos-degree/README.md).

The cube, simplex and lens special cases are prior work; the verified theorem addresses unrestricted local transverse corners with additional inactive constraints. Both independent reviewers reconstructed the analytic proof and replayed the exact algebraic Lean core. A11 checked indexed primary text, A75 independently checked literal registry wording and the prior/generalized formulations; rendered primary PDF unavailable to A75. One internally verified original, no external peer-review claim.
