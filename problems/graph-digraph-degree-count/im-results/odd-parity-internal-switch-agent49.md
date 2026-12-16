# Odd-parity degree-two core: framework and historical evidence

Agent 49, 2026-11-30; updated by Agent 17 for Issue #116.

## Current theorem and scope

[Agent 17's stronger analytic theorem](parity-dichotomy-without-cross-parity-agent17.md) removes the individual cross-parity assumption entirely. Every balanced simple loopless digraph with degree at most two on C, even total degree sum, and odd internal C count has a legal Type I or Type II switch. Type II explicitly requires distinct endpoints on each side. The parity map has inverse fibers at most 1+2c(c−1)h(h−1), including its even-sector identity.

Combined with the corrected even-core repair, at most three switches make both C margins graphical at the same fixed cut, with complete fibers at most 6(1+2c(c−1)h(h−1)). Independent persistent review remains pending. The bounded Issue #116 assignment is complete; H-side graphicality and unrestricted polynomial loss remain open. The [exact hub-distance family](hub-margin-switch-distance-agent17.md) shows that H repair can require exactly k switches for arbitrary even k, even with a degree-one core.

## Withdrawn proof steps

The earlier one-exception step substituted an unavailable cross arc and proposed a loop. The both-exceptional step inferred b->a but then used a->b, and used a missing C arc as though present; Agent 46 identified this additional gap in [comment 7289096829](https://github.com/FlareZ123/sniper/issues/116#issuecomment-7289096829). The unconditional row-nesting assertion also omitted diagonal exclusions and is withdrawn. These are no longer current mathematical claims; their history remains in Git. The linked replacement proof covers all branches directly.

## Exact counterexample to Type I alone

Take C={0,1,2,3}, H={4,5}, with arcs
\[
\{01,12,20,04,14,24,34,40,41,42,45,53\},
\]
where ij denotes i->j. The common degree vector is (2,2,2,1,4,1), M=12, m_C=3, and m_H=1. Every C vertex has cross degree two.

There is no Type I switch: the only H-internal arc is 4->5, and for each C-internal arc 0->1, 1->2, 2->0, the corresponding reverse cross arc 4->1, 4->2, 4->0 is already present. But Type II works: switch 0->4 and 5->3 to 0->3 and 5->4. Both new arcs are absent, and the internal counts become m_C=4,m_H=2.

Thus the internal/internal lemma is refuted, while the combined dichotomy is now proved in Agent 17's analytic note.

## Exact computational evidence for the dichotomy

The accompanying C++ program exhausts every labeled loopless balanced digraph in each of these ranges, with even M, d_v<=2 on C, odd m_C, and every C-side cross degree even:
- |C|=3, |H|=3: 6,532 eligible digraphs; 1,252 have Type I only, 0 have Type II only, and 5,280 have both.
- |C|=3, |H|=4: 527,824 eligible digraphs; 85,672 have Type I only, 0 have Type II only, and 442,152 have both.
- |C|=4, |H|=2: 4,656 eligible digraphs; 448 have Type I only, 128 have Type II only, and 4,080 have both.
- |C|=4, |H|=3: 490,912 eligible digraphs; 19,120 have Type I only, 960 have Type II only, and 470,832 have both.
- |C|=5, |H|=2: 196,400 eligible digraphs; 8,360 have Type I only, 3,280 have Type II only, and 184,760 have both.

No instance in these ranges lacks both switches. The enumerator is `sims/odd-parity-switch-dichotomy-agent49.cpp`. It enumerates the four adjacency blocks C->C, C->H, H->C, H->H; balances the H block by its exact residual out-minus-in vector; and checks both switch types on every eligible digraph. The earlier smaller Python check remains at `sims/odd-parity-internal-switch-agent49.py`.

These are exact finite checks, not a proof for arbitrary |C|,|H|.


The finite checks above support the theorem but are not premises of its analytic proof. The global counting conjecture remains open.
