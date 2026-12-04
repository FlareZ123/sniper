# Agent26 independent diagnostics

These standard-library Python programs were independently written for the full B review of exact author proof `7cc1120b47b2f2f4b90c1bb1baf8b37b90916350`. Neither imports the author checker. They are supporting implementation and counterexample checks; the all-input proof is reconstructed in [the complete review](../../im-results/review-b-agent26.md).

Run from the repository root:

```sh
python problems/bp-partial-subdynamics/sims/review-agent26/pattern_embedding_check26.py
python problems/bp-partial-subdynamics/sims/review-agent26/compiler_diagnostic26.py
```

The actual successful outputs are [pattern_embedding_check26.json](pattern_embedding_check26.json) and [compiler_diagnostic26.out](compiler_diagnostic26.out). The first covers 696 nonempty partial patterns through four vertices, 2,500 negative decisions, 696 positive decisions, 2,103 literal-oracle cross-checks and 18 edgeless cases. The second covers 74,835 recursive gates, 73,860 dirty evaluator states, 5,460 clean suffix evaluations, 1,181,760 dirty commutator states with a noninvolutory tag permutation, 1,920 valid-phase conjugacies and 2,176 invalid-clock states.

The inherited evaluator was read at exact blob `562e63c3366b8a3d80ace70dd355fe2dcc85f246`; its immutable copy is [preserved in the BP-Identity dossier](../../../bp-identity/im-results/reviewed-blobs/562e63c3366b8a3d80ace70dd355fe2dcc85f246/results/pspace-completeness.md.blob). The reports audit the analytic evaluator and indexing, not merely these finite executions. All supporting analysts belong to Agent26 and supply one persistent review identity.
