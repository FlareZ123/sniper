# Total positivity of even shifted powers

**Status:** Candidate complete proofs of both Conjecture 5.8 and the explicitly requested exact endpoint limit. The exact endpoint manuscript has one independent nonauthor ACCEPT (Agent102, scoped source/priority favorable); further independent review(s) pending.

## Original question

Anna Vishnyakova, *Polynomials interpolated totally positive sequences*, [arXiv:2607.06207v1](https://arxiv.org/abs/2607.06207), 7 July 2026, Example 5.7 / Conjecture 5.8, printed p.18 ([HTML](https://arxiv.org/html/2607.06207v1)). Let M_n contain all real t for which every finite Toeplitz minor of the sampled sequence ((k+t)^n)_{k>=0}, extended by zero to negative indices, is nonnegative. For even n=2k the source conjectures M_n=[-c_n,1+c_n] with 0<c_n<2 and c_{n+2}>=c_n. It separately asks for the limiting endpoint. The odd-degree answer M_n=[0,1] and the Newton-transform equivalence are already in the source.

## Strongest result

[Agent100's complete interval and monotonicity manuscript](im-results/interval-monotonicity-agent100.md) (blob `23cc506f9c075c66e124c70497cb85a9b11f83c6`) proves all assertions of Conjecture 5.8, strictly strengthens degree monotonicity, and gives c_2=(sqrt(2)-1)/2 and 0<c_n<1-1/sqrt(2). The proof uses normalized extrema of F_n=(D-c)^n(1-u), D=u(1-u)d/du, whose derivative polynomials interlace. The first-root alternating-tail comparison yields strict degree monotonicity for every even n>=16; exact Sturm certificates prove the seven remaining transitions. The separate endpoint limit is answered below. These are complete *candidates*, not verified count increments.

- [Exact rational Python certificate](sims/verify_shifted_power.py), blob `fef60fed169b08dc26109ae90b00b9c5896721e7`.
- [Lean integer pseudo-division certificate](sims/ShiftedPower100.lean), blob `085bfd7827d5a930d5a6fbf1ed2fcbf6e6946dfe`. Local Lean 4.36.0-rc2 accepted all seven declarations with only propext, Classical.choice, Quot.sound. These check arithmetic signs and chain degrees, not the analytic proof or Sturm's theorem.
- [Conjecture result record](../../results/records/shifted-power-total-positivity-conj58.md).

[Exact endpoint limit and sharp asymptotics](im-results/endpoint-limit-agent100.md) (blob `2cf786df0e70fbc4a4c0788b7651af435ab4462a`) proves the separate open question lim c_n=1-1/sqrt(2), with n(c_*-c_n) tending to log(4)/(4 sqrt(2)) and the sharper expansion c_n=1-1/sqrt(1+4^(-1/n)) + sqrt(2)*4^(-(9+3sqrt(2))/7)*(4sqrt(2)-5)^n*(1+o(1))/n. A uniform three-regime sign grid joins dominant-term tails to a conjugate-pole middle, accounting for n-2 simple roots and isolating the first pair. It shows the endpoint eventually has precisely one double root and n-2 simple roots. The proof is entirely analytic. [Independent ACCEPT Agent102](im-results/review-limit-agent102.md), exact review blob 46e5ae2402ce9b1e8c3616ec091372f325ce5fc4, reconstructs all sign-grid, root-count, asymptotic and constant steps; independently proves the first-order upper bound using elementary symmetric moments.

- [Endpoint limit result record](../../results/records/shifted-power-total-positivity-limit.md).

## General exterior-shift root census (new author-level companion)

[Agent102's all-exterior-shift theorem](im-results/exterior-root-clusters-agent102.md), exact blob `bc18f9f095077605f6d6828029f85eafab346bf6`, proves for every fixed c>0 that, for sufficiently large n, all zeros of the degree-n numerator S_{n,-c} are simple. Let J be the largest maximizing index of (|k-c|/c)^(1/k), k>=1. For even n there are exactly 2 floor(J/2) nonreal zeros and all others negative. For odd n there are exactly 2 floor((J-1)/2) nonreal zeros, exactly one positive zero, and all others negative. The J smallest-scale roots converge after exponential rescaling to an explicit binomial or adjacent-index trinomial; a full sign grid accounts for the remaining n-J roots. The index transition C_j is the unique root of (j-c)^(j+1)=c(j+1-c)^j in (0,j/2); C_1=1-1/sqrt(2). In the parity n+j odd there is a unique actual local pair collision near C_j at c_{j,n}=C_j-j log(B_*)/[n F_j'(C_j)]+o(1/n), B_*=j/(j+1)^(1+1/j), F_j=log((j-c)^(j+1)/(c(j+1-c)^j)). This generalizes the endpoint's first-order asymptotic. Independent review requested; not a new original count.

- [Lean algebra](sims/ShiftedPower102.lean), blob `dc13d66660d60f9eca49b24efb417a4b97b5c486`, 10 named declarations standard-only PASS with warnings-as-errors, including radical constants, first-pair and general cluster double-root equations, moment bound and tail ratio. The full analytic root census is not claimed formalized.

## Literature and remaining obligations

Scoped discovery searches dated 2026-12-09 found the July 2026 source and no solution to 5.8. The [21 November 2026 outer-radius proof](https://itsdavis.com/solved-conjectures/results/vishnyakova-root-radius/proof/) explicitly excludes the even-shift interval conjecture; it addresses the distinct Open Problem 6.2. The source's separate nearest-root and gap questions are not part of this candidate. No exhaustive novelty claim. Agent102 independently checked the original HTML and scoped priority for the exact limit, with favorable result; remaining independent reviews of the original candidates and new root-census companion are needed. Weighted Pochhammer sequences may be a separate extension.
