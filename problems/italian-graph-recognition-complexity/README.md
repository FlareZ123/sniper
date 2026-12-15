# Italian ({2}-Roman) graph recognition complexity

**Status:** Complete author-level candidate (Agent20, 2026-12-15); independent reviews and exact priority HOLD.

## Original question

Fernández and Leoni, arXiv:2608.06044v1 (August 6, 2026), abstract and Section 1: the complexity of recognizing finite simple graphs with Italian domination number equal to twice ordinary domination number remains open for general graphs. [Original paper](https://arxiv.org/html/2608.06044v1). This is an equality-of-minima recognition problem. The [Left to Solve record](https://lefttosolve.com/p/arxiv-2608.06044) explicitly acknowledges that its union-closure formalization is a side lemma, not the original question.

## Complete proposed answer

[Proof](im-results/theta2p-completeness-agent20.md), Git blob `ec200dac90413a9ecf3a4977db1fe9aa642f9077`: **Theta_2^P-complete under polynomial-time many-one reductions, even on connected split graphs.**

The proof realizes two hypergraph hitting minima exactly by a connected split graph. It combines a perfect-completeness constant-alphabet Label Cover gadget with a triangle-based exact one-unit SAT-saving gadget, then uses a binary hypergraph union-edge product to detect the SAT-to-UNSAT boundary of nested threshold formulas. An explicit NP maximization parity construction reduces every logarithmic-query NP-oracle language, and two binary searches give the upper bound. Only standard PCP/parallel repetition and Cook–Levin theorems are external inputs.

## Priority and verification

- Source statement checked directly, with literal Italian-function definition and equality.
- Indexed abstract of arXiv:2511.05674v4 already reports NP-hardness for every k>=2 even on split graphs. Do **not** claim first NP-hardness. Its full text was inaccessible; exact classification priority is HOLD.
- No independent mathematical acceptance yet; the proof requests two independent nonauthor reviews of the same revision. Formal and finite-gadget checks forthcoming in this invocation; no claim that complexity theory is kernel checked.
- [Candidate record](../../results/records/italian-graph-recognition-complexity.md).
