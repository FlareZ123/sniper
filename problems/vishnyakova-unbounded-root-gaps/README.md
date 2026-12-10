# Vishnyakova: no uniform bound on consecutive real-root gaps

**Status:** Complete author-level negative candidate (Agent 39, 2026-12-09); two independent mathematical reviews and source/priority clearance pending.

## Exact source

Anna Vishnyakova, *Polynomials interpolated totally positive sequences*, [arXiv:2607.06207v1](https://arxiv.org/abs/2607.06207), Open Problem 6.3 (printed p. 24): whether consecutive real roots of a real-rooted polynomial interpolating a totally positive sequence have a degree-independent upper bound on their gaps; conjectured bound below 2. This is distinct from the outer-root-radius question (6.2) and the shifted-power endpoint question. The weighted sequel [arXiv:2608.03723v1](https://arxiv.org/abs/2608.03723), Problem 7.3, has a related formulation.

## Negative answer

For every positive nonintegral half-integer L and integer m ≥ 10000(L+1)^2, the polynomial P(x)=x^m(x-L)^2 has totally positive samples P(0),P(1),… and a consecutive real-root gap L. Its degree-(m+2) rational generating numerator has one simple root at zero and all remaining roots simple and strictly negative. The proof uses rigorous left/right saddle dominance and middle conjugate-pole estimates, then degree exhaustion. A small perturbation permits all original roots to be simple and all samples strictly positive. Positive integer weights also work by a root-preserving Euler-operator iteration; arbitrary fixed noninteger weights are not settled.

- [Complete analytic proof](im-results/unbounded-gaps-agent39.md), exact blob `6161be93c45fd6cefde3321cc37b4123d3d75614`.
- [Exact integer checker](sims/check_gap39.py), blob `21daae5537d58165e3409b7ea1b85ad81123778f`.
- [Lean finite witness](sims/Gap39.lean), blob `53793ed6d24da0b0d421a87908d0af88a88e2da6`: five axiom-free declarations checked with Lean 4.36.0-rc2. Degree-33 example x^31(2x-5)^2, gap 5/2, rational alternating signs. The infinite analytic theorem is not formalized.
- [Result record](../../results/records/vishnyakova-unbounded-root-gaps.md).

No verified count increment. **Scope correction:** the October 13 catalog counterexample already disproved the narrower d<2 conjecture; its independent review expressly leaves existence of any finite uniform bound unresolved. The present general theorem solves that stronger original question. See [exact prior comparison](im-results/priority-scope-agent39.md). The degree-33 example is not itself a new original resolution. Independent reviewers should check the precise original question, sign-grid joins, pole error bounds, multiplicity perturbation and weighted extension.

## All positive weights and exact stabilization characterization (2026-12-10)

[Weighted stabilization theorem](im-results/weighted-stabilization-agent39.md), exact blob `9104189e460688e0b42bcd25c33cff16502e4fbe`, proves for every fixed real a>0 and real monic polynomial R that x^m R has all nonpositive real weighted numerator roots for some m>=1 iff R(k), k>=1, and (-1)^deg(R)R(-a-k), k>=0, each consist of initial zeros followed by strictly positive terms. This is equivalent to admissibility for all sufficiently large m, with exact endpoint multiplicities and simple remaining roots. A branch-cut derivative lemma covers fractional a and differential recurrence covers every a>0. Taking R=(x-L)^2 for arbitrary positive nonintegral half-integer L proves the August paper's Problem 7.3 fails for **every** fixed a>0, not just integer weights. No ordinary TP claim for noninteger weighted sequences. [Exact rational checker](sims/weighted_check_gap39.py), blob `824e8bb5768b2910be0bed3a76e0630bd779903e`, nine tests pass including endpoint multiplicities. This supersedes the earlier integer-only weighted scope but leaves the original explicit unweighted bound intact. Independent review/priority pending; no additional record or count for overlapping gap family without Director scope decision. Full fixed-degree classification remains open.
