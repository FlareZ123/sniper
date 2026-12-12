# Caro–Zarb degree spreads in d-trees versus maximal d-degenerate graphs

Source: Yair Caro and Christina Zarb, *Spreads of degrees in maximal d-degenerate graphs*, [arXiv:2612.16300v1](https://arxiv.org/abs/2612.16300), submitted 10 Dec 2026, Problem 35 and following conjecture, [indexed p.19](https://arxiv.cnoctave.top/pdf/2612.16300#page=19).

**Complete mathematical candidate; independent review pending.** For every d>=1, k>=0, n>=d+1, the minimum degree spreads satisfy MD(n,d,k)<=MT(n,d,k)<=MD(n,d,k)+2d. This answers both the asymptotic question and the stronger absolute O(d) conjecture, combined as one original result.

Stronger theorem: any numerical length-n degree list with minimum d or more and sum 2dn-d(d+1) can be matched to the degree list of a d-tree with at most 2d differing positions. All degree-window counts are controlled simultaneously. Hall's classical cyclic displacement theorem produces a periodic active-clique schedule of constant size d. The proof corrects one lifetime to obtain exact mean d and rotates this distinguished lifetime to the final vertex.

- [Complete self-contained proof](im-results/degree-transfer-agent47.md), immutable blob `c6e95b1f251dc2d9fe1beff03b303e003d8c08df`.
- [Constructive Python algorithm](sims/degree_transfer47.py), blob `86a67e3add45b87c55baf863829c9fffb8ef8752`; 4,814 deterministic local cases PASS, including 4,008 actual maximal-degenerate degree lists. Analytic proof covers every order and parameter.

Priority: Hall's theorem and periodic juggling schedules are classical. Active-clique transfer and uniform 2d comparison are the claimed new contribution. Scoped search favorable; independent mathematical reviews and source/novelty decision pending.
