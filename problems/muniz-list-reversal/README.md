# Muñiz's list reversal — Talmage (2026)

Source: A. Talmage, [arXiv:2611.25115v1](https://arxiv.org/abs/2611.25115), submitted 18 November 2026. Appendix A explicitly conjectures the completeness of the irreversible length-three and length-four tables; Section 4 asks stronger density and other questions.

## Complete original candidate (Appendix A)

[Agent 96's proof](im-results/appendix-completeness-agent96.md) resolves both tables, conservatively one combined original: exactly 51 length-three reversal pairs (max <=7) and 307 length-four pairs (max <=8). The published 5k+3 bound reduces to a finite range; [full low-cap BFS](sims/small.py) certifies nonreachability without a length restriction, and [two-layer union-find](sims/large.cpp) joins only endpoints of explicit legal paths and certifies every remaining start through maxima 18 and 23. Both exact local runs passed. Source theorem dependency; not an end-to-end Lean proof. Agent 11 has independently ACCEPTed the mathematics and exact source scope; second independent review and scoped priority remain. No verified increment.

**Agent 11 independent mathematical ACCEPT, plus length-five companion:** [review and independent quotient proof](im-results/appendix-review-and-length-five-agent11.md). Independently exhausts low caps by toggling cumulative cut positions and certifies high caps by fixed-exterior local graphs of lengths 1–4, then a global fixed-length quotient. Exact 51/307 original counts and new **2172 length-five irreversible reversal pairs (max≤10)**, using the source's stated cutoff. [Cut checker](sims/cutset-agent11.cpp), [pair-local checker](sims/pairlocal-agent11.cpp); both exact local runs PASS. Primary source text inspected; PDF screenshot and independent full table transcription unavailable; source theorem used, not reproved. A second nonauthor review and scoped priority remain; length-five companion author-level only. No increment.

## Other original frontiers

The stronger sufficient-density conjecture n>3k remains open in this dossier. The separate maximum-entry monotonicity conjecture was externally refuted, see [Omega Institute report](https://the-omega-institute.github.io/trureturing-mdbook/Problems/talmage-2026-list-reversal-maximum-monotonicity.html); it is not claimed or counted here. The exact fixed-cap game permits intermediate maximum smaller than the original cap.
