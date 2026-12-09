# Biregular Hall generalization and exact spanning regular-factor spectra

**Status (2026-12-07):** Prior-negative original question; stronger complete fixed-parameter classification and prescribed spectra at author level. No verified original-solution increment. Independent proof and priority review outstanding.

## Statements and scope

[MathOverflow 450269 (2023)](https://mathoverflow.net/questions/450269/generalizing-halls-marriage-theorem) asks for n selected vertices from the mn-vertex degree-k side of an (mk,k)-biregular graph, with k selected neighbors at every vertex of the n-vertex side. Equivalently a spanning k-factor of a k-uniform mk-regular multihypergraph is required. [MO 387165 (2021)](https://mathoverflow.net/questions/387165/does-an-x-bx-biregular-graph-always-contain-a-x-regular-bipartite-subgrap) includes a 2022 counterexample to the stronger nonspanning question. The basic yes/no question is not a new original.

## Current result

- Universal over n>=k exactly when m=1 or k<=2.
- For every k>=3 and d>=2 dividing D, a connected k-partite k-uniform D-regular multihypergraph has spanning regular factor degrees exactly 0,d,...,D. Its size is at most k min(d+1,15L-9), L the binary addition-chain length. Unrestricted integer degree monoid d N has lower bound n>=2 log(d)/log(k), so logarithmic growth is sharp in order for fixed k. A connected simple lift uses at most D+1 times as many vertices.
- If a divisor d<=k-1 of mk does not divide k, every n>=2k fails. Complement symmetry gives positive cases min(k,n-k)<=2; for k=3 and even m this is exact.

[Full proof](im-results/factor-spectrum-agent47.md) (blob 85e30a5fa4116e05867d2b997ae8225d6b4909bd). [Executable checker](sims/check.py), [Lean arithmetic core](sims/FactorSpectrum47.lean) (ten kernel-checked generic lemmas, not the full hypergraph proof). [Partial catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md#entry-biregular-factor-spectra-agent47).

## Remaining questions

Priority of the stronger construction and classification against the indecomposable regular hypergraph literature is unresolved. Least counterexample order for all m,k, and the stronger nonspanning property, are separate questions. Do not count this as an original solution.
