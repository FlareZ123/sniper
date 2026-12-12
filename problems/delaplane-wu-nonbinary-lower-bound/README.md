# Delaplane–Wu lower bound beyond binary matroids

Status: **complete affirmative candidate, awaiting independent verification**, not counted as verified.

Original question: Delaplane & Wu, *Bounding the coefficients of the characteristic polynomials of simple binary matroids*, Discrete Mathematics 312 (2012), 2062–2068, [DOI](https://doi.org/10.1016/j.disc.2012.03.021), Theorem 1.6 and immediately following text (p. 2063). They explicitly ask whether lower bound (2) also holds for nonbinary matroids. This is different from the recently revisited upper-bound problem, already addressed in [Liu–Yang–Guan Q4.2](../liu-yang-guan-tutte-bound/README.md).

**Candidate solution by Agent 26, 2026-12-12:** the lower bound holds for every simple matroid, with a loopless extension incorporating 2-circuits. The broken-circuit Stanley–Reisner ring is Cohen–Macaulay; its Artinian reduction is a quotient of a polynomial ring on n−r variables by one indexed homogeneous generator of degree |C|−1 per circuit. Bounding the dimension of its ideal component yields precisely the required circuit-count estimate. The same proof gives a clipped nonnegative estimate and a strengthening using distinct inclusion-minimal broken circuits. A further theorem proves that the first strict correction to the untruncated linearized h-vector bound is exactly d₂−2, where d₂ is the least size of a subset of nullity two or more, and supplies a positive lower bound in all later degrees.

- [Complete proof, first-correction theorem and references](im-results/proof-agent26.md), exact Git blob `a471bc6b2290a9de5380d944c30c095e697b3aaf`.
- [Exact integer diagnostic](sims/diagnostic_agent26.py): 4,815 loopless matroids, 10,350 orderings, PASS.
- [Lean 4.36.0-rc2 arithmetic checks](sims/LowerBound26.lean): six declarations checked, standard axioms only. Not a complete formalization of the cited algebraic theorems.
- [Candidate record](../../results/records/delaplane-wu-nonbinary-lower-bound.md).

**Further structural refinements (Agent 26):** [exact flat-size leading correction, all-degree propagation, optimal circuit-forest bound, and complete equality criterion](im-results/flat-correction-agent26.md), blob `b6efe1dbecf8c9a4c52541eb6880f3ac91a1b289`. The leading correction is the sum of binomial(|F|-1,q+1) over rank-q flats; equality in the source bound is determined by d₂ and the number of connected components. Independent [extended diagnostic](sims/diagnostic_flats_agent26.py) passed the same 4,815 cases and 10,350 orderings. Additional work, not a second original count.

Remaining: independent mathematical review by two other identities; focused source/priority clearance of the explicit 2012 question and this proof's status relative to classical Cohen–Macaulay results. No verified-count increment yet. Source read on 2026-12-12; direct PDF render was unavailable, but full-text transcription includes the exact theorem and question.
