# Integral tree metric realization CLI

`integral_tree_metric_cli.py` is a standard-library-only implementation of the all-integral tree metric theorem.

## Usage

    python integral_tree_metric_cli.py metric.json --degree 3 --host
    python integral_tree_metric_cli.py metric.json --bipartite --host
    python integral_tree_metric_cli.py metric.json --host --output result.json

Input can be a bare JSON distance matrix, with d supplied using --degree, or an object:

    {
      "distances": [[0, 1], [1, 0]],
      "d": 2,
      "labels": ["a", "b"],
      "bipartite": true
    }

The degree and mode command-line arguments override object settings. The input file "-" reads standard input. Labels are optional; terminal indices always follow matrix row order. All distances must be integers, with zero diagonal, positive off-diagonal entries, and symmetry.

The output includes the unit block model B, its edges, the model vertex corresponding to each terminal, optimal positive bag sizes, the minimum order for degree at least d, the exact-degree correction, and the minimum order for degree exactly d. Model and host vertex indices are zero-based.

With --host, the output also includes an explicit graph of the **exact** minimum order, all its edges, the bag decomposition, the terminal-to-host vertex mapping, and the extra degree-d vertex when the +1 correction is needed. The positive bag weights themselves always describe the optimum for degree **at least** d.

A valid metric with no bipartite realization produces "feasible": false and an explicit odd-perimeter terminal triple. Invalid input produces a JSON error on standard error and exits with status 2.

## Algorithm

The code reconstructs the additive tree using twice the input distances, so every tree edge has an integer length measured in half units. A zero limb marks its existing attachment point rather than adding a zero-length edge. It verifies every reconstructed terminal distance exactly.

After subdivision into half-unit edges, all terminals lie in the same tree bipartition. Retaining that bipartition and completing the neighbors of each discarded vertex into a clique gives B. Every terminal distance in B is checked again.

For unrestricted hosts, the code processes retained vertices in reverse rooted half-tree order, placing each remaining closed-neighborhood demand at the vertex's grandparent. The root serves itself. For bipartite hosts, B must be a tree; the open-neighborhood algorithm processes vertices toward the root and handles the root's last demand at one original neighbor.

The emitted host is checked for its exact minimum degree and every terminal distance. In bipartite mode, its bipartition is also checked.

The additive reconstruction is cubic in the number of terminals. The model is explicitly expanded; default limits are 200,000 half-unit tree vertices, 10,000 emitted host vertices, and 1,000,000 emitted host edges. The corresponding CLI options allow controlled increases. The cover computation is linear in the explicit model's vertices and edges.

## Discriminating examples and observed results

| Example | Mode | Model order | Minimum order, degree at least d | Minimum order, exact d | Verified host minimum degree |
|---|---|---:|---:|---:|---:|
| metric-example-triangle-d1.json | unrestricted | 3 | 3 | 4 | 1 |
| metric-example-triangle-d1.json | bipartite | 3 | infeasible | infeasible | — |
| metric-example-even-star-zero-limb-d2.json | unrestricted | 4 | 5 | 5 | 2 |
| metric-example-even-star-zero-limb-d2.json | bipartite | 4 | 5 | 5 | 2 |
| metric-example-two-half-branches-d3.json | unrestricted | 5 | 6 | 6 | 3 |
| metric-example-edge-bipartite-d2.json | bipartite | 2 | 4 | 4 | 2 |

The even-star example includes its center as the last terminal, exercising the zero-limb attachment case. The two-half-branch example produces two triangles sharing a cut vertex and exercises degree above the model minimum. The final two-terminal example exercises the open-cover root correction. All six invocations completed successfully, with explicit host metric and degree checks on all five feasible cases. Their full outputs are saved as metric-result-*.json. No enumeration sweep was performed.

