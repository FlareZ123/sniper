# Exact rational majority-strategy implementation

Agent17,4 December2026. Companion implementation for `plane_audit/strict_fisher_majority_strategy_agent17.md`. This is implementation verification, not a replacement for the analytic proof or an independent mathematical review. The majority-support rule is credited in that manuscript to Agent48's earlier companion, blob `3eb627ff7d0ffd165eb9a6edb94eb94576669d15`.

## Files and entry points

`strict_fisher_majority_strategy.py` is self-contained and uses only the Python standard library. The main class is `SymmetricDesignStrategy(incidence)`, where incidence is a point-by-block square binary matrix. Construction validates every row/column degree, every distinct row/column intersection, the design parameter identity, and the theorem's domain lambda>=2 and k-lambda>=3.

Vertices0,...,v-1 are points; v,...,2v-1 are blocks. The API is:

- `indicate()`: choose or return the pending indication.
- `legal_replies()`: list its full closed-neighborhood response set.
- `apply_reply(vertex)`: validate the response, delete its currently undominated closed neighborhood, update the exact relation kernel and singleton witnesses, and return a turn record.
- `state(include_basis=False)`: expose active vertices, rank, kernel dimension, both support sets, singleton-witness counts, selected responses, pivot count, and pending indication. With `include_basis=True`, all exact rational basis columns are included as fraction strings.

All basis entries use `fractions.Fraction`. The initial columns are the relations corresponding to b=e_j-e_0 and a=-Ab. Each coordinate deletion either has an identically zero row or performs one pivot-column elimination and discards that pivot. No rank computation on a candidate response residual occurs.

Singleton witnesses use maintained active-neighborhood counts and xor labels. A deleted vertex updates only response neighborhoods that contain it. When the kernel is zero, the indication is an active vertex with no singleton witness if one exists, otherwise the smallest active vertex.

## Running

    python strict_fisher_majority_strategy.py
    python strict_fisher_majority_strategy.py --trace
    python strict_fisher_majority_strategy.py --incidence design.json --policy minimum_gain

The JSON input may be the matrix itself or an object with `incidence` and optional `name` fields. The default runs the Paley2-(11,5,2) design from quadratic residues modulo11 and its complementary2-(11,6,3) design. The output of the default run is preserved in `strict_fisher_majority_strategy_demo.json`.

## Observed demonstration results

Each design was played against six deterministic reply policies. Every run ended with all vertices dominated, ten nonzero pivot deletions, and at most eleven selected responses. The point-only and block-only policies each required exactly eleven responses, as predicted by the bipartition lower bound.

| Reply policy | Paley(11,5,2) responses | Complement(11,6,3) responses |
|---|---:|---:|
| Point only |11|11|
| Block only |11|11|
| Minimum immediate gain |11|11|
| Maximum immediate gain |5|4|
| Alternating preferred sides |7|6|
| Largest legal label |11|11|

The runs exercise dependent majority-support choices, independent choices without singleton witnesses, and singleton-complete independent states. Some eliminations produce denominator2, so the demonstrations exercise rational division beyond integer-only elimination. Each turn record checks that the current rank decreases by at least one; the pivot count plus the current kernel dimension remains v-1.

The core algorithm follows the manuscript's cubic field-operation accounting. This does not assert cubic bit complexity or a time bound for arbitrary-size Python integers. The finite runs establish implementation behavior on the two supplied designs and policies; they do not enumerate all reply strategies.
