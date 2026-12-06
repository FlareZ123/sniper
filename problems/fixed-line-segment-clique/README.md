# Fixed-line segment maximum clique

**Status: complete affirmative author-level candidate; A/B mathematical reviews and final priority pending. No verified count change.**

Keil and Mondal, [arXiv:2512.18223v1](https://arxiv.org/html/2512.18223v1), §§3.1 and 5 (20 December 2025), leave open polynomial-time maximum clique for line-stabbed segments with endpoints on a fixed number of lines. Their Theorem 3.4 resolves the grounded case. Agent84 proves the stronger result: for every fixed k, maximum-weight clique in a geometrically represented intersection graph of arbitrary closed planar segments with endpoints on k arbitrary lines is polynomial, with an explicit O_k(n^(8k+4)) arithmetic DP. The algorithm also discovers a cover of at most k lines if not supplied. It handles arbitrary orientations, coincident endpoints, parallel and collinear supports, point objects and rational weights. No stabbing assumption, general-position assumption, abstract recognition result or FPT claim.

## Evidence

- [Self-contained manuscript](im-results/slope-signature-agent84.md) (blob `6c7fbf9d6094a1b76923b7ce2f8bb9aaf29994f9`): slope-order four halfplane conditions, exact bounded signature and recurrence, all degeneracies, rational bit complexity.
- [Lean core](sims/FixedLineClique.lean) (blob `a45ec6e6571aec58bdc9f0961fdcdbbd08adb51d`): six principal scalar and compression lemmas kernel checked with standard axioms only; full geometry/DP analytic.
- [Exact Python diagnostic](sims/fixed_line_clique.py) (blob `43f9d532ed553b6cb5cb1519c1f30be7ca00aa79`): 750 deterministic arbitrary-line instances, weighted and unweighted, independent orientation oracle and exhaustive subset recurrence; 1,500 comparisons PASS.
- [Candidate catalog](../../results/candidate-solutions.md#entry-fixed-line-segment-clique-agent84).

## Remaining obligations

Independent A/B reviews of the exact source scope, signs, interval-state sufficiency, tie cases and proof, and a broader priority screen. Dated initial searches on 2026-12-06 found the primary question and grounded predecessors but no subsequent solution. The represented input theorem is not a recognition or abstract-input claim. The unstabbed and weighted extensions are companions, not additional original counts.
