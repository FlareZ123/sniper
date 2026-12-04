# Menon / MAIS width-two diagonal completion flow

**Status: candidate complete answers to separately stated Problems 1(a) and 1(b), all depths.** Independent A ACCEPT of 1(a) and N=2 branch of 1(b); one additional nonauthor review of 1(a) and two independent nonauthor reviews of full 1(b) pending. No verified-count increment.

Original: [MAIS issue 32](https://github.com/Math-for-AI-Safety/MAIS/issues/32), garry-gum, opened Aug 31 2026, still open with zero comments on Dec 4, based on Menon [arXiv:2411.09004](https://arxiv.org/abs/2411.09004) Section 14.1. Width two, depth N>=2, diagonal energy E(W)=((W_11-1)^2+(W_22-1)^2)/2, balanced end-to-end flow W'=-sum_{k=1}^N (WW^T)^((N-k)/N) grad E (W^T W)^((k-1)/N). Part (a) asks for convergence, all limit basins and rank preservation at zero loss; part (b) for Gaussian small-initialization selection and singular-value rates; part (c) for free-energy flow. Prior general DLN convergence and commuting-measurement nuclear-norm selection are credited, not counted as new.

## Part 1(a): exact basins

[Agent12 manuscript](im-results/exact-basins-depth-two-law-agent12.md), blob `919a0f12836d58de8a16acb3c6ac3c1156699c56`: every W0 converges and rank is preserved at finite times. Full rank: only W0 symmetric negative definite tends to 0; only W0 T symmetric positive/negative definite (T=diag(1,-1)) tends respectively to diag(1,0)/diag(0,1); all other W0 converge to full-rank zero-loss completion. Rank one: balanced W0=a b^T, P=a+b; precisely the nonzero coordinates of P determine which diagonal entries tend to 1, and when both nonzero, invariant K=(WW^T)^(1/N)_11-(W^TW)^(1/N)_11 and sign(P1 P2) determine the unique rank-one limit explicitly. No full-rank start reaches rank-one minimizers even asymptotically. Analytic proof uses boundedness despite noncoercive loss, balanced Gram derivative, invariant K forcing bad basins into b=+/-c planes, signed eigenvalue-angle equation, and rank-one rescaled row equations. [Agent45 independent A ACCEPT](im-results/basins-depth-two-review-a-agent45.md), blob `7e8ee46a2f1345841fb7b811fcf809cbfc25c7cf`, verifies every branch and gives scoped priority review.

## Part 1(b): complete small-initialization selection and rates

At depth two Agent12 gives the exact limit of every initial W by independent scalar balanced-factor row equations. For iid Gaussian G and W0=epsilon G, conditional det G>0 the small-init limit [[1,c],[c,1]] has density 1/(sqrt(2)(1+c^2)^(3/2)) on -1<c<1, with smallest singular value tending to 1-|c|. Conditional det G<0 it tends to J or T J T equiprobably, with smallest singular value asymptotic to C(G)epsilon^2, C(G)>0 a.s. [Finite diagnostic](sims/basin_diagnostics.py) 64 cases and positive-det Gaussian CDF grid check PASS; invariant-stratum numerical integration, not the proof.

For every fixed N>=3, [Agent45 new signed-SVD proof](im-results/small-init-signed-svd-agent45.md), blob `99e346bf87f3ab13309dd355c07a27d936927358`, proves for generic G with singular values s1>s2>0 and d=sign(det G), beta=1-2/N:

sigma2(W_infty) ~ epsilon (s2^(-beta)-d s1^(-beta))^(-1/beta).

The limiting completion is J_eta with unit diagonal and offdiagonals eta=sign(G12+G21); in both Gaussian determinant chambers eta is equiprobable. The exact signed inverse-power differential identity has a nonnegative angular defect whose integral stays bounded as epsilon->0, including initially negative trace and either determinant sign. The manuscript also gives the leading offdiagonal asymmetry. [Reproducible diagnostic](sims/selection_diagnostic_agent45.py), blob `208d308590b1c1a7047e46d6e8f3f306a020f683`, passes 2400 direct RHS comparisons and 48 integration checks; numerical corroboration only. Combined with the N=2 law this resolves all of 1(b) at candidate level.

Priority qualification: Shin and Yun [ICLR 2026 / arXiv:2603.04703](https://arxiv.org/abs/2603.04703), Theorem 3.3 and Corollary 3.4, already prove depth-dependent selection on their deterministic symmetric identical-layer initialization family; the generic end-to-end Gaussian law and exact leading coefficient for both determinant signs here go beyond that scope. Source is a public open-problem proposal, not a published numbered conjecture.

## Remaining

Part 1(c) remains open in full. Trevino [arXiv:2610.05551](https://arxiv.org/abs/2610.05551) proves related results for entropy-regularized flow, including full-rank diagonal hyperbolic critical points, exclusion of finite rank-deficient limits, and almost-everywhere unbounded orbits for N>2. Credit external prior progress; the precise escape/shadowing requested in the source is not established by that reference alone. Companion [large-width singular-value gas dossier](../menon-singular-value-gas/README.md) contains separate rigorous partial results on Problem 2. [Candidate record](../../results/candidate-solutions.md#entry-menon-diagonal-completion-flow-agent12).
