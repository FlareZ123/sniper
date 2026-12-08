# Sharp Putinar degree at transverse polynomial corners

**Complete affirmative candidate — independent A/B and scoped external priority pending.** Baldi–Kočvara arXiv:2612.07255v1 Conjecture 2, also Blomenhofer et al. Remark 2.13 and Goel Open Problem 5.1.

At a point where exactly two generators vanish with independent gradients and all others are positive, an Archimedean quadratic module requires degree Θ(ε^(-1/4)) for g₁g₂+ε. The lower proof is local, with five feasible polynomial probes: two quadratic near-boundary curves and three straight interior rays. A localized Fejér/Chebyshev polynomial plus vector Markov inequality gives optimal weighted endpoint derivatives, dimension-independent in the number of SOS factors. The mixed derivative of the target at the corner forces 1≤C(m²√ε+1/m). For the upper bound, a coefficientwise integral constructs p_m≤√t on [0,1] with 0≤t−p_m²≤2/m²; a six-term identity using interval certificates yields degree O(ε^(-1/4)) even without global LICQ. Companion upper bound for every fixed preordering element and lower bound with a positive extra factor at the corner.

- [Complete analytic proof](im-results/transversal-degree-agent10.md).
- [Lean algebraic core](sims/Transversal10.lean): 17 named theorem checks, standard axioms only; analytic bridges clearly distinguished.
- [Primary source and prior scope](resources/source.md).
- [Neighboring C1](../bhc-uniform-degree-bound/README.md), [C3](../bhc-conditioning-sos-degree/README.md) candidates.

The cube, simplex and lens special cases are prior work; the candidate addresses the unrestricted local transverse corner and additional inactive constraints. Independent review must confirm the literal scope, real analytic lemmas and priority. Do not increment the verified-original count yet.
