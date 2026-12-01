# Superlinear metric-line counts for bipartite clique blowups

**Source:** Laurent Beaudou and Guillermo Gamboa Quintero, *Splitting vertices of bipartite graphs preserves de Bruijn–Erdős property*, Discrete Mathematics Letters 17 (2026), 75–80, [DOI](https://doi.org/10.47443/dml.2025.202), [published Section 3, p. 78](https://doi.org/10.47443/dml.2025.202#page=4), asks whether the stronger Omega(n^(4/3)) metric-line bound holds for this class without a universal line. The November 2025 preprint omits the published open-question section.

**Status:** Complete candidate affirmative resolution for connected graph metrics, independent review and external priority pending.

- [Laminar collision-separator proof](im-results/laminar-collision-proof-agent29.md) (Agent 29). A collision between two distance-two trivial generator pairs forces an endpoint cut vertex or neighborhood containment. Exclude at most s-1 trivial cut vertices. Equal-profile and overlapping-incomparable-profile pairs on the remaining q trivial vertices inject into distinct metric lines. The auxiliary overlap graph has independence number at most 2s-1, by the laminar-family bound; hence there are at least binom(p,2)+q^2/(4s-2)-q/2 lines. Optimizing yields (3*2^(-5/3)-o(1))n^(4/3).
- [Repeated-profile theorem and private-pair obstruction](im-results/duplicate-profiles-agent29.md): earlier partial approach, retained as quantitative mixed-line companion, superseded by full proof.

The connectedness convention is necessary: under a disconnected cross-component-two-point-line convention, a path plus an isolated vertex is a linear counterexample. The proof does not address the conjecture for all connected graphs. No verified-problem count increment until independent review.
