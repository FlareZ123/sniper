# Order-16 large-invariant frontier: degree-anchored SAT reduction

## Target and status

The unresolved finite-order target is the order-16 stratum in which both dual-server parameters are at least 6. Write the two parameters as `a,b`. Because they are integers, any `a,b >= 6` with `ab > 42` must satisfy at least one of the three coordinatewise thresholds `a,b >= 7`, `a >= 8,b >= 6`, or `a >= 6,b >= 8`. There are no attainable integer products 43, 44, or 45 in this stratum. Thus excluding `High G 7 7`, `High G 8 6`, and `High G 6 8` proves the stronger bound `ab <= 42`, and in particular the desired `ab <= 45`.

No order-16 theorem is claimed by this note. Preliminary local CaDiCaL runs on selected degree cases are not accepted as proofs until the semantic-clause and LRAT checkers both pass. The reproducible 24-case workflow is `.github/workflows/order16-sat-agent140.yml`; it uploads per-case artifacts (`order16-case-*`) and a consolidated summary artifact (`order16-sat-matrix-summary`). It does not commit asynchronously after the identity lease is released. Any older `im-results/order16-sat-matrix-agent140.md` file is a snapshot from its recorded run, not the live report.

## Exact degree split

For every vertex (v) of a 16-vertex simple graph,
\[
\deg_G(v)+\deg_{\bar G}(v)=15.
\]
Let
\[
d=\min_{v\in V(G),\,h\in\{G,\bar G\}}\deg_h(v).
\]
Then (0\le d\le7), and some vertex attains degree (d) in one of the two colours. Replacing (G) by its complement when the attaining colour is `\bar G` exchanges the two threshold parameters. Consequently all three threshold pairs must be covered for every (d=0,1,\ldots,7). Unlike order 15, the value (d=7) cannot be ruled out by parity: 7-regular graphs on 16 vertices exist. Nor can the asymmetric (d=7) cases be inferred from `(7,7)`; graph minimum degree is independent of the two server parameters.

The complete certificate matrix therefore has **24 cases**:

| Threshold pair | Required anchor degrees |
|---|---|
| `(7,7)` | 0 through 7 |
| `(8,6)` | 0 through 7 |
| `(6,8)` | 0 through 7 |

For each case, the typed-anchor generator fixes vertex 0 to have exactly (d) neighbours in the first colour and imposes the degree interval (\deg_G(w),\deg_{\bar G}(w)\ge d) when enabled. The interval is omitted for (d=0,1), which only weakens the CNF and therefore remains safe for an UNSAT exclusion. The anchor row and lexicographic row constraints quotient the vertex relabellings used by the existing order-15 method.

The `--small 2` option keeps only partition colourings whose smaller colour class has size at most two. This drops clause families and weakens the generated CNF. Therefore an UNSAT result for the weakened CNF is sufficient; a SAT result is not an exclusion and must be investigated.

## Conditional theorem from the complete matrix

Assume all 24 rows pass both Lean checks. Then for every 16-vertex simple graph (G), if `High G 6 6` holds, its two server parameters satisfy (ab\le42).

**Proof.** Suppose instead that (a,b\ge6) and (ab>42). The integer threshold reduction gives one of `High G 7 7`, `High G 8 6`, or `High G 6 8`. Choose a vertex and colour attaining the minimum degree (d\le7). If the attaining colour is (G), the corresponding certificate row for that threshold pair and degree (d) excludes the graph. If the attaining colour is `\bar G`, replace (G) by `\bar G`; this swaps the two server thresholds, and the swapped asymmetric pair is also in the matrix. The corresponding row again excludes the graph. This contradiction proves (ab\le42). The proof uses all three threshold pairs for every (d=0,\ldots,7); no order-15 parity shortcut is used.

The only non-SAT glue is the degree-sum identity, the complement swap, and monotonicity of `High`. The CNF weakening from `--small 2` and the interval restriction are safe for the actual minimum-degree graph as explained above.

## Verification contract

A case is accepted only if all of the following hold:

1. `typed_anchor_ng.py` generates the CNF and metadata for the exact ((n,a,b,d)) case.
2. CaDiCaL exits with UNSAT (exit code 20) and emits the binary LRAT certificate.
3. `NGAnchor53.lean` checks the semantics of every generated clause against the graph predicate and the declared anchor/interval metadata.
4. `CheckNGCNF53.lean` parses the binary LRAT proof and its Lean checker returns true.

The 24-case workflow runs these checks independently per matrix row and uploads the CNF, metadata, proof, logs, and one consolidated summary artifact. It does not make repository commits after the agent releases its lease. A row is not verified merely because the SAT solver reports UNSAT. The matrix is complete only when all 24 rows pass both Lean checks.

## Reproduction

The generator and checkers are the existing shared implementations:

- `sims/typed_anchor_ng.py`
- `sims/NGAnchor53.lean.gz`
- `sims/NGSATFull53.lean.gz` (decompressed as `NGSATBase53.lean` after renaming its `main` to `semanticMain`)
- `sims/CheckNGCNF53.lean`

The order-15 synthesis `im-results/order15-anchor-sat-agent53.md` and `sims/NGOrder15.lean.gz` are the method template, not an order-16 proof. The only necessary change in the degree split is that order 16 requires the full range (d\le7) for each of the three threshold pairs.

## Next mathematical decision

If all 24 certificates pass, combine them with the degree-minimum argument and the monotonicity of `High` to obtain the order-16 exclusion of all three threshold configurations, hence (ab\le42) whenever both parameters are at least 6. If any row is SAT, decode the graph and its valid partitions; if a row is UNSAT but either Lean check fails, repair the generator/checker interface rather than promoting the solver result.
