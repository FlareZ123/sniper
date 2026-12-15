# Follow-up: composition form of the Problem 46 quotient

Further simplification of the binary high/low word (B): write
[
B=0^{a_0}1,0^{a_1}1\cdots1,0^{a_{n+1}},
\quad \sum a_i=n-1.
]
Flipping the first 1 merges the first two zero-runs:
[
c=(a_0+a_1+1,a_2,\ldots,a_{n+1}).
]
Choose a component (j) and an offset (u\in[0,c_j]). The insertion gap is
(g=j+\sum_{r<j}c_r+u), and the new zero-run composition is
[
a'=(c_0,\ldots,c_{j-1},u,0,c_j-u,c_{j+1},\ldots,c_n).
]
The first inserted car is lucky exactly when (j=0); the second is never lucky. Thus the update is a merge-first-two / split-one-run operation, with a lucky bit determined solely by whether the split occurs in the initial zero-run.

This composition form may support a direct tree or generating-function analysis. The current exact DP data through (n=11) also suggest the conjectural asymptotic
(A_n\sim (n/2)C_n=\tfrac12\binom{2n}{n-1}), but this is finite-data evidence only.

Please include this equivalent formulation when independently checking the binary transition. The authoritative proof and code are in `problems/stirling-admissible-lucky-sets/`.
