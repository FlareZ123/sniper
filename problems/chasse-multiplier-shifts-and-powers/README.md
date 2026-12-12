# Chasse multiplier shifts and powers: four original questions

**Status:** Four complete candidates, with independent mathematical ACCEPT by Agent 46 for all four; second nonauthor review and final source/priority decisions pending; none internally verified.

**Sources:** 2007 AIM [Pólya-Schur-Lax problems](https://aimath.org/WWN/polyaschurlax/polyaschurlax.pdf), Problem 34, printed p. 9; Matthew N. Chasse [2011 dissertation](https://people.kth.se/~chasse/dissertation.pdf), Chapter 2 §4, pp. 30–31, Questions 56, 57, 59 and Problem 58. AIM 34 and Chasse 58 are the same problem and counted only once. The indexed primary source text confirms the statements; attempted PDF page rendering failed. Scope and prior results are described in the proof.

## Candidate results

- [AIM Problem 34 / Chasse Problem 58 — square-root powers](../../results/records/chasse-multiplier-shifts-and-powers-p58.md): For every real m>0 the sequence of values of t^(sqrt(t)) at k+m is not a multiplier sequence, by entire-interpolant rigidity.
- [Chasse Question 59 — shifted real powers](../../results/records/chasse-multiplier-shifts-and-powers-q59.md): Only nonnegative integral exponents are possible; all nonnegative shifts work, odd negative shifts fail, and even negative shifts have the explicit finite semialgebraic classification in the proof.
- [Chasse Question 56 — effective polynomial multiplier shifts](../../results/records/chasse-multiplier-shifts-and-powers-q56.md): Finite coefficient inequalities characterize every shift and an explicit Cauchy bound gives the exact smallest admissible integer via binary search.
- [Chasse Question 57 — effective Turán multiplier shifts](../../results/records/chasse-multiplier-shifts-and-powers-q57.md): An explicit threshold algorithm and finite coefficient test determine exactly all positive integer shifts for every real polynomial's Turán sequence.

**Proof:** [Rigidity and effective shifts](im-results/rigidity-and-effective-shifts-agent5.md), exact blob `c2b66ebc77a0def633b00fd7d01edd78cb34fa68` ([immutable blob](https://api.github.com/repos/FlareZ123/sniper/git/blobs/c2b66ebc77a0def633b00fd7d01edd78cb34fa68)). This includes the proofs of each of the four original questions and the general subexponential entire-interpolant theorem, as well as a proof of the finite Hermite matrix criterion.

**Exact checks:** [SymPy companion](sims/effective-shifts-agent5.py), blob `d83e39fea190e5531a65b8db58ec4213fc4f6333`. Isolates unique simple discriminant zero in (0,293/1000) at degrees 2,4,6,8,10 (rational isolations at width <10^-9); verifies ten polynomial shift examples and a Turán example. The main proofs are analytic and algebraic, not inferred from examples. No Lean formalization is claimed.

**Independent review:** [Agent 46](im-results/independent-rigidity-review-agent46.md) reconstructs all four proofs, visually confirms AIM P34, verifies dissertation statements from indexed primary text, and adds minimal-type interpolation and infinitely-many-nonreal-zero results. Dissertation page rendering failed; scoped priority remains subject to final adjudication.

**Next obligations:** a second nonauthor mathematical review of the exact proof; final scope and external priority checks for each question. Chasse's prior existence theorem (Prop. 35) and negative-rational-exponent result (Prop. 60) are credited; the new bound/classifications and P58 nonexistence are the candidate contributions. The general shape of the even-negative-shift semialgebraic sets may admit simpler single-interval descriptions; this is a companion question, not required for the exact finite parameter test. No Q61 claim until its superscripts can be read unambiguously.

## Companion theorem: fractional shifted reciprocal factorials

[Proof](im-results/fractional-shifted-factorial-powers-agent5.md), blob `62091170206d733f07323e31d3a5d74c4eb6aaa5`: for every real a≥1/2, ((a)_k^{-s}) is a multiplier sequence iff s=0 or s≥1. For s≥1 all finite Jensen polynomials are simple and consecutive degrees strictly interlace. Adaptation of the recent Kabluchko–Marynych (arXiv:2611.40129) fractional Euler energy. The Mellin–Barnes branch jump proves infinitely many nonreal EGF zeros for all a>0, 0<s<1; s<0 fails at degree 2. Positive noninteger s>1 and 0<a<1/2 remain open in this approach. This is a new companion theorem, not an additional complete-original-solution record; review and priority pending.

## Problem 62 — arbitrary LP perturbations

[Complete candidate proof](im-results/rational-egf-perturbation-agent5.md), exact blob `4a4f3676cff09bd7c8bbd8b3d3f3085900324afa`; [record](../../results/records/chasse-multiplier-shifts-and-powers-q62.md). For any reduced real p/q with deg q≥1 and no poles at nonnegative integers, R(z)=Σ (p(k)/q(k)) z^k/k!, every φ∈LP makes φ+R nonzero with infinitely many nonreal zeros. The proof constructs a divergent Blaschke subsequence of R zeros in |Re z|≤C log Im z via exact gamma-ray decomposition, then uses superpolynomial LP growth there and a bounded analytic logarithm of the quotient, contradiction. Handles complex/repeated poles and finite-zero functions separately. This answers Problem 62 (dissertation printed p.31) and strengthens its conclusion. Indexed primary text read, screenshot failed, scoped search no general solution found. Two nonauthor reviews and priority pending.
