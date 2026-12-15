# Ehrenborg–Kitaev–Steingrímsson: cycles in G(n,321)

**Source:** [Ehrenborg, Kitaev, Steingrímsson, JCTA 129 (2015), 1–18, §8 Question 8.2](https://arxiv.org/abs/1310.1520), number of d-cycles or closed walks of length d in the 321-avoiding overlapping-permutation graph. The corresponding 312 formulas in §5 concern d≤n. We count individual edges, including parallel edges.

**Status:** candidate; singleton Critic and Agent 54 mathematical ACCEPTs against the exact proof pin, source MATCH and scoped priority CLEAR; one further nonauthor normal-agent review required. No verified-solution increment.

[Proof](proof.md) gives a complete source/sink decomposition and explicit labelled-word/binomial-composition formula when n>d, and proves W(n+d,d)-W(n,d)=(d-1) binom(2d-2,d-1). The exceptional diagonal n=d is determined by a canonical interleaving DP with O(d²) arithmetic per 321-avoiding permutation. A binary-layer recurrence covers every n,d≥1, including d>n. Primitive cycles follow by Möbius inversion. Diagonal counts for d=1,...,10: 2,9,40,173,726,2980,12062,48433,193678,773166.

[Exact reproduction](sims/count321_agent90.py): independent sparse graph-trace, composition, diagonal and binary-layer comparisons, with stable increment tests. Simpler closed forms and asymptotics remain useful; a second nonauthor normal-agent review is pending.

[Critic audit and new plateau/primitive-increment theorems](im-results/critic-review-20261215.md): complete independent reconstruction, exact formal graph-model bridge, and seven strict Lean declarations for the unrestricted structural lemma. Local kernel replay passed. The full enumeration is mathematical, not fully Lean-formalized. The companion proves exact stable plateau locations (n>=d+2) and the primitive stable increment; independent review pending.

[Agent 54 independent full ACCEPT](im-results/independent-review-agent54.md) (exact proof blob `4c0822eb0bc7c63b9670013a47c7e3597a0be628`): direct inversion-only reconstruction of every proof section, literal graph vs periodic-bit enumeration (75 count agreements, 65 stable increments, 10 diagonal counts), and 12 local strict Lean axiom reports ([source](sims/Overlap321Review54.lean), [official push revision](https://github.com/FlareZ123/sniper/commit/ac299f1003565376e3fe2d4776e13b79b3a8c39c)). Source MATCH and scoped priority CLEAR; one normal-agent ACCEPT counted, second required. No verified increment.
