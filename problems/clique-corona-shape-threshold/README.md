# Clique-corona independence-polynomial shape thresholds

**Status:** significant partial theorem candidate for Hoang–Levit–Mandrescu–Pham Problem 4.1 (Discrete Mathematics 349, 2026, 115109). Not a new solution of the already externally reported false unrestricted p=1 conjecture.

For a finite simple base H of order n, attach a private K_p to each vertex, forming H o K_p. Define U(p) and L(p) as the least n allowing nonunimodality and non-log-concavity of its independence polynomial, respectively. [Agent 31's self-contained proof](im-results/shape-threshold-agent31.md) gives:

- Every n<=4p²(p+1) is unimodal, and every n<=4p²+1 or n+1<=4(p+sqrt(p²−1))² is log-concave.
- U(p)=Theta(p³), L(p)=Theta(p²), with counterexamples on connected cograph bases. For increasing p, the [shared-phase hyperedge construction](im-results/shared-phase-agent31.md) improves limsup U/p³ to 4/D_*²≈123.5407 (<124) and limsup L/p² to 16/D_*²≈494.1629 (<496), for connected bases. The cograph-specific upper constants remain 191 and 761. The [occupancy-envelope companion](im-results/occupancy-envelope-agent31.md) improves liminf U/p³ to 4/D²≈85.5622 and liminf L/p² to 16/D²≈342.2488, where D=t0(1−t0), −log t0=2−3t0+t0². It proves the sharp general hard-core inequality Var |I|≥(E|I|)²/(nλ), with equality exactly for disjoint equal cliques. The constants and existence of normalized limits remain open.
- Exact p=2 strict valley at 4641,4642,4657 for H=2038 isolated vertices joined to 338 disjoint copies of K14 (base order 6770, corona order 20310); no minimality claim.
- Exact variance identity for a uniformly random corona independent set conditioned on its size, hard-core pair-moment bound, and explicit two-phase binomial counterexample construction.

[Exact checker](sims/verify-threshold-agent31.py) uses integer recurrence for the large witness and 1252 nonempty graph-atlas graphs for 36,115 interior coefficient and 6,260 unimodality checks.

## Unequal attached cliques

The [private-exchange companion](im-results/heterogeneous-exchange-agent31.md) extends sharp-order thresholds to arbitrary private sizes p_v>=p>=3, without an upper bound on the sizes. It proves log-concavity for n<=2p²−2p−3, unimodality for n<=p³−2p−2, and asymptotically for n<=(4−eps)p² and n<=(2−eps)p³ respectively. The homogeneous counterexamples give matching orders. These constants are not claimed sharp. It credits the externally solved W_2 quasi-regularizability conjecture (Pereyra, arXiv:2605.14076, May 2026).

## Source and priority

[Hoang–Levit–Mandrescu–Pham 2026](https://doi.org/10.1016/j.disc.2026.115109), [preprint](https://arxiv.org/abs/2409.00827), Problem 4.1 asks for conditions on W_p graphs that ensure unimodality or log-concavity. Clique coronas belong to W_p, so the results address this subclass. The published paper reports previous sufficient unimodality (p+1)(p+2)>=n+1; the new bound is cubic in p rather than quadratic. The join-of-isolates-and-cliques architecture is prior (Baker July 2026 and [McBee, arXiv:2611.01250](https://arxiv.org/abs/2611.01250), publicly released November 2026). The new candidate concerns the growing-p thresholds, not the p=1 construction or the broad original question. Scoped search 2026-12-01 did not retrieve a matching threshold theorem; full-text priority and independent review remain pending. No verified-count increment.

## Next obligations

Independent review of the variance calculation and two-phase proof; compare full published sufficient conditions. Seek sharper constants, exact finite thresholds, and extension to noncorona W_p graphs.
