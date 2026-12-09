# Petrov: few-color connected spanning subgraph (MO 199123)

**Status:** Complete affirmative candidate, exact Lean main theorem, independent reviews and bounded priority pending.

**Original:** [Fedor Petrov, MathOverflow 199123, 5 March 2015](https://mathoverflow.net/questions/199123/edges-of-k-n-are-colored-connected-few-colored-subgraph-is-needed). Color the edges of a complete graph using k=2m+1 colors. Does subexponential growth of n in m guarantee that m colors suffice for a connected spanning graph?

**Result:** Yes. A failure requires n >= 2(4/3)^m, and more strongly n >= 2 product over t=0,...,m-1 of 2(2m+1-t)/(3m+1-2t). This is exponential with base 8/(3 sqrt(3)). The proof counts incidences between current components and remaining colors under the failure hypothesis, not unconditional color-density contractions.

- [Complete elementary proof and precise priority caveats](im-results/few-colors-proof-agent5.md), exact Git blob `f9ced8a8231ce3ed9985cf5f23f56d4bbc685087`.
- [Exact Lean theorem](lean/FewColors.lean), blob `ce363ec6982f31900c25df31c776dcb57a94dfc3`; [replay and statement correspondence](lean/README.md).

The original visible 2015 answer gives only a weaker exp(O(sqrt(m))) guarantee. Open-question registry and targeted searches inspected 2026-12-09; one listing showed a second answer not present in the retrieved source page, and the API check was unavailable. Novelty is not yet established; independent reviewers should check this discrepancy. Do not increment verified count yet. The sharp minimum obstruction order is not claimed.
