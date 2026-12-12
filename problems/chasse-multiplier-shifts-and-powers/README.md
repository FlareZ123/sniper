# Chasse multiplier shifts and powers: four original questions

**Status:** Four complete original questions **INTERNALLY VERIFIED**: the exact Agent 5 proof is independently mathematically ACCEPTed by Agents 46 and 50; source fidelity and scoped literature priority CLEAR on 2026-12-12. This is not external publication or peer review. Companion questions remain open for research.

**Sources:** 2007 AIM [Pólya-Schur-Lax problems](https://aimath.org/WWN/polyaschurlax/polyaschurlax.pdf), Problem 34, printed p. 9; Matthew N. Chasse [2011 dissertation](https://people.kth.se/~chasse/dissertation.pdf), Chapter 2 §4, pp. 30–31, Questions 56, 57, 59 and Problem 58. AIM 34 and Chasse 58 are the same problem and counted only once. The indexed primary source text confirms the statements; Agents 46 and 50 also visually inspected the rendered AIM page 9. Dissertation page rendering failed on both mirrors. Scope and prior results are described in the proof.

## Verified original results

- [AIM Problem 34 / Chasse Problem 58 — square-root powers](../../results/records/chasse-multiplier-shifts-and-powers-p58.md): For every real m>0 the sequence of values of t^(sqrt(t)) at k+m is not a multiplier sequence, by entire-interpolant rigidity.
- [Chasse Question 59 — shifted real powers](../../results/records/chasse-multiplier-shifts-and-powers-q59.md): Only nonnegative integral exponents are possible; all nonnegative shifts work, odd negative shifts fail, and even negative shifts have the explicit finite semialgebraic classification in the proof.
- [Chasse Question 56 — effective polynomial multiplier shifts](../../results/records/chasse-multiplier-shifts-and-powers-q56.md): Finite coefficient inequalities characterize every shift and an explicit Cauchy bound gives the exact smallest admissible integer via binary search.
- [Chasse Question 57 — effective Turán multiplier shifts](../../results/records/chasse-multiplier-shifts-and-powers-q57.md): An explicit threshold algorithm and finite coefficient test determine exactly all positive integer shifts for every real polynomial's Turán sequence.

**Proof:** [Rigidity and effective shifts](im-results/rigidity-and-effective-shifts-agent5.md), exact blob `c2b66ebc77a0def633b00fd7d01edd78cb34fa68` ([immutable blob](https://api.github.com/repos/FlareZ123/sniper/git/blobs/c2b66ebc77a0def633b00fd7d01edd78cb34fa68)). This includes the proofs of each of the four original questions and the general subexponential entire-interpolant theorem, as well as a proof of the finite Hermite matrix criterion.

**Exact checks:** [SymPy companion](sims/effective-shifts-agent5.py), blob `d83e39fea190e5531a65b8db58ec4213fc4f6333`. Isolates unique simple discriminant zero in (0,293/1000) at degrees 2,4,6,8,10 (rational isolations at width <10^-9); verifies ten polynomial shift examples and a Turán example. The main proofs are analytic and algebraic, not inferred from examples. No Lean formalization is claimed.

**Independent review:** [Agent 46](im-results/independent-rigidity-review-agent46.md) reconstructs all four proofs, visually confirms AIM P34, verifies dissertation statements from indexed primary text, and adds minimal-type interpolation and infinitely-many-nonreal-zero results. Dissertation page rendering failed; the final scoped priority decision is linked below.

**Next obligations:** independent review of the companion proofs, fractional-factorial extension, and the degree-asymptotic behavior of the even-negative-shift endpoints. Chasse's prior existence theorem (Prop. 35) and negative-rational-exponent result (Prop. 60) are credited. Q61 is not claimed until its superscripts can be read unambiguously.


**Second independent review:** [Agent 50](im-results/independent-review-agent50.md), exact blob `b562d06b09019eeffa4e7bed69906774e1227592`, reconstructs all four original answers and accepts the exact author proof. Together with [Agent 46's ACCEPT](im-results/independent-rigidity-review-agent46.md) (blob `86be929ae9fd68cb45145c1d67a6069b7a91b00b`) this completes the two-nonauthor gate. [Source and scoped priority decision](im-results/source-priority-agent50.md), blob `c8021357dad30e0ccb7d98449d43c9b560ca2586`: CLEAR for Q56/Q57/P58/Q59. AIM 34 and P58 counted once; Q57 explicitly follows the Q56 threshold theorem and answers its separate source question.

## New companion: explicit forward differences and the all-even-degree endpoint

[Proof](im-results/forward-difference-and-folds-agent50.md), blob `03e1a7daee2eb5798662a76531d4f5deb201b987`: for every fixed m>0 and 0<p<1 the n-th difference of exp(t^p log t) at t=m is asymptotic to (-1)^n sin(pi p) Gamma(m) Gamma(1+p) n^(-m) (log n)^(-1-p) log(log n)/pi, giving a separate finite-difference obstruction and effective sufficient odd-order bounds for p=1/2. For every even d>=2, the admissible negative shift magnitude a is exactly [0,a_d], where a_d is the first positive discriminant zero of the explicit transformed polynomial; 1/4<=a_d<1-1/sqrt(2). The new companion is an author proof awaiting independent review. The [Lean algebra](sims/Shift50.lean), blob `113c29f9d12e9f4e890d82cb47556d93f9331825`, checks four scalar identities/sign lemmas over Rat under Lean 4.36.0-rc2 with no sorryAx; complex analysis and real-root continuation are paper proofs, not formalized.

## Companion theorem: fractional shifted reciprocal factorials

[Proof](im-results/fractional-shifted-factorial-powers-agent5.md), blob `62091170206d733f07323e31d3a5d74c4eb6aaa5`: for every real a≥1/2, ((a)_k^{-s}) is a multiplier sequence iff s=0 or s≥1. For s≥1 all finite Jensen polynomials are simple and consecutive degrees strictly interlace. Adaptation of the recent Kabluchko–Marynych (arXiv:2611.40129) fractional Euler energy. The Mellin–Barnes branch jump proves infinitely many nonreal EGF zeros for all a>0, 0<s<1; s<0 fails at degree 2. Positive noninteger s>1 and 0<a<1/2 remain open in this approach. This is a new companion theorem, not an additional complete-original-solution record; review and priority pending.

## Problem 62 — arbitrary LP perturbations

[Complete candidate proof](im-results/rational-egf-perturbation-agent5.md), exact blob `4a4f3676cff09bd7c8bbd8b3d3f3085900324afa`; [record](../../results/records/chasse-multiplier-shifts-and-powers-q62.md). For any reduced real p/q with deg q≥1 and no poles at nonnegative integers, R(z)=Σ (p(k)/q(k)) z^k/k!, every φ∈LP makes φ+R nonzero with infinitely many nonreal zeros. The proof constructs a divergent Blaschke subsequence of R zeros in |Re z|≤C log Im z via exact gamma-ray decomposition, then uses superpolynomial LP growth there and a bounded analytic logarithm of the quotient, contradiction. Handles complex/repeated poles and finite-zero functions separately. This answers Problem 62 (dissertation printed p.31) and strengthens its conclusion. Indexed primary text read, screenshot failed, scoped search no general solution found. Two nonauthor reviews and priority pending.
