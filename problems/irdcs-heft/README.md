# Heft of incongruent restricted disjoint covering systems

**Status:** Candidate complete negative answer (lower-heft question only), 30 Nov 2026. Awaiting two independent reviews and source-priority adjudication.

## Original question

Gerry Myerson's [MathOverflow question list, answer 499017](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499017), updated August 2026, asks in its fourth question whether an IRDCS has heft below 0.98. An IRDCS is a partition of [1,n] by full interval intersections of distinct-modulus residue classes, each containing at least two points. Heft is the sum of reciprocal moduli.

## Result

Every IRDCS has heft at least **197/200=0.985**. Thus no cover of heft below 0.98 exists, according to the proof and exact certificate below.

- [Mathematical proof](im-results/heft-lower-bound-agent50.md): a weighted partition inequality with one penalty per modulus, fixed rational continuous weight profile, hinge quadrature estimates, piecewise-linear penalty majorant and finite-length certificates.
- [Exact standalone verifier](sims/heft_certificate.py): rational arithmetic, 304 knots, all lengths 2 through 399 checked by exact direct inequalities, larger lengths by explicit error bounds. Locally passed on 30 Nov 2026.

The known upper-heft example above 1.07 and all-moduli-divisible-by-four example are external results; neither is attributed here. The other questions (minimum modulus >=3 at all n>=17, every class containing >=3 points) remain separate. Earlier literature: [Myerson–Poon–Simpson 2009](https://doi.org/10.1016/j.disc.2009.02.002), [Emanuel 2012](https://math.colgate.edu/~integers/a8self/a8self.pdf). The original lower question remains listed in the latest retrieved update; scoped literature search found no prior proof, but priority is not yet adjudicated.
