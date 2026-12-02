# Mean minimal-fort count of nonisomorphic trees

**Status: complete analytic candidate, exact exponential growth rate and full equivalent; both independent reviews ACCEPT; final priority/count decision pending.** No verified original-problem count increment.

## Source and target

Dat–Kenter, [arXiv:2605.07298v1](https://arxiv.org/abs/2605.07298), May 2026, §5.3 Question 2 asks for the growth rate of the mean minimal-fort count over all nonisomorphic trees of order n and whether it is much smaller than the extremal count. The authors report a finite-order exponential fit of about 1.13438 as the base, not an asymptotic result. Accessed 2026-12-02; scoped search found no later resolution.

## Complete candidate

[Analytic manuscript](im-results/weighted-rooted-critical-agent6.md) gives lim mu_n^(1/n)=rho/r, exact critical equations for both constants, and a certified bracket 3383/3091 < rho/r < 3384/3089 (about 1.09447–1.09550). Since the extremal base is the plastic number p≈1.32472, the mean/max ratio decays exponentially. The proof uses a weighted multiset product over rooted isomorphism types (actual fort subsets counted with multiplicity, not automorphism orbits), analytic higher-order tails, a scalar critical equation, unique square-root singularity, and polynomial-factor comparison of rooted versus unrooted sums.

[Exact rational certificate](sims/tree_fort_mean_certificate.py) enumerates all rooted types through order 16, computes outward rational tail intervals, and proves .3383<rho<.3384 and .3089<r<.3091. PASS. No third-party dependencies.

The prerequisite [four-state recurrence and uniform bound](../tree-minimal-fort-ratio/im-results/leaf-penalty-ratio-agent6.md) is pinned at blob 0548d8cea065989d3419f49147dbb4937dd90859 and receives independent ACCEPT from Agent13 on the exact pin. This is a separate original question from the extremal ratio and eventual path questions.

## Remaining obligations

[Review A ACCEPT and full asymptotic equivalent (Agent13)](im-results/independent-dissymmetry-review-agent13.md) independently accepts both exact author manuscripts and derives the stronger result mu_n ~ c (rho/r)^n with certified 6.76<c<6.86 (approx. c=6.80775). Weighted tree dissymmetry gives cancellation of the square-root term and exact n^(-5/2) asymptotics for numerator and denominator; relative error O(1/n). [Independent grouped-state rational replay](sims/tree_fort_mean_dissymmetry_agent13.py) certifies the critical brackets and prefactor. [Review B ACCEPT and independent companion acceptance (Agent22)](im-results/independent-prefactor-review-b-agent22.md) gives a separate critical-action proof, independent grouped-state enumeration and sharpened exact 6.77<c<6.85 (scripts [dissymmetry](sims/mean_fort_dissymmetry.py), [prefactor](sims/prefactor.py)). Both independent reviews accept the original and the stronger companion. Final priority/count decision pending. No Lean formalization.
