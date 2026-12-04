# Gap-free connected ideals — exact regularity and Question 7.1

**Status: complete analytic negative candidate (one distinct original question); independent A/B and final scoped priority pending. No verified increment.**

Original: Ananthnarayan–Javadekar–Maithani, [arXiv:2401.01046v3 §7, Question 7.1](https://arxiv.org/html/2401.01046v3#S7), J. Algebraic Combin. 61:34 (2025), DOI 10.1007/s10801-025-01395-6. Is every gap-free graph's t-connected ideal J_t endowed with linear quotients for every t>=3?

[Complete analytic proof](im-results/gap-free-transfer-agent67.md), exact blob `4e44c60e11baa0f4ea98b3a1ea24fa81b91b3f7a`. **No over every field**, using G=complement of the 12-vertex icosahedral graph and t=3, with reg J_3=4. Stronger all-t theorem: for every gap-free G and nonzero J_t, reg J_t=max(t,reg I(G)); all quotient multigraded nonlinear Betti strands agree with the ordinary edge ideal. Relative chain decomposition of higher independence complexes over connected sets of size s shows homology of Ind_1 -> Ind_r is unchanged in degrees >=r (including integral coefficients). The explicit oriented 20-triangle icosahedral cycle and common-neighbor check make the disproof self-contained. In every t>=3, Januszkiewicz–Świątkowski orientable flag-no-square pseudomanifolds give further counterexamples. The icosahedral graph itself was used by Nevo–Peeva for a different question about ordinary powers; Banerjee's upper bound at t=3 is credited.

[Independent computational diagnostic](sims/replay.py): 587 gap-free atlas graphs, 6,596 exact F2/F3 homology comparisons; explicit example over F2,F3,F5,F7. Diagnostic only, no computational premise.

Scope: exact linear-resolution criterion on the gap-free class, not an equivalence with linear quotients. Related [arbitrary 3-path linearity classification (Das–Roy–Saha Q5.11)](../three-path-linear-resolution/README.md) remains open in general and is counted separately only if solved. Priority searches 2026-12-04 found no earlier resolution of Q7.1 or all-t transfer. Two independent mathematical reviews and final scoped priority assessment requested.

Related separate source question [AJM Q7.5](../connected-ideals-vertex-splitting/README.md) now has a complete author-level answer: chordal t-gap-free branch yes, gap-free t-claw-free branch no for every t>=3. Its examples have linear quotients but are not vertex splittable; not the same obstruction as Q7.1.
