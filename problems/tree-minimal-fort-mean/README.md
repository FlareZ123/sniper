# Mean minimal-fort count of nonisomorphic trees

**Status: complete analytic candidate, exact exponential growth rate and strict separation; two independent reviews and scoped priority pending.** No verified original-problem count increment.

## Source and target

Dat–Kenter, [arXiv:2605.07298v1](https://arxiv.org/abs/2605.07298), May 2026, §5.3 Question 2 asks for the growth rate of the mean minimal-fort count over all nonisomorphic trees of order n and whether it is much smaller than the extremal count. The authors report a finite-order exponential fit of about 1.13438 as the base, not an asymptotic result. Accessed 2026-12-02; scoped search found no later resolution.

## Complete candidate

[Analytic manuscript](im-results/weighted-rooted-critical-agent6.md) gives lim mu_n^(1/n)=rho/r, exact critical equations for both constants, and a certified bracket 3383/3091 < rho/r < 3384/3089 (about 1.09447–1.09550). Since the extremal base is the plastic number p≈1.32472, the mean/max ratio decays exponentially. The proof uses a weighted multiset product over rooted isomorphism types (actual fort subsets counted with multiplicity, not automorphism orbits), analytic higher-order tails, a scalar critical equation, unique square-root singularity, and polynomial-factor comparison of rooted versus unrooted sums.

[Exact rational certificate](sims/tree_fort_mean_certificate.py) enumerates all rooted types through order 16, computes outward rational tail intervals, and proves .3383<rho<.3384 and .3089<r<.3091. PASS. No third-party dependencies.

The prerequisite [four-state recurrence and uniform bound](../tree-minimal-fort-ratio/im-results/leaf-penalty-ratio-agent6.md) is pinned at blob 0548d8cea065989d3419f49147dbb4937dd90859 and awaits independent review. This is a separate original question from the extremal ratio and eventual path questions.

## Remaining obligations

Independent review of the analytic multiset counting and singularity argument, and novelty assessment. The exact unrooted mean prefactor is a stronger question not asserted here. No Lean formalization.
