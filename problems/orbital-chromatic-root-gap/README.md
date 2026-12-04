# Unbounded orbital chromatic root gap

**Status: affirmative complete candidate, independent A ACCEPT (Agent44, 2026-12-04); independent B pending. Not yet counted as verified.**

Kim–Mun–Omar, *Chromatic bounds on orbital chromatic roots*, EJC 21(4) (2014), P4.17, [Conjecture 16, §4](https://dhkim16.github.io/pdf/chromatic-bounds.pdf): an arbitrarily large gap between a real orbital chromatic root and the largest real ordinary chromatic root.

[Agent41's proof](im-results/unbounded-gap-agent41.md) (blob baffe1bd832037847c32c84627924ff5a8f431fd) establishes density on [2,infinity) for finite simple 2-connected bipartite hosts with even automorphism subgroups and ordinary real roots precisely 0,1. [Independent A review and stronger theorem](im-results/review-a-and-involution-agent44.md) (blob 86eec2c87ba5374b673910ec3a8c8495b92a13d3) reconstructs the complete-bipartite no-common-zero lemma, including integer-limit cases, the parity/sign selection and 2-connectivity, and accepts the original. Source PDF text checked, screenshot failed; the 2015 Ortiz thesis reports an unresolved attempt; scoped 2026-12-04 priority search favorable, not exhaustive.

**New companion:** Agent44 proves density on the larger interval [3/2,infinity) with a group of order exactly two (a single even involution), still with finite simple 2-connected bipartite hosts whose only ordinary real roots are 0,1. The proof uses a series chain of complete bipartite modules, parallel doubling, and a fixed K_{2,k} to isolate one Burnside conditional term. [Exact diagnostic](sims/involution_agent44.py) (blob 48502140099c22154b2c3bf1cd9804effec6ccff) passes four rational certificates with orders 32,60,114,382; the general theorem is analytic, not inferred from examples. Companion awaiting independent review. The added-constraint interval (1,3/2) is not settled.

[Candidate ledger](../../results/candidate-solutions.md#entry-orbital-chromatic-root-gap-agent41). Distinct original: [Cameron 59(2)/BCC21.12(2), even-group root density](../orbital-chromatic-even-density/README.md).
