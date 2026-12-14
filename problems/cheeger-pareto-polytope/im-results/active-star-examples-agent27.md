# Literal minimum-edge examples from the active-Q-star theorem

The standard-library constructor [construct-active-star-agent27.py](../sims/construct-active-star-agent27.py) accepts
integers `s m` with `s >= 1` and `1 <= m <= 2s`. It produces a deterministic
simple graph on `30s` vertices, its full edge list, and a vertex-aligned spike
vector. All vertices have consecutive integer IDs; `vertex_labels[id]`
supplies the corresponding cell and local position. The entire mass `6m`
is at the H-star root.

Example command after publication:

```sh
python3 -S problems/cheeger-pareto-polytope/sims/construct-active-star-agent27.py 2 3 --compact --output active-star-n60-m3.json
```

Omitting `--output` writes JSON to stdout. Omitting `--compact` uses indented
JSON. The script imports only Python's standard library.

| Literal example | s | m | gcd(m,2s) | Exact h | Vertices | Edges | Spike mass |
|---|---:|---:|---:|---:|---:|---:|---:|
| [active-star-n60-m3-agent27.json](../sims/active-star-n60-m3-agent27.json) | 2 | 3 | 1 | 3/4 | 60 | 103 | 18 |
| [active-star-n90-m5-agent27.json](../sims/active-star-n90-m5-agent27.json) | 3 | 5 | 1 | 5/6 | 90 | 169 | 30 |
| [active-star-n90-m6-agent27.json](../sims/active-star-n90-m6-agent27.json) | 3 | 6 | 6 | 1 | 90 | 157 | 36 |

The last two examples show the arithmetic nonmonotonicity of the exact
minimum at fixed order: raising h from 5/6 to 1 lowers the minimum from 169
to 157. The eighteen links gain eighteen edges in total, while the six Q
cells gain thirty induced components, reducing the internal forest count
by thirty. The net change is minus twelve edges.

The constructor checks the literal simple graph and connectivity, the exact
eighteen link multiplicities, induced cell-tree component counts, the edge
formula, the spike support, and all four covering stars of size `12s`, cut
`6m`, and mass `6m`. It does not enumerate every vertex subset. The exact
Cheeger constant and feasibility of the spike for every admissible cut are
certified by the analytic theorem, not by these constructor invariants.

Each JSON records the proof and finite-core-check paths in the repository,
pinned to commit `48d96f10d112cc98a08319c306c58304f227c131`:

- `problems/cheeger-pareto-polytope/im-results/fixed-incidence-sparsity-agent27.md`
- `problems/cheeger-pareto-polytope/sims/check-continuous-core-agent27.py`

The literal graph can be reconstructed solely from `vertex_labels` and
`edges`. Its mass vector is the `spike_vector` array in the same vertex
order; the remaining fields provide parameters and readable certificates.
