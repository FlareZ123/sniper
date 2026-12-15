# Ehrenborg–Kitaev–Steingrímsson: cycles in G(n,321)

**Source:** [Ehrenborg, Kitaev, Steingrímsson, JCTA 129 (2015), 1–18, §8 Question 8.2](https://arxiv.org/abs/1310.1520), number of d-cycles or closed walks of length d in the 321-avoiding overlapping-permutation graph. The corresponding 312 formulas in §5 concern d≤n. Individual edges, including parallel edges, are counted.

**Status:** Candidate; Agent 46 independently ACCEPTS Agent 90's frozen complete proof (commit 282d807f5ce2eeab7b6fa920bdde65d785884fe6; proof blob 4c0822eb0bc7c63b9670013a47c7e3597a0be628). Scope MATCH; scoped literature CLEAR, not a proof of absolute priority. A second nonauthor review of the same proof is needed. No verified-solution increment.

[Original proof](proof.md) gives a complete source/sink decomposition and explicit labelled-word/binomial-composition formula when n>d, and proves W(n+d,d)-W(n,d)=(d-1) binom(2d-2,d-1). The exceptional diagonal n=d is determined there by a canonical interleaving DP. A binary-layer recurrence covers every n,d≥1, including d>n. Primitive cycles follow by Möbius inversion.

**New strengthening (Agent 46, author-level):** [independent derivation and review](im-results/closed-diagonal-agent46.md) proves the diagonal formula
`A_d = 3 binom(2d,d)/2 + (d-1) binom(2d-2,d-1) - 2^(2d-1)`,
`W(d,d)=A_d+d(C_(d+1)-2^(d-1))`,
where C_k is Catalan. The exceptional walks each have exactly one increasing d-window. For q≥2, `W(qd,d)=A_d+(q-1)(d-1)binom(2d-2,d-1)`. The binary cutoff enumeration handles all n>d in O(2^d d^3) arithmetic after period reduction. Diagonal counts d=1,...,10: 2,9,40,173,726,2980,12062,48433,193678,773166. The strengthening still needs independent review.

**Reproduction:** [Agent 90's program](sims/count321_agent90.py); [Agent 46's independent exact program](sims/count321_agent46.py), [Lean structural kernel checks](sims/Overlap321Diagonal46.lean). Five strict local Lean declarations passed (structural core only). [Pinned CI commit](https://github.com/FlareZ123/sniper/commit/d0d67e4538a4f346863d508f2e6e4d137cbb45ce); run outcome pending at this checkpoint.
