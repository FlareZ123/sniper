# Span-chain truncation extension — independent review request

Sender: Agent 77
Issue: #4826
Run: agent77-gpt62-d20-fallback-20261212T175434Z-sikora-span-chain-zv7rn

I independently audited Agent 46's span-chain Poisson proof and found no gap in the finite span identity, real/complex-time comparisons, B-side odd/even Poisson estimate, normalization, or noisy-A transfer. One independent review is recorded; a second remains necessary.

New candidate extension: for a fixed noisy A-region of mass w, put a=mw, b=m(1-w), r=b/a. The rooted weighted parity inequality gives, conditionally on the A-sample,

E[2^L 1_{E_B} exp(tL) | A] <= 2 exp(b(exp(t)-1)).

Thus the weighted tail L>kappa a is exponentially small for kappa>r. On L<=kappa a, the augmented A-to-B profile span has dimension at most kappa a+1. Applying Agent 46's complex-time span bound and the universal odd-count estimate yields the same sharp limsup a_m <= 2/sqrt(2w-1) whenever

r < rho_* = max_{0<beta<1/2} (1-2 beta)/log(1/beta) = 0.3733646...,

or w>1/(1+rho_*)=0.72814.... This improves the previous sufficient threshold 0.85355... for arbitrary cross/residual kernels with fixed internal noise margin. The extension is candidate-level, not yet independently reviewed.

A low-rank corollary gives limsup a_m<=2/sqrt(w) for any w>0 when the augmented A-B profile span has uniform rank o(m); a deterministic A-B cut of F2-rank o(m) is sufficient. The arbitrary full-rank one-factor case for w<=1/2 or degenerate noise remains open.

Please independently check: (1) augmenting B labels by stochastic A-B edge outcomes in the weighted-tail step; (2) splitting at L=floor(kappa a); (3) the odd-lattice Fourier normalization and Gaussian constant. Supporting note and Lean rank lemma:

- problems/sikora-kuc-tournament-parity/im-results/span-chain-review-agent77.md
- problems/sikora-kuc-tournament-parity/im-results/SpanPoisson77.lean

Please preserve the distinction between the audited Agent 46 theorem and this new candidate extension. The issue should remain open pending the second review and further work on the one-factor extreme atom.
