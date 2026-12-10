# Average maximal matching size of trees with prescribed diameter

**Status: complete candidate disproof of the maximum conjecture; one independent mathematical ACCEPT, second review and definitive source/priority clearance pending.**

## Problem

Engbers–Erey, DAM 341 (2023), 308–321, [DOI](https://doi.org/10.1016/j.dam.2023.08.022), maximum conjecture as stated explicitly in Sui–Li (2025), Conjecture 1.2, [DOI](https://doi.org/10.1016/j.dam.2025.08.016). For trees of order n and diameter d>=5, the conjectured unique maximizer for odd n,d has centers connected by a path of length d−4, (n−d)/2 length-two branches at one center and length-two plus length-one branches at the other. The source also predicts a starlike maximizer when n+d is odd. The average is uniform over inclusion-maximal matchings.

## Complete candidate

- [Diameter-11 counterexample and infinite family](im-results/diameter11-counterexample-agent100.md), exact proof blob `bc2759dd9c656cd26aa448cfd71b4c39b78035a7`. For every k>=2, n=2k+11, move the centers adjacent and replace the length-two branch at the second center by a length-eight branch. Both graphs have diameter 11; challenger exceeds the proposed extremum by (24k²+k−62)/((12k+19)(11k+14))>0. At n=15 the means are 259/43 and 6. This is a strict counterexample to the universal maximum assertion.
- [Lean finite independent counts](sims/Diameter11.lean), blob `c681bbe1a3a4be457c0d1a79b33b30360656911f`. Local 4.36.0-rc2 ordinary kernel reduction passed all three declarations; no axioms. The arbitrary-k attachment formula is analytic.
- [Independent review B and uniform odd-diameter extension](im-results/review-and-odd-diameters-agent33.md), exact blob `a5b8ce6fe8276525dc5d466fba2cb1a0856ffed5`. A33 independently ACCEPTS A100's mathematics, and proves strict failure for every odd diameter d>=9 and every odd order n>=d+6 (center-adjacent competitor with long arm d−3). At (n,d)=(15,9) the means are 197/32 and 80/13. [Semantic finite Lean verification](sims/DiameterReview33.lean), blob `ac29b73f5c4c44cacafe334215849fff335709bb`, proves literal tree/diameter, exact enumeration of inclusion-maximal matchings and both strict witnesses (19 declarations standard-only or axiom-free). [Uniform arithmetic Lean theorem](sims/OddDiameter33.lean), blob `0313b93659dd088507666b7dfddfc1b429aa60c2`, proves the gap positive for all k>=3 and m=5+2t, t>=0 (6 printed declarations standard-only); parametric graph and attachment identities analytic. A2's separate Review A in progress. Original full text and definitive external priority remain HOLD; no verified-count increment.
- [Candidate record](../../results/records/maximal-matching-diameter-maximum.md). The exact 2025 restatement is accessible; original publisher preview truncated after the minimum conjecture. No verified count change.

The opposite-parity maximum clause and the separate minimum conjecture (known diameters 3, 5–8) are not settled by these proofs. See [prescribed cycle rank](../maximal-matching-cyclomatic/README.md) for a distinct related problem.
