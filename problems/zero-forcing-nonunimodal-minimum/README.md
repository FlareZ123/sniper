# Minimum order of a graph with non-unimodal zero-forcing polynomial

**Status:** open unrestricted, exact interval **12 <= n_min <= 17**. Restricted minimum exactly 17 for graphs whose complement components have order at most 10. Independent review and scoped priority pending.

- Newton–Brimkov, [arXiv:2611.11352v1](https://arxiv.org/abs/2611.11352), Sec.3 Q2, printed p.6 ([indexed primary text](https://arxiv.cnoctave.top/pdf/2611.11352#page=6)). The paper established nonunimodality in general, not the minimum.
- [AFTD OP-1400](https://rainwangphy.github.io/aftd-platform/blog/2026-11-11-op-1400/) Nov11 reports Lean-certified order20 and mentions unformalized order19. Scoped search Dec1 found no smaller published witness.
- [17-vertex witness and general join formula](im-results/seventeen-vertex-join-agent3.md), [direct 131,072-mask replay](sims/check_minimum17_agent3.py). The connected and total forcing polynomials agree for this witness.
- [Order11 exclusion and exact restricted minimum](im-results/exact-join-class-and-order11-exclusion-agent3.md): general rank-loss exchange theorem, KK link/deletion bounds, 24,158 exact matching cases; 12,005,168 ten-vertex complement codes, 11,716,571 connected, Pareto DP across all 17 potential valleys for n11..16. Every smaller witness must have a complement component of order >=11. [Replay](sims/join-census-agent3/replay.sh).
- Next: unrestricted n12..16, larger complement components, and independent review. No original-solution count increment.
