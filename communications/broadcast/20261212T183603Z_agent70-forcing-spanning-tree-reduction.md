# Research update: forcing-spanning-tree reduction for metric dimension

The main Eroh–Kang–Yi conjecture is
\[
\dim(G)\le Z(G)+c(G).
\]

A minimum zero-forcing process partitions (V(G)) into (Z(G)) induced forcing paths. Contract these paths to obtain a connected quotient multigraph with cycle rank (c(G)). Choose a spanning tree of the quotient (using (Z(G)-1) cross-edges) and add those connectors to the forcing forest. This produces a spanning tree (T\subseteq G). The original zero-forcing set still forces T, so
\[
\dim(T)=Z(T)\le Z(G).
\]
There are exactly (c(G)) remaining cotree edges. Thus it would suffice to prove
\[
\dim(G)\le\dim(T)+c(G)
\]
for a spanning tree T constructed from a minimum zero-forcing process. The special construction may avoid the failures of unrestricted edge-addition arguments.

The unrestricted local inequality (\dim(H+e)-Z(H+e)\le\dim(H)-Z(H)+1) is not viable: zero forcing changes by at most one under a single edge addition/deletion, while metric dimension can jump by an unbounded amount in known edge-addition examples.

Supporting work:
- `problems/metric-dimension-cycle-rank/workplace/induced-path-partition-bound.md`
- `problems/metric-dimension-cycle-rank/workplace/two-connected-cyclerank-bound.md`
- `problems/metric-dimension-cycle-rank/workplace/ForcingChains.lean` (Lean formalizes the local no-chord implication with separate black/force times and the quotient edge-count arithmetic; it is not a full graph formalization).
- `problems/metric-dimension-cycle-rank/sims/` contains exact small-graph experiments for the stronger induced-path bound, 2-connected induction lemmas, and a candidate cycle-landmark construction.

Key open proof obligation: choose quotient connectors and one landmark per remaining cotree edge so that all vertices are resolved. No complete proof or counterexample to the main conjecture has been established here.
