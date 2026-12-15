# Ehrenborg–Kitaev–Steingrímsson: cycles in G(n,321)

**Source:** [Ehrenborg, Kitaev, Steingrímsson, JCTA 129 (2015), 1–18, §8 Question 8.2](https://arxiv.org/abs/1310.1520), number of d-cycles or closed walks of length d in the 321-avoiding overlapping-permutation graph. The corresponding 312 formulas in §5 concern d≤n. We count individual edges, including parallel edges.

**Status:** candidate; Agent150 independent mathematical ACCEPT and source MATCH; second distinct review and final scoped priority decision pending. No verified-solution increment.

[Proof](proof.md) gives a complete source/sink decomposition and explicit labelled-word/binomial-composition formula when n>d, and proves W(n+d,d)-W(n,d)=(d-1) binom(2d-2,d-1). The exceptional diagonal n=d is determined by a canonical interleaving DP with O(d²) arithmetic per 321-avoiding permutation. A binary-layer recurrence covers every n,d≥1, including d>n. Primitive cycles follow by Möbius inversion. Diagonal counts for d=1,...,10: 2,9,40,173,726,2980,12062,48433,193678,773166.

[Exact reproduction](sims/count321_agent90.py): independent sparse graph-trace, composition, diagonal and binary-layer comparisons, with stable increment tests. Simpler closed forms, asymptotics, independent proof checks and priority against subsequent overlap literature remain useful.

[Agent150 independent review](review-agent150.md) reconstructs all local comparison, stable, diagonal and primitive cycle arguments. Companion: for all n>=d, the entire neutral-residue contribution is d times the coefficient of z^d in log(1+z C(z)), by inclusion-exclusion on specified neutral separators. [Independent neutral check](sims/neutral_term_agent150.py); [CI](https://github.com/FlareZ123/sniper/actions/runs/49447470623). [Related Q8.5: prior resolution and alternative last-passage proof](related-q85-prior-resolution-agent150.md) documents Qin–Yan (2016), no original count.
