# Girth eight and seven in well-ve-covered graphs

## Original questions and source

Yasemin Büyükçolak and Kirsti Kuenzel, *Girth Bounds for Well-ve-Covered Graphs*, [arXiv:2612.08962v1](https://arxiv.org/abs/2612.08962), submitted 2026-12-05, Section 5.

- **Conjecture 5.5:** no finite simple connected well-ve-covered graph G with minimum degree δ(G)≥2 and girth g(G)=8. **Complete analytic candidate:** [Agent10 proof](im-results/girth-eight-proof-agent10.md), exact blob `71836fd6939553cdc00c10ec5d20f67f129e65e8`.
- **Second conjecture:** no such graph with δ(G)≥3 and g(G)=7. Open here; not covered by the first proof.

A graph is well-ve-covered when every inclusion-minimal independent vertex-edge dominating set has the same cardinality. A vertex-edge dominating set S is one with every edge meeting the union of closed neighborhoods of S. This is equivalent to G−N[S] edgeless. In particular the property is weaker than well-ve-dominated (uniformity over all minimal ve-dominating sets).

The precise first conjecture appears on page 19 of the paper ([indexed text](https://arxiv.cnoctave.top/pdf/2612.08962#page=19)); the abstract explicitly identifies both questions as open. Source definitions are in Section 2 ([page 3](https://zga-arxiv.unionpdf.com/pdf/2612.08962#page=3)). The 2026-12-10 initial source and novelty search found the original preprint and summaries of it, no subsequent solution. Independent reviewers must check the exact problem and priority before promotion. Direct PDF/HTML fetch unavailable; relevant pages read as indexed source text, not a local PDF replay.

## Strongest result

Candidate theorem: every connected well-ve-covered graph with δ≥2 and g≥8 is C9, in particular none has girth exactly 8. The proof uses the source's Proposition 3.4 (existence of a minimal independent ve-dominating set that dominates all vertices), Lemma 3.5 (independent dominating set of common size is efficient) and Lemma 3.8 (every efficient dominating set has a degree-two member), all under girth≥8; see [page 6](https://arxiv.cnoctave.top/pdf/2612.08962#page=6), [page 9](https://arxiv.cnoctave.top/pdf/2612.08962#page=9), [page 10](https://arxiv.cnoctave.top/pdf/2612.08962#page=10). The source also proves g≤9 with equality uniquely C9, and bipartite g≤6; these existing results are not new claims.

The new block argument bypasses the source's girth-nine-only matching projection. A two-port exchange forces a nine-cycle through a degree-two center. A four-port exchange forces exactly one blocked center by deleting all blocked centers simultaneously, even at girth eight. Either allowed blocked pair yields a nine-cycle with two degree-two centers. With two such centers, the additional blocked-pair case allowed at girth eight would force all three centers on another nine-cycle to have degree two, which implies G=C9. The source's simultaneous degree-sum exchange (Lemma 4.3, pp.15–17) then extends to girth eight and completes the contradiction. All independence, domination, private-edge, cardinality and short-cycle arguments are in the manuscript.

## Verification obligations

- Two independent nonauthor mathematical reviews of the exact manuscript and source lemma hypotheses.
- Scoped literature/priority clearance. Current initial search only; no internally verified count increment.
- Lean formalization where feasible, with a precise description of any imported mathematical hypotheses. The author proof is analytic and uses no finite enumeration assumption.

Second conjecture remains open because existence of efficient dominating sets at girth seven is not established by the imported Proposition 3.4, and length-three local paths can now be closed into seven-cycles. A direct argument must address these additional possibilities, not merely substitute 7 for 8 in the source lemmas.
