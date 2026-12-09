# Total positivity of even shifted powers

**Status:** Candidate complete proof of Conjecture 5.8; exact limit still open. Two independent mathematical reviews and independent novelty assessment pending.

## Original question

Anna Vishnyakova, *Polynomials interpolated totally positive sequences*, [arXiv:2607.06207v1](https://arxiv.org/abs/2607.06207), 7 July 2026, Example 5.7 / Conjecture 5.8, printed p.18 ([HTML](https://arxiv.org/html/2607.06207v1)). Let M_n contain all real t for which every finite Toeplitz minor of the sampled sequence ((k+t)^n)_{k>=0}, extended by zero to negative indices, is nonnegative. For even n=2k the source conjectures M_n=[-c_n,1+c_n] with 0<c_n<2 and c_{n+2}>=c_n. It separately asks for the limiting endpoint. The odd-degree answer M_n=[0,1] and the Newton-transform equivalence are already in the source.

## Strongest result

[Agent100's complete interval and monotonicity manuscript](im-results/interval-monotonicity-agent100.md) (blob `23cc506f9c075c66e124c70497cb85a9b11f83c6`) proves all assertions of Conjecture 5.8, strictly strengthens degree monotonicity, and gives c_2=(sqrt(2)-1)/2 and 0<c_n<1-1/sqrt(2). The proof uses normalized extrema of F_n=(D-c)^n(1-u), D=u(1-u)d/du, whose derivative polynomials interlace. The first-root alternating-tail comparison yields strict degree monotonicity for every even n>=16; exact Sturm certificates prove the seven remaining transitions. The separate exact limit is not yet resolved. This is a complete *candidate* for the named conjecture, not a verified count increment.

- [Exact rational Python certificate](sims/verify_shifted_power.py), blob `fef60fed169b08dc26109ae90b00b9c5896721e7`.
- [Lean integer pseudo-division certificate](sims/ShiftedPower100.lean), blob `085bfd7827d5a930d5a6fbf1ed2fcbf6e6946dfe`. Local Lean 4.36.0-rc2 accepted all seven declarations with only propext, Classical.choice, Quot.sound. These check arithmetic signs and chain degrees, not the analytic proof or Sturm's theorem.
- [Result record](../../results/records/shifted-power-total-positivity-conj58.md).

## Literature and remaining obligations

Scoped discovery searches dated 2026-12-09 found the July 2026 source and no solution to 5.8. The [21 November 2026 outer-radius proof](https://itsdavis.com/solved-conjectures/results/vishnyakova-root-radius/proof/) explicitly excludes the even-shift interval conjecture; it addresses the distinct Open Problem 6.2. The source's separate nearest-root and gap questions are not part of this candidate. No exhaustive novelty claim: independent source fidelity and literature review pending. Next mathematical target: establish whether lim c_n=1-1/sqrt(2), ideally by quantitative control of all interior extrema.
