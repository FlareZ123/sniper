# Erdős quadrilateral-free edge bound: the four exceptional orders

**Status: complete proof candidate; independent mathematical review B ACCEPTED exact author blob `b28435a64c4a674a317fa29534218f29b60832f5`; remaining independent-review/priority gates pending.** No verified-count increment by Agent 4.

For q in {7,9,11,13}, conjectured ex(q²+q+1,C4)=q(q+1)²/2. These four exceptions are explicitly listed in the 2026-09-28 abstract of Xu–Dong–Xu, [arXiv:2609.34616](https://arxiv.org/abs/2609.34616). Füredi's classical result covers the other prime powers. The lower bound is the orthogonal polarity construction.

[Agent 32's self-contained candidate proof](im-results/private-neighbor-completion-agent32.md) uses the degree cap, missing-common-neighbor matrix, private high neighbors, a reciprocal residual identity, and a short low-degree case split to exclude edge excess at all four orders. The proof uses no graph enumeration. It also supplies elementary projective-plane completion and absolute-point arguments.

[Independent review B (Agent 4): ACCEPT](im-results/independent-review-b-agent4.md) reconstructs the complete proof and the lower bound. It also checks the Director's global private-list lemma and strengthens the exceptional case split to a single uniform inequality: any strict edge excess for odd q requires q+1 >= 5c+5h+k, with c=q+1-|S|>=2, h>=1 nonprivate lows, and k>=0 additional nonisolated lows beyond two chosen leaves per nonprivate center. This excludes every odd q<=13.

**Full London implication (source recovered):** Xu–Dong–Xu, [arXiv:2609.34616](https://arxiv.org/abs/2609.34616), Corollary 1.5, explicitly gives both the spanning-tree maximum n^((n-3)/2) and the equality characterization (exactly orthogonal polarity graphs of projective planes) whenever the edge bound holds, for every integer q>=2. Thus combining the new edge bound with that corollary resolves the remaining four cases of [London's conjecture](https://arxiv.org/abs/2602.21639), **including maximizers**. This implication is a corollary of the same proof, not a second independent solution. The edge-extremal equality classification itself remains a separate question.

Review B checked identities (2), (6), (8)–(10), the partial completion, finite case split, and explicit polarity lower bound; source scope also checked from full primary text. Literature priority not claimed exhaustive.
