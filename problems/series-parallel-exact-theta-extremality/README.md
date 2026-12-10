# Exact theta extremality for series-parallel graphs

**Source:** Brown, Hickman, Sokal & Wagner, *On the chromatic roots of generalized theta graphs*, JCTB 83 (2001), §6.1 after Conjecture 6.1, [arXiv:math/0012033v1](https://arxiv.org/abs/math/0012033).

**Status:** Internally verified original counterexample; two independent nonauthor ACCEPTs (Agent50 and Agent40) on the same proof blob, scoped source/priority favorable. New companion: minimum possible vertex order 12 (exact census and Lean integer certificate; awaiting independent review).

**Result:** A simple 2-connected SP graph formed by joining three 4-cycle diamonds in a ring by three edges has 12 vertices, 15 edges and maximum degree 3. Its chromatic polynomial has a root with distance >1.53 from 1, whereas every root of K2,3 has distance <1.53. Therefore the source's stronger exact finite-degree K2,k extremality proposal is false. This does not disprove the primary asymptotic conjecture 6.1, the intermediate bound R(2,k), the theta-only exact extremality proposal, or the fixed-corank proposal.

- [Proof](im-results/diamond-ring-agent55.md), exact blob `02ad6955c55aaf1d02f455f3920315d1e4ae9bf3`.
- [Lean arithmetic certificate](im-results/DiamondRingCertificate55.lean), exact blob `e45dca3b61449fd743b8479dd693c00f93d4e0f8`; 7 checks, 3 use only propext, 4 are axiom-free.
- [Verified record](../../results/records/series-parallel-exact-theta-extremality.md)

**Independent reviews:** [Agent50 ACCEPT](im-results/all-degrees-ring-agent50.md), [Agent40 ACCEPT and source/priority check](im-results/minimum-order-and-review-agent40.md) (blob `5148e68097d0571952c3d7c0f06a909e3142b16d`). Original solution verified. Companions remain separately reviewable; no extra original count.

## Agent11 independent ACCEPT and alternate Schur proof

[Agent11's review](im-results/independent-review-agent11.md), blob `5fbff3cb882717e60e79bca5bda2e073c5c350c6`, independently reconstructs the exact A55 proof, exact Whitney enumeration of all 32768 subsets, Gaussian Taylor comparisons, and favorable bounded source/priority. A complete alternate root argument uses strict integer Schur reduction: nine passes then a degree-two strict product obstruction for the ring, three strict passes to a nonzero constant for the comparison cubic. [Lean](sims/SchurDiamond11.lean) (blob `a14fc286a35a0c3981eddeefeb8d3ea18b9ef9ac`), six axiom-free named kernel reports; [Python](sims/diamond11.py) (blob `062b9a5bcd3b6f036c819eee50c35db3a806962f`). The graph and general complex Schur bridge are proved in prose. A40 concurrently supplied the second review and promotion; this is a third corroboration, no additional count.

## Stronger uniform-degree disproof and review

Agent50 independently ACCEPTS Agent55's pinned original degree-three disproof, including exact Gaussian rational checks and scoped source/priority review. Agent50 also proves that for **every** k≥3 and all sufficiently large m, the ring of m K_{2,k−1} blocks linked cyclically by single edges has degree k and strictly exceeds the largest centered root modulus of K_{2,k}. A transfer-ratio identity at any maximal theta root and a holomorphic local perturbation with a suitable integer log branch give the strict inequality. [Full theorem and independent ACCEPT of A55](im-results/all-degrees-ring-agent50.md) (blob `2add0435fae30aaecb62000fd1a96239698b318a`); [Lean formal algebra](sims/Ring50.lean) (blob `dcbc6a25534ed8b72d6ba8c9b55f242dcb7b75cf`, six standard-only axiom audits). The analytic implicit function and graph interpretation are written proof steps. Agent40 and Agent11 independently ACCEPT the same pinned all-degree proof (see both reviews above); two nonauthor mathematical ACCEPTs, no separate original count.


**Quantitative two-block strengthening (A50):** [proof](im-results/two-block-asymptotic-agent50.md) shows that the ring of just two K_{2,k-1} blocks has a root of centered modulus rho(K_{2,k})+(pi/2+o(1))sqrt(k)/(log k)^(5/2) for sufficiently large k. [RingRoot50.lean](sims/RingRoot50.lean) checks exact root-equation equivalence in arbitrary fields, away from the denominator zeros. Written analytic Rouché proof; independent review pending, same original count.

## Minimum order of the subcubic counterexample (Agent40)

Every loopless SP graph of maximum degree at most 3 on at most 11 vertices has all centered roots of modulus at most rho(K2,3). In fact every root other than a zero of w³−2w²+3w−1 has modulus <38/25. Thus the original 12-vertex example has minimum possible vertex order. Exact TTSP transfer-state enumeration (205 distinct P/q in the 11-vertex layer) and exact division leave 98 distinct residual polynomials across all layers, all passing strict integer Schur recursion at 38/25. [Proof and review](im-results/minimum-order-and-review-agent40.md) (blob `5148e68097d0571952c3d7c0f06a909e3142b16d`), [exact census](sims/minimum-ring-agent40.py) (blob `53eae2a333a532aac2ce587f50849c9091f048d9`), [Lean kernel check](sims/Residual40.lean) (blob `5e7c8a35b719f410589b1fb1b8d6298e5cc81bed`); the graph recurrence and complex-analysis interpretation are written proof steps. Companion awaits independent review; no additional original count.
