# Mendonça min-plus critical and near-critical scaling

**Status: One complete quantitative original-question candidate awaiting review; fixed-q critical weak limit and near-critical PDE convergence are prior results, with new uniform/explicit extensions.** The original fixed-q record has been withdrawn on priority grounds, not a proof failure.

## Source and corrected novelty determination

J. R. G. Mendonça, *Finite-depth scaling and an exact Bernoulli-leaf identity for the min-plus process on the binary tree*, [arXiv:2608.12295v1](https://arxiv.org/abs/2608.12295) (12 August 2026), §3.3 pp. 9–11, §4 p. 13, §5 p. 16; [J. Phys. A 59 (2026) 325202](https://doi.org/10.1088/1751-8121/ae941d). Independent sum (probability p) or min (1−p) operations propagate i.i.d. nonnegative leaves through the depth-N full binary tree. The author asks about conditional positive-law universality, including as zero probability q→1, and the c-dependent near-critical mean at p_N=1/2−c/N.

**Prior work discovered after the first two checkpoints:** P. S. Morfe, [arXiv:2511.11036v3](https://arxiv.org/abs/2511.11036) (1 April 2026), §4.2 Corollary 3 (p. 19), directly proves the fixed-q conditional weak limit, including arbitrary nonnegative leaf laws and even +∞ mass, with σ=−π²/12. Its Theorem 1 and eq. (13) (pp. 5–6) also directly prove weak convergence to the signed near-critical PDE. Thus neither weak-limit subclaim counts as an original solution; the all-one critical result was previously proved by Auffinger–Cable [arXiv:1709.07849](https://arxiv.org/abs/1709.07849). Morfe's fixed-data theorem does not directly supply the uniform shrinking-mass normalization, explicit signed quantile or log-moment conclusions. The remaining Mendonça quantitative mean/deficit question has an author-level candidate proof below; independent priority and mathematical review of that scope is required.

## Joint sparse-positive crossover and log-moment extension

The [critical comparison manuscript](im-results/conditional-scaling-proof-agent102.md) (blob 236418fca91b7ad1146bcac8cd5dc66098fce1bf) recovers the prior fixed-q limit, but its uniform estimates give for triangular arrays with N(1−q_N)→∞ and uniformly tight conditional positive log-leaf laws:

    Law(log X_N / sqrt((π²/3)(1-q_N)N) | X_N>0) -> Beta(2,1).

The exact lazy recursion on the positive law has unary probability q and sum/min probability (1−q)/2 each. Clipped-CDF contraction and explicit parabolic/mollified barriers squeeze the limit, including its moving corner. A Gamma-shaped tail barrier yields convergence of all normalized log-moments for bounded log-leaves.

The [finite-activity crossover](im-results/finite-activity-crossover-agent102.md) (blob fb359c591cab0a5481e3081ae85b54cda22d378f) resolves the complementary regime: if r₀=1−q_N→0, Nr₀→τ<∞ and the conditional leaf laws converge weakly to μ, the conditional root law converges to a Wild-series law μ_s, s=τ∫₀¹exp(−λt)dt at p_N=(1−λ/N)/2. It solves dμ_s/ds=B(μ_s,μ_s)−μ_s, where B mixes sum/min equally, with an explicit total-variation convergent series and Euler error bound. At τ=0 the limit is μ. For unit positive leaves, the mass at 1 is 1/(1+s/2), so for s>0 this finite-time law is nondegenerate and not Beta. Thus all q_N→1 regimes are classified (subsequentially for nonconvergent effective depths). Log-moments converge for bounded log-leaves. The genuinely joint sparse result remains in this dossier for independent review and any subsequent separate original-question determination; conservative accounting excludes the fixed-q original record.

## Quantitative near-critical original-question candidate

The [near-critical manuscript](im-results/near-critical-window-proof-agent102.md) (blob e0e188f15d92a6e3adde436b75a63ed15becf615) establishes, for signed real λ and p_N=(1−λ/N)/2,

    log X_N / sqrt(N) -> Q_λ(1,U) in distribution,

where U is uniform and the explicit increasing quantile is constructed by a one-dimensional implicit integral for λ≥0 and cooperative characteristic shooting for λ<0. It has Q_t+λu(1−u)Q_u=a/Q_u, a=π²/12. Morfe's prior Theorem 1 gives the PDE convergence; our explicit comparison proof independently derives it and adds a uniform Gamma envelope for all bounded-log moments.

For all-one leaves, the original mean limit M(c)=∫Q_{2c}(1,u)du satisfies

- M(0)=2π/(3√3).
- M(c)=M(0)−πc/(5√3)+O(c²) for c↓0 (linear deficit, not sqrt(c)).
- M(c)~π²/(4√(6c)) as c→+∞.
- M(−c)~(π/√6)√c as c→+∞, exactly the coefficient of source eq. (9), without an interchange of limits or conflation of logarithmic and annealed means.

The joint zero-mass extension gives a logistic activity r(t), effective time ∫r(t)dt, and the same Q at that time. In the sparse-positive regime r₀→0, Nr₀→∞, the Beta(2,1) scale is sqrt((π²/3)Nr₀∫₀¹exp(−λt)dt). [Quantitative mean candidate record](../../results/records/mendonca-near-critical-min-plus-window.md).

## Verification

The proofs are author-level. Two distinct nonauthor reviews and independent original-source/priority confirmation of the NEW scopes remain pending. The 2025–April 2026 prior results are directly located above; do not promote the fixed-q or near-critical PDE weak convergence as novel. Review stability/corner comparisons, characteristic shooting and amplitude asymptotes, the moment envelopes, and finite-activity Wild-series bound. No claim is made to an exchange of the fixed-p and scaling-window limits. No original verified increment.
