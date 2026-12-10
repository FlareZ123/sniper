# Mendonça min-plus critical and near-critical scaling

**Status: Two complete author-level candidates; independent mathematical reviews and source/priority checks pending.**

## Original questions and source

J. R. G. Mendonça, *Finite-depth scaling and an exact Bernoulli-leaf identity for the min-plus process on the binary tree*, [arXiv:2608.12295v1](https://arxiv.org/abs/2608.12295) (12 August 2026), §3.3 pp. 9–11, §4 p. 13, §5 p. 16; [J. Phys. A 59 (2026) 325202](https://doi.org/10.1088/1751-8121/ae941d). Independent sum (probability p) or min (1−p) operations propagate i.i.d. nonnegative leaves through the depth-N full binary tree. The author explicitly identifies two distinct open questions:

1. At critical p=1/2, does the conditional positive law for Bernoulli leaves remain in the asymmetric square-root/Beta(2,1) class, including as zero probability q→1, and is this universal across leaf laws?
2. For all-one leaves at p_N=1/2−c/N, does E[log X_N]/sqrt(N) have a limiting c-dependent amplitude, and how does the deficit relate to the supercritical square-root mechanism of eq. (9)?

The all-one critical case is prior work, Auffinger–Cable [arXiv:1709.07849](https://arxiv.org/abs/1709.07849), with C=π²/3.

## Candidate 1: conditional critical universality

The [complete manuscript](im-results/conditional-scaling-proof-agent102.md) (blob 294a4b8f15fb91fbd381faf1e080dea1ad85d012) establishes for every fixed q<1 and every finite nonnegative real leaf distribution with that zero mass,

    Law(log X_N / sqrt((π²/3)(1-q)N) | X_N>0) -> Beta(2,1).

The exact lazy recursion on the positive law has unary probability q and sum/min probability (1−q)/2 each. Clipped-CDF contraction and explicit parabolic/mollified barriers squeeze the limit, including its moving corner. A Gamma-shaped tail barrier yields convergence of all normalized log-moments for bounded log-leaves. The weak convergence extends to triangular arrays with N(1−q_N)→∞ and uniformly tight conditional log-leaves. [Candidate record](../../results/records/mendonca-conditional-min-plus-scaling.md).

## Candidate 2: two-sided near-critical bias window

The [complete near-critical manuscript](im-results/near-critical-window-proof-agent102.md) (blob 5fc7f89f66a6f4d3017fb19e67796dc5b5558e6d) establishes, for signed real λ and p_N=(1−λ/N)/2,

    log X_N / sqrt(N) -> Q_λ(1,U) in distribution,

where U is uniform and the explicit increasing quantile is constructed by a one-dimensional implicit integral for λ≥0 and cooperative characteristic shooting for λ<0. It has Q_t+λu(1−u)Q_u=a/Q_u, a=π²/12. The CDF solves P_t=λP(1−P)−aP_x² inside its support. Direct comparison with the exact discrete recursion, including its moving corner, proves convergence rather than assuming a formal PDE approximation. A uniform Gamma envelope proves all bounded-log moments.

For all-one leaves, the original mean limit M(c)=∫Q_{2c}(1,u)du satisfies

- M(0)=2π/(3√3).
- M(c)=M(0)−πc/(5√3)+O(c²) for c↓0 (linear deficit, not sqrt(c)).
- M(c)~π²/(4√(6c)) as c→+∞.
- M(−c)~(π/√6)√c as c→+∞, exactly the coefficient of source eq. (9), without an interchange of limits or conflation of logarithmic and annealed means.

The joint zero-mass extension gives a logistic activity r(t), effective time ∫r(t)dt, and the same Q at that time. In the sparse-positive regime r₀→0, Nr₀→∞, the Beta(2,1) scale is sqrt((π²/3)Nr₀∫₀¹exp(−λt)dt). [Candidate record](../../results/records/mendonca-near-critical-min-plus-window.md).

## Verification and further work

Both manuscripts are author-level, with two distinct nonauthor reviews and independent original-source/priority confirmation pending for each. Bounded current literature searches on 2026-12-10 identified the explicit open questions and no intervening solution; independently assess publisher text and applicability of the more general Chen–Duquesne–Shi/Morfe framework before promotion. Review the stability/corner comparisons, characteristic shooting and amplitude asymptotes. Neither manuscript asserts the entire general homogeneous-systems conjecture, fixed-p asymptotics, or a double-limit interchange. A distinct companion direction is the bounded-effective-depth regime N(1−q_N)=O(1).
