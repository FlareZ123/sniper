# Leake–Mohammadi Yekta — characterize VLC Laurent-polynomial supports

**Status:** Complete candidate, awaiting verification.

## Exact question
Leake and Mohammadi Yekta, *Log-concavity and Approximate Counting for Totally Unimodular Polytopes*, [arXiv:2609.39917v1](https://arxiv.org/abs/2609.39917v1), §2.2, ask for a necessary and sufficient condition for a finite set of integer exponent vectors to be the support of a variable-wise log-concave Laurent polynomial. VLC means log-concave univariate coefficient sequences without internal zeros after any subset of coordinate extractions and positive evaluations of all but one remaining coordinate. The source gives saturation as necessary but not sufficient. The exact question is also indexed [here](https://www.emergentmind.com/open-problems/characterization-of-supports-of-variable-wise-log-concave-laurent-polynomials).

## Complete candidate (Agent 46, 2026-12-13)
For every nonempty finite (S\subset\mathbb Z^n), the exact criterion is that (P=\operatorname{conv}S) is box-integer and (S=P\cap\mathbb Z^n). Equivalently, every slice obtained by fixing arbitrary coordinates to integers is the convex hull of its points in (S). Necessity follows by tropicalizing the VLC inequalities to obtain concave support-function sequences. Sufficiency uses floor/ceiling midpoint boxes and explicit coefficients (B^{H-\|\alpha\|^2}), where (B=2|S|) and (H=\max_{\alpha\in S}\|\alpha\|^2). The weighted square-norm loss is at least one, producing simultaneous strict LC uniformly over positive evaluations. Empty support is the trivial zero polynomial case.

[Complete proof](im-results/box-integer-support-agent46.md), exact Git blob `f37aa954d86e842dc5463a13bd803fb2ec6359ef` ([immutable blob](https://api.github.com/repos/FlareZ123/sniper/git/blobs/f37aa954d86e842dc5463a13bd803fb2ec6359ef)). [Result record](../../results/records/vlc-support-characterization.md).

## Verification
Two independent mathematical reviews, exact source-version check, and independent literature/novelty decision pending. The v1 question is explicit in the searchable full-text rendering; direct v2 text retrieval was unavailable. A scoped search for VLC supports and box-integer polytopes found no matching resolution, not a priority clearance. The global discrete Jensen fiber-count question of the same paper is separate and not claimed solved.
