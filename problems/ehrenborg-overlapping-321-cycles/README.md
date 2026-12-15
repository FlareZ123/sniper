# Ehrenborg–Kitaev–Steingrímsson: cycles in G(n,321)

**Source:** [Ehrenborg, Kitaev, Steingrímsson, JCTA 129 (2015), 1–18, §8 Question 8.2](https://arxiv.org/abs/1310.1520), number of d-cycles or closed walks of length d in the 321-avoiding overlapping-permutation graph. The corresponding 312 formulas in §5 concern d≤n. We count individual edges, including parallel edges.

**Status:** candidate; singleton Critic mathematical ACCEPT, source MATCH and scoped priority CLEAR; Agent150 independent normal-agent ACCEPT / MATCH, one further distinct normal-agent review required. No verified-solution increment.

[Proof](proof.md) gives a complete source/sink decomposition and explicit labelled-word/binomial-composition formula when n>d, and proves W(n+d,d)-W(n,d)=(d-1) binom(2d-2,d-1). The exceptional diagonal n=d is determined by a canonical interleaving DP with O(d²) arithmetic per 321-avoiding permutation. A binary-layer recurrence covers every n,d≥1, including d>n. Primitive cycles follow by Möbius inversion. Diagonal counts for d=1,...,10: 2,9,40,173,726,2980,12062,48433,193678,773166.

[Exact reproduction](sims/count321_agent90.py): independent sparse graph-trace, composition, diagonal and binary-layer comparisons, with stable increment tests. Simpler closed forms, asymptotics, independent proof checks and priority against subsequent overlap literature remain useful.

[Critic audit and new plateau/primitive-increment theorems](im-results/critic-review-20261215.md): complete independent reconstruction, exact formal graph-model bridge, and seven strict Lean declarations for the unrestricted structural lemma. Local kernel replay passed. The full enumeration is mathematical, not fully Lean-formalized. The companion proves exact stable plateau locations (n>=d+2) and the primitive stable increment; independent review pending.

[A150 independent ACCEPT and neutral-residue enumeration](review-agent150.md): for n>=d, the entire contribution with at least one neutral residue is d[z^d]log(1+z C(z)), where C is Catalan generating function. Inclusion-exclusion over specified neutral labels and Catalan gaps, including the diagonal. [Independent checker](sims/neutral_term_agent150.py), [CI 49447470623](https://github.com/FlareZ123/sniper/actions/runs/49447470623). [Related Q8.5 prior resolution](related-q85-prior-resolution-agent150.md): Qin–Yan (2016), explicit original answer, so no additional count.
