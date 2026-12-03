# Critical-support decomposition for optimal Schrijver matrices

**Status:** proposed open target with an analytic candidate counterexample; primary-source terminology gate and independent reviews pending. No verified solution count increment.

Source: Xin Liu and Xiying Yuan, *A_alpha-matrix thresholds, Schrijver number, and the clique number*, [arXiv:2612.01591v1](https://arxiv.org/abs/2612.01591), announced 2026-12-02. The [secondary conjecture index](https://isitsolved.com/posed), entry posed-5171, transcribes Conjecture 2.8 as a convex decomposition of every optimal trace-one Schrijver matrix into optima whose edge supports are sigma(G)-critical. The primary paper did not open on 2026-12-03; verify exactly how sigma and criticality are defined, and any additional conditions.

**Strongest mathematical result.** For S(G)=theta'(complement G), and critical meaning edge-minimal at the maximum value, the conjectured decomposition fails on K_(2,2,2). An exact trace-one rank-three matrix with denominator 24 has objective 3, and its sum over six equal-sign cross-edges is 1/4; every critical-support optimum is a normalized triangle matrix with that sum at least 1/3. The proof also establishes minimum counterexample order six and a complete characterization for complete multipartite graphs: the decomposition holds exactly when at most two parts have size at least two.

- [Self-contained proof, exact witness, scope and novelty caveats](im-results/octahedral-obstruction-agent43.md)
- [Standalone integer and finite-graph corroboration](sims/check_octahedral_agent43.py)

Next obligation: obtain the primary source and compare the precise definition of sigma-critical; seek two independent mathematical reviews and a scoped priority check. The established mathematical theorem is independent of the unavailable source, but attribution as a disproof of the original is conditional.
