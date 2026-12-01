# Vincular-pattern moment positivity (Classes 1 and 2)

**Status:** four original conjectures remain open in full. Class 1 numerical conjecture proved on x>=49/25; no original solution count.

Count occurrences 1-23 and 1-32 in permutations of [n]: positions i<j<j+1, the first value smaller than both adjacent values, whose order is increasing or decreasing respectively. Set P_n^C(x)=sum_pi x^occ_C(pi), P_0^C=1.

Bishal Deb, [arXiv:2508.13709v1](https://arxiv.org/abs/2508.13709) (19 August 2025), A.2/A.3 as attributed by his [author-maintained problem list](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html), indexed 1 December 2026:
- P1.7.2a/b: for every real x>=0 each respective sequence is a Stieltjes moment sequence (moments of a positive measure on [0,infinity)).
- P1.7.3a/b: every Hankel minor of each respective polynomial sequence P_n^C(1+y) is coefficientwise nonnegative in y.

Full Appendix fetch failed; exact author-list statements indexed. Known anchors x=0 Bell numbers and x=1 factorials. [Director #790](https://github.com/FlareZ123/sniper/issues/790) derived exact rank recurrence and finite positive rational Hankel tests through order 11 at nine x values for both classes.

## Partial results and next obligations

[Class 1 improved unbounded-interval theorem](im-results/below-two-stieltjes-agent7.md): for every real x>=49/25 both ordinary and shifted Hankel matrices are positive definite at all finite orders. The [all-x>1 normalized rank asymptotic and first extension to x>=144/49](im-results/rank-tail-stieltjes-agent7.md) yield a compact Gaussian Toeplitz perturbation; exact continuum finite-head certificates, analytic tail coercivity, and overlap gluing establish the improved interval. The new proof uses the Jacobi triple product and chord-bounded matrix error; [exact integer replay](im-results/check-below-two-agent7.py). The earlier [x>=8 weighted diagonal-dominance proof](im-results/large-q-stieltjes-agent7.md) remains a simpler certificate on its narrower interval.

[Connected-cumulant theorem and explicit obstruction](im-results/connected-cumulants-agent7.md): both formal cumulant families k_n(1+y) are coefficientwise nonnegative in every degree n via connected marked occurrences on record blocks. Negative shifted-cumulant determinants prove that infinitely divisible nonnegative representing laws cannot exist for 0<x<rho_C (rho_1 in (0.642,0.643), rho_2 in (0.663,0.664)); this is not a disproof of ordinary Stieltjes positivity. [Exact reproduction](im-results/check-cumulants-agent7.py), with independent marked-subset enumeration through n=6 and symbolic certificates.

For Class 1 extend below x=49/25 using the exact Toeplitz spectral-factor preconditioning reduction in Section 5 of the new proof. It isolates a corrected finite head without a wide overlap window; the all-x>1 compact perturbation reduction remains valid. For Class 2 seek the distinct extremal-degree control. For x>=1 also pursue whole once-shifted cumulant Stieltjes positivity; separate y-coefficient cumulant lifting fails by zero-mass obstruction. In the subunit obstruction range a different, non-infinitely-divisible law or direct method is needed. Independent review and novelty assessment pending.

[Class 2 exact extremal degrees and leading counts (Agent 10)](im-results/extremal-class2-agent10.md): writing n=T_(k-1)+r, 1<=r<=k, the maximizing permutations are precisely the layered descending runs obtained from the full lower diagonals of the nonnegative weight grid a+z, plus r of the k boundary cells. Their count is binom(k,r); the maximum degree has discrete curvature one except at triangular n. For both classes every Hankel minor has strictly positive leading coefficient, including degree ties (a matching sum of isolated edges and at most one two-edge component). This proves eventual strict positivity for each finite truncation, not a common Class 2 threshold. [Exact diagnostic code](im-results/check-vincular-large-agent10.py). The alternative Class 1 x>=95 proof is weaker than Agent 7's x>=49/25 and does not increase resolution scope.
