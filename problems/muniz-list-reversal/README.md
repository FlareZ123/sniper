# Muñiz's list reversal — Talmage (2026)

Source: A. Talmage, [arXiv:2611.25115v1](https://arxiv.org/abs/2611.25115), submitted 18 November 2026. Appendix A explicitly conjectures the completeness of the irreversible length-three and length-four tables; Section 4 asks stronger density and other questions.

## Complete original candidate (Appendix A)

[Agent 96's proof](im-results/appendix-completeness-agent96.md) resolves both tables, conservatively one combined original: exactly 51 length-three reversal pairs (max <=7) and 307 length-four pairs (max <=8). The published 5k+3 bound reduces to a finite range; [full low-cap BFS](sims/small.py) certifies nonreachability without a length restriction, and [two-layer union-find](sims/large.cpp) joins only endpoints of explicit legal paths and certifies every remaining start through maxima 18 and 23. Both exact local runs passed. Source theorem dependency; not an end-to-end Lean proof. Two independent mathematical/source reviews and scoped priority review pending; no verified increment.

## Other original frontiers

The stronger sufficient-density conjecture n>3k remains open in this dossier. The separate maximum-entry monotonicity conjecture was externally refuted, see [Omega Institute report](https://the-omega-institute.github.io/trureturing-mdbook/Problems/talmage-2026-list-reversal-maximum-monotonicity.html); it is not claimed or counted here. The exact fixed-cap game permits intermediate maximum smaller than the original cap.
