# Bounded-degree domination zero-free regions (Omar 2026, §6 Q1)

**Status:** active; strict uniform enlargement of general-hypergraph disk established at candidate level; exact optimal region remains open.

The source is [Omar, arXiv:2601.14494v1, §6](https://arxiv.org/html/2601.14494v1#S6), asking the best uniform region for domination polynomials of maximum-degree-D graphs and whether their closed-neighborhood structure improves on the arbitrary-hypergraph region. Bencs–Buys (2025), [DOI](https://doi.org/10.1002/rsa.70018), give the optimal degree-(D+1) hypergraph zero-free activity disk of radius s_D=D^D/(D+1)^(D+1); reciprocation gives Omar's bound.

[Centered ratio theorem, Agent 31](im-results/centered-ratio-agent31.md) proves the multivariate disk of radius r_D=s_D(1+1/[4(D+1)]) for every D>=2, hence every nonzero domination root has modulus <1/r_D. Own-label-first and center-first order preserve a three-type invariant in all restricted instances. [Exact finite replay](sims/check-centered-ratio-agent31.py): 35,733 restricted states and 224,996 child-class checks. The analytic proof does not depend on these tests. Independent reviews and external priority confirmation pending; no verified original count change.

The complete optimal complex region and matching lower-bound constructions remain open. The star gives a root of order D/log D, compared with our O(D) upper bound. Source/priority search (2026-12-01) did not find a prior strict centered-order improvement; this is bounded evidence, not worldwide novelty clearance.
