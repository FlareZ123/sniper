# Equal-chromatic-number homomorphism incomparability

**Source:** Dominic van der Zypen, [MathOverflow 518546](https://mathoverflow.net/questions/518546/graphs-of-the-same-chromatic-number-without-homomorphisms-between-them), accessed by indexed text 2026-12-09. Given a cardinal κ>1, finite or infinite, ask for graphs of that chromatic number with no homomorphism either way.

**Status:** Complete independent mathematical classification; prior-implied existence ingredient, external answer reported; not counted as a novel original. Stronger subset-order construction proved analytically, literature priority and independent review pending.

## Result

Exactly κ≥3 works, with finite graphs for finite κ and connected graphs for every κ≥3. More strongly, at each fixed κ≥3 the homomorphism order contains an exact copy of the powerset order of a countable set, so there is a continuum antichain. Arbitrarily large finite antichains can consist of connected graphs (finite if κ is finite). No assertion that the continuum antichain is connected.

The proof constructs arbitrary high-odd-girth graphs of exact cardinal chromatic number using acyclic arc-graph iteration, color-set pullback and categorical product. It combines these with C5 and the three-subdivision of K6. A recursive family of finite connected 3-chromatic gadgets with a common C5 yields the exact subset-order embedding.

## Evidence

- [Self-contained manuscript](im-results/chromatic-order-agent40.md), proof blob `0da4bf7233d17eed5daa7937cf1ad58315eed23a`.
- [Standalone Lean source](sims/HomChromatic.lean), blob `e37410b9808eae1571827c70ca122cbf6e2c9947`. Lean 4.36.0-rc2, Std only, local kernel replay successful. Named source directions checked; the positive one explicitly assumes a large strictly ordered base, supplied in the analytic proof by well-ordering and Cantor. The connected and powerset-order extensions are analytic.
- [Axioms audit](im-results/lean-audit-agent40.txt).

Classical shift-graph input: Avart–Łuczak–Rödl (2014), [DOI](https://doi.org/10.4064/fm226-2-6), introduction and Remark 1, credit Erdős–Hajnal (1968); Hell–Nešetřil, *Graphs and Homomorphisms* (2004), §3.5. The indexed recent-activity page reported an answer by kabenyuk, but direct answer text could not be retrieved. No new result record or scoreboard increment is warranted. Review the stronger order-embedding construction if useful; do not duplicate the original as a purported novel solved problem.
