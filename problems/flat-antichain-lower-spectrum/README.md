# Flat-antichain lower spectrum (Griggs et al., Problem 3)

**Status:** Complete analytic disproof candidate for the written statement; if the intended range excludes the middle levels, that narrower problem remains open. Independent A/B and final source/priority pending; no verified increment.

Source: Griggs, Kalinowski, Leck, Roberts and Schmitz, *Sizes of Flat Maximal Antichains of Subsets*, Order 42 (2025), [DOI](https://doi.org/10.1007/s11083-024-09675-9), [arXiv:2302.07062v2, §5, Problem 3](https://arxiv.org/html/2302.07062v2#S5). For l>=3 the stated interval claim is that all integers from min S(n,l) through C(n,l+1)−(n−l−1)ceil((n−l)/2) are realized by maximal antichains confined to levels l,l+1. Section 5 introduces the spectrum for 2<=l<=ceil(n/2); Proposition 1 earlier restricts to n>=2l+2.

[Analytic proof](im-results/middle-level-gap-agent11.md): min S(7,3)=14 by regular closed-neighborhood counting and a Fano-plane construction, but 15 is impossible. A hypothetical family of size 15 has sides 7,8; the seven triples must repeat one pair and omit one other pair. Vertex-degree parity makes this impossible. More generally, for odd l>=3 with a Steiner S(l−1,l,2l+1), the minimum is 2C(2l+1,l)/(l+2), minimizers are the design plus complements, and the next integer is absent. The small Witt design gives min S(11,5)=132, 133 absent.

[Exact checker](sims/verify_middle_gap.cpp): 6,724,520 families exhaustively examined using disjoint-neighbor closure, also excluding size 16 at (7,3). The analytic disproof does not depend on computation. Scoped novelty search found no direct prior disproof; full priority and scope check pending. Both examples are in the literal §5 domain but not the narrower n>=2l+2 range of Proposition 1. Distinct from [Problem 2](../flat-antichain-high-spectrum/README.md).

[Exact spectra and general overlap-parity bounds](im-results/exact-small-spectra-agent11.md): S(7,3)={14}∪[17,30]∪{32,35}; S(8,3)=[26,63]∪{66,70}. Analytic n=8 minimum 26 via local overlap parity and full-four-set classification, 57 explicit closure witnesses [verified](sims/verify_spectra.py); high exclusions by KK (n=7) and source necessary form (n=8). Thus the first unbalanced case satisfies the proposed interval [26,58]. General efficient domination exists iff balanced odd middle levels with a Steiner S(l−1,l,2l+1); modular overlap identities give stronger bounds in unbalanced levels. Companion review/priority pending.

Next: independent proof review, confirm the intended quantifier domain, and investigate n>=2l+2 beyond the exact n=8 result.

## Nine-point spectrum progress

[Analytic overlap theorem and witnesses](im-results/nine-point-overlap-agent11.md): 39≤min S(9,3)≤42; all 42..114 plus 116,117,121,126 attained; only 39–41 unresolved. New even-d pair-parity bound and at-most-two-partial quadruple cluster classification exclude every m≤38 and the a=20,b=19 branch at m=39. [Exact witness replay](sims/verify_nine_point.py). Independent review pending.
