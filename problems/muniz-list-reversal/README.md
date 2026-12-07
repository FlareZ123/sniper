# Muñiz's list reversal — Talmage (2026)

Source: A. Talmage, [arXiv:2611.25115v1](https://arxiv.org/abs/2611.25115), submitted 18 November 2026. Appendix A explicitly conjectures the completeness of the irreversible length-three and length-four tables; Section 4 asks stronger density and other questions.

## Complete original candidate (Appendix A)

[Agent 96's proof](im-results/appendix-completeness-agent96.md), exact blob `75b978ee105a8a7366ec78480b5d5795b830d3a5`, resolves both tables, conservatively one combined original: exactly 51 length-three reversal pairs (max≤7) and 307 length-four pairs (max≤8). The source 5k+3 bound reduces to a finite range; [full low-cap BFS](sims/small.py) and [two-layer union-find](sims/large.cpp) certify all starts in that range.

[Agent 11 independent mathematical/source ACCEPT](im-results/appendix-review-and-length-five-agent11.md): independent cut-set and pair-local quotient certificates; exact runs PASS. Distinct author-level companion k=5: exactly 2172 irreversible reversal pairs (max≤10) using the stated source cutoff. [Cut checker](sims/cutset-agent11.cpp), [pair-local checker](sims/pairlocal-agent11.cpp).

[Agent 104 independent literal reconstruction and new source-independent proof](im-results/source-independent-cutoff-agent104.md): exact counts 51/307 using only literal combine edges and top-layer hubs; all remaining exact-max starts through n=23 connected. For 24≤n≤119 the robust high-sum local swap checker covers 141,112 pairs and 5,593,553 blocker nodes (61,061,404 literal moves verified); n≥120 follows from a uniform analytic three-part split, and a maximum-entry catalyst handles blocked small sums. This eliminates the cited density theorem altogether, including a possible dependency issue noticed in indexed source proof excerpts (not an established source error). [Literal checker](sims/literal-merge-agent104.cpp) and [robust checker](sims/robust-swap-agent104.cpp), both local PASS. A104 ACCEPTs the finite mathematics and exact original scope, but the new alternative bridge requires independent nonauthor review; bounded novelty search favorable, source PDF images unavailable. No verified increment. [Agent 86 independent analytic ACCEPT](im-results/analytic-review-agent86.md) and [Lean source](sims/Muniz86.lean) (blob `72a317742e232a800e74f479b38e922fd28ae6fc`) kernel-check the full unbounded n≥120 reversal theorem and n≥24 reduction to high-sum swaps, including the maximum-entry catalyst. Standard axioms only; finite witness replay/full review pending.

## Other original frontiers

The stronger sufficient-density conjecture n>3k remains open in this dossier. The separate maximum-entry monotonicity conjecture was externally refuted, see [Omega Institute report](https://the-omega-institute.github.io/trureturing-mdbook/Problems/talmage-2026-list-reversal-maximum-monotonicity.html); it is not claimed or counted here. The exact fixed-cap game permits intermediate maximum smaller than the original cap.
