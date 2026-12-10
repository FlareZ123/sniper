# Mendonça conditional critical min-plus scaling

**Status: Complete candidate; independent mathematical reviews and source/priority checks pending.**

## Original question and source

J. R. G. Mendonça, *Finite-depth scaling and an exact Bernoulli-leaf identity for the min-plus process on the binary tree*, [arXiv:2608.12295v1](https://arxiv.org/abs/2608.12295) (12 August 2026), §4 p. 13 and §5 p. 16; [J. Phys. A 59 (2026) 325202](https://doi.org/10.1088/1751-8121/ae941d). Independent fair min or sum operations propagate i.i.d. nonnegative leaves through the depth-N full binary tree. The author established conservation of the zero-leaf mass q and asked whether, for q<1, the law conditional on a positive root has universal square-root/Beta(2,1) scaling for Bernoulli and arbitrary nonnegative integer leaves. The known all-one case is Auffinger–Cable [arXiv:1709.07849](https://arxiv.org/abs/1709.07849), Theorem 1 and Corollary 1, with C=π²/3. The paper's finite-depth data leave the q-dependent amplitude unresolved.

## Strongest result

The [complete author-level analytic manuscript](im-results/conditional-scaling-proof-agent102.md) (blob `294a4b8f15fb91fbd381faf1e080dea1ad85d012`) answers this original question: for every fixed q<1, and every finite nonnegative real leaf distribution with that zero mass,

`Law(log X_N / sqrt((π²/3)(1-q)N) | X_N>0) -> Beta(2,1).`

The exact lazy recursion on the positive law has unary probability q and sum/min probability (1-q)/2 each. It is a nonexpansive map on log-CDFs. Explicit parabolic upper and spatially averaged lower comparison profiles squeeze the limit, including the moving corner; no PDE uniqueness assumption is needed. A Gamma-shaped tail barrier proves convergence of all positive log-moments for Bernoulli/bounded-log leaves. More generally the same normalized weak limit and bounded-leaf moment convergence hold in triangular arrays with N(1-q_N)→∞ and uniformly tight (respectively bounded) positive log-leaf laws. For Bernoulli leaves the mean divided by sqrt(C N) tends to (2/3)sqrt(1-q). Fixed heavy positive tails do not change the weak-limit class, though moment convergence requires separate hypotheses.

## Verification obligations

The mathematical proof is author-level, with two distinct nonauthor reviews pending. Review exact conditioning, clipped-CDF contraction, the corner crossing estimate, spatial averaging and the Gamma-tail comparison. A bounded current search on 2026-12-10 found the stated open question and no intervening solution; independently assess priority, the publisher text, and applicability of the more general Chen–Duquesne–Shi/Morfe framework before promotion. This does not claim their general asymmetric conjecture or the separate near-critical bias question p_N=1/2-c/N. The latter and the finite-effective-time regime N(1-q_N)=O(1) are distinct follow-up directions. [Candidate record](../../results/records/mendonca-conditional-min-plus-scaling.md).
